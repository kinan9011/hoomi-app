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

class ShoppingAnalyticsRepository {
  const ShoppingAnalyticsRepository(this._dio);

  final Dio _dio;

  Future<SpendingOverview> fetchSpending({
    String? period,
    int? months,
    CancelToken? cancelToken,
  }) async {
    return _emptyOnFail<SpendingOverview>(
      () async {
        final response = await _guard(
          () => _dio.get<Map<String, dynamic>>(
            PantryApiPaths.shoppingAnalyticsSpending(period, months),
            cancelToken: cancelToken,
          ),
        );
        return SpendingOverview.fromJson(response.data ?? const {});
      },
      const SpendingOverview(),
      cancelToken,
    );
  }

  Future<FrequencyResult> fetchFrequency({
    int? limit,
    CancelToken? cancelToken,
  }) async {
    return _emptyOnFail<FrequencyResult>(
      () async {
        final response = await _guard(
          () => _dio.get<Map<String, dynamic>>(
            PantryApiPaths.shoppingAnalyticsFrequency(limit),
            cancelToken: cancelToken,
          ),
        );
        return FrequencyResult.fromJson(response.data ?? const {});
      },
      const FrequencyResult(),
      cancelToken,
    );
  }

  Future<SeasonalResult> fetchSeasonal({
    int? month,
    CancelToken? cancelToken,
  }) async {
    return _emptyOnFail<SeasonalResult>(
      () async {
        final response = await _guard(
          () => _dio.get<Map<String, dynamic>>(
            PantryApiPaths.shoppingAnalyticsSeasonal(month),
            cancelToken: cancelToken,
          ),
        );
        return SeasonalResult.fromJson(response.data ?? const {});
      },
      const SeasonalResult(),
      cancelToken,
    );
  }

  // ponytail: backend analytics endpoints 500 on empty input (e.g. user with no
  // purchases). Treat as "no data yet" — the UI already renders empty arrays
  // gracefully. Remove when backend returns 200/empty for empty input.
  Future<T> _emptyOnFail<T>(
    Future<T> Function() request,
    T fallback,
    CancelToken? cancelToken,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (cancelToken?.isCancelled == true ||
          error.type == DioExceptionType.cancel) {
        rethrow;
      }
      return fallback;
    }
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[ShoppingAnalyticsRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
