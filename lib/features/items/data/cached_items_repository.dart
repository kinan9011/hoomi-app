// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show StringExpressionOperators;

import '../../../core/api/app_exception.dart';
import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_guard.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../../locations/data/items_sort.dart';
import '../models/item_collection_match.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

/// Cache-aware decorator that wraps [ItemsRepository] with a Drift-backed
/// per-group read cache.
///
/// - Reads are network-first: a successful fetch is returned and written
///   through to the cache. The cached copy (or, for lists, a local search
///   over cached rows) is served only when the device is known to be offline
///   or the request got no usable response (no connection / 5xx). Serving
///   the cache first left lists, lending, maintenance and condition history
///   stale after every write, with no refresh for list queries at all.
/// - Mutations enqueue to the outbox and dispatch immediately; only a
///   request that never reached the server stays queued for the sync engine.
/// - Binary endpoints (QR, label) and search-live lookups skip the cache.
class CachedItemsRepository implements ItemsRepository {
  CachedItemsRepository({
    required ItemsRepository inner,
    required this.db,
    required this.activeGroupId,
    OutboxController? outbox,
    LocalMutationEvent? localMutationBus,
    PendingSyncRegistry? pendingSyncRegistry,
    PendingSyncGuard? pendingSyncGuard,
    DateTime Function()? clock,
    bool Function()? isOnline,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _outbox = outbox,
       _localMutationBus = localMutationBus,
       _pendingSyncRegistry = pendingSyncRegistry,
       _pendingSyncGuard = pendingSyncGuard,
       _clock = clock ?? DateTime.now,
       _isOnline = isOnline ?? _alwaysOnline,
       _refreshCooldown = refreshCooldown;

  static bool _alwaysOnline() => true;

  /// True when [error] means "no usable response from the server", so the
  /// cached copy is the best available answer. 4xx answers are real answers
  /// (deleted, forbidden, invalid) and are rethrown.
  static bool canServeCache(Object error) {
    if (error is NetworkException || error is ServerException) return true;
    if (error is DioException) {
      if (error.type == DioExceptionType.cancel) return false;
      final status = error.response?.statusCode;
      return status == null || status >= 500;
    }
    return false;
  }

  static const _entityType = 'item';

  final ItemsRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final OutboxController? _outbox;
  final LocalMutationEvent? _localMutationBus;
  final PendingSyncRegistry? _pendingSyncRegistry;
  final PendingSyncGuard? _pendingSyncGuard;
  final DateTime Function() _clock;
  final bool Function() _isOnline;
  final Duration _refreshCooldown;

  /// Cache keys the decorator has touched since construction or the last
  /// background refresh. Each read appends its key. The background refresh
  /// iterates this set to decide what to re-fetch.
  final Set<String> _trackedKeys = <String>{};

  DateTime? _lastRefreshAt;

  /// Resolve group_id from the active group provider. Returns null when no
  /// group is selected (early-return to the network).
  int? _groupId() => activeGroupId();

  String _itemsListKey(int groupId, ItemsQuery query) {
    final params = query.toQueryParameters();
    final stable = params.entries.map((e) => '${e.key}=${e.value}').join('&');
    // FNV-1a, not String.hashCode: the key is persisted, so it must be the
    // same in the next app run for offline reads to find the row.
    return 'items:list:$groupId:${groupIdHash(stable)}';
  }

  String _itemsDetailKey(int groupId, String id) => 'items:detail:$groupId:$id';

  String _itemsPathKey(int groupId, String id) => 'items:path:$groupId:$id';

  String _itemsLendingKey(int groupId, String id) =>
      'items:lending:$groupId:$id';

  String _itemsConditionKey(int groupId, String id) =>
      'items:condition:$groupId:$id';

  String _itemsMaintenanceKey(int groupId, String id) =>
      'items:maintenance:$groupId:$id';

  String _itemsAssetKey(int groupId, String assetId) =>
      'items:asset:$groupId:$assetId';

  String _itemsAssetPageKey(int groupId, String assetId) =>
      'items:asset-page:$groupId:$assetId';

  String _itemsTrashKey(int groupId) => 'items:trash:$groupId';

  String _itemsLendingActiveKey(int groupId) => 'items:lending-active:$groupId';

  Future<String?> _readJson(int groupId, String entityId) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_entityType))
      ..where((t) => t.entityId.equals(entityId))
      ..where((t) => t.deleted.equals(0));
    final row = await query.getSingleOrNull();
    return row?.payloadJson;
  }

  /// Snapshot of the cached item the resolver compares against the live
  /// server version. `null` when the row is locally-new (the user just
  /// created it and the server has never seen the id) or absent from
  /// the cache. The engine falls back to the D-04 server path when the
  /// baseline is `null` (CONFLICT-01, D-01, D-04).
  Future<({DateTime? updatedAt, bool deleted, int? version})> _readBaseline(
    int? groupId,
    String entityId,
  ) async {
    if (groupId == null) {
      return (updatedAt: null, deleted: false, version: null);
    }
    final raw = await _readJson(groupId, entityId);
    if (raw == null) return (updatedAt: null, deleted: false, version: null);
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return (updatedAt: null, deleted: false, version: null);
      }
      final updated = decoded['updatedAt'];
      final DateTime? updatedAt = updated is String
          ? DateTime.tryParse(updated)?.toUtc()
          : updated is int
          ? DateTime.fromMillisecondsSinceEpoch(updated, isUtc: true)
          : null;
      final deleted = decoded['deleted'] == true;
      final version = decoded['version'];
      return (
        updatedAt: updatedAt,
        deleted: deleted,
        version: version is num ? version.toInt() : null,
      );
    } catch (_) {
      return (updatedAt: null, deleted: false, version: null);
    }
  }

  Future<void> _writeJson(
    int groupId,
    String entityId,
    String payloadJson,
  ) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$_entityType:$entityId',
            groupId: groupId,
            entityType: _entityType,
            entityId: entityId,
            payloadJson: payloadJson,
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _deleteCached(int groupId, String entityId) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType))
          ..where((t) => t.entityId.equals(entityId)))
        .go();
  }

  void _track(String key) {
    _trackedKeys.add(key);
  }

  /// Re-fetch every tracked cache key from the network and overwrite the
  /// cache row. Honours [_refreshCooldown] to avoid stampedes.
  ///
  /// Designed to be called from [scheduleMicrotask] so it never blocks the
  /// caller. Network failures are logged and swallowed — the next refresh
  /// will retry.
  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) {
      return;
    }
    _lastRefreshAt = now;

    final keys = _trackedKeys.toList(growable: false);
    for (final key in keys) {
      try {
        await _refreshKey(key);
      } catch (e) {
        printLog('[CachedItemsRepository] refresh $key failed: $e');
      }
    }
  }

  Future<void> _refreshKey(String key) async {
    final groupId = _groupId();
    if (groupId == null) return;

    // items:list:{groupId}:{queryHash}
    if (key.startsWith('items:list:$groupId:')) {
      // Cannot reconstruct the query from the hash alone — skip. The next
      // user-facing read will hit cache and re-trigger.
      return;
    }

    // items:detail:{groupId}:{id}
    if (key.startsWith('items:detail:$groupId:')) {
      final id = key.substring('items:detail:$groupId:'.length);
      final detail = await _inner.fetchItem(id);
      await _writeJson(groupId, id, _encodeItemDetail(detail));
      return;
    }
  }

  /// Drop the cache row for a specific item id (called by the WebSocket
  /// invalidation flow in [items_controller] via `ref.invalidateSelf`).
  Future<void> invalidateItem(String id) async {
    final groupId = _groupId();
    if (groupId == null) return;
    await _deleteCached(groupId, id);
  }

  /// Drop every cache row for the current group. Called after a group
  /// switch (the groupId changes, so the rows are invisible anyway, but we
  /// clear them to free space).
  Future<void> invalidateAllItems() async {
    final groupId = _groupId();
    if (groupId == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType)))
        .go();
    _trackedKeys.clear();
  }

  // ─── Cached read methods (network-first) ─────────────────────────────

  /// Fetches from the network and writes through to the cache row
  /// [entityId]. Serves the cached copy (then [offlineFallback]) only when
  /// offline or when the request got no usable response.
  Future<T> _networkFirst<T>({
    required int groupId,
    required String entityId,
    required Future<T> Function() fetch,
    required String? Function(T value) encode,
    required T Function(String json) decode,
    Future<T?> Function()? offlineFallback,
  }) async {
    if (!_isOnline()) {
      final cached = await _decodeCached(groupId, entityId, decode);
      if (cached != null) return cached;
      final local = await offlineFallback?.call();
      if (local != null) return local;
    }

    try {
      final fresh = await fetch();
      final payload = encode(fresh);
      if (payload != null) await _safeWrite(groupId, entityId, payload);
      return fresh;
    } catch (error, stackTrace) {
      if (!canServeCache(error)) rethrow;
      final cached =
          await _decodeCached(groupId, entityId, decode) ??
          await offlineFallback?.call();
      if (cached != null) {
        printLog(
          '[CachedItemsRepository] $entityId read failed, serving cache: '
          '$error',
        );
        return cached;
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<T?> _decodeCached<T>(
    int groupId,
    String entityId,
    T Function(String json) decode,
  ) async {
    try {
      final raw = await _readJson(groupId, entityId);
      return raw == null ? null : decode(raw);
    } catch (e) {
      // A row written by an older model version must not fail the read.
      printLog('[CachedItemsRepository] unreadable cache row $entityId: $e');
      return null;
    }
  }

  /// Cache writes are best-effort: a full disk must not fail a good fetch.
  Future<void> _safeWrite(int groupId, String entityId, String json) async {
    try {
      await _writeJson(groupId, entityId, json);
    } catch (e) {
      printLog('[CachedItemsRepository] cache write $entityId failed: $e');
    }
  }

  @override
  Future<ItemsPage> fetchItems(
    ItemsQuery query, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchItems(query, cancelToken: cancelToken);
    }
    final key = _itemsListKey(groupId, query);
    _track(key);
    return _networkFirst(
      groupId: groupId,
      entityId: key,
      fetch: () => _inner.fetchItems(query, cancelToken: cancelToken),
      encode: _encodeItemsPage,
      decode: (json) => ItemsPage.fromJson(_decodeMap(json)),
      offlineFallback: () => _searchItems(groupId, query),
    );
  }

  @override
  Future<ItemDetail> fetchItem(String id, {CancelToken? cancelToken}) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchItem(id, cancelToken: cancelToken);
    }
    _track(_itemsDetailKey(groupId, id));
    return _networkFirst(
      groupId: groupId,
      entityId: id,
      fetch: () => _inner.fetchItem(id, cancelToken: cancelToken),
      encode: _encodeItemDetail,
      decode: (json) => ItemDetail.fromJson(_decodeMap(json)),
    );
  }

  @override
  Future<List<ItemPathEntry>> fetchItemPath(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchItemPath(id, cancelToken: cancelToken);
    }
    _track(_itemsPathKey(groupId, id));
    return _networkFirst(
      groupId: groupId,
      entityId: 'path:$id',
      fetch: () => _inner.fetchItemPath(id, cancelToken: cancelToken),
      encode: _encodePathList,
      decode: _decodePathList,
    );
  }

  @override
  Future<List<LendingRecord>> fetchLendingRecords(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchLendingRecords(itemId, cancelToken: cancelToken);
    }
    _track(_itemsLendingKey(groupId, itemId));
    return _networkFirst(
      groupId: groupId,
      entityId: 'lending:$itemId',
      fetch: () => _inner.fetchLendingRecords(itemId, cancelToken: cancelToken),
      encode: _encodeLendingList,
      decode: _decodeLendingList,
    );
  }

  @override
  Future<List<ConditionEntry>> fetchConditionEntries(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchConditionEntries(itemId, cancelToken: cancelToken);
    }
    _track(_itemsConditionKey(groupId, itemId));
    return _networkFirst(
      groupId: groupId,
      entityId: 'condition:$itemId',
      fetch: () =>
          _inner.fetchConditionEntries(itemId, cancelToken: cancelToken),
      encode: _encodeConditionList,
      decode: _decodeConditionList,
    );
  }

  @override
  Future<List<MaintenanceEntrySummary>> fetchItemMaintenance(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchItemMaintenance(id, cancelToken: cancelToken);
    }
    _track(_itemsMaintenanceKey(groupId, id));
    return _networkFirst(
      groupId: groupId,
      entityId: 'maintenance:$id',
      fetch: () => _inner.fetchItemMaintenance(id, cancelToken: cancelToken),
      encode: _encodeMaintenanceList,
      decode: _decodeMaintenanceList,
    );
  }

  @override
  Future<ItemSummary?> getItemByAssetId(
    String assetId, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.getItemByAssetId(assetId, cancelToken: cancelToken);
    }
    _track(_itemsAssetKey(groupId, assetId));
    return _networkFirst<ItemSummary?>(
      groupId: groupId,
      entityId: 'asset:$assetId',
      fetch: () => _inner.getItemByAssetId(assetId, cancelToken: cancelToken),
      encode: (summary) => summary == null ? null : _encodeSummary(summary),
      decode: _decodeSummary,
    );
  }

  // Cross-collection lookups are never cached: they answer "where is it now".
  @override
  Future<List<ItemCollectionMatch>> locateItem(
    String id, {
    CancelToken? cancelToken,
  }) => _inner.locateItem(id, cancelToken: cancelToken);

  @override
  Future<List<ItemCollectionMatch>> locateAsset(
    String assetId, {
    CancelToken? cancelToken,
  }) => _inner.locateAsset(assetId, cancelToken: cancelToken);

  @override
  Future<ItemsPage> fetchItemsByAssetId(
    String assetId, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchItemsByAssetId(assetId, cancelToken: cancelToken);
    }
    _track(_itemsAssetPageKey(groupId, assetId));
    return _networkFirst(
      groupId: groupId,
      entityId: 'asset-page:$assetId',
      fetch: () =>
          _inner.fetchItemsByAssetId(assetId, cancelToken: cancelToken),
      encode: _encodeItemsPage,
      decode: (json) => ItemsPage.fromJson(_decodeMap(json)),
    );
  }

  @override
  Future<TrashItemsResult> fetchTrashItems({CancelToken? cancelToken}) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchTrashItems(cancelToken: cancelToken);
    }
    _track(_itemsTrashKey(groupId));
    return _networkFirst(
      groupId: groupId,
      entityId: 'trash',
      fetch: () => _inner.fetchTrashItems(cancelToken: cancelToken),
      encode: _encodeTrash,
      decode: (json) => TrashItemsResult.fromJson(_decodeMap(json)),
    );
  }

  @override
  Future<ActiveLendingResponse> fetchActiveLendingCount({
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchActiveLendingCount(cancelToken: cancelToken);
    }
    _track(_itemsLendingActiveKey(groupId));
    return _networkFirst(
      groupId: groupId,
      entityId: 'lending-active',
      fetch: () => _inner.fetchActiveLendingCount(cancelToken: cancelToken),
      encode: _encodeActiveLending,
      decode: (json) => ActiveLendingResponse.fromJson(_decodeMap(json)),
    );
  }

  // ─── Mutations + non-cached reads: pass through to _inner ────────────

  @override
  Future<BulkEditResult> bulkEdit(
    BulkEditRequest request, {
    CancelToken? cancelToken,
  }) => _inner.bulkEdit(request, cancelToken: cancelToken);

  /// Creates the item on the server and returns the server row. Only when
  /// the request never reached the server (offline) does it return an
  /// optimistic `client-` placeholder whose outbox row the sync engine
  /// replays later.
  ///
  /// The old fire-and-forget POST always returned the placeholder, even
  /// online — so the form's follow-up media upload and PUT targeted a
  /// `client-` id the server rejects (400), and a 409 duplicate warning or a
  /// 422 was swallowed while the row stayed pending forever.
  @override
  Future<ItemSummary> createItem(
    ItemCreateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.createItem(request, cancelToken: cancelToken);
    }

    final clientId = ClientIdGenerator.generate();
    final groupId = _groupId();

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: clientId,
      operation: OutboxOperation.create,
      payload: {'id': clientId, 'request': request.toJson()},
    );

    final ItemSummary created;
    try {
      // dispatch() marks the clientId in flight (so SyncEngine.flushOutbox
      // cannot POST it a second time — F-004), marks the row synced on
      // success, and discards it on a server rejection.
      created = await outbox.dispatch(
        record,
        () => _inner.createItem(request, cancelToken: cancelToken),
      );
    } on QueuedOfflineException {
      return _queueOfflineCreate(groupId, clientId, request);
    }

    if (groupId != null) {
      await _safeWrite(groupId, created.id, _encodeSummary(created));
    }
    _fireLocalMutation(groupId, OutboxOperation.create, created.id);
    return created;
  }

  /// Offline create: an optimistic cache row keyed by [clientId] so lists
  /// and the detail screen show the item until the sync engine replays the
  /// still-pending outbox row (and swaps the row for the server one).
  Future<ItemSummary> _queueOfflineCreate(
    int? groupId,
    String clientId,
    ItemCreateRequest request,
  ) async {
    final now = _clock();
    final placeholder = ItemSummary(
      id: clientId,
      assetId: '',
      name: request.name,
      description: request.description.isEmpty ? null : request.description,
      quantity: request.quantity,
      createdAt: now,
      updatedAt: now,
      itemType: request.itemType.isEmpty ? null : request.itemType,
      condition: request.condition.isEmpty ? null : request.condition,
      barcode: request.barcode,
    );
    if (groupId != null) {
      await _safeWrite(
        groupId,
        clientId,
        _jsonCodec.encode({
          ...placeholder.toJson(),
          'locationId': request.locationId,
          if (request.parentId != null) 'parentId': request.parentId,
        }),
      );
    }
    _pendingSyncRegistry?.markPending(clientId);
    _fireLocalMutation(groupId, OutboxOperation.create, clientId);
    return placeholder;
  }

  @override
  Future<ItemDetail> updateItem(
    String id,
    ItemUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.updateItem(id, request, cancelToken: cancelToken);
    }

    final groupId = _groupId();
    final baseline = await _readBaseline(groupId, id);
    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.update,
      // A replay can't ask the user about a duplicate-name 409, so the
      // queued copy always skips the check; the live call below doesn't.
      payload: {
        'id': id,
        'kind': 'put',
        'request': request.copyWith(skipDuplicateCheck: true).toJson(),
      },
      baselineUpdatedAt: baseline.updatedAt,
      baselineDeleted: baseline.deleted,
      baselineVersion: baseline.version,
    );
    return _dispatchUpdate(
      record,
      groupId,
      id,
      () => _inner.updateItem(id, request, cancelToken: cancelToken),
    );
  }

  @override
  Future<ItemDetail> patchItem(
    String id,
    ItemPatchRequest request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.patchItem(id, request, cancelToken: cancelToken);
    }

    final groupId = _groupId();
    final baseline = await _readBaseline(groupId, id);
    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.update,
      payload: {'id': id, 'kind': 'patch', 'request': request.toJson()},
      baselineUpdatedAt: baseline.updatedAt,
      baselineDeleted: baseline.deleted,
      baselineVersion: baseline.version,
    );
    return _dispatchUpdate(
      record,
      groupId,
      id,
      () => _inner.patchItem(id, request, cancelToken: cancelToken),
    );
  }

  /// Dispatches a queued update. Listeners are told only once the server
  /// has the change (or it is queued offline) — firing before the request
  /// made them re-fetch the old row. The server response is written through
  /// so the detail cache never serves the pre-edit item.
  Future<ItemDetail> _dispatchUpdate(
    OutboxRecord record,
    int? groupId,
    String id,
    Future<ItemDetail> Function() call,
  ) async {
    try {
      final result = await _outbox!.dispatch(record, call);
      if (groupId != null) {
        await _safeWrite(groupId, result.id, _encodeItemDetail(result));
      }
      return result;
    } finally {
      _fireLocalMutation(groupId, OutboxOperation.update, id);
    }
  }

  @override
  Future<void> deleteItem(String id, {CancelToken? cancelToken}) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.deleteItem(id, cancelToken: cancelToken);
    }

    final groupId = _groupId();
    // Capture the baseline BEFORE deleting the cache row so the resolver
    // sees the same server `updatedAt` the user just looked at.
    final baseline = await _readBaseline(groupId, id);
    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.delete,
      payload: {'id': id},
      baselineUpdatedAt: baseline.updatedAt,
      baselineDeleted: baseline.deleted,
      baselineVersion: baseline.version,
    );

    if (groupId != null) {
      await _deleteCached(groupId, id);
    }
    _pendingSyncRegistry?.clear(id);
    _fireLocalMutation(groupId, OutboxOperation.delete, id);

    await outbox.dispatch(
      record,
      () => _inner.deleteItem(id, cancelToken: cancelToken),
    );
  }

  void _fireLocalMutation(int? groupId, OutboxOperation op, String entityId) {
    final bus = _localMutationBus;
    if (bus == null || groupId == null) return;
    bus.groupId = groupId;
    bus.entityType = _entityType;
    bus.operation = op.value;
    bus.entityId = entityId;
    bus.emit();
  }

  @override
  Future<ItemDetail> duplicateItem(
    String id,
    ItemDuplicateRequest request, {
    CancelToken? cancelToken,
  }) => _inner.duplicateItem(id, request, cancelToken: cancelToken);

  @override
  Future<void> saveAsTemplate(String itemId, {CancelToken? cancelToken}) =>
      _inner.saveAsTemplate(itemId, cancelToken: cancelToken);

  @override
  Future<Uint8List> fetchItemQrCode(String id, {CancelToken? cancelToken}) {
    _pendingSyncGuard?.assertReady(id);
    return _inner.fetchItemQrCode(id, cancelToken: cancelToken);
  }

  @override
  Future<Uint8List> fetchAssetLabel(
    String assetId, {
    bool print = false,
    CancelToken? cancelToken,
  }) {
    _pendingSyncGuard?.assertReady(assetId);
    return _inner.fetchAssetLabel(
      assetId,
      print: print,
      cancelToken: cancelToken,
    );
  }

  @override
  Future<Uint8List> fetchQrCode(String data, {CancelToken? cancelToken}) {
    _pendingSyncGuard?.assertReady(data);
    return _inner.fetchQrCode(data, cancelToken: cancelToken);
  }

  /// True when the entity id is either a `client-` placeholder or is in
  /// the pending-sync registry. UI uses this to grey out QR / print /
  /// share buttons.
  bool isBlocked(String entityId) {
    final guard = _pendingSyncGuard;
    if (guard == null) return ClientIdGenerator.isClientId(entityId);
    return guard.isPending(entityId);
  }

  @override
  Future<ItemDetail> uploadAttachment(
    String itemId,
    ItemMediaUploadDraft draft, {
    CancelToken? cancelToken,
  }) => _inner.uploadAttachment(itemId, draft, cancelToken: cancelToken);

  @override
  Future<ItemDetail> updateAttachment(
    String itemId,
    String attachmentId,
    ItemAttachmentUpdateRequest request, {
    CancelToken? cancelToken,
  }) => _inner.updateAttachment(
    itemId,
    attachmentId,
    request,
    cancelToken: cancelToken,
  );

  @override
  Future<void> deleteAttachment(
    String itemId,
    String attachmentId, {
    CancelToken? cancelToken,
  }) => _inner.deleteAttachment(itemId, attachmentId, cancelToken: cancelToken);

  @override
  Future<OcrReceiptResult> ocrReceipt(
    String itemId,
    String attachmentId, {
    CancelToken? cancelToken,
  }) => _inner.ocrReceipt(itemId, attachmentId, cancelToken: cancelToken);

  @override
  Future<int> importItems(File csvFile, {CancelToken? cancelToken}) =>
      _inner.importItems(csvFile, cancelToken: cancelToken);

  @override
  Future<Uint8List> exportItems({
    List<String>? itemIds,
    CancelToken? cancelToken,
  }) => _inner.exportItems(itemIds: itemIds, cancelToken: cancelToken);

  @override
  Future<List<String>> fetchCustomFieldNames({CancelToken? cancelToken}) =>
      _inner.fetchCustomFieldNames(cancelToken: cancelToken);

  @override
  Future<List<String>> fetchCustomFieldValues(
    String field, {
    CancelToken? cancelToken,
  }) => _inner.fetchCustomFieldValues(field, cancelToken: cancelToken);

  @override
  Future<LendingRecord> createLendingRecord(
    String itemId,
    LendingRecordCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createLendingRecord(itemId, request, cancelToken: cancelToken);

  @override
  Future<LendingRecord> markLendingReturned(
    String recordId,
    LendingReturnBody body, {
    CancelToken? cancelToken,
  }) => _inner.markLendingReturned(recordId, body, cancelToken: cancelToken);

  @override
  Future<void> deleteLendingRecord(
    String recordId, {
    CancelToken? cancelToken,
  }) => _inner.deleteLendingRecord(recordId, cancelToken: cancelToken);

  @override
  Future<ActivityLogPage> fetchActivity(
    String itemId, {
    int page = 1,
    int pageSize = 25,
    String? eventType,
    CancelToken? cancelToken,
  }) => _inner.fetchActivity(
    itemId,
    page: page,
    pageSize: pageSize,
    eventType: eventType,
    cancelToken: cancelToken,
  );

  // ─── Maintenance (outbox): the item tab's form works offline ────────
  // Rows use the maintenance module's entity type, so the SyncEngine replays
  // them through the same endpoints (`create` posts to the item).

  static const _maintenanceEntityType = 'maintenance_entry';

  @override
  Future<MaintenanceEntrySummary> createMaintenanceEntry(
    String itemId,
    MaintenanceEntryCreate request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.createMaintenanceEntry(
        itemId,
        request,
        cancelToken: cancelToken,
      );
    }
    // ponytail: no optimistic row — a placeholder id could be edited or
    // deleted before the server assigns the real one. It shows after sync.
    final record = await outbox.enqueue(
      entityType: _maintenanceEntityType,
      entityId: 'new:$itemId:${_clock().microsecondsSinceEpoch}',
      operation: OutboxOperation.create,
      payload: {'itemId': itemId, 'request': request.toJson()},
    );
    return outbox.dispatch(
      record,
      () => _inner.createMaintenanceEntry(
        itemId,
        request,
        cancelToken: cancelToken,
      ),
    );
  }

  @override
  Future<MaintenanceEntrySummary> updateMaintenanceEntry(
    String entryId,
    MaintenanceEntryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.updateMaintenanceEntry(
        entryId,
        request,
        cancelToken: cancelToken,
      );
    }
    final groupId = _groupId();
    final baselineVersion = await _cachedMaintenanceVersion(groupId, entryId);
    if (groupId != null) {
      await _patchCachedMaintenance(
        groupId,
        entryId,
        (e) => e.copyWith(
          name: request.name,
          scheduledDate: request.scheduledDate,
          completedDate: request.completedDate,
          cost: request.cost,
          description: request.description,
          recurringIntervalDays: request.recurringIntervalDays,
        ),
      );
    }
    final record = await outbox.enqueue(
      entityType: _maintenanceEntityType,
      entityId: entryId,
      operation: OutboxOperation.update,
      payload: {
        'id': entryId,
        'kind': 'put',
        'name': request.name,
        'request': request.toJson(),
      },
      baselineVersion: baselineVersion,
    );
    _pendingSyncRegistry?.markPending(entryId);
    final saved = await outbox.dispatch(
      record,
      () => _inner.updateMaintenanceEntry(
        entryId,
        request,
        cancelToken: cancelToken,
      ),
    );
    // The entries live inside cached item lists, not rows of their own:
    // refresh the version there or the next edit would conflict with this one.
    if (groupId != null && saved.version != null) {
      await _patchCachedMaintenance(
        groupId,
        entryId,
        (e) => e.copyWith(version: saved.version),
      );
    }
    return saved;
  }

  @override
  Future<void> deleteMaintenanceEntry(
    String entryId, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    if (outbox == null) {
      return _inner.deleteMaintenanceEntry(entryId, cancelToken: cancelToken);
    }
    final groupId = _groupId();
    final record = await outbox.enqueue(
      entityType: _maintenanceEntityType,
      entityId: entryId,
      operation: OutboxOperation.delete,
      payload: {'id': entryId},
      baselineVersion: await _cachedMaintenanceVersion(groupId, entryId),
    );
    if (groupId != null) {
      await _patchCachedMaintenance(groupId, entryId, (_) => null);
    }
    _pendingSyncRegistry?.clear(entryId);
    await outbox.dispatch(
      record,
      () => _inner.deleteMaintenanceEntry(entryId, cancelToken: cancelToken),
    );
  }

  /// Server `version` of maintenance entry [entryId] in the cached item
  /// maintenance lists; null when unknown (no `If-Match` is sent then).
  Future<int?> _cachedMaintenanceVersion(int? groupId, String entryId) async {
    if (groupId == null) return null;
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_entityType))
              ..where((t) => t.entityId.like('maintenance:%'))
              ..where((t) => t.deleted.equals(0)))
            .get();
    for (final row in rows) {
      try {
        for (final e in _decodeMaintenanceList(row.payloadJson)) {
          if (e.id == entryId) return e.version;
        }
      } catch (_) {
        continue;
      }
    }
    return null;
  }

  /// Applies [change] to [entryId] in every cached item maintenance list of
  /// [groupId]; a null result removes it.
  Future<void> _patchCachedMaintenance(
    int groupId,
    String entryId,
    MaintenanceEntrySummary? Function(MaintenanceEntrySummary) change,
  ) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_entityType))
              ..where((t) => t.entityId.like('maintenance:%'))
              ..where((t) => t.deleted.equals(0)))
            .get();
    for (final row in rows) {
      final List<MaintenanceEntrySummary> entries;
      try {
        entries = _decodeMaintenanceList(row.payloadJson);
      } catch (_) {
        continue;
      }
      if (!entries.any((e) => e.id == entryId)) continue;
      final patched = [
        for (final e in entries)
          if (e.id != entryId) e else ?change(e),
      ];
      await _writeJson(groupId, row.entityId, _encodeMaintenanceList(patched));
    }
  }

  @override
  Future<Response<List<int>>> downloadAttachment(
    String itemId,
    String attachmentId, {
    CancelToken? cancelToken,
  }) =>
      _inner.downloadAttachment(itemId, attachmentId, cancelToken: cancelToken);

  @override
  Future<List<BarcodeProduct>> searchFromBarcode(
    String data, {
    CancelToken? cancelToken,
  }) => _inner.searchFromBarcode(data, cancelToken: cancelToken);

  @override
  Future<void> permanentlyDeleteTrashItem(
    String id, {
    CancelToken? cancelToken,
  }) => _inner.permanentlyDeleteTrashItem(id, cancelToken: cancelToken);

  @override
  Future<void> restoreTrashItem(String id, {CancelToken? cancelToken}) =>
      _inner.restoreTrashItem(id, cancelToken: cancelToken);

  @override
  Future<int> purgeTrash({CancelToken? cancelToken}) =>
      _inner.purgeTrash(cancelToken: cancelToken);

  Future<ItemsPage?> _searchItems(int groupId, ItemsQuery query) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_entityType))
              ..where((t) => t.deleted.equals(0)))
            .get();
    if (rows.isEmpty) return null;

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final byId = <String, ({ItemSummary item, Map<String, dynamic> raw})>{};
    for (final row in rows) {
      Object? decoded;
      try {
        decoded = _jsonCodec.decode(row.payloadJson);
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
          final parsed = ItemSummary.fromJson(raw);
          byId.putIfAbsent(parsed.id, () => (item: parsed, raw: raw));
        } catch (_) {
          // A partial detail/list payload is not a usable list row.
        }
      }
    }

    var filtered = byId.values
        .where((candidate) => _matchesItem(candidate, query))
        .toList(growable: false);
    if (query.sort == ItemsSort.newest || query.sort == ItemsSort.updated) {
      filtered = [...filtered]
        ..sort((a, b) {
          final comparison = query.sort == ItemsSort.newest
              ? b.item.createdAt.compareTo(a.item.createdAt)
              : b.item.updatedAt.compareTo(a.item.updatedAt);
          return comparison == 0 ? a.item.id.compareTo(b.item.id) : comparison;
        });
    } else {
      final sorted = sortItemsClient(
        filtered.map((candidate) => candidate.item).toList(growable: false),
        query.sort,
      );
      final candidatesById = {
        for (final candidate in filtered) candidate.item.id: candidate,
      };
      filtered = sorted
          .map((item) => candidatesById[item.id]!)
          .toList(growable: false);
    }

    final page = query.page < 1 ? 1 : query.page;
    final pageSize = query.pageSize < 1 ? 1 : query.pageSize;
    final start = ((page - 1) * pageSize).clamp(0, filtered.length).toInt();
    final end = (start + pageSize).clamp(start, filtered.length).toInt();
    return ItemsPage(
      page: page,
      pageSize: pageSize,
      total: filtered.length,
      items: filtered
          .sublist(start, end)
          .map((candidate) => candidate.item)
          .toList(growable: false),
    );
  }

  bool _matchesItem(
    ({ItemSummary item, Map<String, dynamic> raw}) candidate,
    ItemsQuery query,
  ) {
    final item = candidate.item;
    final raw = candidate.raw;
    if (!query.includeArchived && item.archived) return false;

    final search = query.search.trim().toLowerCase();
    if (search.isNotEmpty) {
      final locationName = item.location?.name ?? '';
      final tagNames = item.tags.map((tag) => tag.name).join(' ');
      final searchable = <Object?>[
        item.name,
        item.assetId,
        item.description,
        item.barcode,
        item.itemType,
        item.condition,
        locationName,
        tagNames,
        raw['serialNumber'],
        raw['modelNumber'],
        raw['manufacturer'],
      ].map((value) => value?.toString().toLowerCase() ?? '').join(' ');
      if (!searchable.contains(search)) return false;
    }

    if (query.locationIds.isNotEmpty) {
      final rawLocation = raw['location'];
      final locationId =
          item.location?.id ??
          (rawLocation is Map ? rawLocation['id']?.toString() : null) ??
          raw['locationId']?.toString();
      if (locationId == null || !query.locationIds.contains(locationId)) {
        return false;
      }
    }

    if (query.tagIds.isNotEmpty) {
      final tagIds = item.tags.map((tag) => tag.id).toSet();
      final hasSelectedTag = query.tagIds.any(tagIds.contains);
      if (query.negateTags ? hasSelectedTag : !hasSelectedTag) return false;
    }

    if (query.photoFilter != PhotoFilter.any) {
      final attachments = raw['attachments'];
      final hasPhoto =
          item.imageId?.isNotEmpty == true ||
          item.thumbnailId?.isNotEmpty == true ||
          (attachments is List &&
              attachments.any(
                (value) => value is Map && value['type'] == 'photo',
              ));
      if (query.photoFilter == PhotoFilter.withPhoto && !hasPhoto) return false;
      if (query.photoFilter == PhotoFilter.withoutPhoto && hasPhoto) {
        return false;
      }
    }

    if (query.parentId != null) {
      final rawParent = raw['parent'];
      final parentId =
          raw['parentId']?.toString() ??
          (rawParent is Map ? rawParent['id']?.toString() : null);
      if (parentId != query.parentId) return false;
    }

    if (query.itemTypes.isNotEmpty &&
        !query.itemTypes.contains(item.itemType)) {
      return false;
    }
    if (query.assignedModules.isNotEmpty) {
      final modules = _stringList(raw['assignedModules']);
      if (!query.assignedModules.any(modules.contains)) return false;
    }

    for (final filter in query.customFieldFilters) {
      final separator = filter.indexOf('=');
      final name = (separator < 0 ? filter : filter.substring(0, separator))
          .trim()
          .toLowerCase();
      final expected = separator < 0
          ? ''
          : filter.substring(separator + 1).trim().toLowerCase();
      final fields = raw['fields'];
      final match =
          fields is List &&
          fields.any((value) {
            if (value is! Map ||
                value['name']?.toString().toLowerCase() != name) {
              return false;
            }
            if (expected.isEmpty) return true;
            return <Object?>[
                  value['textValue'],
                  value['numberValue'],
                  value['booleanValue'],
                ]
                .map((part) => part?.toString().toLowerCase() ?? '')
                .any((part) => part == expected);
          });
      if (!match) return false;
    }

    return true;
  }

  List<String> _stringList(Object? value) => value is List
      ? value.whereType<Object>().map((item) => item.toString()).toList()
      : const <String>[];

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

  // ─── JSON encode / decode helpers ─────────────────────────────────────

  Map<String, dynamic> _decodeMap(String json) =>
      Map<String, dynamic>.from(_jsonCodec.decode(json) as Map);

  String _encodeItemsPage(ItemsPage page) => _jsonCodec.encode(page.toJson());

  String _encodeItemDetail(ItemDetail detail) =>
      _jsonCodec.encode(detail.toJson());

  String _encodePathList(List<ItemPathEntry> entries) =>
      _jsonCodec.encode(entries.map((e) => e.toJson()).toList());

  String _encodeLendingList(List<LendingRecord> records) =>
      _jsonCodec.encode(records.map((e) => e.toJson()).toList());

  String _encodeConditionList(List<ConditionEntry> entries) =>
      _jsonCodec.encode(entries.map((e) => e.toJson()).toList());

  String _encodeMaintenanceList(List<MaintenanceEntrySummary> entries) =>
      _jsonCodec.encode(entries.map((e) => e.toJson()).toList());

  String _encodeSummary(ItemSummary s) => _jsonCodec.encode(s.toJson());

  String _encodeTrash(TrashItemsResult r) => _jsonCodec.encode(r.toJson());

  String _encodeActiveLending(ActiveLendingResponse r) =>
      _jsonCodec.encode(r.toJson());

  List<ItemPathEntry> _decodePathList(String json) {
    final list = _jsonCodec.decode(json) as List;
    return list
        .whereType<Map<String, dynamic>>()
        .map(ItemPathEntry.fromJson)
        .toList(growable: false);
  }

  List<LendingRecord> _decodeLendingList(String json) {
    final list = _jsonCodec.decode(json) as List;
    return list
        .whereType<Map<String, dynamic>>()
        .map(LendingRecord.fromJson)
        .toList(growable: false);
  }

  List<ConditionEntry> _decodeConditionList(String json) {
    final list = _jsonCodec.decode(json) as List;
    return list
        .whereType<Map<String, dynamic>>()
        .map(ConditionEntry.fromJson)
        .toList(growable: false);
  }

  List<MaintenanceEntrySummary> _decodeMaintenanceList(String json) {
    final list = _jsonCodec.decode(json) as List;
    return list
        .whereType<Map<String, dynamic>>()
        .map(MaintenanceEntrySummary.fromJson)
        .toList(growable: false);
  }

  ItemSummary _decodeSummary(String json) =>
      ItemSummary.fromJson(_decodeMap(json));
}

const _jsonCodec = JsonCodec();
