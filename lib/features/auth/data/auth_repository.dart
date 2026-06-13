import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/auth_models.dart';

final Provider<AuthRepository> authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.read(dioProvider));
});

class AuthRepository {
  const AuthRepository(this._dio);

  final Dio _dio;

  Future<bool> checkServerStatus() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/status'),
    );
    return response.statusCode == 200;
  }

  Future<TokenResponse> login({
    required String email,
    required String password,
    required bool stayLoggedIn,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/users/login',
        data: LoginRequest(
          email: email,
          password: password,
          stayLoggedIn: stayLoggedIn,
        ).toJson(),
      ),
    );

    return TokenResponse.fromJson(response.data ?? const {});
  }

  Future<void> register(RegisterRequest request) async {
    await _guard(
      () => _dio.post<void>('/api/v1/users/register', data: request.toJson()),
    );
  }

  Future<AuthUser> currentUser() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
    );

    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  Future<TokenResponse> verifyTwoFactor({
    required String pendingToken,
    required String method,
    required String code,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/users/self/2fa/verify',
        data: TwoFactorVerifyRequest(method: method, code: code).toJson(),
        options: Options(headers: {'Authorization': pendingToken}),
      ),
    );

    return TokenResponse.fromJson(response.data ?? const {});
  }

  Future<TokenResponse> refreshToken() async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>('/api/v1/users/self/api-token/refresh'),
    );
    return TokenResponse.fromJson(response.data ?? const {});
  }

  Future<void> logout() async {
    await _guard(() => _dio.post<void>('/api/v1/users/logout'));
  }

  Future<List<OidcProvider>> fetchOidcProviders() async {
    try {
      final r = await _guard(
        () => _dio.get<dynamic>('/api/v1/auth/providers'),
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

  Future<void> forgotPassword(String email) async {
    await _guard(
      () => _dio.post<void>(
        '/api/v1/users/forgot-password',
        data: {'email': email},
      ),
    );
  }

  Future<void> submitUnblockRequest(String reason) async {
    await _guard(
      () => _dio.post<void>(
        '/api/v1/users/self/unblock-request',
        data: {'reason': reason},
      ),
    );
  }

  Future<UnblockRequest?> fetchUnblockRequest() async {
    try {
      final r = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          '/api/v1/users/self/unblock-request',
        ),
      );
      return UnblockRequest.fromJson(r.data ?? const {});
    } catch (e) {
      printLog('[AuthRepository] fetchUnblockRequest failed: $e');
      return null;
    }
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
