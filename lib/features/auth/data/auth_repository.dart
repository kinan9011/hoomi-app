import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/auth_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../../admin/models/admin_models.dart' as admin;
import '../models/auth_models.dart';

final Provider<AuthRepository> authRepositoryProvider =
    Provider<AuthRepository>((ref) {
      final dio = ref.watch(dioProvider);
      printLog('[AuthRepository] Created with baseUrl: ${dio.options.baseUrl}');
      return AuthRepository(dio);
    });

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  // ponytail: memoized per-repo OIDC-disabled flag; backend reports oidc.enabled=false
  // in /status when OIDC is not configured, so the /auth/providers call returns 404.
  bool _oidcDisabled = false;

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
        ).toJson(),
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
        data: TwoFactorVerifyRequest(method: method, code: code).toJson(),
        options: Options(headers: {'Authorization': pendingToken}),
        cancelToken: cancelToken,
      ),
    );

    return TokenResponse.fromJson(response.data ?? const {});
  }

  Future<TokenResponse> refreshToken({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AuthApiPaths.refresh,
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

  Future<List<OidcProvider>> fetchOidcProviders() async {
    if (_oidcDisabled) return const [];

    try {
      final status = await _dio.get<Map<String, dynamic>>(AuthApiPaths.status);
      final oidc = (status.data?['oidc'] as Map?)?.cast<String, dynamic>();
      if (oidc != null && oidc['enabled'] == false) {
        _oidcDisabled = true;
        return const [];
      }
    } catch (_) {
      // Status probe failed (offline / unexpected schema) — fall through to providers call.
    }

    try {
      final r = await _guard(
        () => _dio.get<dynamic>(AuthApiPaths.authProviders),
      );
      final data = r.data;
      final List<dynamic> items = data is List
          ? data
          : ((data as Map<String, dynamic>)['items'] as List?) ?? [];
      return items
          .cast<Map<String, dynamic>>()
          .map(OidcProvider.fromJson)
          .toList();
    } catch (e) {
      // Public endpoint; never block login form on provider fetch failure
      printLog('[AuthRepository] fetchOidcProviders failed: $e');
      return [];
    }
  }

  Future<void> forgotPassword(String email, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        AuthApiPaths.forgotPassword,
        data: {'email': email},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> submitUnblockRequest(
    String reason, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        AuthApiPaths.unblockRequest,
        data: {'reason': reason},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<UnblockRequest?> fetchUnblockRequest({
    CancelToken? cancelToken,
  }) async {
    try {
      final r = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          AuthApiPaths.unblockRequest,
          cancelToken: cancelToken,
        ),
      );
      return UnblockRequest.fromJson(r.data ?? const {});
    } catch (e) {
      printLog('[AuthRepository] fetchUnblockRequest failed: $e');
      return null;
    }
  }

  /// GET /api/v1/tiers — public (no auth), returns available subscription tiers.
  /// Used by PaywallScreen before the user is authenticated.
  Future<List<PublicTier>> fetchPublicTiers({CancelToken? cancelToken}) async {
    final response = await _guard(
      () =>
          _dio.get<dynamic>(AuthApiPaths.publicTiers, cancelToken: cancelToken),
    );
    final data = response.data;
    final List<dynamic> items = data is List
        ? data
        : ((data as Map<String, dynamic>)['items'] as List?) ?? [];
    return items.cast<Map<String, dynamic>>().map(PublicTier.fromJson).toList();
  }

  /// GET /api/v1/landing-page — public (no auth), returns landing page content.
  /// Used by pre-auth landing screen to display server-configured content.
  Future<admin.LandingPageContent> fetchLandingPage({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AuthApiPaths.landingPage,
        cancelToken: cancelToken,
      ),
    );
    return admin.LandingPageContent.fromJson(response.data ?? const {});
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
