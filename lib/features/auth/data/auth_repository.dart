import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/auth_models.dart';
import 'social_login.dart';

final Provider<AuthRepository> authRepositoryProvider =
    Provider<AuthRepository>((ref) {
      final dio = ref.watch(dioProvider);
      printLog('[AuthRepository] Created with baseUrl: ${dio.options.baseUrl}');
      return AuthRepository(dio);
    });

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<bool> checkServerStatus({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AuthApiPaths.status,
        cancelToken: cancelToken,
      ),
    );
    return response.statusCode == 200;
  }

  Future<TokenResponse> login({
    required String email,
    required String password,
    required bool stayLoggedIn,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.login,
        data: LoginRequest(
          email: email,
          password: password,
          stayLoggedIn: stayLoggedIn,
          deviceLabel: hoomiDeviceLabel(),
        ).toJson(),
        cancelToken: cancelToken,
      ),
    );

    return TokenResponse.fromJson(response.data ?? const {});
  }

  /// POST /users/login/webauthn/begin → `{publicKey: {...}}` (discoverable).
  Future<Map<String, dynamic>> beginPasskeyLogin({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.webauthnLoginBegin,
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? const {};
  }

  /// POST /users/login/webauthn/finish with the platform assertion.
  Future<TokenResponse> finishPasskeyLogin({
    required Map<String, dynamic> credential,
    required bool stayLoggedIn,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.webauthnLoginFinish,
        data: {
          'credential': credential,
          'stayLoggedIn': stayLoggedIn,
          'deviceLabel': hoomiDeviceLabel(),
        },
        cancelToken: cancelToken,
      ),
    );
    return TokenResponse.fromJson(response.data ?? const {});
  }

  Future<void> register(
    RegisterRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        AuthApiPaths.register,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<AuthUser> currentUser({CancelToken? cancelToken}) async {
    printLog('[AuthRepository] currentUser baseUrl: ${_dio.options.baseUrl}');
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AuthApiPaths.self,
        cancelToken: cancelToken,
      ),
    );

    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  Future<TokenResponse> verifyTwoFactor({
    required String pendingToken,
    required String method,
    required String code,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.twoFaVerify,
        data: TwoFactorVerifyRequest(
          method: method,
          code: code,
          deviceLabel: hoomiDeviceLabel(),
        ).toJson(),
        options: Options(headers: {'Authorization': pendingToken}),
        cancelToken: cancelToken,
      ),
    );

    return TokenResponse.fromJson(response.data ?? const {});
  }

  /// Sign-in providers from `GET /status`: every `authProviders` entry, with
  /// the instance OIDC provider (slug `oidc`) first when it is enabled.
  Future<List<AuthProviderInfo>> fetchAuthProviders({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AuthApiPaths.status,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <String, dynamic>{};
    final oidc = data['oidc'];
    return [
      if (oidc is Map && oidc['enabled'] == true)
        AuthProviderInfo(
          slug: 'oidc',
          buttonText: (oidc['buttonText'] as String?)?.trim(),
        ),
      for (final p in data['authProviders'] as List? ?? const [])
        if (p is Map<String, dynamic> && p['slug'] is String)
          AuthProviderInfo.fromJson(p),
    ];
  }

  /// The browser URL that starts a provider sign-in which returns to the app
  /// at [socialLoginRedirectUri] with a one-time code (A1, PKCE S256).
  Uri socialLoginUri(String slug, {required String codeChallenge}) {
    final base = _dio.options.baseUrl.replaceFirst(RegExp(r'/+$'), '');
    return Uri.parse(
      '$base${AuthApiPaths.dynamicLogin}${Uri.encodeComponent(slug)}',
    ).replace(
      queryParameters: {
        'redirect_uri': socialLoginRedirectUri,
        'code_challenge': codeChallenge,
        'code_challenge_method': 'S256',
      },
    );
  }

  /// POST /users/login/exchange: redeems the callback's one-time code. 401
  /// means the code is wrong, used or expired (a wrong verifier burns it).
  Future<TokenResponse> exchangeLoginCode({
    required String code,
    required String codeVerifier,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.loginExchange,
        data: {'code': code, 'code_verifier': codeVerifier},
        cancelToken: cancelToken,
      ),
    );
    return TokenResponse.fromJson(response.data ?? const {});
  }

  Future<void> logout({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(AuthApiPaths.logout, cancelToken: cancelToken),
    );
  }

  /// POST /users/self/unblock-request. The backend reads `message` (not
  /// `reason`) and answers 409 when a request is already pending.
  Future<void> submitUnblockRequest(
    String message, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        AuthApiPaths.unblockRequest,
        data: {'message': message},
        cancelToken: cancelToken,
      ),
    );
  }

  /// The caller's latest unblock request, or null when they have none — the
  /// backend answers 200 with a JSON `null` body in that case. Errors
  /// propagate so the screen can tell "none yet" from "could not load".
  Future<UnblockRequest?> fetchUnblockRequest({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AuthApiPaths.unblockRequest,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    if (data is! Map<String, dynamic>) return null;
    return UnblockRequest.fromJson(data);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      final response = error.response;
      if (response?.statusCode == 429) {
        // The auth endpoints are rate limited; surface the server's wait.
        throw AuthRateLimitedException(
          retryAfter: _retryAfter(response!.headers.value('retry-after')),
        );
      }
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }

  static Duration? _retryAfter(String? header) {
    final seconds = int.tryParse(header?.trim() ?? '');
    return seconds == null || seconds < 0 ? null : Duration(seconds: seconds);
  }
}

/// HTTP 429 from an auth endpoint (`mwAuthRateLimit`). [retryAfter] comes from
/// the `Retry-After` header when the server sent one.
class AuthRateLimitedException extends AppException {
  const AuthRateLimitedException({this.retryAfter})
    : super(message: '', code: 'rate_limited');

  final Duration? retryAfter;
}
