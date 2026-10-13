import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/dashboard_models.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(dioProvider));
});

class DashboardRepository {
  const DashboardRepository(this._dio);

  final Dio _dio;

  Future<GroupStatistics> fetchStatistics({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/groups/statistics',
        cancelToken: cancelToken,
      ),
    );

    return GroupStatistics.fromJson(response.data ?? const {});
  }

  Future<RecentItemsPage> fetchRecentItems({
    int pageSize = 10,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/items',
        queryParameters: {
          'page': 1,
          'pageSize': pageSize,
          'orderBy': 'createdAt',
        },
        cancelToken: cancelToken,
      ),
    );

    return RecentItemsPage.fromJson(response.data ?? const {});
  }

  /// Upper bound used by callers that need every open maintenance entry
  /// (the cache decorator and the "Upcoming" strip) rather than a preview.
  static const int maxMaintenanceAlerts = 500;

  /// Open (not yet completed) maintenance entries, soonest first.
  ///
  /// The server orders by scheduled date with undated entries last and
  /// applies [limit].
  Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/maintenance',
        queryParameters: {'status': 'scheduled', 'limit': limit},
        cancelToken: cancelToken,
      ),
    );

    final rawItems = response.data ?? <dynamic>[];
    return rawItems
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceAlert.fromJson)
        .toList(growable: false);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[DashboardRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
