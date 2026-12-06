import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../models/shopping_models.dart';
import 'shopping_repository.dart';

/// Cache-aware decorator for [ShoppingRepository].
///
/// Phase 162 / OFFREAD-05: Tier 1 read cache for `shopping`. Reads are
/// network-first: lists are shared by the household, so every load and
/// pull-to-refresh must show what other members changed. The cached copy is
/// served only when the server is unreachable.
///
/// Item writes (add / edit / check / delete) are offline-first: the cached
/// rows are patched at once and the write goes through the outbox
/// (`shopping_item`), so shopping in a store with no server works and syncs
/// later. List and store writes still go straight to the server.
class CachedShoppingRepository implements ShoppingRepository {
  CachedShoppingRepository({
    required ShoppingRepository inner,
    required this.db,
    required this.activeGroupId,
    OutboxController? outbox,
    DateTime Function()? clock,
  }) : _inner = inner,
       _outbox = outbox,
       _clock = clock ?? DateTime.now;

  /// Outbox entity type for queued item writes (see `SyncEngine`).
  static const outboxEntityType = 'shopping_item';

  static const _listsType = 'shopping_lists';
  static const _listType = 'shopping_list';
  static const _itemsType = 'shopping_items';
  static const _storesType = 'shopping_stores';
  static const _storeType = 'shopping_store';

  final ShoppingRepository _inner;
  final OutboxController? _outbox;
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
    try {
      return items
          .whereType<Map<String, dynamic>>()
          .map(fromJson)
          .toList(growable: false);
    } catch (_) {
      return null; // incomplete payload from an older build: try the search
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
    // An empty result is "nothing cached", not "no lists": returning [] would
    // show a fake empty page instead of the retry error.
    return result.isEmpty ? null : result;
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
    if (!sawListCache || byId.isEmpty) return null;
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
  }) async {
    final g = _gid();
    try {
      return await _inner.fetchItem(listId, itemId, cancelToken: cancelToken);
    } catch (error) {
      if (g == null || !_canServeCached(error)) rethrow;
      final cached = await _cachedItem(g, listId, itemId);
      if (cached != null) return cached;
      rethrow;
    }
  }

  // ─── Offline-first item writes ───────────────────────────────────────────

  @override
  Future<ShoppingItemOut> addItem(
    String listId,
    ShoppingItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final outbox = _outbox;
    if (g == null || outbox == null) {
      return _inner.addItem(listId, request, cancelToken: cancelToken);
    }
    final clientId = ClientIdGenerator.generate();
    final record = await outbox.enqueue(
      entityType: outboxEntityType,
      entityId: clientId,
      operation: OutboxOperation.create,
      payload: {'id': clientId, 'listId': listId, 'request': request.toJson()},
    );
    try {
      final created = await outbox.dispatch(
        record,
        () => _inner.addItem(listId, request, cancelToken: cancelToken),
      );
      await _editCachedItems(
        g,
        listId,
        (items, storeId) => storeId == null || _inStore(created, storeId)
            ? [...items, created]
            : items,
      );
      return created;
    } on QueuedOfflineException {
      final placeholder = await _placeholder(g, clientId, request);
      await _editCachedItems(
        g,
        listId,
        (items, storeId) => storeId == null || _inStore(placeholder, storeId)
            ? [...items, placeholder]
            : items,
      );
      return placeholder;
    }
  }

  @override
  Future<ShoppingItemOut> updateItem(
    String listId,
    String itemId,
    ShoppingItemUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final outbox = _outbox;
    final cached = g == null ? null : await _cachedItem(g, listId, itemId);
    if (g == null || outbox == null || cached == null) {
      final fresh = await _inner.updateItem(
        listId,
        itemId,
        request,
        cancelToken: cancelToken,
      );
      if (g != null) await _replaceCachedItem(g, listId, fresh);
      return fresh;
    }
    final optimistic = await _applyUpdate(g, cached, request);
    await _replaceCachedItem(g, listId, optimistic);
    final queueOnly = await _mustQueue(outbox, itemId);
    final record = await outbox.enqueue(
      entityType: outboxEntityType,
      entityId: itemId,
      operation: OutboxOperation.update,
      payload: {
        'id': itemId,
        'listId': listId,
        'kind': 'put',
        'request': request.toJson(),
      },
    );
    if (queueOnly) return optimistic;
    try {
      final fresh = await outbox.dispatch(
        record,
        () => _inner.updateItem(
          listId,
          itemId,
          request,
          cancelToken: cancelToken,
        ),
      );
      await _replaceCachedItem(g, listId, fresh);
      return fresh;
    } on QueuedOfflineException {
      return optimistic;
    } catch (_) {
      await _replaceCachedItem(g, listId, cached);
      rethrow;
    }
  }

  @override
  Future<void> deleteItem(
    String listId,
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final outbox = _outbox;
    if (g == null || outbox == null) {
      return _inner.deleteItem(listId, itemId, cancelToken: cancelToken);
    }
    // Edits queued for an item that is being deleted are moot; an item that
    // never reached the server needs no delete at all.
    final dropped = await outbox.discardPendingForEntity(
      outboxEntityType,
      itemId,
    );
    final cached = await _cachedItem(g, listId, itemId);
    await _editCachedItems(
      g,
      listId,
      (items, _) => items.where((i) => i.id != itemId).toList(growable: false),
    );
    if (ClientIdGenerator.isClientId(itemId) && dropped > 0) return;

    final record = await outbox.enqueue(
      entityType: outboxEntityType,
      entityId: itemId,
      operation: OutboxOperation.delete,
      payload: {'id': itemId, 'listId': listId},
    );
    try {
      await outbox.dispatch(
        record,
        () => _inner.deleteItem(listId, itemId, cancelToken: cancelToken),
      );
    } on QueuedOfflineException {
      return; // the optimistic removal stands until the engine replays it
    } catch (_) {
      if (cached != null) {
        await _editCachedItems(
          g,
          listId,
          (items, storeId) => storeId == null || _inStore(cached, storeId)
              ? [...items, cached]
              : items,
        );
      }
      rethrow;
    }
  }

  @override
  Future<ShoppingItemOut> toggleItem(
    String listId,
    String itemId, {
    bool? checked,
    int? actualQuantity,
    int? actualPrice,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final outbox = _outbox;
    final cached = g == null ? null : await _cachedItem(g, listId, itemId);
    if (g == null || outbox == null || cached == null) {
      final fresh = await _inner.toggleItem(
        listId,
        itemId,
        checked: checked,
        actualQuantity: actualQuantity,
        actualPrice: actualPrice,
        cancelToken: cancelToken,
      );
      if (g != null) await _replaceCachedItem(g, listId, fresh);
      return fresh;
    }
    // Always send an explicit target: a queued write replayed later must not
    // flip whatever state the server has by then.
    final target = checked ?? !cached.checked;
    final optimistic = cached.copyWith(
      checked: target,
      actualQuantity: actualQuantity ?? cached.actualQuantity,
      actualPrice: actualPrice ?? cached.actualPrice,
    );
    await _replaceCachedItem(g, listId, optimistic);
    final queueOnly = await _mustQueue(outbox, itemId);
    final record = await outbox.enqueue(
      entityType: outboxEntityType,
      entityId: itemId,
      operation: OutboxOperation.update,
      payload: {
        'id': itemId,
        'listId': listId,
        'kind': 'toggle',
        'checked': target,
        'actualQuantity': ?actualQuantity,
        'actualPrice': ?actualPrice,
      },
    );
    if (queueOnly) return optimistic;
    try {
      final fresh = await outbox.dispatch(
        record,
        () => _inner.toggleItem(
          listId,
          itemId,
          checked: target,
          actualQuantity: actualQuantity,
          actualPrice: actualPrice,
          cancelToken: cancelToken,
        ),
      );
      await _replaceCachedItem(g, listId, fresh);
      return fresh;
    } on QueuedOfflineException {
      return optimistic;
    } catch (_) {
      await _replaceCachedItem(g, listId, cached);
      rethrow;
    }
  }

  // ─── Cached item helpers ─────────────────────────────────────────────────

  /// An edit must wait in the outbox (no direct call) when the item is still
  /// an offline placeholder (the server would reject its `client-` id) or
  /// when older writes to it are still queued: going out first, it would be
  /// overwritten when those replay.
  static Future<bool> _mustQueue(
    OutboxController outbox,
    String itemId,
  ) async =>
      ClientIdGenerator.isClientId(itemId) ||
      await outbox.hasPendingForEntity(outboxEntityType, itemId);

  static bool _inStore(ShoppingItemOut item, String storeId) =>
      item.stores.any((s) => s.id == storeId);

  /// Cached item rows of [listId]: `items:<listId>:<params>`, one per query
  /// variant (unfiltered, per store).
  Future<List<CachedEntity>> _itemRows(int g, String listId) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(_itemsType))
              ..where((t) => t.deleted.equals(0)))
            .get();
    return rows
        .where((r) => r.entityId.startsWith('items:$listId:'))
        .toList(growable: false);
  }

  Future<ShoppingItemOut?> _cachedItem(
    int g,
    String listId,
    String itemId,
  ) async {
    for (final row in await _itemRows(g, listId)) {
      Object? decoded;
      try {
        decoded = jsonDecode(row.payloadJson);
      } catch (_) {
        continue;
      }
      final items = _decodeList(
        decoded is Map<String, dynamic> ? decoded : null,
        ShoppingItemOut.fromJson,
      );
      final hit = items?.where((i) => i.id == itemId);
      if (hit != null && hit.isNotEmpty) return hit.first;
    }
    return null;
  }

  /// Rewrites every cached item row of [listId] with [edit]. The callback gets
  /// the row's `storeId` filter (null for the unfiltered row).
  Future<void> _editCachedItems(
    int g,
    String listId,
    List<ShoppingItemOut> Function(List<ShoppingItemOut> items, String? storeId)
    edit,
  ) async {
    final prefix = 'items:$listId:';
    for (final row in await _itemRows(g, listId)) {
      Object? decoded;
      try {
        decoded = jsonDecode(row.payloadJson);
      } catch (_) {
        continue;
      }
      final items = _decodeList(
        decoded is Map<String, dynamic> ? decoded : null,
        ShoppingItemOut.fromJson,
      );
      if (items == null) continue;
      final suffix = row.entityId.substring(prefix.length);
      final storeId = suffix.startsWith('storeId=')
          ? suffix.substring('storeId='.length)
          : null;
      await _write(g, _itemsType, row.entityId, {
        'items': edit(
          items,
          storeId,
        ).map((i) => i.toJson()).toList(growable: false),
      });
    }
  }

  /// Swaps the cached copy of [item] (matched by id) in place; rows that do
  /// not hold it are left alone.
  Future<void> _replaceCachedItem(int g, String listId, ShoppingItemOut item) =>
      _editCachedItems(
        g,
        listId,
        (items, _) => [for (final i in items) i.id == item.id ? item : i],
      );

  Future<List<StoreOut>> _cachedStores(int g) async =>
      _decodeList(await _read(g, _storesType, 'all'), StoreOut.fromJson) ??
      const <StoreOut>[];

  Future<List<StoreOut>> _resolveStores(int g, List<String> ids) async {
    if (ids.isEmpty) return const <StoreOut>[];
    final known = {for (final s in await _cachedStores(g)) s.id: s};
    return [for (final id in ids) ?known[id]];
  }

  Future<ShoppingItemOut> _applyUpdate(
    int g,
    ShoppingItemOut item,
    ShoppingItemUpdate request,
  ) async => item.copyWith(
    name: request.name ?? item.name,
    quantity: request.quantity ?? item.quantity,
    unit: request.unit ?? item.unit,
    notes: request.notes ?? item.notes,
    category: request.category ?? item.category,
    estimatedPrice: request.estimatedPrice ?? item.estimatedPrice,
    actualPrice: request.actualPrice ?? item.actualPrice,
    actualQuantity: request.actualQuantity ?? item.actualQuantity,
    stores: request.storeIds == null
        ? item.stores
        : await _resolveStores(g, request.storeIds!),
    updatedAt: _clock(),
  );

  Future<ShoppingItemOut> _placeholder(
    int g,
    String clientId,
    ShoppingItemCreate request,
  ) async {
    final now = _clock();
    return ShoppingItemOut(
      id: clientId,
      name: request.name,
      quantity: request.quantity,
      unit: request.unit,
      checked: false,
      origin: 'manual',
      notes: request.notes,
      category: request.category,
      stores: await _resolveStores(g, request.storeIds),
      estimatedPrice: request.estimatedPrice ?? 0,
      createdAt: now,
      updatedAt: now,
    );
  }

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
