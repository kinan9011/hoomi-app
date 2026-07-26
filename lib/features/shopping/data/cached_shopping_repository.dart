import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/shopping_models.dart';
import 'shopping_repository.dart';

/// Cache-aware decorator for [ShoppingRepository].
///
/// Phase 162 / OFFREAD-05: Tier 1 read-only cache for `shopping`. Mutations
/// fall through to the inner repository.
class CachedShoppingRepository implements ShoppingRepository {
  CachedShoppingRepository({
    required ShoppingRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _listsType = 'shopping_lists';
  static const _listType = 'shopping_list';
  static const _itemsType = 'shopping_items';
  static const _storesType = 'shopping_stores';
  static const _storeType = 'shopping_store';

  final ShoppingRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();
  String _hashParams(Map<String, Object?> p) =>
      p.entries.map((e) => '${e.key}=${e.value}').join('&').hashCode.toString();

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

  Future<void> _write(
    int g,
    String type,
    String id,
    Map<String, dynamic> payload,
  ) async {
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

  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;
    for (final key in _trackedKeys.toList(growable: false)) {
      try {
        final g = _gid();
        if (g == null) continue;
        if (key.startsWith('$_listType:item:$g:')) {
          final id = key.substring('$_listType:item:$g:'.length);
          final fresh = await _inner.fetchList(id);
          await _write(g, _listType, id, fresh.toJson());
        } else if (key.startsWith('$_storeType:item:$g:')) {
          final id = key.substring('$_storeType:item:$g:'.length);
          final fresh = await _inner.fetchStore(id);
          await _write(g, _storeType, id, fresh.toJson());
        }
      } catch (e) {
        printLog('[CachedShoppingRepository] refresh $key failed: $e');
      }
    }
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
    _trackedKeys.clear();
  }

  @override
  Future<List<ShoppingListOut>> fetchLists(
    ShoppingListQuery query, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchLists(query, cancelToken: cancelToken);
    final params = query.toQueryParameters();
    final h = _hashParams({...params, 'cancel': cancelToken?.hashCode});
    final id = 'list:$h';
    final hit = await _read(g, _listsType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(ShoppingListOut.fromJson)
            .toList(growable: false);
      }
      return const <ShoppingListOut>[];
    }

    try {
      final fresh = await _inner.fetchLists(query, cancelToken: cancelToken);
      await _write(g, _listsType, id, {
        'items': fresh.map((l) => l.toJson()).toList(growable: false),
      });
      return fresh;
    } catch (error, stackTrace) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        rethrow;
      }
      final local = await _searchLists(g, query);
      if (local != null) return local;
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
    _trackedKeys.add('$_listType:item:$g:$id');
    final hit = await _read(g, _listType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshList(capturedG, capturedId));
      return ShoppingListOut.fromJson(hit);
    }
    final fresh = await _inner.fetchList(id, cancelToken: cancelToken);
    await _write(g, _listType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshList(int g, String id) async {
    try {
      final fresh = await _inner.fetchList(id);
      await _write(g, _listType, id, fresh.toJson());
    } catch (e) {
      printLog('[CachedShoppingRepository] refresh list $id failed: $e');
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
    final h = _hashParams({
      'storeId': storeId,
      'cancel': cancelToken?.hashCode,
    });
    final id = 'items:$listId:$h';
    final hit = await _read(g, _itemsType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(ShoppingItemOut.fromJson)
            .toList(growable: false);
      }
      return const <ShoppingItemOut>[];
    }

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
      if (error is DioException && error.type == DioExceptionType.cancel) {
        rethrow;
      }
      final local = await _searchShoppingItems(g, listId, storeId);
      if (local != null) return local;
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
    final hit = await _read(g, _storesType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(StoreOut.fromJson)
            .toList(growable: false);
      }
      return const <StoreOut>[];
    }
    final fresh = await _inner.fetchStores(cancelToken: cancelToken);
    await _write(g, _storesType, id, {
      'items': fresh.map((s) => s.toJson()).toList(growable: false),
    });
    return fresh;
  }

  @override
  Future<StoreOut> fetchStore(String id, {CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStore(id, cancelToken: cancelToken);
    _trackedKeys.add('$_storeType:item:$g:$id');
    final hit = await _read(g, _storeType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshStore(capturedG, capturedId));
      return StoreOut.fromJson(hit);
    }
    final fresh = await _inner.fetchStore(id, cancelToken: cancelToken);
    await _write(g, _storeType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshStore(int g, String id) async {
    try {
      final fresh = await _inner.fetchStore(id);
      await _write(g, _storeType, id, fresh.toJson());
    } catch (e) {
      printLog('[CachedShoppingRepository] refresh store $id failed: $e');
    }
  }

  // Mutations bypass the cache, then invalidate its shopping data. Controllers
  // reload after a successful mutation, so leaving the old read cache intact
  // makes that reload return stale data until the page is recreated.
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
    int? actualQuantity,
    int? actualPrice,
    CancelToken? cancelToken,
  }) => _mutate(
    () => _inner.toggleItem(
      listId,
      itemId,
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
  Future<void> syncItems(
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
