import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/interceptors/auth_interceptor.dart';
import 'package:mocktail/mocktail.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

class _MockDio extends Mock implements Dio {}

class _ErrorHandler extends ErrorInterceptorHandler {
  DioException? forwarded;
  bool resolved = false;
  Response<dynamic>? resolvedResponse;

  @override
  void next(DioException err) {
    forwarded = err;
  }

  @override
  void reject(
    DioException error, [
    bool callFollowingErrorInterceptor = false,
  ]) {
    forwarded = error;
  }

  @override
  void resolve(
    Response<dynamic> response, [
    bool callFollowingResponseInterceptor = false,
  ]) {
    resolved = true;
    resolvedResponse = response;
  }
}

void main() {
  group('AuthInterceptor SSE-stream skip', () {
    late _MockSecureStorage mockStorage;
    late _MockDio mockDio;
    late AuthTokenStore store;
    late int refreshCalls;
    late int logoutCalls;

    setUp(() {
      mockStorage = _MockSecureStorage();
      mockDio = _MockDio();
      store = AuthTokenStore(mockStorage);
      refreshCalls = 0;
      logoutCalls = 0;
    });

    Future<AuthInterceptor> buildInterceptor() async {
      final interceptor = AuthInterceptor(
        dio: mockDio,
        tokenStore: store,
        readActiveToken: () async => 'Bearer valid-token',
        refreshToken: () async {
          refreshCalls++;
          return null;
        },
        onLogout: () async {
          logoutCalls++;
        },
      );
      return interceptor;
    }

    test(
      'onError skips refresh + logout when __sseStream extra is true (401)',
      () async {
        final interceptor = await buildInterceptor();
        final handler = _ErrorHandler();
        final requestOptions = RequestOptions(
          path: '/api/v1/shopping/lists/x/sse',
          method: 'GET',
        )..extra.addAll({'__sseStream': true});

        final err = DioException(
          requestOptions: requestOptions,
          response: Response<dynamic>(
            requestOptions: requestOptions,
            statusCode: 401,
          ),
          type: DioExceptionType.badResponse,
        );

        await interceptor.onError(err, handler);

        expect(refreshCalls, 0, reason: 'should not refresh on SSE stream');
        expect(logoutCalls, 0, reason: 'should not logout on SSE stream');
        expect(
          handler.forwarded,
          isNotNull,
          reason: 'error must propagate so service can reconnect',
        );
      },
    );

    test(
      'onError DOES refresh + logout on 401 when __sseStream extra is absent',
      () async {
        final interceptor = await buildInterceptor();
        final handler = _ErrorHandler();
        final requestOptions = RequestOptions(
          path: '/api/v1/shopping/lists/x',
          method: 'GET',
        );

        final err = DioException(
          requestOptions: requestOptions,
          response: Response<dynamic>(
            requestOptions: requestOptions,
            statusCode: 401,
          ),
          type: DioExceptionType.badResponse,
        );

        await interceptor.onError(err, handler);

        expect(refreshCalls, 1, reason: 'should refresh on regular 401');
        expect(logoutCalls, 1, reason: 'refresh returned null → should logout');
      },
    );
  });
}
