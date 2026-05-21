import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/supplies_models.dart';

final suppliesRepositoryProvider = Provider<SuppliesRepository>((ref) {
  return SuppliesRepository(ref.read(dioProvider));
});

class SuppliesRepository {
  const SuppliesRepository(this._dio);

  final Dio _dio;

  // ─── Supply Items ─────────────────────────────────────────────────────────────

  Future<SupplyItemPaginatedResult> fetchSupplyItems(
    SupplyItemQuery query,
  ) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.suppliesItems,
        queryParameters: query.toQueryParameters(),
      ),
    );
    return SupplyItemPaginatedResult.fromJson(response.data ?? const {});
  }

  Future<SupplyItemOut> fetchSupplyItem(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.suppliesItem(id)),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  Future<SupplyItemOut> createSupplyItem(SupplyItemCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesItems,
        data: request.toJson(),
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  Future<SupplyItemOut> updateSupplyItem(
    String id,
    SupplyItemUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.suppliesItem(id),
        data: request.toJson(),
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSupplyItem(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.suppliesItem(id)));
  }

  // ─── Restock ──────────────────────────────────────────────────────────────────

  Future<SupplyItemOut> restockSupplyItem(
    String id,
    SupplyRestockRequest request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemRestock(id),
        data: request.toJson(),
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  // ─── Batches ──────────────────────────────────────────────────────────────────

  Future<List<SupplyItemBatchOut>> fetchSupplyItemBatches(
    String itemId,
  ) async {
    final response = await _guard(
      () =>
          _dio.get<List<dynamic>>(PantryApiPaths.suppliesItemBatches(itemId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SupplyItemBatchOut.fromJson)
        .toList(growable: false);
  }

  Future<SupplyItemBatchOut> createSupplyItemBatch(
    String itemId,
    SupplyItemBatchCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemBatches(itemId),
        data: request.toJson(),
      ),
    );
    return SupplyItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<SupplyItemBatchOut> updateSupplyItemBatch(
    String itemId,
    String batchId,
    SupplyItemBatchUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemBatch(itemId, batchId),
        data: request.toJson(),
      ),
    );
    return SupplyItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSupplyItemBatch(String itemId, String batchId) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.suppliesItemBatch(itemId, batchId),
      ),
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

  Future<List<SupplyCategoryOut>> fetchCategories() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.suppliesCategories),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SupplyCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<SupplyCategoryOut> createCategory(
    SupplyCategoryCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesCategories,
        data: request.toJson(),
      ),
    );
    return SupplyCategoryOut.fromJson(response.data ?? const {});
  }

  Future<SupplyCategoryOut> updateCategory(
    String id,
    SupplyCategoryUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.suppliesCategory(id),
        data: request.toJson(),
      ),
    );
    return SupplyCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.suppliesCategory(id)),
    );
  }

  // ─── Stats + Low Stock ────────────────────────────────────────────────────────

  Future<SupplyStats> fetchStats() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.suppliesStats),
    );
    return SupplyStats.fromJson(response.data ?? const {});
  }

  Future<List<SupplyItemOut>> fetchLowStock() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.suppliesLowStock),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SupplyItemOut.fromJson)
        .toList(growable: false);
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[SuppliesRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
