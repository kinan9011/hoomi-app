import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/security_models.dart';

final securityRepositoryProvider = Provider<SecurityRepository>((ref) {
  return SecurityRepository(ref.read(dioProvider));
});

class SecurityRepository {
  const SecurityRepository(this._dio);

  final Dio _dio;

  /// GET /api/v1/users/self/2fa/status → TwoFactorStatus (direct JSON object)
  Future<TwoFactorStatus> fetch2FAStatus() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/2fa/status'),
    );
    return TwoFactorStatus.fromJson(r.data ?? const {});
  }

  /// POST /api/v1/users/self/totp/setup → TotpSetupResponse (direct JSON object)
  Future<TotpSetupResponse> setupTotp() async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>('/api/v1/users/self/totp/setup'),
    );
    return TotpSetupResponse.fromJson(r.data ?? const {});
  }

  /// POST /api/v1/users/self/totp/verify → recovery codes list
  /// [CRITICAL: key is 'recoveryCodes' — different from regenerateRecoveryCodes which uses 'codes']
  Future<List<String>> verifyTotp(String code) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/users/self/totp/verify',
        data: {'code': code},
      ),
    );
    return (r.data?['recoveryCodes'] as List? ?? []).cast<String>();
  }

  /// DELETE /api/v1/users/self/totp → 204 No Content
  Future<void> disableTotp() async {
    await _guard(() => _dio.delete<void>('/api/v1/users/self/totp'));
  }

  /// POST /api/v1/users/self/2fa/recovery-codes/regenerate → codes list
  /// [CRITICAL: key is 'codes' — different from verifyTotp which uses 'recoveryCodes']
  Future<List<String>> regenerateRecoveryCodes() async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/users/self/2fa/recovery-codes/regenerate',
      ),
    );
    return (r.data?['codes'] as List? ?? []).cast<String>();
  }

  /// GET /api/v1/users/self/auth-links → List of AuthLink
  /// [CRITICAL: backend returns Results wrapper = {"items": [...]} — must decode items]
  Future<List<AuthLink>> fetchAuthLinks() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/auth-links'),
    );
    final items = r.data?['items'] as List? ?? [];
    return items
        .map((e) => AuthLink.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// DELETE /api/v1/users/self/auth-links/{id} → 204 No Content
  Future<void> deleteAuthLink(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/users/self/auth-links/$id'),
    );
  }

  /// POST /api/v1/users/self/auth-links/{slug} → 302 redirect to OAuth provider
  /// [CRITICAL: uses followRedirects: false — captures Location header for url_launcher]
  /// Returns the redirect URL string, or null if no Location header.
  Future<String?> initiateAuthLink(String slug) async {
    final r = await _guard(
      () => _dio.post<void>(
        '/api/v1/users/self/auth-links/$slug',
        options: Options(
          followRedirects: false,
          validateStatus: (s) => s != null && s < 400,
        ),
      ),
    );
    return r.headers.value('location');
  }

  /// DELETE /api/v1/users/self → 204 No Content
  /// After success, caller must invoke authController.logout() to clear tokens
  /// and trigger GoRouter redirect to /login (see RESEARCH.md Pitfall 7).
  Future<void> deleteSelf() async {
    await _guard(() => _dio.delete<void>('/api/v1/users/self'));
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      printError(de, de.stackTrace, '[SecurityRepository] request failed');
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
