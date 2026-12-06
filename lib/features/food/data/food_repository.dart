import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/food_models.dart';

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  return FoodRepository(ref.watch(dioProvider));
});

/// Whether [barcode] can be looked up via `GET /food/barcode` (8–14 digits).
bool isLookupableBarcode(String barcode) =>
    RegExp(r'^[0-9]{8,14}$').hasMatch(barcode.trim());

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

  // ─── Price History ────────────────────────────────────────────────────────────

  /// Batch price changes of [itemId], newest first (server keeps the last 10
  /// it returns; recorded since the F6 backend fix).
  Future<List<FoodPriceHistoryOut>> fetchPriceHistory(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.foodItemPriceHistory(itemId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodPriceHistoryOut.fromJson)
        .toList(growable: false);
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

  /// [days] is the "expiring soon" window (server default 7). Expired items
  /// are not counted as expiring; they lower `healthScore` instead.
  Future<FoodStats> fetchStats({int? days, CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodStats,
        queryParameters: days != null && days > 0 ? {'days': days} : null,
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

  /// OpenFoodFacts lookup. The server accepts 8–14 digits only and
  /// rate-limits each collection to 30 lookups/minute (429), so anything
  /// else is rejected here without spending a request. 404 = unknown
  /// product or one without a name.
  Future<FoodBarcodeResult> lookupBarcode(
    String barcode, {
    CancelToken? cancelToken,
  }) async {
    final ean = barcode.trim();
    if (!isLookupableBarcode(ean)) {
      throw const ValidationException(
        message: 'Barcode must be 8 to 14 digits',
        code: 'invalid_ean',
      );
    }
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodBarcodeSearch,
        queryParameters: {'ean': ean},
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
