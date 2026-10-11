// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_guard.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../../locations/data/items_sort.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

/// Cache-aware decorator that wraps [ItemsRepository] with a Drift-backed
/// per-group read cache.
///
/// Phase 158 (Items Pilot) keeps the read path narrow:
///
/// - Read methods check the cache first. On hit, return immediately and
///   schedule a non-blocking background refresh via [scheduleMicrotask].
///   On miss, fetch from the network and write through to the cache.
/// - Mutations enqueue to the outbox (Phase 159) and apply the
///   optimistic local update. The actual network call still happens —
///   Phase 160 lets the sync engine own it; today both run.
/// - Binary endpoints (QR, label, asset IDs by image) and search-live
///   lookups skip the cache entirely.
///
/// The decorator never blocks the caller on a network round-trip once a
/// cache row exists. The invariant is enforced by [_readJson] returning
/// before any await on `_inner`.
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
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _outbox = outbox,
       _localMutationBus = localMutationBus,
       _pendingSyncRegistry = pendingSyncRegistry,
       _pendingSyncGuard = pendingSyncGuard,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _entityType = 'item';

  final ItemsRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final OutboxController? _outbox;
  final LocalMutationEvent? _localMutationBus;
  final PendingSyncRegistry? _pendingSyncRegistry;
  final PendingSyncGuard? _pendingSyncGuard;
  final DateTime Function() _clock;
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
    return 'items:list:$groupId:${stable.hashCode}';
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
  Future<({DateTime? updatedAt, bool deleted})> _readBaseline(
    int? groupId,
    String entityId,
  ) async {
    if (groupId == null) return (updatedAt: null, deleted: false);
    final raw = await _readJson(groupId, entityId);
    if (raw == null) return (updatedAt: null, deleted: false);
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return (updatedAt: null, deleted: false);
      }
      final updated = decoded['updatedAt'];
      final DateTime? updatedAt = updated is String
          ? DateTime.tryParse(updated)?.toUtc()
          : updated is int
          ? DateTime.fromMillisecondsSinceEpoch(updated, isUtc: true)
          : null;
      final deleted = decoded['deleted'] == true;
      return (updatedAt: updatedAt, deleted: deleted);
    } catch (_) {
      return (updatedAt: null, deleted: false);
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

  // ─── Cached read methods ─────────────────────────────────────────────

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

    final hit = await _readJson(groupId, key);
    if (hit != null) {
      // Non-blocking background refresh is intentionally NOT scheduled for
      // list queries because the cache key embeds a hash we cannot reverse
      // to the original query. The user-facing read will hit cache and
      // return immediately; the next manual refresh or live mutation will
      // re-fetch.
      return ItemsPage.fromJson(_decodeMap(hit));
    }

    try {
      final page = await _inner.fetchItems(query, cancelToken: cancelToken);
      await _writeJson(groupId, key, _encodeItemsPage(page));
      return page;
    } catch (error, stackTrace) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        rethrow;
      }
      final local = await _searchItems(groupId, query);
      if (local != null) return local;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  @override
  Future<ItemDetail> fetchItem(String id, {CancelToken? cancelToken}) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchItem(id, cancelToken: cancelToken);
    }
    final key = _itemsDetailKey(groupId, id);
    _track(key);

    final hit = await _readJson(groupId, id);
    if (hit != null) {
      final capturedGroupId = groupId;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshDetail(capturedGroupId, capturedId));
      return ItemDetail.fromJson(_decodeMap(hit));
    }

    final detail = await _inner.fetchItem(id, cancelToken: cancelToken);
    await _writeJson(groupId, id, _encodeItemDetail(detail));
    return detail;
  }

  Future<void> _maybeRefreshDetail(int groupId, String id) async {
    try {
      final detail = await _inner.fetchItem(id);
      await _writeJson(groupId, id, _encodeItemDetail(detail));
    } catch (e) {
      printLog('[CachedItemsRepository] refresh detail $id failed: $e');
    }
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
    final key = _itemsPathKey(groupId, id);
    _track(key);

    final hit = await _readJson(groupId, 'path:$id');
    if (hit != null) {
      return _decodePathList(hit);
    }

    final path = await _inner.fetchItemPath(id, cancelToken: cancelToken);
    await _writeJson(groupId, 'path:$id', _encodePathList(path));
    return path;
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

    final hit = await _readJson(groupId, 'lending:$itemId');
    if (hit != null) {
      return _decodeLendingList(hit);
    }

    final records = await _inner.fetchLendingRecords(
      itemId,
      cancelToken: cancelToken,
    );
    await _writeJson(groupId, 'lending:$itemId', _encodeLendingList(records));
    return records;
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

    final hit = await _readJson(groupId, 'condition:$itemId');
    if (hit != null) {
      return _decodeConditionList(hit);
    }

    final entries = await _inner.fetchConditionEntries(
      itemId,
      cancelToken: cancelToken,
    );
    await _writeJson(
      groupId,
      'condition:$itemId',
      _encodeConditionList(entries),
    );
    return entries;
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

    final hit = await _readJson(groupId, 'maintenance:$id');
    if (hit != null) {
      return _decodeMaintenanceList(hit);
    }

    final entries = await _inner.fetchItemMaintenance(
      id,
      cancelToken: cancelToken,
    );
    await _writeJson(
      groupId,
      'maintenance:$id',
      _encodeMaintenanceList(entries),
    );
    return entries;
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

    final hit = await _readJson(groupId, 'asset:$assetId');
    if (hit != null) {
      return _decodeSummary(hit);
    }

    final summary = await _inner.getItemByAssetId(
      assetId,
      cancelToken: cancelToken,
    );
    if (summary != null) {
      await _writeJson(groupId, 'asset:$assetId', _encodeSummary(summary));
    }
    return summary;
  }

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

    final hit = await _readJson(groupId, 'asset-page:$assetId');
    if (hit != null) {
      return ItemsPage.fromJson(_decodeMap(hit));
    }

    final page = await _inner.fetchItemsByAssetId(
      assetId,
      cancelToken: cancelToken,
    );
    await _writeJson(groupId, 'asset-page:$assetId', _encodeItemsPage(page));
    return page;
  }

  @override
  Future<TrashItemsResult> fetchTrashItems({CancelToken? cancelToken}) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchTrashItems(cancelToken: cancelToken);
    }
    _track(_itemsTrashKey(groupId));

    final hit = await _readJson(groupId, 'trash');
    if (hit != null) {
      return TrashItemsResult.fromJson(_decodeMap(hit));
    }

    final result = await _inner.fetchTrashItems(cancelToken: cancelToken);
    await _writeJson(groupId, 'trash', _encodeTrash(result));
    return result;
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

    final hit = await _readJson(groupId, 'lending-active');
    if (hit != null) {
      return ActiveLendingResponse.fromJson(_decodeMap(hit));
    }

    final result = await _inner.fetchActiveLendingCount(
      cancelToken: cancelToken,
    );
    await _writeJson(groupId, 'lending-active', _encodeActiveLending(result));
    return result;
  }

  // ─── Mutations + non-cached reads: pass through to _inner ────────────

  @override
  Future<BulkEditResult> bulkEdit(
    BulkEditRequest request, {
    CancelToken? cancelToken,
  }) => _inner.bulkEdit(request, cancelToken: cancelToken);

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
    final now = _clock();

    // Optimistic local cache entry so the rest of the UI sees the row
    // before the network round-trip completes.
    final placeholder = ItemSummary(
      id: clientId,
      assetId: '',
      name: request.name,
      description: request.description.isEmpty ? null : request.description,
      quantity: request.quantity,
      createdAt: now,
      updatedAt: now,
    );

    if (groupId != null) {
      await _writeJson(
        groupId,
        clientId,
        _jsonCodec.encode(placeholder.toJson()),
      );
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: clientId,
      operation: OutboxOperation.create,
      payload: {'id': clientId, 'request': request.toJson()},
    );
    _pendingSyncRegistry?.markPending(clientId);
    _fireLocalMutation(groupId, OutboxOperation.create, clientId);

    // F-004 audit: mark the row as dispatching BEFORE firing the background
    // network call so SyncEngine.flushOutbox skips this clientId for the
    // duration of the in-flight call. Without this guard the direct POST and
    // the SyncEngine POST can both hit the backend with the same clientId and
    // collide on the primary key.
    outbox.markDispatching(clientId);

    // Fire the network call in the background — Phase 159 lets it
    // succeed or fail without blocking the caller. The outbox is
    // durable regardless of network outcome.
    unawaited(
      _inner
          .createItem(request, cancelToken: cancelToken)
          .then(
            (serverItem) {
              if (groupId != null) {
                // ponytail: cache write-through is best-effort; the outbox
                // remains the source of truth for the sync engine. The
                // placeholder row is replaced by one keyed on the server id
                // so a later pull doesn't leave a client- duplicate behind.
                _writeJson(
                  groupId,
                  serverItem.id,
                  _jsonCodec.encode(serverItem.toJson()),
                ).then((_) => _deleteCached(groupId, clientId)).catchError((
                  Object e,
                ) {
                  printLog('[CachedItemsRepository] write-through failed: $e');
                });
              }
              // Offline edits queued against the placeholder must now hit
              // the real row.
              unawaited(
                outbox.remapEntityId(clientId, serverItem.id).catchError((
                  Object e,
                ) {
                  printLog('[CachedItemsRepository] remap failed: $e');
                }),
              );
              // This direct dispatch already resolved the mutation — mark the
              // outbox row synced now so SyncEngine.flushOutbox never replays
              // it as a duplicate create.
              unawaited(
                outbox.markSynced(record.id).catchError((Object e) {
                  printLog('[CachedItemsRepository] markSynced failed: $e');
                }),
              );
            },
            onError: (Object e, StackTrace st) {
              printLog('[CachedItemsRepository] createItem network failed: $e');
            },
          )
          .whenComplete(() {
            // F-004 audit: clear the dispatching flag whether the call
            // succeeded or failed so SyncEngine can pick up the row on the
            // next flush if the row is still pending.
            outbox.markDispatchComplete(clientId);
          }),
    );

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
      payload: {'id': id, 'kind': 'put', 'request': request.toJson()},
      baselineUpdatedAt: baseline.updatedAt,
      baselineDeleted: baseline.deleted,
    );
    _fireLocalMutation(groupId, OutboxOperation.update, id);

    final result = await outbox.dispatch(
      record,
      () => _inner.updateItem(id, request, cancelToken: cancelToken),
    );
    return result;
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
    );
    _fireLocalMutation(groupId, OutboxOperation.update, id);

    final result = await outbox.dispatch(
      record,
      () => _inner.patchItem(id, request, cancelToken: cancelToken),
    );
    return result;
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
  Future<List<String>> fetchCustomFieldValues({CancelToken? cancelToken}) =>
      _inner.fetchCustomFieldValues(cancelToken: cancelToken);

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

  @override
  Future<MaintenanceEntrySummary> createMaintenanceEntry(
    String itemId,
    MaintenanceEntryCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createMaintenanceEntry(itemId, request, cancelToken: cancelToken);

  @override
  Future<MaintenanceEntrySummary> updateMaintenanceEntry(
    String entryId,
    MaintenanceEntryUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateMaintenanceEntry(entryId, request, cancelToken: cancelToken);

  @override
  Future<void> deleteMaintenanceEntry(
    String entryId, {
    CancelToken? cancelToken,
  }) => _inner.deleteMaintenanceEntry(entryId, cancelToken: cancelToken);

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
