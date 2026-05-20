import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../items/models/item_models.dart';

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository(ref.read(dioProvider));
});

class MaintenanceRepository {
  const MaintenanceRepository(this._dio);

  final Dio _dio;

  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/maintenance',
        queryParameters: {'status': status},
      ),
    );
    final list = response.data ?? const [];
    final items = list
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceEntrySummary.fromJson)
        .toList();
    return MaintenancePage(items: items, total: items.length, page: 1, pageSize: items.length);
  }

  Future<MaintenanceEntrySummary> markComplete(
    String entryId, {
    required String name,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/maintenance/$entryId',
        data: {
          'name': name,
          'completedDate': DateTime.now().toUtc().toIso8601String(),
        },
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<MaintenanceEntrySummary> snoozeEntry(
    String entryId, {
    required String name,
    required DateTime newScheduledDate,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/maintenance/$entryId',
        data: {
          'name': name,
          'scheduledDate': newScheduledDate.toUtc().toIso8601String(),
        },
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteEntry(String entryId) async {
    await _guard(() => _dio.delete<void>('/api/v1/maintenance/$entryId'));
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
