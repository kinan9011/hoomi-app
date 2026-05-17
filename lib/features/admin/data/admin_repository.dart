import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/admin_models.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(dioProvider));
});

class AdminRepository {
  const AdminRepository(this._dio);

  final Dio _dio;

  /// Fetches a paginated list of users from GET /api/v1/admin/users.
  Future<PaginatedUsers> fetchUsers({
    int page = 1,
    int pageSize = 20,
    String query = '',
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/admin/users',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (query.isNotEmpty) 'q': query,
        },
      ),
    );
    return PaginatedUsers.fromJson(r.data ?? {});
  }

  /// Blocks a user via PUT /api/v1/admin/users/{id}/block (204 No Content).
  Future<void> blockUser(String userId) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/users/$userId/block'),
    );
  }

  /// Unblocks a user via PUT /api/v1/admin/users/{id}/unblock (204 No Content).
  Future<void> unblockUser(String userId) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/users/$userId/unblock'),
    );
  }

  /// Deletes a user via DELETE /api/v1/admin/users/{id} (204 No Content).
  Future<void> deleteUser(String userId) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/users/$userId'),
    );
  }

  /// Assigns a role to a user via PUT /api/v1/admin/users/{id}/role.
  Future<void> assignRole(String userId, String role) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/users/$userId/role',
        data: {'role': role},
      ),
    );
  }

  /// Fetches all unblock requests from GET /api/v1/admin/unblock-requests.
  /// Handles both List and {items:[...]} response shapes.
  Future<List<UnblockRequest>> fetchUnblockRequests() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/unblock-requests'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(UnblockRequest.fromJson)
        .toList();
  }

  /// Approves an unblock request via PUT /api/v1/admin/unblock-requests/{id}/approve.
  Future<void> approveUnblockRequest(String requestId) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/unblock-requests/$requestId/approve'),
    );
  }

  /// Denies an unblock request via PUT /api/v1/admin/unblock-requests/{id}/deny.
  Future<void> denyUnblockRequest(String requestId, String reason) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/unblock-requests/$requestId/deny',
        data: {'reason': reason},
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Phase 27 stubs — implemented in plans 27-02 through 27-05.
  // These throw UnimplementedError so TDD RED tests fail at runtime, not compile-time.
  // ---------------------------------------------------------------------------

  /// Fetches a paginated list of subscription tiers.
  /// Stub: implemented in plan 27-02.
  Future<List<AdminSubscriptionTier>> fetchTiers({
    int page = 1,
    int pageSize = 20,
  }) async {
    throw UnimplementedError('fetchTiers not yet implemented — see plan 27-02');
  }

  /// Fetches a paginated list of collections.
  /// Stub: implemented in plan 27-03.
  Future<List<AdminCollection>> fetchCollections() async {
    throw UnimplementedError('fetchCollections not yet implemented — see plan 27-03');
  }

  /// Fetches branding settings.
  /// Stub: implemented in plan 27-04.
  Future<BrandingSettings> fetchBranding() async {
    throw UnimplementedError('fetchBranding not yet implemented — see plan 27-04');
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
