import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../../features/items/data/items_repository.dart';
import '../../features/items/models/item_models.dart';
import 'outbox_controller.dart';
import 'outbox_operation.dart';

/// Lifecycle states for [SyncEngine]'s push/pull cycle, exposed via
/// [SyncEngine.state]. Mirrors [WebSocketService.connectionState]'s
/// `ValueNotifier` pattern.
enum SyncEngineState { idle, flushing, pulling, error }

/// Coordinates pushing pending outbox mutations to the server and pulling
/// server-side deltas into the local cache, on the `items` pilot module.
///
/// Phase 160 plan 02 (this file) proves the push path (`flushOutbox`)
/// end-to-end for a single pending outbox entry: one entry, one Dio call,
/// one status transition. Full multi-entry serialization under load
/// (`_flushLock`) and retry/backoff are explicitly out of this plan's
/// scope — see plan 160-03. `pullDeltas()` is a documented no-op until
/// plan 160-04 replaces its body with the real delta/full-refetch
/// reconciliation; `flushThenPull()`'s call signature does not change.
///
/// Depends on the raw [ItemsRepository] directly — never on
/// `CachedItemsRepository` — so replaying an outbox entry can never
/// re-trigger another outbox enqueue.
class SyncEngine {
  SyncEngine({
    required this.itemsRepository,
    required this.outbox,
    required this.activeGroupId,
    DateTime Function()? clock,
    Random? random,
  }) : clock = clock ?? DateTime.now,
       random = random ?? Random.secure();

  final ItemsRepository itemsRepository;
  final OutboxController outbox;
  final int? Function() activeGroupId;
  final DateTime Function() clock;

  /// Reserved for plan 160-03's jittered retry/backoff scheduler
  /// (`computeBackoff`) — not consumed by this plan's single-entry push
  /// path.
  final Random random;

  /// Observable lifecycle state for UI consumption.
  final state = ValueNotifier<SyncEngineState>(SyncEngineState.idle);

  /// Pushes the oldest pending outbox entry for the active group to the
  /// server.
  ///
  /// If the outbox is empty, transitions straight back to
  /// [SyncEngineState.idle]. Otherwise dispatches the single oldest
  /// pending record (FIFO order from
  /// [OutboxController.pendingForActiveGroup]) and, on a successful
  /// network call, marks that entry `synced` via
  /// [OutboxController.markSynced] so it is never replayed again.
  Future<void> flushOutbox() async {
    state.value = SyncEngineState.flushing;

    final pending = await outbox.pendingForActiveGroup();
    if (pending.isEmpty) {
      state.value = SyncEngineState.idle;
      return;
    }

    final record = pending.first;
    await _dispatch(record);
    await outbox.markSynced(record.id);

    state.value = SyncEngineState.idle;
  }

  Future<void> _dispatch(OutboxRecord record) async {
    switch (record.operation) {
      case OutboxOperation.create:
        final request = ItemCreateRequest.fromJson(
          record.payload['request'] as Map<String, dynamic>,
        );
        await itemsRepository.createItem(request);
      case OutboxOperation.update:
        // Patch-vs-put disambiguation for OutboxOperation.update is
        // addressed in plan 160-03 — this plan only proves the create
        // path end-to-end.
        final id = record.payload['id'] as String;
        final request = ItemUpdateRequest.fromJson(
          record.payload['request'] as Map<String, dynamic>,
        );
        await itemsRepository.updateItem(id, request);
      case OutboxOperation.delete:
        final id = record.payload['id'] as String;
        await itemsRepository.deleteItem(id);
    }
  }

  /// Pulls server-side deltas into the local cache.
  ///
  /// Documented no-op in this plan — plan 160-04 Task 1-2 replaces this
  /// method's body with the real delta/full-refetch reconciliation.
  Future<void> pullDeltas() async {
    return;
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
