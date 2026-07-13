import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_date.dart';
import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart';

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository(ref.watch(dioProvider));
});

class MaintenanceRepository {
  const MaintenanceRepository(this._dio);

  final Dio _dio;

  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<dynamic>(
        ItemsApiPaths.maintenanceList,
        queryParameters: {
          'status': status,
          'page': page,
          'pageSize': pageSize,
        },
        cancelToken: cancelToken,
      ),
    );
    try {
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return MaintenancePage.fromJson(data);
      }
      if (data is List<dynamic>) {
        final items = data
            .whereType<Map<String, dynamic>>()
            .map(MaintenanceEntrySummary.fromJson)
            .toList(growable: false);
        return MaintenancePage(
          items: items,
          total: items.length,
          page: page,
          pageSize: pageSize,
        );
      }
      return const MaintenancePage();
    } catch (e) {
      printLog('[MaintenanceRepository] parse failed: $e');
      throw Exception('Failed to parse maintenance response');
    }
  }

  Future<MaintenanceEntrySummary> markComplete(
    String entryId, {
    required String name,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.maintenance(entryId),
        data: {
          'name': name,
          'completedDate': apiDateOnly(DateTime.now()),
        },
        cancelToken: cancelToken,
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<MaintenanceEntrySummary> snoozeEntry(
    String entryId, {
    required String name,
    required DateTime newScheduledDate,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        ItemsApiPaths.maintenance(entryId),
        data: {
          'name': name,
          'scheduledDate': apiDateOnly(newScheduledDate),
        },
        cancelToken: cancelToken,
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteEntry(String entryId, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(ItemsApiPaths.maintenance(entryId), cancelToken: cancelToken));
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      throw ApiErrorMapper.map(error);
    }
  }
}
