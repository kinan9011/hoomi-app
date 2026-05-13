import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../auth/models/auth_models.dart';
import '../models/settings_models.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.read(dioProvider));
});

class SettingsRepository {
  const SettingsRepository(this._dio);

  final Dio _dio;

  /// Fetches the current user's full profile from GET /api/v1/users/self.
  Future<AuthUser> fetchProfile() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
    );
    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  /// Updates the user's profile via PUT /api/v1/users/self.
  /// The PUT response returns a partial UserUpdate shape, not a full AuthUser.
  /// This method re-fetches via GET after a successful PUT (Pitfall 1 in RESEARCH.md).
  Future<AuthUser> updateProfile(UserUpdateRequest request) async {
    await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/users/self',
        data: request.toJson(),
      ),
    );
    // Re-fetch full AuthUser — do NOT parse the PUT response body.
    return fetchProfile();
  }

  /// Changes the user's password via PUT /api/v1/users/change-password.
  /// Uses put(void) to avoid Dio parsing the HTTP 204 empty body (Pitfall 6).
  Future<void> changePassword({
    required String current,
    required String newPassword,
  }) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/users/change-password',
        data: {'current': current, 'new': newPassword},
      ),
    );
    // Returns 204 No Content — no body to parse.
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
