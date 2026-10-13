import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

/// Stub for the sseToken POST response — returns a deterministic hex token.
const String _stubHexToken =
    'abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789';

void main() {
  setUpAll(() {
    registerFallbackValue(RequestOptions(path: '/'));
    registerFallbackValue(Options());
  });

  group('ShoppingSSEService SSE auth flow (Phase 93)', () {
    late _MockDio mockDio;
    late List<String> capturedPaths;
    late List<Options> capturedOptions;
    late List<Map<String, dynamic>?> capturedPostBodies;

    setUp(() {
      mockDio = _MockDio();
      capturedPaths = [];
      capturedOptions = [];
      capturedPostBodies = [];

      // Stub the SSE token POST.
      when(
        () => mockDio.post<Map<String, dynamic>>(
          any<String>(),
          options: any(named: 'options'),

          cancelToken: any(named: 'cancelToken'),
          data: any(named: 'data'),
        ),
      ).thenAnswer((invocation) async {
        return Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(
            path: invocation.positionalArguments.first as String,
          ),
          statusCode: 200,
          data: const {'token': _stubHexToken, 'expiresIn': 300},
        );
      });

      // Stub the SSE stream GET.
      when(
        () => mockDio.get<ResponseBody>(
          any<String>(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),

          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        capturedPaths.add(invocation.positionalArguments.first as String);
        capturedOptions.add(invocation.namedArguments[#options] as Options);
        capturedPostBodies.add(
          invocation.namedArguments[#queryParameters] as Map<String, dynamic>?,
        );

        final controller = StreamController<Uint8List>();
        unawaited(controller.close());
        return Response<ResponseBody>(
          requestOptions: RequestOptions(
            path: invocation.positionalArguments.first as String,
          ),
          statusCode: 200,
          data: ResponseBody(
            controller.stream,
            200,
            headers: {
              'content-type': ['text/event-stream'],
            },
          ),
        );
      });
    });

    Future<void> tearDownHelper(ShoppingSSEService service) async {
      service.dispose();
    }

    test(
      'connect() POSTs /api/v1/sse/token first, then GETs /api/v1/shopping/lists/{id}/sse',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        // Verify POST fired exactly once with the SSE token endpoint.
        verify(
          () => mockDio.post<Map<String, dynamic>>(
            '/api/v1/sse/token',
            options: any(named: 'options'),

            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        // Verify GET fired exactly once with the shopping list SSE path.
        expect(capturedPaths, hasLength(1));
        expect(capturedPaths.single, '/api/v1/shopping/lists/list-abc/sse');

        tearDownHelper(service);
      },
    );

    test(
      'GET stream request carries access_token=<hex> from POST response, not the JWT',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        // The query param is the HEX token returned by the POST, not the JWT.
        final qp = capturedPostBodies.single;
        expect(qp, isNotNull);
        expect(qp!['access_token'], _stubHexToken);
        expect(qp['access_token'], isNot(contains('Bearer')));

        tearDownHelper(service);
      },
    );

    test(
      'GET stream request uses responseType=stream and Accept: text/event-stream',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(capturedOptions.single.responseType, ResponseType.stream);
        expect(capturedOptions.single.headers?['Accept'], 'text/event-stream');

        tearDownHelper(service);
      },
    );

    test(
      'only the stream GET is tagged __sseStream; the token POST is a normal '
      'session request so an expired JWT gets refreshed',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        final captured = verify(
          () => mockDio.post<Map<String, dynamic>>(
            '/api/v1/sse/token',
            options: captureAny(named: 'options'),

            cancelToken: any(named: 'cancelToken'),
          ),
        ).captured;
        expect((captured.single as Options?)?.extra?['__sseStream'], isNull);

        expect(capturedOptions.single.extra?['__sseStream'], isTrue);

        tearDownHelper(service);
      },
    );

    test(
      'stream GET outlives the 30s server ping (receive timeout > 30s)',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(
          capturedOptions.single.receiveTimeout,
          greaterThan(const Duration(seconds: 30)),
        );

        tearDownHelper(service);
      },
    );

    test('every connect fetches a fresh single-use token', () async {
      final service = ShoppingSSEService(
        dio: mockDio,
        listId: 'list-abc',
        readActiveToken: () async => 'Bearer valid-jwt',
      );
      service.connect();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      service.connect();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      verify(
        () => mockDio.post<Map<String, dynamic>>(
          '/api/v1/sse/token',
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(2);

      tearDownHelper(service);
    });

    test('decodes a UTF-8 character split across two chunks', () async {
      final chunks = StreamController<Uint8List>();
      when(
        () => mockDio.get<ResponseBody>(
          any<String>(),
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => Response<ResponseBody>(
          requestOptions: RequestOptions(path: '/sse'),
          statusCode: 200,
          data: ResponseBody(chunks.stream, 200),
        ),
      );

      final service = ShoppingSSEService(
        dio: mockDio,
        listId: 'list-abc',
        readActiveToken: () async => null,
      );
      final events = <ShoppingSSEEvent>[];
      final sub = service.events.listen(events.add);
      service.connect();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      final bytes = utf8.encode(
        'data: {"type":"item_added","userId":"Zoë"}\n\n',
      );
      final split = bytes.indexOf(0xC3) + 1; // inside the 2-byte "ë"
      chunks.add(Uint8List.fromList(bytes.sublist(0, split)));
      chunks.add(Uint8List.fromList(bytes.sublist(split)));
      await Future<void>.delayed(const Duration(milliseconds: 10));

      final added = events.where(
        (e) => e.type == ShoppingSSEEventType.itemAdded,
      );
      expect(added.single.userId, 'Zoë');

      await sub.cancel();
      tearDownHelper(service);
      await chunks.close();
    });

    test(
      'dispose during the handshake emits nothing and does not throw',
      () async {
        final gate = Completer<void>();
        when(
          () => mockDio.post<Map<String, dynamic>>(
            any<String>(),
            options: any(named: 'options'),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {
          await gate.future;
          return Response<Map<String, dynamic>>(
            requestOptions: RequestOptions(path: '/api/v1/sse/token'),
            statusCode: 200,
            data: const {'token': _stubHexToken, 'expiresIn': 300},
          );
        });

        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => null,
        );
        service.connect();
        service.dispose();
        gate.complete();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        // The stale attempt must not open the stream after dispose.
        expect(capturedPaths, isEmpty);
        expect(service.isConnected, isFalse);
      },
    );

    test(
      'no GET fires when POST /sse/token fails (no token available)',
      () async {
        // Override POST to fail.
        when(
          () => mockDio.post<Map<String, dynamic>>(
            any<String>(),
            options: any(named: 'options'),

            cancelToken: any(named: 'cancelToken'),
            data: any(named: 'data'),
          ),
        ).thenThrow(
          DioException(
            requestOptions: RequestOptions(path: '/api/v1/sse/token'),
            response: Response(
              requestOptions: RequestOptions(path: '/api/v1/sse/token'),
              statusCode: 500,
            ),
          ),
        );

        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));
        // No GET fired when POST fails.
        expect(capturedPaths, isEmpty);

        tearDownHelper(service);
      },
    );
  });

  group('ShoppingSSEEvent JSON decoder', () {
    test('connection_count event exposes user count', () {
      final event = ShoppingSSEEvent.fromJson({
        'type': 'connection_count',
        'count': 3,
      });
      expect(event.type, ShoppingSSEEventType.connectionCount);
      expect(event.count, 3);
    });

    test('item_added event exposes userId and item', () {
      final event = ShoppingSSEEvent.fromJson({
        'type': 'item_added',
        'userId': 'user-abc',
        'item': {
          'id': 'item-1',
          'name': 'Milk',
          'quantity': 1,
          'unit': 'liter',
          'checked': false,
        },
      });
      expect(event.type, ShoppingSSEEventType.itemAdded);
      expect(event.userId, 'user-abc');
      expect(event.item, isNotNull);
      expect(event.item!.name, 'Milk');
    });
  });
}
