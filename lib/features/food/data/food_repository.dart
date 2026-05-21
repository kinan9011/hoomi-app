import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/food_models.dart';

final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  return FoodRepository(ref.read(dioProvider));
});

class FoodRepository {
  const FoodRepository(this._dio);

  final Dio _dio;

  // ─── Food Items ───────────────────────────────────────────────────────────────

  Future<FoodItemPaginatedResult> fetchFoodItems(FoodItemQuery query) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodItems,
        queryParameters: query.toQueryParameters(),
      ),
    );
    return FoodItemPaginatedResult.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> fetchFoodItem(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.foodItem(id)),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> createFoodItem(FoodItemCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodItems,
        data: request.toJson(),
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemOut> updateFoodItem(String id, FoodItemUpdate request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.foodItem(id),
        data: request.toJson(),
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteFoodItem(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.foodItem(id)));
  }

  // ─── Consume ──────────────────────────────────────────────────────────────────

  Future<FoodItemOut> consumeFoodItem(String id, ConsumeRequest request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodItemConsume(id),
        data: request.toJson(),
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }

  // ─── Batches ──────────────────────────────────────────────────────────────────

  Future<List<FoodItemBatchOut>> fetchBatches(String itemId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.foodItemBatches(itemId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodItemBatchOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodItemBatchOut> createBatch(
    String itemId,
    FoodItemBatchCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodItemBatches(itemId),
        data: request.toJson(),
      ),
    );
    return FoodItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<FoodItemBatchOut> updateBatch(
    String itemId,
    String batchId,
    FoodItemBatchUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.foodItemBatch(itemId, batchId),
        data: request.toJson(),
      ),
    );
    return FoodItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteBatch(String itemId, String batchId) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.foodItemBatch(itemId, batchId)),
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

  Future<List<FoodCategoryOut>> fetchCategories() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.foodCategories),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodCategoryOut> createCategory(FoodCategoryCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodCategories,
        data: request.toJson(),
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.foodCategory(id),
        data: request.toJson(),
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.foodCategory(id)));
  }

  // ─── Stats ────────────────────────────────────────────────────────────────────

  Future<FoodStats> fetchStats() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.foodStats),
    );
    return FoodStats.fromJson(response.data ?? const {});
  }

  // ─── Safety Alerts ────────────────────────────────────────────────────────────

  Future<List<FoodWarningOut>> fetchSafetyAlerts() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.foodSafetyAlerts),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodWarningOut.fromJson)
        .toList(growable: false);
  }

  // ─── Audit Log ────────────────────────────────────────────────────────────────

  Future<FoodAuditLogPaginatedResult> fetchAuditLog(
    FoodAuditLogQuery query,
  ) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodAuditLog,
        queryParameters: query.toQueryParameters(),
      ),
    );
    return FoodAuditLogPaginatedResult.fromJson(response.data ?? const {});
  }

  // ─── Barcode ──────────────────────────────────────────────────────────────────

  Future<FoodBarcodeResult> lookupBarcode(String barcode) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.foodBarcodeSearch,
        queryParameters: {'barcode': barcode},
      ),
    );
    return FoodBarcodeResult.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[FoodRepository] request failed');
      final mapped = error.error;
      if (mapped is Exception) {
        throw mapped;
      }

      throw ApiErrorMapper.map(error);
    }
  }
}
