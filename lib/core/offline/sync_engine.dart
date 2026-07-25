import 'dart:async';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../../features/items/data/items_repository.dart';
import '../../features/items/models/item_models.dart';
import '../utils/backoff.dart';
import 'hoomi_offline_database.dart';
import 'outbox_controller.dart';
import 'outbox_operation.dart';
import 'sync_reconciler.dart';

/// Lifecycle states for [SyncEngine]'s push/pull cycle, exposed via
/// [SyncEngine.state]. Mirrors [WebSocketService.connectionState]'s
/// `ValueNotifier` pattern.
enum SyncEngineState { idle, flushing, pulling, error }

/// Coordinates pushing pending outbox mutations to the server and pulling
/// server-side deltas into the local cache, on the `items` pilot module.
///
/// Phase 160 plan 02 proved the push path (`flushOutbox`) end-to-end for a
/// single pending outbox entry. This file (plan 160-03) expands it into the
/// full, phase-required flush behavior:
///
/// - `flushOutbox()` processes *every* pending entry in a loop, one at a
///   time, strictly serialized by a `Completer`-based `_flushLock`: a
///   second concurrent call joins the first call's in-flight future rather
///   than starting a parallel loop over the same rows.
/// - A transient failure (5xx or a network error with no HTTP response)
///   increments the entry's `attempts` counter and schedules a retry using
///   `computeBackoff` — the same formula `WebSocketService` uses for
///   reconnects (plan 160-01) — then stops the current loop iteration.
/// - A permanent failure (4xx other than 401) marks the entry `'failed'`
///   and the loop continues to the next pending entry.
/// - A 401 that survives `AuthInterceptor`'s own refresh-and-retry (i.e.
///   the interceptor's refresh itself failed) stops the loop without
///   marking the entry failed or synced — it stays `'pending'` for the
///   next successful reconnect after the user re-authenticates.
///
/// `pullDeltas()` remains a documented no-op until plan 160-04 replaces its
/// body with the real delta/full-refetch reconciliation.
///
/// Depends on the raw [ItemsRepository] directly — never on
/// `CachedItemsRepository` — so replaying an outbox entry can never
/// re-trigger another outbox enqueue.
class SyncEngine {
  SyncEngine({
    required this.itemsRepository,
    required this.outbox,
    required this.activeGroupId,
    required AppDatabase db,
    DateTime Function()? clock,
    Random? random,
  }) : clock = clock ?? DateTime.now,
       random = random ?? Random.secure(),
       _reconciler = SyncReconciler(db: db),
       _db = db;

  final ItemsRepository itemsRepository;
  final OutboxController outbox;
  final int? Function() activeGroupId;
  final DateTime Function() clock;
  final SyncReconciler _reconciler;
  final AppDatabase _db;

  /// Reserved for future jitter needs; `computeBackoff`'s own default
  /// `Random.secure()` is used for retry scheduling unless a test injects
  /// its own via `computeBackoff`'s `random` parameter through this field
  /// in a future revision.
  final Random random;

  /// Observable lifecycle state for UI consumption.
  final state = ValueNotifier<SyncEngineState>(SyncEngineState.idle);

  /// Serializes concurrent [flushOutbox] calls. `null` means no flush is
  /// currently in flight. While non-null, a second concurrent call joins
  /// this completer's future instead of starting a parallel loop over the
  /// same pending rows.
  Completer<void>? _flushLock;

  /// Pushes every pending outbox entry for the active group to the server,
  /// strictly one at a time.
  ///
  /// If another call to [flushOutbox] is already in flight, this call
  /// joins that call's future instead of starting a second loop — see
  /// [_flushLock]. Otherwise it loops: read the oldest pending entries
  /// ([OutboxController.pendingForActiveGroup]), dispatch the front one,
  /// and on success mark it `synced` and re-read the pending list so the
  /// next iteration naturally picks up the new front of the queue. On
  /// failure the error is classified (see [_handleDispatchFailure]) and
  /// the loop stops.
  Future<void> flushOutbox() {
    final existingLock = _flushLock;
    if (existingLock != null) {
      return existingLock.future;
    }

    final completer = Completer<void>();
    _flushLock = completer;
    unawaited(_runFlushLoop(completer));
    return completer.future;
  }

  Future<void> _runFlushLoop(Completer<void> completer) async {
    state.value = SyncEngineState.flushing;
    try {
      while (true) {
        final pending = await outbox.pendingForActiveGroup();
        if (pending.isEmpty) break;

        final record = pending.first;
        try {
          await _dispatch(record);
          await outbox.markSynced(record.id);
          // Loop again — re-reading pendingForActiveGroup() above
          // naturally picks up the new front of the queue.
        } on DioException catch (e) {
          final shouldContinue = await _handleDispatchFailure(record, e);
          if (!shouldContinue) break;
        }
      }
    } finally {
      state.value = SyncEngineState.idle;
      _flushLock = null;
      completer.complete();
    }
  }

  /// Classifies a [DioException] raised by [_dispatch] and applies the
  /// corresponding outbox transition.
  ///
  /// Returns `true` when the flush loop should continue to the next
  /// pending entry (a permanent 4xx rejection, excluding 401). Returns
  /// `false` when the loop must stop for this call (a transient failure
  /// scheduled for backoff-delayed retry, or an auth-exhausted 401).
  Future<bool> _handleDispatchFailure(
    OutboxRecord record,
    DioException e,
  ) async {
    final statusCode = e.response?.statusCode;

    if (e.response == null || (statusCode ?? 0) >= 500) {
      // Transient failure: a network-level error (no response at all) or
      // a 5xx server error. Bump the persisted attempts counter and
      // schedule a retry using the shared backoff formula — the same one
      // WebSocketService._scheduleReconnect uses.
      await outbox.incrementAttempts(record.id);
      final attempts = record.attempts + 1;
      final delaySeconds = computeBackoff(attempts, maxDelaySeconds: 30);
      Timer(Duration(seconds: delaySeconds), flushOutbox);
      return false;
    }

    if (statusCode == 401) {
      // AuthInterceptor (a QueuedInterceptor) already attempted a
      // refresh-and-retry transparently before this awaited call
      // returned; a 401 surfacing here means that refresh itself failed
      // and forceLocalLogout already ran. Stop without marking the entry
      // failed or synced — it stays pending for the next successful
      // reconnect after the user re-authenticates.
      return false;
    }

    // Any other 4xx is a permanent rejection: mark it failed and let the
    // loop continue to the next pending entry.
    await outbox.markFailed(record.id);
    return true;
  }

  Future<void> _dispatch(OutboxRecord record) async {
    switch (record.operation) {
      case OutboxOperation.create:
        final request = ItemCreateRequest.fromJson(
          record.payload['request'] as Map<String, dynamic>,
        );
        await itemsRepository.createItem(request);
      case OutboxOperation.update:
        final id = record.payload['id'] as String;
        final requestJson = record.payload['request'] as Map<String, dynamic>;
        // 'kind' disambiguates a full-replace PUT (updateItem) from a
        // partial PATCH (patchItem) — both enqueue under
        // OutboxOperation.update. A row lacking the key (enqueued before
        // this plan shipped) defaults to the 'put' behavior.
        final kind = record.payload['kind'] as String? ?? 'put';
        if (kind == 'patch') {
          final request = ItemPatchRequest.fromJson(requestJson);
          await itemsRepository.patchItem(id, request);
        } else {
          final request = ItemUpdateRequest.fromJson(requestJson);
          await itemsRepository.updateItem(id, request);
        }
      case OutboxOperation.delete:
        final id = record.payload['id'] as String;
        await itemsRepository.deleteItem(id);
    }
  }

  /// Pulls server-side deltas into the local cache.
  ///
  /// Phase 160 plan 04 implements this as the audit-confirmed
  /// full-refetch fallback (BEAUDIT-03: the backend has no delta-cursor
  /// support). We walk every page of [ItemsRepository.fetchItems] for
  /// the active group, build the `excludeEntityIds` set from the outbox's
  /// still-pending local mutations (so a pull never clobbers a local edit
  /// awaiting flush), hand the combined list to [SyncReconciler] for the
  /// Drift upsert/soft-delete, and write a `SyncCursors` row tagged
  /// `items:updated_since` for forward compatibility with a future
  /// delta-cursor backend upgrade.
  ///
  /// Returns immediately when `activeGroupId()` is null — a legitimate
  /// post-logout state, not an error.
  Future<void> pullDeltas() async {
    final groupId = activeGroupId();
    if (groupId == null) return;

    state.value = SyncEngineState.pulling;
    try {
      final collected = <ItemSummary>[];
      var page = 1;
      const pageSize = 100;
      while (true) {
        final response = await itemsRepository.fetchItems(
          ItemsQuery(page: page, pageSize: pageSize),
        );
        collected.addAll(response.items);
        if (collected.length >= response.total) break;
        page++;
      }

      final pending = await outbox.pendingForActiveGroup();
      final excludeEntityIds = pending.map((r) => r.entityId).toSet();

      await _reconciler.reconcileFullRefetch(
        groupId: groupId,
        serverItems: collected,
        excludeEntityIds: excludeEntityIds,
      );

      if (collected.isNotEmpty) {
        final maxUpdatedAt = collected
            .map((i) => i.updatedAt)
            .reduce((a, b) => a.isAfter(b) ? a : b);
        await _db
            .into(_db.syncCursors)
            .insertOnConflictUpdate(
              SyncCursorsCompanion.insert(
                key: 'items:updated_since',
                groupId: groupId,
                value: maxUpdatedAt.toUtc().toIso8601String(),
                updatedAt: clock().millisecondsSinceEpoch,
              ),
            );
      }
    } finally {
      state.value = SyncEngineState.idle;
    }
  }

  /// Runs [flushOutbox] then [pullDeltas], in that order: the server may
  /// reject a pull-driven overwrite of a mutation it hasn't received yet,
  /// so outbox mutations must land first.
  Future<void> flushThenPull() async {
    await flushOutbox();
    await pullDeltas();
  }

  /// Called on every `onlineStatusProvider` emission by
  /// `syncEngineProvider`'s `ref.listen`. Only an offline->online
  /// transition triggers a flush+pull; no-transition emissions
  /// (already-online, already-offline) are no-ops.
  void handleConnectivityChange({
    required bool wasOnline,
    required bool isOnline,
  }) {
    if (!wasOnline && isOnline) {
      // Fire-and-forget is acceptable here — the caller is a `ref.listen`
      // callback, not awaited.
      unawaited(flushThenPull());
    }
  }

  /// Releases resources. After calling dispose, the engine cannot be used.
  void dispose() {
    state.dispose();
  }
}
