import 'package:dio/dio.dart';

import '../auth_token_store.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required Dio dio,
    required AuthTokenStore tokenStore,
    required Future<String?> Function() readActiveToken,
    required Future<String?> Function() refreshToken,
    required Future<void> Function() onLogout,
  }) : _dio = dio,
       _tokenStore = tokenStore,
       _readActiveToken = readActiveToken,
       _refreshToken = refreshToken,
       _onLogout = onLogout;

  final Dio _dio;
  final AuthTokenStore _tokenStore;
  final Future<String?> Function() _readActiveToken;
  final Future<String?> Function() _refreshToken;
  final Future<void> Function() _onLogout;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final inMemoryToken = await _readActiveToken();
    // F-003 audit: must stay aligned with the onError read chain below so the
    // "session lost mid-request" case (stored-but-not-in-memory) keeps working.
    final storedToken = inMemoryToken ?? await _tokenStore.readToken();

    if (storedToken != null && storedToken.isNotEmpty) {
      // ponytail: backend returns token verbatim as `Bearer <jwt>` (D-02);
      // do NOT prepend another prefix — causes 401 "Bearer Bearer <jwt>".
      options.headers['Authorization'] = storedToken;
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    // SSE streams own their auth lifecycle (short-lived token + retry once on
    // 401). Skip the refresh/logout path entirely so the SSE service can
    // handle token invalidation + refetch on its own terms.
    if (err.requestOptions.extra['__sseStream'] == true) {
      handler.next(err);
      return;
    }

    // No active session — 401 is a legitimate auth rejection (e.g. wrong login
    // credentials), not an expired token. Skip refresh/logout entirely so the
    // error propagates cleanly without spurious forceLocalLogout() side-effects.
    // F-003 audit: stored-but-not-in-memory must still attempt refresh; do not
    // simplify the read chain back to in-memory only. Regression covered by
    // test/core/api/auth_interceptor_no_session_test.dart.
    final sessionToken =
        await _readActiveToken() ?? await _tokenStore.readToken();
    if (sessionToken == null || sessionToken.isEmpty) {
      handler.next(err);
      return;
    }

    try {
      final newToken = await _refreshToken();
      if (newToken == null || newToken.isEmpty) {
        await _onLogout();
        handler.next(err);
        return;
      }

      // Retry original request with the refreshed token (verbatim, see onRequest)
      final retryOptions = err.requestOptions.copyWith(
        headers: {...err.requestOptions.headers, 'Authorization': newToken},
      );
      final response = await _dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } catch (_) {
      await _onLogout();
      handler.next(err);
    }
  }
}
