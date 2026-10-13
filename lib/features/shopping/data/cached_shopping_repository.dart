import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/shopping_models.dart';
import 'shopping_repository.dart';

/// Cache-aware decorator for [ShoppingRepository].
///
/// Phase 162 / OFFREAD-05: Tier 1 read cache for `shopping`. Reads are
/// network-first: lists are shared by the household, so every load and
/// pull-to-refresh must show what other members changed. The cached copy is
/// served only when the server is unreachable. Mutations go straight to the
/// inner repository (there is no outbox for shopping).
class CachedShoppingRepository implements ShoppingRepository {
  CachedShoppingRepository({
    required ShoppingRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
  }) : _inner = inner,
       _clock = clock ?? DateTime.now;

  static const _listsType = 'shopping_lists';
  static const _listType = 'shopping_list';
  static const _itemsType = 'shopping_items';
  static const _storesType = 'shopping_stores';
  static const _storeType = 'shopping_store';

  final ShoppingRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;

  int? _gid() => activeGroupId();

  /// Persisted cache key for a set of query params. Built from the values
  /// themselves (not `hashCode`, which is not stable across app launches).
  String _paramsKey(Map<String, Object?> p) => p.entries
      .where((e) => e.value != null)
      .map((e) => '${e.key}=${e.value}')
      .join('&');

  /// Only an unreachable server (or a 5xx) falls back to the cache. A cancel,
  /// 404 or validation error is a real answer and must reach the caller.
  bool _canServeCached(Object error) {
    if (error is DioException && error.type == DioExceptionType.cancel) {
      return false;
    }
    if (error is! DioException && error is! AppException) return false;
    final mapped = ApiErrorMapper.map(error);
    return mapped is NetworkException || mapped is ServerException;
  }

  Future<Map<String, dynamic>?> _read(int g, String type, String id) async {
    final row =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(type))
              ..where((t) => t.entityId.equals(id))
              ..where((t) => t.deleted.equals(0)))
            .getSingleOrNull();
    if (row == null) return null;
    try {
      final v = jsonDecode(row.payloadJson);
      return v is Map<String, dynamic> ? v : null;
    } catch (_) {
      return null;
    }
  }

  /// Writes under [g], the group captured before the network call. Skipped
  /// when the user switched group meanwhile, so one group's payload is never
  /// filed under another.
  Future<void> _write(
    int g,
    String type,
    String id,
    Map<String, dynamic> payload,
  ) async {
    if (_gid() != g) return;
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$g:$type:$id',
            groupId: g,
            entityType: type,
            entityId: id,
            payloadJson: jsonEncode(payload),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  List<T>? _decodeList<T>(
    Map<String, dynamic>? hit,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final items = hit?['items'];
    if (items is! List) return null;
    return items
        .whereType<Map<String, dynamic>>()
        .map(fromJson)
        .toList(growable: false);
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where(
            (t) => t.entityType.isIn([
              _listsType,
              _listType,
              _itemsType,
              _storesType,
              _storeType,
            ]),
          ))
        .go();
  }

  @override
  Future<List<ShoppingListOut>> fetchLists(
    ShoppingListQuery query, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchLists(query, cancelToken: cancelToken);
    final id = 'list:${_paramsKey(query.toQueryParameters())}';
    try {
      final fresh = await _inner.fetchLists(query, cancelToken: cancelToken);
      await _write(g, _listsType, id, {
        'items': fresh.map((l) => l.toJson()).toList(growable: false),
      });
      return fresh;
    } catch (error, stackTrace) {
      if (!_canServeCached(error)) rethrow;
      final cached =
          _decodeList(
            await _read(g, _listsType, id),
            ShoppingListOut.fromJson,
          ) ??
          await _searchLists(g, query);
      if (cached != null) return cached;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  @override
  Future<ShoppingListOut> fetchList(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchList(id, cancelToken: cancelToken);
    try {
      final fresh = await _inner.fetchList(id, cancelToken: cancelToken);
      await _write(g, _listType, id, fresh.toJson());
      return fresh;
    } catch (error, stackTrace) {
      if (!_canServeCached(error)) rethrow;
      final hit = await _read(g, _listType, id);
      if (hit != null) return ShoppingListOut.fromJson(hit);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  @override
  Future<List<ShoppingItemOut>> fetchItems(
    String listId, {
    String? storeId,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchItems(
        listId,
        storeId: storeId,
        cancelToken: cancelToken,
      );
    }
    final id = 'items:$listId:${_paramsKey({'storeId': storeId})}';
    try {
      final fresh = await _inner.fetchItems(
        listId,
        storeId: storeId,
        cancelToken: cancelToken,
      );
      await _write(g, _itemsType, id, {
        'items': fresh.map((i) => i.toJson()).toList(growable: false),
      });
      return fresh;
    } catch (error, stackTrace) {
      if (!_canServeCached(error)) rethrow;
      final cached =
          _decodeList(
            await _read(g, _itemsType, id),
            ShoppingItemOut.fromJson,
          ) ??
          await _searchShoppingItems(g, listId, storeId);
      if (cached != null) return cached;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<List<ShoppingListOut>?> _searchLists(
    int groupId,
    ShoppingListQuery query,
  ) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.isIn([_listsType, _listType]))
              ..where((t) => t.deleted.equals(0)))
            .get();
    if (rows.isEmpty) return null;

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final byId = <String, ShoppingListOut>{};
    for (final row in rows) {
      Object? decoded;
      try {
        decoded = jsonDecode(row.payloadJson);
      } catch (_) {
        continue;
      }
      final values = decoded is Map && decoded['items'] is List
          ? decoded['items'] as List
          : decoded is Map && decoded['id'] != null
          ? [decoded]
          : const <Object>[];
      for (final value in values) {
        if (value is! Map || _isDeletedPayload(value)) continue;
        try {
          final parsed = ShoppingListOut.fromJson(
            Map<String, dynamic>.from(value),
          );
          byId.putIfAbsent(parsed.id, () => parsed);
        } catch (_) {
          // Skip incomplete rows from older cache payloads.
        }
      }
    }

    final result = byId.values
        .where((list) {
          if (query.status != null && list.status != query.status) return false;
          if (query.isTemplate != null && list.isTemplate != query.isTemplate) {
            return false;
          }
          if (query.storeId != null && list.storeId != query.storeId) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
    return result;
  }

  Future<List<ShoppingItemOut>?> _searchShoppingItems(
    int groupId,
    String listId,
    String? storeId,
  ) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_itemsType))
              ..where((t) => t.deleted.equals(0)))
            .get();
    if (rows.isEmpty) return null;

    final byId = <String, ShoppingItemOut>{};
    var sawListCache = false;
    for (final row in rows) {
      if (!row.entityId.startsWith('items:$listId:')) continue;
      sawListCache = true;
      Object? decoded;
      try {
        decoded = jsonDecode(row.payloadJson);
      } catch (_) {
        continue;
      }
      final values = decoded is Map && decoded['items'] is List
          ? decoded['items'] as List
          : decoded is Map && decoded['id'] != null
          ? [decoded]
          : const <Object>[];
      for (final value in values) {
        if (value is! Map || _isDeletedPayload(value)) continue;
        final raw = Map<String, dynamic>.from(value);
        try {
          final parsed = ShoppingItemOut.fromJson(raw);
          if (storeId != null) {
            final hasStore =
                parsed.stores.any((store) => store.id == storeId) ||
                raw['storeId']?.toString() == storeId;
            if (!hasStore) continue;
          }
          byId.putIfAbsent(parsed.id, () => parsed);
        } catch (_) {
          // Skip incomplete rows from older cache payloads.
        }
      }
    }
    if (!sawListCache) return null;
    return byId.values.toList(growable: false);
  }

  bool _isDeletedPayload(Object value) {
    if (value is! Map) return false;
    final deleted = value['deleted'] ?? value['isDeleted'];
    final deletedAt = value['deletedAt'];
    return deleted == true ||
        deleted == 1 ||
        deleted == '1' ||
        deleted == 'true' ||
        (deletedAt is String ? deletedAt.trim().isNotEmpty : deletedAt != null);
  }

  @override
  Future<List<StoreOut>> fetchStores({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStores(cancelToken: cancelToken);
    const id = 'all';
    try {
      final fresh = await _inner.fetchStores(cancelToken: cancelToken);
      await _write(g, _storesType, id, {
        'items': fresh.map((s) => s.toJson()).toList(growable: false),
      });
      return fresh;
    } catch (error, stackTrace) {
      if (!_canServeCached(error)) rethrow;
      final cached = _decodeList(
        await _read(g, _storesType, id),
        StoreOut.fromJson,
      );
      if (cached != null) return cached;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  @override
  Future<StoreOut> fetchStore(String id, {CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStore(id, cancelToken: cancelToken);
    try {
      final fresh = await _inner.fetchStore(id, cancelToken: cancelToken);
      await _write(g, _storeType, id, fresh.toJson());
      return fresh;
    } catch (error, stackTrace) {
      if (!_canServeCached(error)) rethrow;
      final hit = await _read(g, _storeType, id);
      if (hit != null) return StoreOut.fromJson(hit);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  // Mutations bypass the cache, then invalidate its shopping data so an
  // offline fallback never serves the pre-mutation copy (e.g. a deleted list).
  Future<T> _mutate<T>(Future<T> Function() operation) async {
    final result = await operation();
    await invalidateAll();
    return result;
  }

  @override
  Future<ShoppingListOut> createList(
    ShoppingListCreate request, {
    CancelToken? cancelToken,
  }) => _mutate(() => _inner.createList(request, cancelToken: cancelToken));

  @override
  Future<ShoppingListOut> updateList(
    String id,
    ShoppingListUpdate request, {
    CancelToken? cancelToken,
  }) => _mutate(() => _inner.updateList(id, request, cancelToken: cancelToken));

  @override
  Future<void> deleteList(String id, {CancelToken? cancelToken}) =>
      _mutate(() => _inner.deleteList(id, cancelToken: cancelToken));

  @override
  Future<ShoppingListOut> completeList(
    String id, {
    CompleteListRequest? request,
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.completeList(id, request: request, cancelToken: cancelToken),
  );

  @override
  Future<ShoppingListOut> archiveList(String id, {CancelToken? cancelToken}) =>
      _mutate(() => _inner.archiveList(id, cancelToken: cancelToken));

  @override
  Future<ShoppingListOut> unarchiveList(
    String id, {
    CancelToken? cancelToken,
  }) => _mutate(() => _inner.unarchiveList(id, cancelToken: cancelToken));

  @override
  Future<ShoppingListOut> saveAsTemplate(
    String listId, {
    CancelToken? cancelToken,
  }) => _mutate(() => _inner.saveAsTemplate(listId, cancelToken: cancelToken));

  @override
  Future<ShoppingListOut> createFromTemplate(
    String templateId, {
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.createFromTemplate(templateId, cancelToken: cancelToken),
  );

  @override
  Future<ShoppingItemOut> fetchItem(
    String listId,
    String itemId, {
    CancelToken? cancelToken,
  }) => _inner.fetchItem(listId, itemId, cancelToken: cancelToken);

  @override
  Future<ShoppingItemOut> addItem(
    String listId,
    ShoppingItemCreate request, {
    CancelToken? cancelToken,
  }) =>
      _mutate(() => _inner.addItem(listId, request, cancelToken: cancelToken));

  @override
  Future<ShoppingItemOut> updateItem(
    String listId,
    String itemId,
    ShoppingItemUpdate request, {
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.updateItem(listId, itemId, request, cancelToken: cancelToken),
  );

  @override
  Future<void> deleteItem(
    String listId,
    String itemId, {
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.deleteItem(listId, itemId, cancelToken: cancelToken),
  );

  @override
  Future<ShoppingItemOut> toggleItem(
    String listId,
    String itemId, {
    bool? checked,
    int? actualQuantity,
    int? actualPrice,
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.toggleItem(
      listId,
      itemId,
      checked: checked,
      actualQuantity: actualQuantity,
      actualPrice: actualPrice,
      cancelToken: cancelToken,
    ),
  );

  @override
  Future<ShoppingItemOut> moveItem(
    String itemId,
    String targetListId, {
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.moveItem(itemId, targetListId, cancelToken: cancelToken),
  );

  @override
  Future<ShoppingItemOut> uploadItemPhoto(
    String itemId,
    List<int> bytes,
    String filename, {
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.uploadItemPhoto(
      itemId,
      bytes,
      filename,
      cancelToken: cancelToken,
    ),
  );

  @override
  Future<List<int>> fetchItemPhotoBytes(
    String itemId, {
    CancelToken? cancelToken,
  }) => _inner.fetchItemPhotoBytes(itemId, cancelToken: cancelToken);

  @override
  Future<ShoppingItemOut> deleteItemPhoto(
    String itemId, {
    CancelToken? cancelToken,
  }) => _mutate(() => _inner.deleteItemPhoto(itemId, cancelToken: cancelToken));

  @override
  Future<List<ShoppingItemOut>> fetchUnlinkedItems(
    String listId, {
    CancelToken? cancelToken,
  }) => _inner.fetchUnlinkedItems(listId, cancelToken: cancelToken);

  @override
  Future<List<ShoppingItemOut>> fetchNewItems(
    String listId, {
    CancelToken? cancelToken,
  }) => _inner.fetchNewItems(listId, cancelToken: cancelToken);

  @override
  Future<SyncItemsResult> syncItems(
    String listId,
    List<String> itemIds, {
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.syncItems(listId, itemIds, cancelToken: cancelToken),
  );

  @override
  Future<List<ShoppingPriceHistoryOut>> fetchPriceHistory({
    String? foodItemId,
    String? suppliesItemId,
    String? storeId,
    int? limit,
    int? offset,
    CancelToken? cancelToken,
  }) => _inner.fetchPriceHistory(
    foodItemId: foodItemId,
    suppliesItemId: suppliesItemId,
    storeId: storeId,
    limit: limit,
    offset: offset,
    cancelToken: cancelToken,
  );

  @override
  Future<StoreOut> createStore(
    StoreCreate request, {
    CancelToken? cancelToken,
  }) => _mutate(() => _inner.createStore(request, cancelToken: cancelToken));

  @override
  Future<StoreOut> updateStore(
    String id,
    StoreUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _mutate(() => _inner.updateStore(id, request, cancelToken: cancelToken));

  @override
  Future<void> deleteStore(String id, {CancelToken? cancelToken}) =>
      _mutate(() => _inner.deleteStore(id, cancelToken: cancelToken));
}
