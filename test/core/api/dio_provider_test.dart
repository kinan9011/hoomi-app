import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/interceptors/auth_interceptor.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

class _RequestHandler extends RequestInterceptorHandler {
  RequestOptions? nextOptions;

  @override
  void next(RequestOptions requestOptions) {
    nextOptions = requestOptions;
  }
}

void main() {
  test(
    'auth interceptor injects token exactly without double prefixing',
    () async {
      final mockStorage = _MockSecureStorage();
      when(
        () => mockStorage.read(key: any(named: 'key')),
      ).thenAnswer((_) async => 'Bearer abc');

      final store = AuthTokenStore(mockStorage);
      final interceptor = AuthInterceptor(
        dio: Dio(),
        tokenStore: store,
        readActiveToken: () async => null,
        refreshToken: () async => null,
        onLogout: () async {},
      );
      final handler = _RequestHandler();
      final options = RequestOptions(path: '/api/v1/users/self');

      await interceptor.onRequest(options, handler);

      expect(handler.nextOptions?.headers['Authorization'], 'Bearer abc');
    },
  );
}
