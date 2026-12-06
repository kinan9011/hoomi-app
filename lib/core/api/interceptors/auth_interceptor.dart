import 'package:dio/dio.dart';

import '../auth_token_store.dart';

/// Injects the session token and transparently recovers from an expired one.
///
/// Deliberately a plain [Interceptor], not a `QueuedInterceptor`: the retry
/// goes back through the same [Dio], and a queued `onError` would make a
/// retry that 401s wait behind the handler that is awaiting it — a deadlock.
/// Concurrent 401s are instead collapsed onto one shared refresh future.
class AuthInterceptor extends Interceptor {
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

  /// Set on a request whose caller supplied its own `Authorization` header
  /// (e.g. the 2FA pending token). Such requests are never touched or retried.
  static const String explicitAuthKey = '__authExplicit';

  /// Set on the single retry issued after a refresh, so a second 401 cannot
  /// trigger another refresh.
  static const String retriedKey = '__authRetried';

  final Dio _dio;
  final AuthTokenStore _tokenStore;
  final Future<String?> Function() _readActiveToken;
  final Future<String?> Function() _refreshToken;
  final Future<void> Function() _onLogout;

  Future<String?>? _refreshInFlight;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.headers['Authorization'] != null) {
      options.extra[explicitAuthKey] = true;
      handler.next(options);
      return;
    }

    final token = await _currentToken();
    if (token != null && token.isNotEmpty) {
      // ponytail: backend returns token verbatim as `Bearer <jwt>` (D-02);
      // do NOT prepend another prefix — causes 401 "Bearer Bearer <jwt>".
      options.headers['Authorization'] = token;
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    // SSE streams own their auth lifecycle (short-lived token + retry once on
    // 401) and explicit-token requests are not session requests.
    if (err.response?.statusCode != 401 ||
        request.extra['__sseStream'] == true ||
        request.extra[explicitAuthKey] == true ||
        request.extra[retriedKey] == true) {
      handler.next(err);
      return;
    }

    // No active session — 401 is a legitimate auth rejection (e.g. wrong login
    // credentials), not an expired token. Skip refresh/logout entirely.
    // F-003 audit: stored-but-not-in-memory must still attempt refresh; do not
    // simplify the read chain back to in-memory only. Regression covered by
    // test/core/api/auth_interceptor_no_session_test.dart.
    final sessionToken = await _currentToken();
    if (sessionToken == null || sessionToken.isEmpty) {
      handler.next(err);
      return;
    }

    final String? newToken;
    final failedToken = request.headers['Authorization'];
    if (failedToken != null && failedToken != sessionToken) {
      // Another request refreshed while this one was in flight.
      newToken = sessionToken;
    } else {
      try {
        newToken = await (_refreshInFlight ??= _refreshOrLogout().whenComplete(
          () => _refreshInFlight = null,
        ));
      } catch (_) {
        // Transient refresh failure (offline, timeout, 5xx): keep the session.
        handler.next(err);
        return;
      }
    }
    if (newToken == null) {
      handler.next(err);
      return;
    }

    try {
      final response = await _dio.fetch<dynamic>(
        request.copyWith(
          // A FormData body is single-use once sent; resend a fresh copy.
          data: request.data is FormData
              ? (request.data as FormData).clone()
              : request.data,
          headers: {...request.headers, 'Authorization': newToken},
          extra: {...request.extra, retriedKey: true},
        ),
      );
      handler.resolve(response);
    } on DioException catch (retryError) {
      // The refresh worked; a failing retry (5xx, timeout, cancel) is that
      // request's own error, not a reason to end the session.
      handler.next(retryError);
    }
  }

  Future<String?> _currentToken() async =>
      await _readActiveToken() ?? await _tokenStore.readToken();

  /// Returns the new token, or null after logging out because the server
  /// rejected the session. Throws when the refresh failed transiently.
  Future<String?> _refreshOrLogout() async {
    final token = await _refreshToken();
    if (token == null || token.isEmpty) {
      await _onLogout();
      return null;
    }
    return token;
  }
}
