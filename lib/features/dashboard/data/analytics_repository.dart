import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/statistics_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart' show ItemSummary;
import '../models/analytics_models.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepository(ref.watch(dioProvider));
});

class AnalyticsRepository {
  AnalyticsRepository(this._dio);

  final Dio _dio;

  /// Fetches generic group statistics aggregate via GET /api/v1/groups/statistics.
  Future<Map<String, dynamic>> fetchGroupStatistics({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        StatisticsApiPaths.groupsStatistics,
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? const <String, dynamic>{};
  }

  Future<List<TagStat>> fetchTagStats({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        StatisticsApiPaths.groupsStatisticsTags,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagStat.fromJson)
        .toList();
  }

  Future<List<LocationStat>> fetchLocationStats({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        StatisticsApiPaths.groupsStatisticsLocations,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(LocationStat.fromJson)
        .toList();
  }

  Future<List<ItemSummary>> fetchMostExpensive({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        StatisticsApiPaths.groupsStatisticsMostExpensive,
        queryParameters: {'limit': 10},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ItemSummary.fromJson)
        .toList();
  }

  Future<List<ItemSummary>> fetchWarrantyExpiring({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        StatisticsApiPaths.groupsStatisticsWarrantyExpiring,
        queryParameters: {'days': 30},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ItemSummary.fromJson)
        .toList();
  }

  Future<ActiveLendingResponse> fetchActiveLending({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        StatisticsApiPaths.lendingActiveCount,
        cancelToken: cancelToken,
      ),
    );
    return ActiveLendingResponse.fromJson(response.data!);
  }

  Future<List<MaintenanceCostByPeriod>> fetchMaintenanceCosts({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        StatisticsApiPaths.groupsStatisticsMaintenanceCosts,
        queryParameters: {'months': 12},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceCostByPeriod.fromJson)
        .toList();
  }

  Future<ValueOverTime> fetchPurchasePrice({
    required String start,
    required String end,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        StatisticsApiPaths.groupsStatisticsPurchasePrice,
        queryParameters: {'start': start, 'end': end},
        cancelToken: cancelToken,
      ),
    );
    return ValueOverTime.fromJson(response.data!);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[AnalyticsRepository] request failed',
      );
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
