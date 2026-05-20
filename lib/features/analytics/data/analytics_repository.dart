import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../../items/models/item_models.dart' show ItemSummary;
import '../models/analytics_models.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepository(ref.read(dioProvider));
});

class AnalyticsRepository {
  AnalyticsRepository(this._dio);

  final Dio _dio;

  Future<List<TagStat>> fetchTagStats() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/groups/statistics/tags'),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagStat.fromJson)
        .toList();
  }

  Future<List<LocationStat>> fetchLocationStats() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/groups/statistics/locations'),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(LocationStat.fromJson)
        .toList();
  }

  Future<List<ItemSummary>> fetchMostExpensive() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/groups/statistics/most-expensive',
        queryParameters: {'limit': 10},
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ItemSummary.fromJson)
        .toList();
  }

  Future<List<ItemSummary>> fetchWarrantyExpiring() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/groups/statistics/warranty-expiring',
        queryParameters: {'days': 30},
      ),
    );
    final data = response.data ?? [];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ItemSummary.fromJson)
        .toList();
  }

  Future<ActiveLendingResponse> fetchActiveLending() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/lending/active-count'),
    );
    return ActiveLendingResponse.fromJson(response.data!);
  }

  Future<List<MaintenanceCostByPeriod>> fetchMaintenanceCosts() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        '/api/v1/groups/statistics/maintenance-costs',
        queryParameters: {'months': 12},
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
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/groups/statistics/purchase-price',
        queryParameters: {'start': start, 'end': end},
      ),
    );
    return ValueOverTime.fromJson(response.data!);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[AnalyticsRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
