import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/interceptors/auth_interceptor.dart';

class _FakeStorage {
  _FakeStorage(this.token);

  String? token;

  Future<String?> read({required String key}) async => token;
  Future<void> write({required String key, required String value}) async {
    token = value;
  }

  Future<void> delete({required String key}) async {
    token = null;
  }
}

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
      final storage = _FakeStorage('Bearer abc');
      final store = AuthTokenStore(storage);
      final interceptor = AuthInterceptor(
        tokenStore: store,
        readActiveToken: () async => null,
      );
      final handler = _RequestHandler();
      final options = RequestOptions(path: '/api/v1/users/self');

      await interceptor.onRequest(options, handler);

      expect(handler.nextOptions?.headers['Authorization'], 'Bearer abc');
    },
  );
}
