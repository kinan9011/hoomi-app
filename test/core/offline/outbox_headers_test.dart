import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_headers.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';

/// Records every request and answers `{}` with 200.
class _RecordingAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode({}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Stands in for AuthInterceptor: a QueuedInterceptor in front of ours,
/// which runs its handler outside the caller's zone.
class _QueuedPassThrough extends QueuedInterceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    Future<void>.delayed(Duration.zero, () => handler.next(options));
  }
}

OutboxRecord record({
  OutboxOperation operation = OutboxOperation.update,
  int? baselineVersion,
  String key = 'idem-abc',
}) => OutboxRecord(
  id: 'outbox-1',
  groupId: 1,
  entityType: 'item',
  entityId: 'a',
  operation: operation,
  payload: const {'id': 'a'},
  idempotencyKey: key,
  sessionId: null,
  createdAt: DateTime(2026),
  baselineVersion: baselineVersion,
);

void main() {
  group('outboxHeaders', () {
    test('update with a baseline: quoted If-Match + Idempotency-Key', () {
      expect(outboxHeaders(record(baselineVersion: 4)), {
        'Idempotency-Key': 'idem-abc',
        'If-Match': '"4"',
      });
    });

    test('delete with a baseline carries If-Match too', () {
      expect(
        outboxHeaders(
          record(operation: OutboxOperation.delete, baselineVersion: 2),
        ),
        containsPair('If-Match', '"2"'),
      );
    });

    test('create never sends If-Match, but is idempotent', () {
      expect(
        outboxHeaders(
          record(operation: OutboxOperation.create, baselineVersion: 3),
        ),
        {'Idempotency-Key': 'idem-abc'},
      );
    });

    test(
      'no baseline: only the Idempotency-Key (last write wins as before)',
      () {
        expect(outboxHeaders(record()), {'Idempotency-Key': 'idem-abc'});
      },
    );
  });

  group('OutboxHeadersInterceptor', () {
    late _RecordingAdapter adapter;
    late Dio dio;

    setUp(() {
      adapter = _RecordingAdapter();
      dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
        ..httpClientAdapter = adapter;
      dio.interceptors
        ..add(_QueuedPassThrough())
        ..add(OutboxHeadersInterceptor());
    });

    test('the write of an outbox dispatch carries both headers', () async {
      await runWithOutboxHeaders(
        record(baselineVersion: 4),
        () => dio.put<dynamic>('/items/a', data: {'name': 'x'}),
      );

      final sent = adapter.requests.single;
      expect(sent.headers['Idempotency-Key'], 'idem-abc');
      expect(sent.headers['If-Match'], '"4"');
    });

    test('requests outside an outbox scope are untouched', () async {
      await dio.put<dynamic>('/items/a', data: {'name': 'x'});
      final sent = adapter.requests.single;
      expect(sent.headers.containsKey('Idempotency-Key'), isFalse);
      expect(sent.headers.containsKey('If-Match'), isFalse);
    });

    test('reads inside the scope are untouched; only the first write gets '
        'the key', () async {
      await runWithOutboxHeaders(record(baselineVersion: 4), () async {
        await dio.get<dynamic>('/items/a');
        await dio.put<dynamic>('/items/a', data: {});
        await dio.post<dynamic>('/items/a/other', data: {});
      });

      expect(adapter.requests[0].headers.containsKey('Idempotency-Key'), false);
      expect(adapter.requests[1].headers['Idempotency-Key'], 'idem-abc');
      expect(adapter.requests[2].headers.containsKey('Idempotency-Key'), false);
    });

    test(
      'OutboxController.dispatch applies them to the direct write',
      () async {
        final db = AppDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        final outbox = OutboxController(
          db: db,
          activeGroupId: () => 1,
          random: Random(1),
        );
        final queued = await outbox.enqueue(
          entityType: 'item',
          entityId: 'a',
          operation: OutboxOperation.update,
          payload: {'id': 'a'},
          baselineVersion: 6,
        );

        await outbox.dispatch(
          queued,
          () => dio.put<dynamic>('/items/a', data: {'name': 'x'}),
        );

        final sent = adapter.requests.single;
        expect(sent.headers['If-Match'], '"6"');
        expect(sent.headers['Idempotency-Key'], queued.idempotencyKey);
        expect(queued.idempotencyKey, startsWith('idem-'));
      },
    );
  });
}
