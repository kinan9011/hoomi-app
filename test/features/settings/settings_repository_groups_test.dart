import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';

/// Records the last request and answers with [statusCode] + [responseData].
class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? last;
  int statusCode = 200;
  Object? responseData;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      responseData == null ? '' : jsonEncode(responseData),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  late _RecordingAdapter adapter;
  late SettingsRepository repo;

  setUp(() {
    adapter = _RecordingAdapter();
    final dio = Dio()
      ..httpClientAdapter = adapter
      ..interceptors.add(
        GroupHeaderInterceptor(readGroupId: () => 'stale-group'),
      );
    repo = SettingsRepository(dio);
  });

  group('createGroup', () {
    test(
      'POSTs the trimmed name to /api/v1/groups and parses the group',
      () async {
        adapter
          ..statusCode = 201
          ..responseData = {
            'id': 'g-new',
            'name': 'Our flat',
            'currency': 'eur',
            'warrantyAlertDays': 30,
            'createdAt': '2026-10-12T10:00:00Z',
          };

        final group = await repo.createGroup('  Our flat  ');

        expect(adapter.last!.method, 'POST');
        expect(adapter.last!.path, '/api/v1/groups');
        expect(adapter.last!.data, {'name': 'Our flat'});
        expect(group.id, 'g-new');
        expect(group.name, 'Our flat');
        expect(group.currency, 'eur');
        expect(group.warrantyAlertDays, 30);
      },
    );

    test('tolerates omitempty fields (no currency)', () async {
      adapter
        ..statusCode = 201
        ..responseData = {'id': 'g-new', 'name': 'Flat'};

      final group = await repo.createGroup('Flat');

      expect(group.currency, '');
      expect(group.warrantyAlertDays, 0);
    });

    test('sends X-Tenant by default and omits it with skipTenant', () async {
      adapter
        ..statusCode = 201
        ..responseData = {'id': 'g', 'name': 'n'};

      await repo.createGroup('n');
      expect(adapter.last!.headers['X-Tenant'], 'stale-group');

      await repo.createGroup('n', skipTenant: true);
      expect(adapter.last!.headers.containsKey('X-Tenant'), isFalse);
    });

    test(
      'tier limit (403) surfaces as ForbiddenException with the message',
      () async {
        adapter
          ..statusCode = 403
          ..responseData = {
            'error':
                'collection limit reached: 1/1 collections — reduce usage or upgrade your plan',
          };

        await expectLater(
          repo.createGroup('n'),
          throwsA(
            isA<ForbiddenException>().having(
              (e) => e.message,
              'message',
              contains('limit'),
            ),
          ),
        );
      },
    );

    test('a response without an id is a ServerException', () async {
      adapter
        ..statusCode = 201
        ..responseData = {'name': 'n'};

      await expectLater(repo.createGroup('n'), throwsA(isA<ServerException>()));
    });
  });

  group('acceptInvitation', () {
    test(
      'POSTs to /api/v1/groups/invitations/{token} and returns {id, name}',
      () async {
        adapter
          ..statusCode = 200
          ..responseData = {'id': 'g-joined', 'name': 'Smiths'};

        final group = await repo.acceptInvitation(' ABCDEF ', skipTenant: true);

        expect(adapter.last!.method, 'POST');
        expect(adapter.last!.path, '/api/v1/groups/invitations/ABCDEF');
        expect(adapter.last!.headers.containsKey('X-Tenant'), isFalse);
        expect(group.id, 'g-joined');
        expect(group.name, 'Smiths');
        expect(group.currency, '');
      },
    );

    test('unknown token (404) is a NotFoundException', () async {
      adapter
        ..statusCode = 404
        ..responseData = {'error': 'Not Found'};

      await expectLater(
        repo.acceptInvitation('NOPE'),
        throwsA(isA<NotFoundException>()),
      );
    });

    test(
      'expired / used up / already member (bare 500) is a ServerException',
      () async {
        adapter
          ..statusCode = 500
          ..responseData = {'error': 'Unknown Error'};

        await expectLater(
          repo.acceptInvitation('OLD'),
          throwsA(isA<ServerException>()),
        );
      },
    );
  });

  group('createInvitation', () {
    test('sends the required uses and a future expiresAt', () async {
      adapter
        ..statusCode = 201
        ..responseData = {
          'id': 'inv-1',
          'token': 'ABC',
          'uses': 1,
          'expiresAt': '2026-10-19T10:00:00Z',
        };

      await repo.createInvitation();

      final body = adapter.last!.data as Map<String, dynamic>;
      expect(body['uses'], 1);
      expect(body.containsKey('role'), isFalse);
      final expires = DateTime.parse(body['expiresAt'] as String);
      expect(
        expires.isAfter(DateTime.now().add(const Duration(days: 6))),
        isTrue,
      );
    });
  });
}
