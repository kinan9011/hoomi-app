import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/settings_api_paths.dart';
import '../../../core/api/group_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../auth/data/social_login.dart';
import '../models/security_models.dart';

final securityRepositoryProvider = Provider<SecurityRepository>((ref) {
  return SecurityRepository(ref.watch(dioProvider));
});

const securityEventsPageSize = 20;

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

  /// DELETE /api/v1/users/self/totp → 204. Needs [reauth] (403
  /// `reauth_required` without it).
  Future<void> disableTotp({
    ReauthCredentials? reauth,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        AuthApiPaths.totpDisable,
        data: reauth?.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/users/self/2fa/recovery-codes/regenerate → codes list
  /// [CRITICAL: key is 'codes' — different from verifyTotp which uses 'recoveryCodes']
  /// Needs [reauth] (403 `reauth_required` without it).
  Future<List<String>> regenerateRecoveryCodes({
    ReauthCredentials? reauth,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.twoFaRecovery,
        data: reauth?.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return (r.data?['codes'] as List? ?? []).cast<String>();
  }

  /// GET /api/v1/users/self/webauthn → `{items: [...]}`
  Future<List<WebAuthnCredential>> fetchPasskeys({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AuthApiPaths.webauthnList,
        cancelToken: cancelToken,
      ),
    );
    return [
      for (final e in r.data?['items'] as List? ?? const [])
        WebAuthnCredential.fromJson(e as Map<String, dynamic>),
    ];
  }

  /// POST /api/v1/users/self/webauthn/register/begin {password|code}
  /// → `{publicKey: PublicKeyCredentialCreationOptions}`. 403
  /// `reauth_required` until the password or a code is sent.
  Future<Map<String, dynamic>> beginPasskeyRegistration({
    ReauthCredentials? reauth,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.webauthnBegin,
        data: reauth?.toJson() ?? const <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    return r.data ?? const {};
  }

  /// POST /api/v1/users/self/webauthn/register/finish {name, credential}
  /// → 201 `{credential, recoveryCodes?}`. Recovery codes come back only when
  /// this is the account's first second factor.
  Future<List<String>> finishPasskeyRegistration({
    required String name,
    required Map<String, dynamic> credential,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.webauthnFinish,
        data: {'name': name, 'credential': credential},
        cancelToken: cancelToken,
      ),
    );
    return (r.data?['recoveryCodes'] as List? ?? const []).cast<String>();
  }

  /// PATCH /api/v1/users/self/webauthn/{id} {name}
  Future<void> renamePasskey(
    String id,
    String name, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.patch<void>(
        '${AuthApiPaths.webauthnDelete}$id',
        data: {'name': name},
        cancelToken: cancelToken,
      ),
    );
  }

  /// DELETE /api/v1/users/self/webauthn/{id} {password|code} → 204.
  Future<void> deletePasskey(
    String id, {
    ReauthCredentials? reauth,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        '${AuthApiPaths.webauthnDelete}$id',
        data: reauth?.toJson(),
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

  /// GET /api/v1/users/self/auth-links/available → providers not linked yet.
  Future<List<AvailableAuthProvider>> fetchAvailableAuthProviders({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AuthApiPaths.authLinksAvailable,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is Map ? data['items'] as List? : data as List?;
    return [
      for (final e in items ?? const [])
        AvailableAuthProvider.fromJson(e as Map<String, dynamic>),
    ];
  }

  /// POST /api/v1/users/self/auth-links/{slug}?redirect_uri=hoomi://auth/linked
  /// &code_challenge=…&code_challenge_method=S256 → `{authorizeUrl}` to open
  /// in the external browser (PR6).
  Future<String> initiateAuthLink(
    String slug, {
    required String codeChallenge,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '${GroupApiPaths.userAuthLinks}/${Uri.encodeComponent(slug)}',
        queryParameters: {
          'redirect_uri': authLinkRedirectUri,
          'code_challenge': codeChallenge,
          'code_challenge_method': 'S256',
        },
        cancelToken: cancelToken,
      ),
    );
    final url = r.data?['authorizeUrl'];
    if (url is! String || url.isEmpty) {
      throw const FormatException('auth link: no authorizeUrl');
    }
    return url;
  }

  /// POST /api/v1/users/self/auth-links/complete {code, code_verifier}.
  Future<void> completeAuthLink({
    required String code,
    required String codeVerifier,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        AuthApiPaths.authLinksComplete,
        data: {'code': code, 'code_verifier': codeVerifier},
        cancelToken: cancelToken,
      ),
    );
  }

  /// GET /api/v1/users/self/sessions → `List<UserSession>`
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

  /// DELETE /api/v1/users/self/sessions → `{revoked}`: signs out every
  /// session except this one.
  Future<int> revokeOtherSessions({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        GroupApiPaths.userSessions,
        cancelToken: cancelToken,
      ),
    );
    return (r.data?['revoked'] as num?)?.toInt() ?? 0;
  }

  /// GET /api/v1/users/self/security-events?limit=&before= → newest first.
  /// [before] pages back from the last event's `createdAt`.
  Future<List<SecurityEvent>> fetchSecurityEvents({
    int limit = securityEventsPageSize,
    DateTime? before,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        GroupApiPaths.userSecurityEvents,
        queryParameters: {
          'limit': limit,
          if (before != null) 'before': before.toUtc().toIso8601String(),
        },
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

  /// DELETE /api/v1/users/self → 204. Needs [reauth] (403 `reauth_required`).
  /// After success, caller must invoke authController.logout() to clear tokens
  /// and trigger GoRouter redirect to /login (see RESEARCH.md Pitfall 7).
  Future<void> deleteSelf({
    ReauthCredentials? reauth,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.usersSelf,
        data: reauth?.toJson(),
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
