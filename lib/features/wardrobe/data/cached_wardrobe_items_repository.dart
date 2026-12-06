// Cache-aware `WardrobeItemsRepository` decorator — Wave 7 (offline).
//
// Scope deliberately narrow, matching `docs/wardrobe-flutter-module-implementation-plan.md`
// §13 and `test/features/wardrobe/fixtures/contracts/outbox.md`:
//
// - Reads (`fetchItems`/`fetchItem`): network-first, write-through cache,
//   fall back to the last cached payload only on a connection failure.
//   Uses the shared `CachedReadDecorator` mixin (previously unused —
//   Tier 1 decorators had each hand-rolled the same read/write helpers).
// - Writes (`logWear`/`moveItem`/`changeStatus`/`updateItem`): queued to the
//   outbox ONLY when the request never reached the server
//   (`connectionError`/`connectionTimeout`) — a send/receive timeout is
//   ambiguous (the request may have already landed) and is never queued,
//   because no Wardrobe mutation endpoint is idempotent server-side
//   (outbox.md): a replayed wear/move would double it. `updateItem` has no
//   real conflict-detection path either (the server takes no
//   `updated_at` precondition), so a replayed PUT is just a
//   full-replacement last-write-wins, same as an online one.
// - `create`/`delete` are not queued: create has no local id to key a cache
//   row on, and delete is rare enough offline that surfacing a plain
//   network error (existing behavior) is an acceptable ceiling for this
//   wave. `SyncEngine._dispatchWardrobe` only handles the four kinds above.
//   A successful delete (single or bulk `soft_delete`) drops the item from
//   the cached list and detail, so going offline right after it does not
//   bring the item back.
//
// ponytail: no reconnect-triggered background refresh (unlike the Tier 1
// decorators) — item detail already does its own foreground refetch, and a
// stale list for a few seconds until the next screen visit is an acceptable
// ceiling. Add `refreshTrackedKeys` wiring if that stops being true.

import 'dart:async';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/offline/cached_read_decorator_mixin.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../models/wardrobe_core_models.dart';
import 'wardrobe_items_repository.dart';
import 'wardrobe_offline_exceptions.dart';

class CachedWardrobeItemsRepository extends WardrobeItemsRepository
    with CachedReadDecorator {
  /// `dio` backs the 32 inherited methods this decorator does not override
  /// (photos, timeline, looks-adjacent reads, …) — it must be the same
  /// underlying client `inner` was built from, so behavior is identical to
  /// calling the un-decorated repository directly. `inner` is the seam the
  /// six overridden methods below dispatch to, kept as a separate,
  /// mockable field (rather than calling `super.xxx()`) so this decorator
  /// is testable without a real Dio — matching every other
  /// `Cached*Repository` in this codebase (e.g. `CachedTagsRepository`).
  CachedWardrobeItemsRepository({
    required WardrobeItemsRepository inner,
    required Dio dio,
    required this.db,
    required this.activeGroupId,
    required this.outbox,
    required this.pendingSyncRegistry,
    DateTime Function()? clock,
    this.refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       clock = clock ?? DateTime.now,
       super(dio);

  final WardrobeItemsRepository _inner;

  @override
  final AppDatabase db;
  @override
  final int? Function() activeGroupId;
  @override
  final DateTime Function() clock;
  @override
  final Duration refreshCooldown;

  final OutboxController outbox;
  final PendingSyncRegistry pendingSyncRegistry;

  static const _listType = 'wardrobe_item_list';
  static const _detailType = 'wardrobe_item';

  // ─── Cached reads ─────────────────────────────────────────────────────────

  @override
  Future<List<WardrobeItem>> fetchItems({CancelToken? cancelToken}) async {
    final groupId = activeGroupId();
    try {
      final items = await _inner.fetchItems(cancelToken: cancelToken);
      if (groupId != null) {
        unawaited(
          writeCachedJson(
            groupId: groupId,
            entityType: _listType,
            entityId: 'all',
            payload: {
              'items': items.map((i) => i.toJson()).toList(growable: false),
            },
          ),
        );
      }
      return items;
    } on NetworkException {
      if (groupId == null) rethrow;
      final cached = await readCachedJson(
        groupId: groupId,
        entityType: _listType,
        entityId: 'all',
      );
      if (cached == null) rethrow;
      final rawItems = cached['items'];
      if (rawItems is! List) return const <WardrobeItem>[];
      return rawItems
          .whereType<Map<String, dynamic>>()
          .map(WardrobeItem.fromJson)
          .toList(growable: false);
    }
  }

  @override
  Future<WardrobeItem> fetchItem(String id, {CancelToken? cancelToken}) async {
    final groupId = activeGroupId();
    try {
      final item = await _inner.fetchItem(id, cancelToken: cancelToken);
      if (groupId != null) {
        unawaited(
          writeCachedJson(
            groupId: groupId,
            entityType: _detailType,
            entityId: id,
            payload: item.toJson(),
          ),
        );
      }
      return item;
    } on NetworkException {
      if (groupId == null) rethrow;
      final cached = await readCachedJson(
        groupId: groupId,
        entityType: _detailType,
        entityId: id,
      );
      if (cached == null) rethrow;
      return WardrobeItem.fromJson(cached);
    }
  }

  // ─── Deletes (not queued; keep the cache in step) ─────────────────────────

  @override
  Future<void> deleteItem(String id, {CancelToken? cancelToken}) async {
    await _inner.deleteItem(id, cancelToken: cancelToken);
    await _forgetCached({id});
  }

  @override
  Future<WardrobeBulkResult> bulk(
    WardrobeBulkRequest request, {
    CancelToken? cancelToken,
  }) async {
    final result = await _inner.bulk(request, cancelToken: cancelToken);
    if (request.op == 'soft_delete' && result.applied.isNotEmpty) {
      await _forgetCached(result.applied.toSet());
    }
    return result;
  }

  /// Best-effort: a cache failure must never fail a delete that the server
  /// already applied.
  Future<void> _forgetCached(Set<String> ids) async {
    final groupId = activeGroupId();
    if (groupId == null) return;
    try {
      for (final id in ids) {
        await deleteCachedJson(
          groupId: groupId,
          entityType: _detailType,
          entityId: id,
        );
      }
      final cached = await readCachedJson(
        groupId: groupId,
        entityType: _listType,
        entityId: 'all',
      );
      final rawItems = cached?['items'];
      if (rawItems is! List) return;
      await writeCachedJson(
        groupId: groupId,
        entityType: _listType,
        entityId: 'all',
        payload: {
          'items': rawItems
              .where((raw) => !(raw is Map && ids.contains(raw['id'])))
              .toList(growable: false),
        },
      );
    } catch (_) {
      // Best-effort; the next online list load rewrites the cache anyway.
    }
  }

  // ─── Queued writes ────────────────────────────────────────────────────────

  @override
  Future<WardrobeLogWearResult> logWear(
    String itemId,
    WardrobeWearRequest request, {
    CancelToken? cancelToken,
  }) => _queueOnConnectionFailure(
    () => _inner.logWear(itemId, request, cancelToken: cancelToken),
    entityId: itemId,
    kind: 'wear',
    requestJson: request.toJson(),
  );

  @override
  Future<WardrobeLocationCurrent> moveItem(
    String id,
    WardrobeMoveRequest request, {
    CancelToken? cancelToken,
  }) => _queueOnConnectionFailure(
    () => _inner.moveItem(id, request, cancelToken: cancelToken),
    entityId: id,
    kind: 'move',
    requestJson: request.toJson(),
  );

  @override
  Future<WardrobeStatusChangeResponse> changeStatus(
    String itemId,
    WardrobeStatusChangeRequest request, {
    CancelToken? cancelToken,
  }) => _queueOnConnectionFailure(
    () => _inner.changeStatus(itemId, request, cancelToken: cancelToken),
    entityId: itemId,
    kind: 'status',
    requestJson: request.toJson(),
  );

  @override
  Future<WardrobeItem> updateItem(
    String id,
    WardrobeItemWriteRequest request, {
    CancelToken? cancelToken,
  }) => _queueOnConnectionFailure(
    () => _inner.updateItem(id, request, cancelToken: cancelToken),
    entityId: id,
    kind: 'update',
    requestJson: request.toJson(),
  );

  /// Runs [call]; on a [NetworkException] caused by a connection that never
  /// reached the server, enqueues the mutation to the outbox and throws
  /// [WardrobeQueuedOfflineException] instead. Any other failure (including
  /// a send/receive timeout, which is ambiguous) is rethrown unchanged.
  Future<T> _queueOnConnectionFailure<T>(
    Future<T> Function() call, {
    required String entityId,
    required String kind,
    required Map<String, dynamic> requestJson,
  }) async {
    try {
      return await call();
    } on NetworkException catch (error) {
      if (!_neverReachedServer(error)) rethrow;
      // Only a full update is version-checked; wear/move/status are
      // additive events with nothing to conflict on.
      final groupId = activeGroupId();
      final cached = kind == 'update' && groupId != null
          ? await readCachedJson(
              groupId: groupId,
              entityType: _detailType,
              entityId: entityId,
            )
          : null;
      final version = cached?['version'];
      await outbox.enqueue(
        entityType: 'wardrobe_item',
        entityId: entityId,
        operation: OutboxOperation.update,
        payload: {'id': entityId, 'kind': kind, 'request': requestJson},
        baselineVersion: version is num ? version.toInt() : null,
      );
      pendingSyncRegistry.markPending(entityId);
      throw const WardrobeQueuedOfflineException();
    }
  }

  bool _neverReachedServer(NetworkException error) {
    final details = error.details;
    if (details is! DioException) return false;
    return details.type == DioExceptionType.connectionError ||
        details.type == DioExceptionType.connectionTimeout;
  }
}
