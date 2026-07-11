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

  Future<ShoppingListPaginatedResult> fetchLists(
    ShoppingListQuery query,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingLists,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final items = (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(ShoppingListOut.fromJson)
        .toList();
    return ShoppingListPaginatedResult(
      items: items,
      total: items.length,
      page: 1,
      pageSize: items.length,
    );
  }

  Future<ShoppingListOut> fetchList(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingList(id), cancelToken: cancelToken)
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> createList(ShoppingListCreate request, {CancelToken? cancelToken}) async {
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
    ShoppingListUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingList(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteList(String id, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.shoppingList(id), cancelToken: cancelToken));
  }

  Future<ShoppingListOut> completeList(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListComplete(id),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  // ─── Items ────────────────────────────────────────────────────────────────────

  Future<List<ShoppingItemOut>> fetchItems(String listId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingListItems(listId), cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingItemOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingItemOut> fetchItem(String listId, String itemId, {CancelToken? cancelToken}) async {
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
    ShoppingItemCreate request,
  {CancelToken? cancelToken}) async {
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
    ShoppingItemUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteItem(String listId, String itemId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<ShoppingItemOut> toggleItem(
    String listId,
    String itemId, {
    int? actualQuantity,
    int? actualPrice,
    CancelToken? cancelToken,
  }) async {
    final body = <String, dynamic>{};
    if (actualQuantity != null) body['actualQuantity'] = actualQuantity;
    if (actualPrice != null) body['actualPrice'] = actualPrice;
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItemToggle(listId, itemId),
        data: body.isEmpty ? null : body,
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> moveItem(
    String itemId,
    String targetListId,
  {CancelToken? cancelToken}) async {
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
    String filename,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingItemPhoto(itemId),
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
        PantryApiPaths.shoppingItemPhoto(itemId),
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
        PantryApiPaths.shoppingItemPhoto(itemId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  // ─── Templates ────────────────────────────────────────────────────────────────

  Future<List<ShoppingTemplateOut>> fetchTemplates({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingTemplates, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingTemplateOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingTemplateOut> fetchTemplate(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () =>
          _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingTemplate(id), cancelToken: cancelToken)
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> createTemplate(
    ShoppingTemplateCreate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingTemplates,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> updateTemplate(
    String id,
    ShoppingTemplateUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingTemplate(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTemplate(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.shoppingTemplate(id), cancelToken: cancelToken)
    );
  }

  Future<ShoppingListOut> createListFromTemplate(String templateId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListFromTemplate(templateId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> saveListAsTemplate(String listId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListSaveAsTemplate(listId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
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

  Future<void> syncItems(
    String listId,
    List<String> itemIds, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.patch<void>(
        PantryApiPaths.shoppingListSyncItems(listId),
        data: {'itemIds': itemIds},
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Trip ─────────────────────────────────────────────────────────────────────

  Future<ShoppingTripOut> fetchTripView(
    String listId,
    String storeId,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingListTrip(listId, storeId),
        cancelToken: cancelToken,
      ),
    );
    return ShoppingTripOut.fromJson(response.data ?? const {});
  }

  // ─── Stores ───────────────────────────────────────────────────────────────────

  Future<List<StoreOut>> fetchStores({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingStores, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(StoreOut.fromJson)
        .toList(growable: false);
  }

  Future<StoreOut> fetchStore(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingStore(id), cancelToken: cancelToken)
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<StoreOut> createStore(StoreCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingStores,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<StoreOut> updateStore(String id, StoreUpdate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingStore(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteStore(String id, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.shoppingStore(id), cancelToken: cancelToken));
  }

  // ─── Aisles ───────────────────────────────────────────────────────────────────

  Future<List<AisleOut>> fetchAisles(String storeId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingStoreAisles(storeId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(AisleOut.fromJson)
        .toList(growable: false);
  }

  Future<AisleOut> createAisle(String storeId, AisleCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisles(storeId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AisleOut.fromJson(response.data ?? const {});
  }

  Future<AisleOut> updateAisle(
    String storeId,
    String aisleId,
    AisleUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisle(storeId, aisleId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AisleOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteAisle(String storeId, String aisleId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingStoreAisle(storeId, aisleId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<StoreCategoryMapping> fetchAisleMapping(String storeId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisleMapping(storeId),
        cancelToken: cancelToken,
      ),
    );
    return StoreCategoryMapping.fromJson(response.data ?? const {});
  }

  Future<StoreCategoryMapping> updateAisleMapping(
    String storeId,
    StoreCategoryMapping request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisleMapping(storeId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return StoreCategoryMapping.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[ShoppingRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
