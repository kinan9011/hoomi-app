import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/food_models.dart';

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  return FoodRepository(ref.watch(dioProvider));
});

class FoodRepository {
  const FoodRepository(this._dio);

  final Dio _dio;

  // ─── Food Items ───────────────────────────────────────────────────────────────

  Future<FoodItemPaginatedResult> fetchFoodItems(
    FoodItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodItems,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemPaginatedResult.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> fetchFoodItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodItem(id),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> createFoodItem(
    FoodItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodItems,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> updateFoodItem(
    String id,
    FoodItemUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.foodItem(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteFoodItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.foodItem(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Consume ──────────────────────────────────────────────────────────────────

  Future<FoodItemOut> consumeFoodItem(
    String id,
    ConsumeRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.foodItemConsume(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> markConsumed(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.foodItemMarkConsumed(id),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  // ─── Batches ──────────────────────────────────────────────────────────────────

  Future<List<FoodItemBatchOut>> fetchBatches(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.foodItemBatches(itemId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodItemBatchOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodItemBatchOut> createBatch(
    String itemId,
    FoodItemBatchCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodItemBatches(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemBatchOut> updateBatch(
    String itemId,
    String batchId,
    FoodItemBatchUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.foodItemBatch(itemId, batchId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteBatch(
    String itemId,
    String batchId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.foodItemBatch(itemId, batchId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

  Future<List<FoodCategoryOut>> fetchCategories({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.foodCategories,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodCategoryOut> fetchCategory(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodCategory(id),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> createCategory(
    FoodCategoryCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodCategories,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.foodCategory(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.foodCategory(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Stats ────────────────────────────────────────────────────────────────────

  Future<FoodStats> fetchStats({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodStats,
        cancelToken: cancelToken,
      ),
    );
    return FoodStats.fromJson(response.data ?? const {});
  }

  // ─── Safety Alerts ────────────────────────────────────────────────────────────

  Future<List<FoodWarningOut>> fetchSafetyAlerts({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.foodSafetyAlerts,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodWarningOut.fromJson)
        .toList(growable: false);
  }

  Future<List<FoodWarningOut>> checkWarnings({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<List<dynamic>>(
        PantryApiPaths.foodWarningsCheck,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodWarningOut.fromJson)
        .toList(growable: false);
  }

  // ─── Expiry + By-Location ────────────────────────────────────────────────────

  Future<FoodExpiryStats> fetchExpiryStats({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodExpiryStats,
        cancelToken: cancelToken,
      ),
    );
    return FoodExpiryStats.fromJson(response.data ?? const {});
  }

  Future<List<LocationCount>> fetchItemsByLocation({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.foodItemsByLocation,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(LocationCount.fromJson)
        .toList(growable: false);
  }

  // ─── Audit Log ────────────────────────────────────────────────────────────────

  Future<FoodAuditLogPaginatedResult> fetchAuditLog(
    FoodAuditLogQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodAuditLog,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    return FoodAuditLogPaginatedResult.fromJson(response.data ?? const {});
  }

  // ─── Barcode ──────────────────────────────────────────────────────────────────

  Future<FoodBarcodeResult> lookupBarcode(
    String barcode, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodBarcodeSearch,
        queryParameters: {'ean': barcode},
        cancelToken: cancelToken,
      ),
    );
    return FoodBarcodeResult.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[FoodRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
