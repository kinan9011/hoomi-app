import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';

final shoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  return ShoppingRepository(ref.watch(dioProvider));
});

class ShoppingRepository {
  const ShoppingRepository(this._dio);

  final Dio _dio;

  // ─── Lists ────────────────────────────────────────────────────────────────────

  Future<List<ShoppingListOut>> fetchLists(
    ShoppingListQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingLists,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingListOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingListOut> fetchList(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingList(id),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> createList(
    ShoppingListCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingLists,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> updateList(
    String id,
    ShoppingListUpdate request, {
    CancelToken? cancelToken,
  }) async {
    // The backend PUT replaces every field; fill omitted ones from the server
    // copy so a partial update doesn't zero the budget or wipe the description.
    final body = request.isComplete
        ? request
        : request.filledFrom(await fetchList(id, cancelToken: cancelToken));
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingList(id),
        data: body.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteList(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingList(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<ShoppingListOut> completeList(
    String id, {
    CompleteListRequest? request,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListComplete(id),
        data: request?.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> archiveList(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListArchive(id),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> unarchiveList(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListUnarchive(id),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> saveAsTemplate(
    String listId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListSaveAsTemplate(listId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> createFromTemplate(
    String templateId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListFromTemplate(templateId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  // ─── Items ────────────────────────────────────────────────────────────────────

  Future<List<ShoppingItemOut>> fetchItems(
    String listId, {
    String? storeId,
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingListItems(listId),
        queryParameters: storeId == null ? null : {'storeId': storeId},
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingItemOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingItemOut> fetchItem(
    String listId,
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> addItem(
    String listId,
    ShoppingItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItems(listId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> updateItem(
    String listId,
    String itemId,
    ShoppingItemUpdate request, {
    CancelToken? cancelToken,
  }) async {
    // The backend PUT replaces every field: without the server copy an edit
    // would reset actualPrice to 0 and drop actualQuantity / inventory links.
    final current = await fetchItem(listId, itemId, cancelToken: cancelToken);
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        data: request.filledFrom(current).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteItem(
    String listId,
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Flips the item, or sets [checked] explicitly (idempotent, D7) so a
  /// client acting on stale data can't flip it the wrong way.
  Future<ShoppingItemOut> toggleItem(
    String listId,
    String itemId, {
    bool? checked,
    int? actualQuantity,
    int? actualPrice,
    CancelToken? cancelToken,
  }) async {
    final request = ToggleItemRequest(
      actualQuantity: actualQuantity,
      actualPrice: actualPrice,
    );
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItemToggle(listId, itemId),
        data: (checked == null && actualQuantity == null && actualPrice == null)
            ? null
            : {...request.toJson(), 'checked': ?checked},
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> moveItem(
    String itemId,
    String targetListId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingItemMove(itemId),
        data: {'targetListId': targetListId},
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> uploadItemPhoto(
    String itemId,
    List<int> bytes,
    String filename, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingItemPhotoUpload(itemId),
        data: FormData.fromMap({
          'file': MultipartFile.fromBytes(bytes, filename: filename),
        }),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<List<int>> fetchItemPhotoBytes(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<int>>(
        PantryApiPaths.shoppingItemPhotoServe(itemId),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return response.data ?? const <int>[];
  }

  Future<ShoppingItemOut> deleteItemPhoto(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        PantryApiPaths.shoppingItemPhotoDelete(itemId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<List<ShoppingItemOut>> fetchUnlinkedItems(
    String listId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingListUnlinkedItems(listId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingItemOut.fromJson)
        .toList(growable: false);
  }

  Future<List<ShoppingItemOut>> fetchNewItems(
    String listId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingListNewItems(listId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingItemOut.fromJson)
        .toList(growable: false);
  }

  Future<SyncItemsResult> syncItems(
    String listId,
    List<String> itemIds, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListSyncItems(listId),
        data: SyncItemsRequest(itemIds: itemIds).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SyncItemsResult.fromJson(response.data ?? const {});
  }

  // ─── Price history ────────────────────────────────────────────────────────────

  Future<List<ShoppingPriceHistoryOut>> fetchPriceHistory({
    String? foodItemId,
    String? suppliesItemId,
    String? storeId,
    int? limit,
    int? offset,
    CancelToken? cancelToken,
  }) async {
    final query = <String, String>{};
    if (foodItemId != null) query['foodItemId'] = foodItemId;
    if (suppliesItemId != null) query['suppliesItemId'] = suppliesItemId;
    if (storeId != null) query['storeId'] = storeId;
    if (limit != null) query['limit'] = '$limit';
    if (offset != null) query['offset'] = '$offset';
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingPriceHistory,
        queryParameters: query,
        cancelToken: cancelToken,
      ),
    );
    return (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(ShoppingPriceHistoryOut.fromJson)
        .toList(growable: false);
  }

  // ─── Stores ───────────────────────────────────────────────────────────────────

  Future<List<StoreOut>> fetchStores({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingStores,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(StoreOut.fromJson)
        .toList(growable: false);
  }

  Future<StoreOut> fetchStore(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingStore(id),
        cancelToken: cancelToken,
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<StoreOut> createStore(
    StoreCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingStores,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<StoreOut> updateStore(
    String id,
    StoreUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingStore(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteStore(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingStore(id),
        cancelToken: cancelToken,
      ),
    );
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
        '[ShoppingRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
