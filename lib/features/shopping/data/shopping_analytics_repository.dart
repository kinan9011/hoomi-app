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

  /// Fetch shopping analytics dashboard data.
  Future<ShoppingAnalyticsOut> fetchAnalytics({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingAnalytics, cancelToken: cancelToken)
    );
    return ShoppingAnalyticsOut.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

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
