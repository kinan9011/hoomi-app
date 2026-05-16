import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../models/admin_models.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(dioProvider));
});

class AdminRepository {
  const AdminRepository(this._dio);

  final Dio _dio;

  Future<PaginatedUsers> fetchUsers({
    required int page,
    required int pageSize,
    String query = '',
  }) async =>
      throw UnimplementedError();

  Future<void> blockUser(String userId) async =>
      throw UnimplementedError();

  Future<void> unblockUser(String userId) async =>
      throw UnimplementedError();

  Future<void> deleteUser(String userId) async =>
      throw UnimplementedError();

  Future<void> assignRole(String userId, String role) async =>
      throw UnimplementedError();

  Future<List<UnblockRequest>> fetchUnblockRequests() async =>
      throw UnimplementedError();

  Future<void> approveUnblockRequest(String requestId) async =>
      throw UnimplementedError();

  Future<void> denyUnblockRequest(String requestId, String reason) async =>
      throw UnimplementedError();
}
