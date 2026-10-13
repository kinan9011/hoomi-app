import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';

final shoppingAnalyticsRepositoryProvider =
    Provider<ShoppingAnalyticsRepository>((ref) {
      return ShoppingAnalyticsRepository(ref.watch(dioProvider));
    });

/// Read-only client for `GET /api/v1/shopping/analytics/*`
/// (pantry backend `v1_ctrl_shopping_analytics.go`).
///
/// Failures surface as `AppException`s so each analytics section can show its
/// own error + retry instead of pretending there is no data.
class ShoppingAnalyticsRepository {
  const ShoppingAnalyticsRepository(this._dio);

  final Dio _dio;

  /// [period] is `week`, `month` or `year` (backend default `month`);
  /// [months] is the history window (backend default 3).
  Future<SpendingOverview> fetchSpending({
    String? period,
    int? months,
    CancelToken? cancelToken,
  }) async {
    final data = await _get(
      PantryApiPaths.shoppingAnalyticsSpending(period, months),
      cancelToken,
    );
    return SpendingOverview.fromJson(data);
  }

  /// Items bought at least twice in the last year, most frequent first
  /// (backend default [limit] 20).
  Future<FrequencyResult> fetchFrequency({
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final data = await _get(
      PantryApiPaths.shoppingAnalyticsFrequency(limit),
      cancelToken,
    );
    return FrequencyResult.fromJson(data);
  }

  /// Items bought in [month] (1-12, backend default: current month) in earlier
  /// years but not yet this year.
  Future<SeasonalResult> fetchSeasonal({
    int? month,
    CancelToken? cancelToken,
  }) async {
    final data = await _get(
      PantryApiPaths.shoppingAnalyticsSeasonal(month),
      cancelToken,
    );
    return SeasonalResult.fromJson(data);
  }

  Future<Map<String, dynamic>> _get(
    String path,
    CancelToken? cancelToken,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        cancelToken: cancelToken,
      );
      return response.data ?? const <String, dynamic>{};
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[ShoppingAnalyticsRepository] GET $path failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
