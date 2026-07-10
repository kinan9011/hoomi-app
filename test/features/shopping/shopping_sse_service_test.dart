import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_sse_service.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  setUpAll(() {
    registerFallbackValue(RequestOptions(path: '/'));
    registerFallbackValue(Options());
  });

  group('ShoppingSSEService request construction', () {
    late _MockDio mockDio;
    late List<String> capturedPaths;
    late List<Options> capturedOptions;

    setUp(() {
      mockDio = _MockDio();
      capturedPaths = [];
      capturedOptions = [];

      when(
        () => mockDio.get<ResponseBody>(
          any<String>(),
          options: any(named: 'options'),
        ),
      ).thenAnswer((invocation) async {
        capturedPaths.add(invocation.positionalArguments.first as String);
        capturedOptions
            .add(invocation.namedArguments[#options] as Options);

        final controller = StreamController<Uint8List>();
        unawaited(controller.close());
        return Response<ResponseBody>(
          requestOptions: RequestOptions(
            path: invocation.positionalArguments.first as String,
          ),
          statusCode: 200,
          data: ResponseBody(controller.stream, 200, headers: {
            'content-type': ['text/event-stream'],
          }),
        );
      });
    });

    Future<void> tearDownHelper(ShoppingSSEService service) async {
      service.dispose();
    }

    test(
      'connect() issues GET to /api/v1/shopping/lists/{id}/sse with responseType=stream',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => null,
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(capturedPaths, hasLength(1));
        expect(capturedPaths.single,
            '/api/v1/shopping/lists/list-abc/sse');
        expect(capturedOptions.single.responseType, ResponseType.stream);
        expect(capturedOptions.single.headers?['Accept'],
            'text/event-stream');

        tearDownHelper(service);
      },
    );

    test(
      'connect() adds access_token query param when token is provided',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(capturedPaths.single, contains('access_token='));
        final uri = Uri.tryParse(capturedPaths.single);
        expect(uri, isNotNull);
        expect(
          uri!.queryParameters,
          containsPair('access_token', 'Bearer valid-jwt'),
        );

        tearDownHelper(service);
      },
    );

    test(
      'connect() omits access_token query when no token',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => null,
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(capturedPaths.single, isNot(contains('access_token')));

        tearDownHelper(service);
      },
    );

    test(
      'connect() tags request with __sseStream extra so auth interceptor skips logout',
      () async {
        final service = ShoppingSSEService(
          dio: mockDio,
          listId: 'list-abc',
          readActiveToken: () async => 'Bearer valid-jwt',
        );
        service.connect();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(capturedOptions.single.extra?['__sseStream'], isTrue);

        tearDownHelper(service);
      },
    );
  });
}
