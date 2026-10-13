import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';

class MockRequestInterceptorHandler extends Mock
    implements RequestInterceptorHandler {}

void main() {
  group('GroupHeaderInterceptor', () {
    test(
      'COL-SW-02a: onRequest injects X-Tenant header when groupId is set',
      () {
        final interceptor = GroupHeaderInterceptor(
          readGroupId: () => 'group-123',
        );
        final options = RequestOptions(path: '/test');
        final handler = MockRequestInterceptorHandler();

        interceptor.onRequest(options, handler);

        expect(options.headers['X-Tenant'], equals('group-123'));
        verify(() => handler.next(options)).called(1);
      },
    );

    test(
      'COL-SW-02b: onRequest skips X-Tenant header when groupId is null',
      () {
        final interceptor = GroupHeaderInterceptor(readGroupId: () => null);
        final options = RequestOptions(path: '/test');
        final handler = MockRequestInterceptorHandler();

        interceptor.onRequest(options, handler);

        expect(options.headers.containsKey('X-Tenant'), isFalse);
        verify(() => handler.next(options)).called(1);
      },
    );

    test('skipTenantKey sends the request without X-Tenant', () {
      final interceptor = GroupHeaderInterceptor(
        readGroupId: () => 'group-123',
      );
      final options = RequestOptions(
        path: '/test',
        extra: {GroupHeaderInterceptor.skipTenantKey: true},
      );
      final handler = MockRequestInterceptorHandler();

      interceptor.onRequest(options, handler);

      expect(options.headers.containsKey('X-Tenant'), isFalse);
      verify(() => handler.next(options)).called(1);
    });
  });
}
