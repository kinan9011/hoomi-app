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
  setUpAll(() {
    registerFallbackValue(RequestOptions(path: '/api/v1/items'));
  });

  // F-003 audit: lock in correct behaviour for the three 401 paths.
  group('AuthInterceptor F-003 no-session regression', () {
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

    DioException build401({bool sse = false}) {
      final requestOptions = RequestOptions(
        path: '/api/v1/items',
        method: 'GET',
      );
      if (sse) requestOptions.extra.addAll({'__sseStream': true});
      return DioException(
        requestOptions: requestOptions,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 401,
        ),
        type: DioExceptionType.badResponse,
      );
    }

    test(
      'no in-memory AND no stored token → propagate without refresh',
      () async {
        when(
          () => mockStorage.read(key: any(named: 'key')),
        ).thenAnswer((_) async => null);
        final interceptor = AuthInterceptor(
          dio: mockDio,
          tokenStore: store,
          readActiveToken: () async => null,
          refreshToken: () async {
            refreshCalls++;
            return null;
          },
          onLogout: () async {
            logoutCalls++;
          },
        );
        final handler = _ErrorHandler();

        await interceptor.onError(build401(), handler);

        expect(
          refreshCalls,
          0,
          reason: 'no token anywhere → refresh must not run',
        );
        expect(
          logoutCalls,
          0,
          reason: 'no token anywhere → logout must not run',
        );
        expect(
          handler.forwarded,
          isNotNull,
          reason: 'original 401 must propagate to caller',
        );
      },
    );

    test('stored token but no in-memory → refresh IS attempted', () async {
      when(
        () => mockStorage.read(key: any(named: 'key')),
      ).thenAnswer((_) async => 'Bearer stored-token');
      // Mock the retry fetch so the interceptor resolves the retried request
      // instead of falling through to the catch (which would logout).
      final response = Response<dynamic>(
        requestOptions: RequestOptions(path: '/api/v1/items'),
        statusCode: 200,
      );
      when(
        () => mockDio.fetch<dynamic>(any()),
      ).thenAnswer((_) async => response);
      final interceptor = AuthInterceptor(
        dio: mockDio,
        tokenStore: store,
        readActiveToken: () async => null,
        refreshToken: () async {
          refreshCalls++;
          return 'Bearer refreshed-token';
        },
        onLogout: () async {
          logoutCalls++;
        },
      );
      final handler = _ErrorHandler();

      await interceptor.onError(build401(), handler);

      expect(
        refreshCalls,
        1,
        reason: 'stored-but-not-in-memory must still attempt refresh',
      );
      expect(
        logoutCalls,
        0,
        reason: 'refresh succeeded + retry succeeded → no logout',
      );
      expect(
        handler.resolved,
        isTrue,
        reason: 'handler must resolve with the retried response',
      );
    });

    test('SSE stream 401 → never invokes refresh or logout', () async {
      when(
        () => mockStorage.read(key: any(named: 'key')),
      ).thenAnswer((_) async => 'Bearer in-memory-token');
      final interceptor = AuthInterceptor(
        dio: mockDio,
        tokenStore: store,
        readActiveToken: () async => 'Bearer in-memory-token',
        refreshToken: () async {
          refreshCalls++;
          return null;
        },
        onLogout: () async {
          logoutCalls++;
        },
      );
      final handler = _ErrorHandler();

      await interceptor.onError(build401(sse: true), handler);

      expect(refreshCalls, 0, reason: 'SSE 401 must not refresh');
      expect(logoutCalls, 0, reason: 'SSE 401 must not logout');
      expect(
        handler.forwarded,
        isNotNull,
        reason: 'SSE service owns its auth lifecycle; error must propagate',
      );
    });
  });
}
