import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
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

  // Regression: /users/refresh returns `{"raw": "<token>"}` (no Bearer), but
  // the app only read `token`, so every refresh "failed" and logged out.
  test('parseRefreshedToken reads the refresh response shape', () {
    expect(parseRefreshedToken({'raw': 'abc'}), 'Bearer abc');
    expect(parseRefreshedToken({'token': 'Bearer abc'}), 'Bearer abc');
    expect(parseRefreshedToken({'raw': ''}), isNull);
    expect(parseRefreshedToken(null), isNull);
  });

  // Regression: the cache key was the URL only, so an offline request could
  // be answered with another account's or another group's cached response.
  test('apiCacheKey is scoped by session token and group', () {
    final url = Uri.parse('https://api.test/api/v1/items');
    final a = apiCacheKey(
      url: url,
      headers: {'Authorization': 'Bearer a', 'X-Tenant': '1'},
    );
    expect(
      apiCacheKey(
        url: url,
        headers: {'authorization': 'Bearer a', 'x-tenant': '1'},
      ),
      a,
    );
    expect(
      apiCacheKey(
        url: url,
        headers: {'Authorization': 'Bearer b', 'X-Tenant': '1'},
      ),
      isNot(a),
    );
    expect(
      apiCacheKey(
        url: url,
        headers: {'Authorization': 'Bearer a', 'X-Tenant': '2'},
      ),
      isNot(a),
    );
  });
}
