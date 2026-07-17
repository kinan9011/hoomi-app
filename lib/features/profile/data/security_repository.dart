import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/settings_api_paths.dart';
import '../../../core/api/group_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/security_models.dart';

final securityRepositoryProvider = Provider<SecurityRepository>((ref) {
  return SecurityRepository(ref.watch(dioProvider));
});

class SecurityRepository {
  const SecurityRepository(this._dio);

  final Dio _dio;

  /// GET /api/v1/users/self/2fa/status → TwoFactorStatus (direct JSON object)
  Future<TwoFactorStatus> fetch2FAStatus({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AuthApiPaths.twoFaStatus,
        cancelToken: cancelToken,
      ),
    );
    return TwoFactorStatus.fromJson(r.data ?? const {});
  }

  /// POST /api/v1/users/self/totp/setup → TotpSetupResponse (direct JSON object)
  Future<TotpSetupResponse> setupTotp({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.totpSetup,
        cancelToken: cancelToken,
      ),
    );
    return TotpSetupResponse.fromJson(r.data ?? const {});
  }

  /// POST /api/v1/users/self/totp/verify → recovery codes list
  /// [CRITICAL: key is 'recoveryCodes' — different from regenerateRecoveryCodes which uses 'codes']
  Future<List<String>> verifyTotp(
    String code, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.totpVerify,
        data: {'code': code},
        cancelToken: cancelToken,
      ),
    );
    return (r.data?['recoveryCodes'] as List? ?? []).cast<String>();
  }

  /// DELETE /api/v1/users/self/totp → 204 No Content
  Future<void> disableTotp({CancelToken? cancelToken}) async {
    await _guard(
      () =>
          _dio.delete<void>(AuthApiPaths.totpDisable, cancelToken: cancelToken),
    );
  }

  /// POST /api/v1/users/self/2fa/recovery-codes/regenerate → codes list
  /// [CRITICAL: key is 'codes' — different from verifyTotp which uses 'recoveryCodes']
  Future<List<String>> regenerateRecoveryCodes({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.twoFaRecovery,
        cancelToken: cancelToken,
      ),
    );
    return (r.data?['codes'] as List? ?? []).cast<String>();
  }

  /// POST /api/v1/users/self/webauthn/register/begin
  /// Returns credential creation options. Client passes these to the platform
  /// authenticator (future platform channel integration).
  Future<WebAuthnRegisterOptions> beginWebAuthnRegistration({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.webauthnBegin,
        cancelToken: cancelToken,
      ),
    );
    // Backend returns the full options object — wrap it.
    return WebAuthnRegisterOptions(options: r.data ?? const {});
  }

  /// POST /api/v1/users/self/webauthn/register/finish
  /// Sends the attestation response from the platform authenticator to the backend.
  Future<void> finishWebAuthnRegistration(
    WebAuthnAttestationRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        AuthApiPaths.webauthnFinish,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  /// DELETE /api/v1/users/self/webauthn/{id}
  /// Removes a registered WebAuthn credential by its ID.
  Future<void> deleteWebAuthnCredential(
    String credentialId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        '${AuthApiPaths.webauthnDelete}$credentialId',
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET /api/v1/users/self/auth-links → List of AuthLink
  /// [CRITICAL: backend returns Results wrapper = {"items": [...]} — must decode items]
  Future<List<AuthLink>> fetchAuthLinks({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        GroupApiPaths.userAuthLinks,
        cancelToken: cancelToken,
      ),
    );
    final items = r.data?['items'] as List? ?? [];
    return items
        .map((e) => AuthLink.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// DELETE /api/v1/users/self/auth-links/{id} → 204 No Content
  Future<void> deleteAuthLink(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        '${GroupApiPaths.userAuthLinkDelete}$id',
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/users/self/auth-links/{slug} → 302 redirect to OAuth provider
  /// [CRITICAL: uses followRedirects: false — captures Location header for url_launcher]
  /// Returns the redirect URL string, or null if no Location header.
  Future<String?> initiateAuthLink(
    String slug, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<void>(
        '${GroupApiPaths.userAuthLinks}/$slug',
        options: Options(
          followRedirects: false,
          validateStatus: (s) => s != null && s < 400,
        ),
        cancelToken: cancelToken,
      ),
    );
    return r.headers.value('location');
  }

  /// GET /api/v1/users/self/sessions → List<UserSession>
  Future<List<UserSession>> fetchSessions({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        GroupApiPaths.userSessions,
        cancelToken: cancelToken,
      ),
    );
    final items =
        r.data?['items'] as List? ??
        (r.data is List ? r.data as List : <dynamic>[]);
    return items
        .map((e) => UserSession.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// DELETE /api/v1/users/self/sessions/{id} → 204 No Content
  Future<void> revokeSession(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        '${GroupApiPaths.userSessionDelete}$id',
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET /api/v1/users/self/security-events → List<SecurityEvent>
  Future<List<SecurityEvent>> fetchSecurityEvents({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        GroupApiPaths.userSecurityEvents,
        cancelToken: cancelToken,
      ),
    );
    final items =
        r.data?['items'] as List? ??
        (r.data is List ? r.data as List : <dynamic>[]);
    return items
        .map((e) => SecurityEvent.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// DELETE /api/v1/users/self → 204 No Content
  /// After success, caller must invoke authController.logout() to clear tokens
  /// and trigger GoRouter redirect to /login (see RESEARCH.md Pitfall 7).
  Future<void> deleteSelf({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.usersSelf,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      if (de.type == DioExceptionType.cancel) rethrow;
      printError(de, de.stackTrace, '[SecurityRepository] request failed');
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
