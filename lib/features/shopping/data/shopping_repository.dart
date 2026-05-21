import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';

final shoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  return ShoppingRepository(ref.read(dioProvider));
});

class ShoppingRepository {
  const ShoppingRepository(this._dio);

  final Dio _dio;

  // ─── Lists ────────────────────────────────────────────────────────────────────

  Future<ShoppingListPaginatedResult> fetchLists(
    ShoppingListQuery query,
  ) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingLists,
        queryParameters: query.toQueryParameters(),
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

  Future<ShoppingListOut> fetchList(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingList(id)),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> createList(ShoppingListCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingLists,
        data: request.toJson(),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingListOut> updateList(
    String id,
    ShoppingListUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingList(id),
        data: request.toJson(),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteList(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.shoppingList(id)));
  }

  Future<ShoppingListOut> completeList(String id) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListComplete(id),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  // ─── Items ────────────────────────────────────────────────────────────────────

  Future<List<ShoppingItemOut>> fetchItems(String listId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingListItems(listId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingItemOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingItemOut> fetchItem(String listId, String itemId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> addItem(
    String listId,
    ShoppingItemCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItems(listId),
        data: request.toJson(),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> updateItem(
    String listId,
    String itemId,
    ShoppingItemUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        data: request.toJson(),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteItem(String listId, String itemId) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingListItem(listId, itemId),
      ),
    );
  }

  Future<ShoppingItemOut> toggleItem(String listId, String itemId) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItemToggle(listId, itemId),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingItemOut> uploadItemPhoto(
    String listId,
    String itemId,
    List<int> bytes,
    String filename,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingListItem(listId, itemId),
        data: FormData.fromMap({
          'file': MultipartFile.fromBytes(bytes, filename: filename),
        }),
      ),
    );
    return ShoppingItemOut.fromJson(response.data ?? const {});
  }

  // ─── Templates ────────────────────────────────────────────────────────────────

  Future<List<ShoppingTemplateOut>> fetchTemplates() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingTemplates),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(ShoppingTemplateOut.fromJson)
        .toList(growable: false);
  }

  Future<ShoppingTemplateOut> fetchTemplate(String id) async {
    final response = await _guard(
      () =>
          _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingTemplate(id)),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> createTemplate(
    ShoppingTemplateCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingTemplates,
        data: request.toJson(),
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> updateTemplate(
    String id,
    ShoppingTemplateUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingTemplate(id),
        data: request.toJson(),
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTemplate(String id) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.shoppingTemplate(id)),
    );
  }

  Future<ShoppingListOut> createListFromTemplate(String templateId) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListFromTemplate(templateId),
      ),
    );
    return ShoppingListOut.fromJson(response.data ?? const {});
  }

  Future<ShoppingTemplateOut> saveListAsTemplate(String listId) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingListSaveAsTemplate(listId),
      ),
    );
    return ShoppingTemplateOut.fromJson(response.data ?? const {});
  }

  // ─── Trip ─────────────────────────────────────────────────────────────────────

  Future<ShoppingTripOut> fetchTripView(
    String listId,
    String storeId,
  ) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingListTrip(listId, storeId),
      ),
    );
    return ShoppingTripOut.fromJson(response.data ?? const {});
  }

  // ─── Stores ───────────────────────────────────────────────────────────────────

  Future<List<StoreOut>> fetchStores() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.shoppingStores),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(StoreOut.fromJson)
        .toList(growable: false);
  }

  Future<StoreOut> fetchStore(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.shoppingStore(id)),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<StoreOut> createStore(StoreCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingStores,
        data: request.toJson(),
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<StoreOut> updateStore(String id, StoreUpdate request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingStore(id),
        data: request.toJson(),
      ),
    );
    return StoreOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteStore(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.shoppingStore(id)));
  }

  // ─── Aisles ───────────────────────────────────────────────────────────────────

  Future<List<AisleOut>> fetchAisles(String storeId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.shoppingStoreAisles(storeId),
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(AisleOut.fromJson)
        .toList(growable: false);
  }

  Future<AisleOut> createAisle(String storeId, AisleCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisles(storeId),
        data: request.toJson(),
      ),
    );
    return AisleOut.fromJson(response.data ?? const {});
  }

  Future<AisleOut> updateAisle(
    String storeId,
    String aisleId,
    AisleUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisle(storeId, aisleId),
        data: request.toJson(),
      ),
    );
    return AisleOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteAisle(String storeId, String aisleId) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.shoppingStoreAisle(storeId, aisleId),
      ),
    );
  }

  Future<StoreCategoryMapping> fetchAisleMapping(String storeId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisleMapping(storeId),
      ),
    );
    return StoreCategoryMapping.fromJson(response.data ?? const {});
  }

  Future<StoreCategoryMapping> updateAisleMapping(
    String storeId,
    StoreCategoryMapping request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.shoppingStoreAisleMapping(storeId),
        data: request.toJson(),
      ),
    );
    return StoreCategoryMapping.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(error, error.stackTrace, '[ShoppingRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
