import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/dashboard_models.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.read(dioProvider));
});

class DashboardRepository {
  const DashboardRepository(this._dio);

  final Dio _dio;

  Future<GroupStatistics> fetchStatistics() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/groups/statistics'),
    );

    return GroupStatistics.fromJson(response.data ?? const {});
  }

  Future<RecentItemsPage> fetchRecentItems({int pageSize = 10}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/items',
        queryParameters: {
          'page': 1,
          'pageSize': pageSize,
          'orderBy': 'createdAt',
        },
      ),
    );

    return RecentItemsPage.fromJson(response.data ?? const {});
  }

  Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({
    int limit = 10,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/maintenance',
        queryParameters: {'status': 'scheduled'},
      ),
    );

    final alerts = (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceAlert.fromJson)
        .take(limit)
        .toList(growable: false);

    return alerts;
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[DashboardRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
