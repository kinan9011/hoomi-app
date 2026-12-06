import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/supplies_models.dart';

final suppliesRepositoryProvider = Provider<SuppliesRepository>((ref) {
  return SuppliesRepository(ref.watch(dioProvider));
});

class SuppliesRepository {
  const SuppliesRepository(this._dio);

  final Dio _dio;

  // ─── Supply Items ─────────────────────────────────────────────────────────────

  Future<SupplyItemPaginatedResult> fetchSupplyItems(
    SupplyItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.suppliesItems,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemPaginatedResult.fromJson(response.data ?? const {});
  }

  Future<SupplyItemOut> fetchSupplyItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.suppliesItem(id),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  Future<SupplyItemOut> createSupplyItem(
    SupplyItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesItems,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  Future<SupplyItemOut> updateSupplyItem(
    String id,
    SupplyItemUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.suppliesItem(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSupplyItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.suppliesItem(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Restock ──────────────────────────────────────────────────────────────────

  Future<SupplyItemOut> restockSupplyItem(
    String id,
    SupplyRestockRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemRestock(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  // ─── Consume ──────────────────────────────────────────────────────────────────

  Future<SupplyItemOut> consumeSupplyItem(
    String id,
    SupplyConsumeRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemConsume(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }

  // ─── Batches ──────────────────────────────────────────────────────────────────

  Future<List<SupplyItemBatchOut>> fetchSupplyItemBatches(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.suppliesItemBatches(itemId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SupplyItemBatchOut.fromJson)
        .toList(growable: false);
  }

  Future<SupplyItemBatchOut> createSupplyItemBatch(
    String itemId,
    SupplyItemBatchCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemBatches(itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<SupplyItemBatchOut> updateSupplyItemBatch(
    String itemId,
    String batchId,
    SupplyItemBatchUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemBatch(itemId, batchId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemBatchOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteSupplyItemBatch(
    String itemId,
    String batchId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.suppliesItemBatch(itemId, batchId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

  Future<List<SupplyCategoryOut>> fetchCategories({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.suppliesCategories,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(SupplyCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<SupplyCategoryOut> createCategory(
    SupplyCategoryCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.suppliesCategories,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyCategoryOut.fromJson(response.data ?? const {});
  }

  Future<SupplyCategoryOut> updateCategory(
    String id,
    SupplyCategoryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.suppliesCategory(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.suppliesCategory(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Stats ─────────────────────────────────────────────────────────────────────

  Future<SupplyStats> fetchStats({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.suppliesStats,
        cancelToken: cancelToken,
      ),
    );
    return SupplyStats.fromJson(response.data ?? const {});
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
        '[SuppliesRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
