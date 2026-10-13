import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../../features/items/data/items_repository.dart';
import '../../features/items/models/item_models.dart';
import '../../features/locations/data/locations_repository.dart';
import '../../features/locations/models/location_models.dart';
import '../../features/maintenance/data/maintenance_repository.dart';
import '../../features/printing/data/printing_repository.dart';
import '../../features/printing/models/printing_models.dart';
import '../../features/recipes/data/recipes_repository.dart';
import '../../features/supplies/data/supplies_repository.dart';
import '../../features/supplies/models/supplies_models.dart';
import '../../features/recipes/models/recipe_models.dart';
import '../../features/templates/data/templates_repository.dart';
import '../../features/utilities/data/utilities_repository.dart';
import '../../features/utilities/models/utilities_models.dart';
import '../../features/wardrobe/data/wardrobe_items_repository.dart';
import '../../features/wardrobe/models/wardrobe_core_models.dart';
import '../../features/wardrobe/models/wardrobe_offline_models.dart';
import '../api/api_date.dart';
import '../api/app_exception.dart';
import '../utils/backoff.dart';
import 'conflict_record_store.dart';
import 'conflict_resolver.dart';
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
    required this.resolver,
    required this.conflictStore,
    PrintingRepository? printingRepository,
    UtilitiesRepository? utilitiesRepository,
    MaintenanceRepository? maintenanceRepository,
    RecipesRepository? recipesRepository,
    TemplatesRepository? templatesRepository,
    WardrobeItemsRepository? wardrobeItemsRepository,
    LocationsRepository? locationsRepository,
    SuppliesRepository? suppliesRepository,
    DateTime Function()? clock,
    Random? random,
  }) : clock = clock ?? DateTime.now,
       random = random ?? Random.secure(),
       _reconciler = SyncReconciler(db: db),
       _printingRepository = printingRepository,
       _utilitiesRepository = utilitiesRepository,
       _maintenanceRepository = maintenanceRepository,
       _recipesRepository = recipesRepository,
       _templatesRepository = templatesRepository,
       _wardrobeItemsRepository = wardrobeItemsRepository,
       _locationsRepository = locationsRepository,
       _suppliesRepository = suppliesRepository,
       _db = db;

  final ItemsRepository itemsRepository;
  final OutboxController outbox;
  final int? Function() activeGroupId;
  final DateTime Function() clock;
  final ConflictResolver resolver;
  final ConflictRecordStore conflictStore;
  final PrintingRepository? _printingRepository;
  final UtilitiesRepository? _utilitiesRepository;
  final MaintenanceRepository? _maintenanceRepository;
  final RecipesRepository? _recipesRepository;
  final TemplatesRepository? _templatesRepository;
  final WardrobeItemsRepository? _wardrobeItemsRepository;
  final LocationsRepository? _locationsRepository;
  final SuppliesRepository? _suppliesRepository;
  final SyncReconciler _reconciler;
  final AppDatabase _db;

  /// Reserved for future jitter needs; `computeBackoff`'s own default
  /// `Random.secure()` is used for retry scheduling unless a test injects
  /// its own via `computeBackoff`'s `random` parameter through this field
  /// in a future revision.
  final Random random;

  /// Idempotency-key dedup set for additive-merge dispatches (D-13,
  /// T-161-08). A duplicate spool /use or meter reading whose key is
  /// already in the set is short-circuited to `markSynced` without a
  /// second network call. The set grows monotonically across the
  /// engine's lifetime — sufficient for the dedup window because the
  /// outbox row is never re-dispatched after `markSynced`.
  final Set<String> _recentlyAppliedPhysicalCounterKeys = <String>{};

  /// @visibleForTesting: the in-memory additive-merge dedup set.
  @visibleForTesting
  Set<String> get recentlyAppliedPhysicalCounterKeys =>
      _recentlyAppliedPhysicalCounterKeys;

  /// Observable lifecycle state for UI consumption.
  final state = ValueNotifier<SyncEngineState>(SyncEngineState.idle);

  /// Last bounded sync failure for diagnostics and the app-wide banner.
  final lastError = ValueNotifier<Object?>(null);

  /// Serializes concurrent [flushOutbox] calls. `null` means no flush is
  /// currently in flight. While non-null, a second concurrent call joins
  /// this completer's future instead of starting a parallel loop over the
  /// same pending rows.
  Completer<void>? _flushLock;

  /// The single pending backoff retry. Re-scheduling replaces it, so
  /// repeated failures never stack parallel retry chains; [dispose]
  /// cancels it so it never fires into a disposed engine.
  Timer? _retryTimer;

  bool _disposed = false;

  /// A row whose replay got a server error (5xx) this many times is a
  /// poison message: it is marked `failed` (retryable from diagnostics)
  /// instead of blocking every row queued behind it forever. Network
  /// errors (no response) never count — the device is simply offline.
  static const maxServerErrorAttempts = 10;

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
    if (_disposed) return Future<void>.value();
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
    lastError.value = null;
    try {
      while (true) {
        final pending = await outbox.pendingForActiveGroup();
        if (pending.isEmpty) break;

        final record = pending.first;
        // The API sends the *current* group header; never replay a row
        // queued under another group (switch raced the pending read).
        if (_disposed || record.groupId != activeGroupId()) break;
        try {
          await _dispatch(record);
          await outbox.markSynced(record.id);
          // Loop again — re-reading pendingForActiveGroup() above
          // naturally picks up the new front of the queue.
        } on _RetryRequestedSignal {
          // A resolver verdict was retryNextCycle (transient fetch
          // failure). Leave the row pending, stop this flush loop and
          // schedule a backoff retry — otherwise it would wait for the
          // next connectivity flip. The pull path is not affected.
          _setError(StateError('Sync will retry on the next cycle'));
          await _scheduleRetry(record);
          break;
        } on DioException catch (e) {
          final shouldContinue = await _handleDispatchFailure(record, e);
          if (!shouldContinue) break;
        } on AppException catch (e) {
          // Wardrobe dispatches through repositories that already map
          // DioException -> AppException themselves (see
          // WardrobeItemsRepository._guard) rather than throwing the raw
          // DioException every other Tier's repository does. Classify by
          // exception subtype instead of HTTP status code.
          final shouldContinue = await _handleAppExceptionFailure(record, e);
          if (!shouldContinue) break;
        } catch (e, st) {
          // Anything else (malformed payload, unsupported operation, a
          // missing repository) can never succeed on replay. Fail this row
          // so it doesn't block every entry queued behind it forever.
          _setError(e);
          developer.log('sync dispatch failed', error: e, stackTrace: st);
          await outbox.markFailed(record.id);
        }
      }
    } catch (error, stackTrace) {
      _setError(error);
      developer.log('sync flush failed', error: error, stackTrace: stackTrace);
    } finally {
      _flushLock = null;
      // Disposed mid-flush: the notifiers are gone, but awaiting callers
      // must still be released.
      if (!_disposed) {
        state.value = lastError.value == null
            ? SyncEngineState.idle
            : SyncEngineState.error;
      }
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
    _setError(e);
    final statusCode = e.response?.statusCode;

    if (e.response == null || (statusCode ?? 0) >= 500) {
      // Transient failure: a network-level error (no response at all) or
      // a 5xx server error. Bump the persisted attempts counter and
      // schedule a retry using the shared backoff formula — the same one
      // WebSocketService._scheduleReconnect uses.
      return _retryOrFail(record, serverError: e.response != null);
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

  /// Bumps [record]'s persisted attempts counter and schedules a
  /// backoff-delayed [flushOutbox] — the same formula
  /// `WebSocketService._scheduleReconnect` uses.
  Future<void> _scheduleRetry(OutboxRecord record) async {
    await outbox.incrementAttempts(record.id);
    if (_disposed) return;
    // Clamp the exponent: `computeBackoff` uses `pow(2, attempt).toInt()`,
    // which overflows to 0 / negative past ~62 attempts and would turn a
    // long outage into a zero-delay hot retry loop. 2^10 is far above the
    // 30s cap anyway.
    final delaySeconds = computeBackoff(
      min(record.attempts + 1, 10),
      maxDelaySeconds: 30,
    );
    _retryTimer?.cancel();
    _retryTimer = Timer(Duration(seconds: delaySeconds), flushOutbox);
  }

  /// Transient-failure transition. A server error (the request got a 5xx
  /// response) on its [maxServerErrorAttempts]th try is a poison message:
  /// mark it failed and let the loop move on (returns `true`). Otherwise
  /// schedule a backoff retry and stop the loop (returns `false`).
  Future<bool> _retryOrFail(
    OutboxRecord record, {
    required bool serverError,
  }) async {
    if (serverError && record.attempts + 1 >= maxServerErrorAttempts) {
      await outbox.markFailed(record.id);
      return true;
    }
    await _scheduleRetry(record);
    return false;
  }

  /// Same three-way classification as [_handleDispatchFailure], for
  /// repositories that throw the already-mapped [AppException] (every
  /// feature repository's `_guard` does) rather than a raw [DioException].
  Future<bool> _handleAppExceptionFailure(
    OutboxRecord record,
    AppException e,
  ) async {
    _setError(e);

    if (e is NetworkException || e is ServerException) {
      // Transient: no response, or a 5xx (ServerException also covers the
      // rare unmapped-status catch-all in ApiErrorMapper — treated the
      // same as a 5xx here, since it's never a client-side rejection).
      return _retryOrFail(record, serverError: e is ServerException);
    }

    if (e is SessionExpiredException) {
      // Same as a 401 surviving AuthInterceptor's refresh — stop without
      // marking the row failed or synced.
      return false;
    }

    // ValidationException, ForbiddenException, NotFoundException,
    // ConflictException: permanent rejection, mark failed and continue.
    await outbox.markFailed(record.id);
    return true;
  }

  Future<void> _dispatch(OutboxRecord record) async {
    switch (record.entityType) {
      case 'spool_use':
        await _dispatchSpoolUse(record);
      case 'spool_measure':
        await _dispatchSpoolMeasure(record);
      case 'meter_reading':
        await _dispatchMeterReading(record);
      case 'maintenance_entry':
        await _dispatchMaintenance(record);
      case 'recipe':
        await _dispatchRecipe(record);
      case 'template':
        await _dispatchTemplate(record);
      case 'wardrobe_item':
        await _dispatchWardrobe(record);
      case 'location_floor_markers':
        await _dispatchFloorMarkers(record);
      case 'supplies_item':
      case 'supplies_stock':
        await _dispatchSupplies(record);
      case 'item':
      default:
        await _dispatchItem(record);
    }
  }

  /// Dispatch for Tier 2 modules: maintenance / recipes / templates.
  ///
  /// Phase 163 uses the same LWW semantics as the items pilot. The
  /// [ConflictResolver] is invoked ahead of the network call (just like
  /// items) and the resolution is applied; for the standard case
  /// (`convergedSync` or `lwwLocalNewer`) the network call is replayed.
  Future<void> _dispatchMaintenance(OutboxRecord record) async {
    final repo = _maintenanceRepository;
    if (repo == null) {
      throw StateError(
        'SyncEngine cannot dispatch maintenance_entry without maintenanceRepository',
      );
    }
    final payload = record.payload;
    final id = payload['id'] as String? ?? record.entityId;
    switch (record.operation) {
      case OutboxOperation.create:
        // Queued by the item maintenance form: POST to the item.
        await itemsRepository.createMaintenanceEntry(
          payload['itemId'] as String,
          MaintenanceEntryCreate.fromJson(
            payload['request'] as Map<String, dynamic>,
          ),
        );
      case OutboxOperation.update:
        final kind = payload['kind'] as String? ?? 'put';
        final request = payload['request'];
        if (kind == 'patch' && request is Map<String, dynamic>) {
          // PATCH body: only the changed fields (complete / snooze).
          await repo.patchEntry(id, request);
        } else if (request is Map<String, dynamic>) {
          // Full-entry PUT body queued by older builds.
          await repo.updateEntry(id, MaintenanceEntryUpdate.fromJson(request));
        } else if (kind == 'markComplete' || kind == 'snooze') {
          // Rows queued by even older builds carry only the name + one date;
          // PATCH just that date (a PUT would wipe every other field).
          await repo.patchEntry(
            id,
            kind == 'markComplete'
                ? {'completedDate': apiDateOnly(record.createdAt.toLocal())}
                : {
                    'scheduledDate': apiDateOnly(
                      DateTime.parse(payload['newScheduledDate'] as String),
                    ),
                  },
          );
        } else {
          // Generic update path is not exposed by the maintenance repo.
          // Throwing fails the row visibly (diagnostics) instead of marking
          // a mutation that never reached the server as synced.
          throw StateError(
            'maintenance_entry update with kind=$kind not supported',
          );
        }
      case OutboxOperation.delete:
        await repo.deleteEntry(id);
    }
  }

  /// Supplies edits, deletes and stock moves queued offline by
  /// `CachedSuppliesRepository`.
  Future<void> _dispatchSupplies(OutboxRecord record) async {
    final repo = _suppliesRepository;
    if (repo == null) {
      throw StateError(
        'SyncEngine cannot dispatch ${record.entityType} without suppliesRepository',
      );
    }
    final payload = record.payload;
    final id = payload['id'] as String;
    final request = payload['request'] as Map<String, dynamic>?;
    if (record.entityType == 'supplies_stock') {
      if (payload['kind'] == 'consume') {
        await repo.consumeSupplyItem(
          id,
          SupplyConsumeRequest.fromJson(request!),
        );
      } else {
        await repo.restockSupplyItem(
          id,
          SupplyRestockRequest.fromJson(request!),
        );
      }
      return;
    }
    if (record.operation == OutboxOperation.delete) {
      await repo.deleteSupplyItem(id);
    } else {
      await repo.updateSupplyItem(id, SupplyItemUpdate.fromJson(request!));
    }
  }

  /// Floor plan marker list (full replace), queued offline by
  /// `CachedLocationsRepository.updateFloorPlanMarkers`.
  Future<void> _dispatchFloorMarkers(OutboxRecord record) async {
    final repo = _locationsRepository;
    if (repo == null) {
      throw StateError(
        'SyncEngine cannot dispatch location_floor_markers without locationsRepository',
      );
    }
    final payload = record.payload;
    await repo.updateFloorPlanMarkers(payload['locationId'] as String, [
      for (final m in payload['markers'] as List)
        FloorPlanMarker.fromJson(m as Map<String, dynamic>),
    ]);
  }

  Future<void> _dispatchRecipe(OutboxRecord record) async {
    final repo = _recipesRepository;
    if (repo == null) {
      throw StateError(
        'SyncEngine cannot dispatch recipe without recipesRepository',
      );
    }
    final payload = record.payload;
    switch (record.operation) {
      case OutboxOperation.create:
        final request = RecipeCreate.fromJson(
          payload['request'] as Map<String, dynamic>,
        );
        await repo.createRecipe(request);
      case OutboxOperation.update:
        final id = payload['id'] as String;
        final request = RecipeUpdate.fromJson(
          payload['request'] as Map<String, dynamic>,
        );
        await repo.updateRecipe(id, request);
      case OutboxOperation.delete:
        await repo.deleteRecipe(payload['id'] as String);
    }
  }

  Future<void> _dispatchTemplate(OutboxRecord record) async {
    final repo = _templatesRepository;
    if (repo == null) {
      throw StateError(
        'SyncEngine cannot dispatch template without templatesRepository',
      );
    }
    final payload = record.payload;
    switch (record.operation) {
      case OutboxOperation.create:
        final request = TemplateCreateBody.fromJson(
          payload['request'] as Map<String, dynamic>,
        );
        await repo.createTemplate(request);
      case OutboxOperation.update:
        final id = payload['id'] as String;
        final request = TemplateUpdateBody.fromJson(
          payload['request'] as Map<String, dynamic>,
        );
        await repo.updateTemplate(id, request);
      case OutboxOperation.delete:
        await repo.deleteTemplate(payload['id'] as String);
    }
  }

  /// Dispatch for Wardrobe (Wave 7 offline). No conflict resolution: `wear`/
  /// `move`/`status` have no meaningful baseline to compare against, and
  /// `update` has none either — `WardrobeItem` carries no `updated_at` field
  /// at all, so a replayed `PUT` is just a full-replacement last-write-wins,
  /// same as an online one (see `CachedWardrobeItemsRepository`'s doc
  /// comment). After a successful replay, acks the mutation via
  /// `POST /outbox/ack` — record-keeping only, never re-attempted and never
  /// allowed to undo the `markSynced` that follows a successful mutation
  /// (outbox.md).
  Future<void> _dispatchWardrobe(OutboxRecord record) async {
    final repo = _wardrobeItemsRepository;
    if (repo == null) {
      throw StateError(
        'SyncEngine cannot dispatch wardrobe_item without wardrobeItemsRepository',
      );
    }
    final payload = record.payload;
    final id = payload['id'] as String;
    final kind = payload['kind'] as String? ?? 'update';
    final requestJson = payload['request'] as Map<String, dynamic>;

    final Map<String, dynamic> responseJson;
    switch (kind) {
      case 'wear':
        final result = await repo.logWear(
          id,
          WardrobeWearRequest.fromJson(requestJson),
        );
        responseJson = {
          'idempotent': result.idempotent,
          if (result.event != null) 'event': result.event!.toJson(),
        };
      case 'move':
        final result = await repo.moveItem(
          id,
          WardrobeMoveRequest.fromJson(requestJson),
        );
        responseJson = result.toJson();
      case 'status':
        final result = await repo.changeStatus(
          id,
          WardrobeStatusChangeRequest.fromJson(requestJson),
        );
        responseJson = result.toJson();
      case 'update':
      default:
        final result = await repo.updateItem(
          id,
          WardrobeItemWriteRequest.fromJson(requestJson),
        );
        responseJson = result.toJson();
    }

    await _ackWardrobeOutbox(
      repo: repo,
      record: record,
      kind: kind,
      requestJson: requestJson,
      responseJson: responseJson,
    );
  }

  /// Best-effort ack — the mutation above already succeeded, so nothing
  /// here may throw back into the flush loop (that would leave a row that
  /// was actually applied stuck retrying forever).
  Future<void> _ackWardrobeOutbox({
    required WardrobeItemsRepository repo,
    required OutboxRecord record,
    required String kind,
    required Map<String, dynamic> requestJson,
    required Map<String, dynamic> responseJson,
  }) async {
    try {
      await repo.ackOutbox(
        WardrobeOutboxAckRequest(
          idempotencyKey: record.idempotencyKey,
          operation: kind,
          payloadHash: _sha256Hex(requestJson),
          responseStatus: 200,
          responseBodyHash: _sha256Hex(responseJson),
          source: 'offline_replay',
        ),
      );
    } on ConflictException catch (e) {
      // outbox.md: 409 idempotency_conflict — this key was already acked
      // with a different payload hash. The mutation above already
      // succeeded; record it for manual review, never block on it.
      await _recordWardrobeAckConflict(
        record: record,
        kind: kind,
        requestJson: requestJson,
        error: e,
      );
    } catch (e) {
      // Ack is audit-only. A 403 (the ack's legacy IsOwner gate can reject
      // a genuine group Owner — outbox.md) or any other ack failure must
      // never undo a mutation that already succeeded.
      developer.log('wardrobe outbox ack failed: $e', name: 'SyncEngine');
    }
  }

  Future<void> _recordWardrobeAckConflict({
    required OutboxRecord record,
    required String kind,
    required Map<String, dynamic> requestJson,
    required ConflictException error,
  }) async {
    try {
      await conflictStore.recordConflict(
        record: ConflictRecordData(
          id: 'cr-${record.id}',
          groupId: record.groupId,
          entityType: record.entityType,
          entityId: record.entityId,
          kind: ConflictKind.idempotencyConflict,
          winner: 'both',
          localSnapshotJson: jsonEncode({'kind': kind, 'request': requestJson}),
          serverSnapshotJson: jsonEncode({'error': error.message}),
          resolvedSnapshotJson: null,
          resolvedAt: clock(),
          outboxOpId: record.id,
          outboxIdempotencyKey: record.idempotencyKey,
        ),
      );
    } catch (e) {
      developer.log('wardrobe ack conflict trace write failed', error: e);
    }
  }

  String _sha256Hex(Object? value) =>
      sha256.convert(utf8.encode(jsonEncode(value))).toString();

  Future<void> _dispatchItem(OutboxRecord record) async {
    final groupId = record.groupId;
    switch (record.operation) {
      case OutboxOperation.create:
        // Creates have no server baseline (D-01); the optimistic local
        // write-through is the only side effect on this side. The
        // post-create server response is captured by the cache write in
        // CachedItemsRepository.createItem's background fan-out.
        final request = ItemCreateRequest.fromJson(
          record.payload['request'] as Map<String, dynamic>,
        );
        final created = await itemsRepository.createItem(request);
        // Swap the offline placeholder (keyed by the client- id) for the
        // server row, and repoint queued edits of it at the server id.
        await _writeItemCacheFromServer(
          groupId: groupId,
          entityId: created.id,
          serverSnapshotJson: jsonEncode(created.toJson()),
        );
        if (record.entityId != created.id) {
          await (_db.delete(_db.cachedEntities)
                ..where((t) => t.groupId.equals(groupId))
                ..where((t) => t.entityType.equals('item'))
                ..where((t) => t.entityId.equals(record.entityId)))
              .go();
        }
        await outbox.remapEntityId(
          record.entityId,
          created.id,
          baselineUpdatedAt: created.updatedAt,
        );
      case OutboxOperation.update:
        final id = record.payload['id'] as String;
        final requestJson = record.payload['request'] as Map<String, dynamic>;
        final kind = record.payload['kind'] as String? ?? 'put';
        final verdict = await _resolveItemUpdateVerdict(
          record: record,
          entityId: id,
          localRequestJson: requestJson,
          kind: kind,
        );
        await _applyItemResolution(
          verdict: verdict,
          record: record,
          entityId: id,
          requestJson: requestJson,
          kind: kind,
          groupId: groupId,
        );
      case OutboxOperation.delete:
        final id = record.payload['id'] as String;
        final verdict = await _resolveItemDeleteVerdict(
          record: record,
          entityId: id,
        );
        await _applyItemDeleteResolution(
          verdict: verdict,
          record: record,
          entityId: id,
          groupId: groupId,
        );
    }
  }

  Future<ConflictResolution> _resolveItemUpdateVerdict({
    required OutboxRecord record,
    required String entityId,
    required Map<String, dynamic> localRequestJson,
    required String kind,
  }) async {
    final baselineUpdatedAt = record.baselineUpdatedAt;
    final localPayload = jsonEncode({
      'id': entityId,
      'kind': kind,
      'request': localRequestJson,
    });
    String? serverSnapshotJson;
    DateTime? serverUpdatedAt;
    bool fetchFailed = false;
    try {
      final detail = await itemsRepository.fetchItem(entityId);
      serverSnapshotJson = jsonEncode(detail.toJson());
      serverUpdatedAt = detail.updatedAt.toUtc();
    } catch (e) {
      // A 404 is a confirmed server-side absence, not a transient failure:
      // leave serverSnapshotJson null so the resolver picks the
      // serverDeletedLocalEdited path. Anything else retries next cycle.
      fetchFailed = !_isNotFound(e);
    }
    return resolver.resolveItemUpdate(
      baselineUpdatedAt: baselineUpdatedAt,
      localMutationAt: record.createdAt,
      serverUpdatedAt: serverUpdatedAt,
      serverSnapshotJson: serverSnapshotJson,
      localSnapshotJson: localPayload,
      fetchFailed: fetchFailed,
    );
  }

  /// Feature repositories map errors to [AppException] in their `_guard`,
  /// so a 404 arrives as [NotFoundException]; tests and unguarded
  /// repositories throw the raw [DioException].
  static bool _isNotFound(Object e) =>
      e is NotFoundException ||
      (e is DioException && e.response?.statusCode == 404);

  /// Replays a queued item update and returns the authoritative server
  /// response (used to refresh the cache).
  Future<String> _replayItemUpdate({
    required String entityId,
    required Map<String, dynamic> requestJson,
    required String kind,
  }) async {
    final ItemDetail response;
    if (kind == 'patch') {
      response = await itemsRepository.patchItem(
        entityId,
        ItemPatchRequest.fromJson(requestJson),
      );
    } else {
      response = await itemsRepository.updateItem(
        entityId,
        ItemUpdateRequest.fromJson(requestJson),
      );
    }
    return jsonEncode(response.toJson());
  }

  Future<void> _applyItemResolution({
    required ConflictResolution verdict,
    required OutboxRecord record,
    required String entityId,
    required Map<String, dynamic> requestJson,
    required String kind,
    required int groupId,
  }) async {
    switch (verdict) {
      case ConvergedSync():
        return; // engine marks the outbox row synced
      case OrdinarySync():
        // D-05: no conflict — replay, refresh the cache, write no trace.
        final refreshed = await _replayItemUpdate(
          entityId: entityId,
          requestJson: requestJson,
          kind: kind,
        );
        await _writeItemCacheFromServer(
          groupId: groupId,
          entityId: entityId,
          serverSnapshotJson: refreshed,
        );
      case RetryNextCycle():
        throw _RetryRequestedSignal();
      case LwwServerNewer(:final serverSnapshotJson, :final localSnapshotJson):
        await _writeItemCacheFromServer(
          groupId: groupId,
          entityId: entityId,
          serverSnapshotJson: serverSnapshotJson,
        );
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: localSnapshotJson,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: serverSnapshotJson,
        );
      case LwwLocalNewer(:final localSnapshotJson, :final serverSnapshotJson):
        // Cache the authoritative server response of the replay itself —
        // a separate re-fetch could fail after the write already landed
        // and re-queue an applied mutation.
        final refreshed = await _replayItemUpdate(
          entityId: entityId,
          requestJson: requestJson,
          kind: kind,
        );
        await _writeItemCacheFromServer(
          groupId: groupId,
          entityId: entityId,
          serverSnapshotJson: refreshed,
        );
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: localSnapshotJson,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: refreshed,
        );
      case ServerDeletedLocalEdited(:final localSnapshotJson):
        await _softDeleteItem(entityId: entityId, groupId: groupId);
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: localSnapshotJson,
          serverSnapshotJson: null,
          resolvedSnapshotJson: null,
        );
      case LocalDeletedServerEdited(:final serverSnapshotJson):
        await _softDeleteItem(entityId: entityId, groupId: groupId);
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: null,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: null,
        );
      case AdditiveMerge():
        // Items never use additive merge — treat as a no-op verdict.
        return;
    }
  }

  Future<ConflictResolution> _resolveItemDeleteVerdict({
    required OutboxRecord record,
    required String entityId,
  }) async {
    final baselineUpdatedAt = record.baselineUpdatedAt;
    String? serverSnapshotJson;
    DateTime? serverUpdatedAt;
    bool fetchFailed = false;
    try {
      final detail = await itemsRepository.fetchItem(entityId);
      serverSnapshotJson = jsonEncode(detail.toJson());
      serverUpdatedAt = detail.updatedAt.toUtc();
    } catch (e) {
      // 404 = server-confirmed absence. Both sides deleted (D-09).
      fetchFailed = !_isNotFound(e);
    }
    return resolver.resolveItemDelete(
      baselineUpdatedAt: baselineUpdatedAt,
      serverSnapshotJson: serverSnapshotJson,
      serverUpdatedAt: serverUpdatedAt,
      localSnapshotJson: jsonEncode({'id': entityId}),
      fetchFailed: fetchFailed,
    );
  }

  Future<void> _applyItemDeleteResolution({
    required ConflictResolution verdict,
    required OutboxRecord record,
    required String entityId,
    required int groupId,
  }) async {
    switch (verdict) {
      case ConvergedSync():
        return;
      case OrdinarySync():
        // D-05: server unchanged since the baseline — plain delete.
        await itemsRepository.deleteItem(entityId);
      case RetryNextCycle():
        throw _RetryRequestedSignal();
      case LwwServerNewer(:final serverSnapshotJson, :final localSnapshotJson):
        // The cached row was deleted locally; restore it from the
        // authoritative server snapshot. Then call the delete endpoint so
        // the queue can drain.
        await _writeItemCacheFromServer(
          groupId: groupId,
          entityId: entityId,
          serverSnapshotJson: serverSnapshotJson,
        );
        await itemsRepository.deleteItem(entityId);
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: localSnapshotJson,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: serverSnapshotJson,
        );
      case LwwLocalNewer(:final serverSnapshotJson):
        await itemsRepository.deleteItem(entityId);
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: null,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: serverSnapshotJson,
        );
      case ServerDeletedLocalEdited(:final localSnapshotJson):
        await _softDeleteItem(entityId: entityId, groupId: groupId);
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: localSnapshotJson,
          serverSnapshotJson: null,
          resolvedSnapshotJson: null,
        );
      case LocalDeletedServerEdited(:final serverSnapshotJson):
        await itemsRepository.deleteItem(entityId);
        await _softDeleteItem(entityId: entityId, groupId: groupId);
        await _recordTrace(
          record: record,
          verdict: verdict,
          localSnapshotJson: null,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: null,
        );
      case AdditiveMerge():
        return;
    }
  }

  /// Writes into the cache of the outbox row's own [groupId] — never the
  /// currently active group, which may have changed mid-flush.
  Future<void> _writeItemCacheFromServer({
    required int groupId,
    required String entityId,
    required String serverSnapshotJson,
  }) async {
    await _db
        .into(_db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:item:$entityId',
            groupId: groupId,
            entityType: 'item',
            entityId: entityId,
            payloadJson: serverSnapshotJson,
            updatedAt: clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _softDeleteItem({
    required String entityId,
    required int groupId,
  }) async {
    final row =
        await (_db.select(_db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals('item'))
              ..where((t) => t.entityId.equals(entityId)))
            .getSingleOrNull();
    if (row == null) return;
    final softDeleted = row.payloadJson.replaceFirst(
      '"deleted":false',
      '"deleted":true',
    );
    await (_db.update(
      _db.cachedEntities,
    )..where((t) => t.id.equals(row.id))).write(
      CachedEntitiesCompanion(
        payloadJson: Value(softDeleted),
        deleted: const Value(1),
        updatedAt: Value(clock().millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> _recordTrace({
    required OutboxRecord record,
    required ConflictResolution verdict,
    String? localSnapshotJson,
    String? serverSnapshotJson,
    String? resolvedSnapshotJson,
  }) async {
    final kind = verdict.kind;
    if (kind == null) return;
    final traceId = 'cr-${record.id}';
    final winner = switch (verdict.winner) {
      ResolutionWinner.server => 'server',
      ResolutionWinner.local => 'local',
      ResolutionWinner.both => 'both',
      null => 'unknown',
    };
    try {
      await conflictStore.recordConflict(
        record: ConflictRecordData(
          id: traceId,
          groupId: record.groupId,
          entityType: record.entityType,
          entityId: record.entityId,
          kind: kind,
          winner: winner,
          localSnapshotJson: localSnapshotJson,
          serverSnapshotJson: serverSnapshotJson,
          resolvedSnapshotJson: resolvedSnapshotJson,
          resolvedAt: clock(),
          outboxOpId: record.id,
          outboxIdempotencyKey: record.idempotencyKey,
        ),
      );
    } catch (e) {
      // T-161 protection: a trace write that fails must not roll back
      // the cache write / outbox transition. Log and continue; the next
      // resolution attempt for the same entity will write a fresh trace.
      developer.log('conflict trace write failed', error: e);
    }
  }

  /// Records [idemKey] only once its delta has actually reached the
  /// server. Recording it before the network call would turn a transient
  /// failure into a silent drop: the retry would short-circuit to synced.
  void _markPhysicalCounterApplied(String idemKey) {
    if (idemKey.isNotEmpty) _recentlyAppliedPhysicalCounterKeys.add(idemKey);
  }

  Future<void> _dispatchSpoolUse(OutboxRecord record) async {
    final printing = _printingRepository;
    if (printing == null) {
      throw StateError('printingRepository not provided to SyncEngine');
    }
    final id = record.payload['id'] as String;
    final useWeightG = (record.payload['useWeightG'] as num).toDouble();
    final baseline = (record.payload['baselineTotalG'] as num).toDouble();
    final idemKey = record.idempotencyKey;
    if (_recentlyAppliedPhysicalCounterKeys.contains(idemKey)) {
      // Duplicate idempotency key — short-circuit (D-13, T-161-08).
      return;
    }
    final spool = await printing.fetchSpool(id);
    final serverTotal = spool.weightTotal.toDouble();
    final localValue = baseline - useWeightG;
    final merged = resolver.resolvePhysicalCounter(
      currentServerValue: serverTotal,
      localValue: localValue,
      baselineValue: baseline,
      idempotencyKey: idemKey,
    );
    if (merged is RetryNextCycle) {
      throw _RetryRequestedSignal();
    }
    final additive = merged as AdditiveMerge;
    // The merged value is the new total we want on the server. The
    // backend's /use endpoint accepts a `useWeightG` consumption delta,
    // so we apply `(serverTotal - merged) > 0` as the consumption call.
    // The merged value is a target total; we trust the server to handle
    // the absolute-vs-delta math when our useWeightG is the only way to
    // land at `merged` from `serverTotal`. The trace preserves the
    // inputs for review.
    final consumptionFromMerged = serverTotal - additive.mergedValue;
    if (consumptionFromMerged > 0) {
      await printing.useSpool(
        id,
        SpoolUseRequest(useWeightG: consumptionFromMerged),
      );
    }
    _markPhysicalCounterApplied(idemKey);
    await _recordTrace(
      record: record,
      verdict: additive,
      localSnapshotJson: jsonEncode({
        'useWeightG': useWeightG,
        'baseline': baseline,
        'localValue': localValue,
      }),
      serverSnapshotJson: jsonEncode({'weightTotalG': serverTotal}),
      resolvedSnapshotJson: additive.resolvedSnapshotJson,
    );
  }

  Future<void> _dispatchSpoolMeasure(OutboxRecord record) async {
    final printing = _printingRepository;
    if (printing == null) {
      throw StateError('printingRepository not provided to SyncEngine');
    }
    final id = record.payload['id'] as String;
    final grossWeightG = (record.payload['grossWeightG'] as num).toDouble();
    final baseline = (record.payload['baselineTotalG'] as num).toDouble();
    final idemKey = record.idempotencyKey;
    if (_recentlyAppliedPhysicalCounterKeys.contains(idemKey)) {
      return;
    }
    final spool = await printing.fetchSpool(id);
    final serverTotal = spool.weightTotal.toDouble();
    final merged = resolver.resolvePhysicalCounter(
      currentServerValue: serverTotal,
      localValue: grossWeightG,
      baselineValue: baseline,
      idempotencyKey: idemKey,
    );
    if (merged is RetryNextCycle) {
      throw _RetryRequestedSignal();
    }
    final additive = merged as AdditiveMerge;
    // The merged value is the new total. Apply it as a gross measure.
    await printing.measureSpool(
      id,
      SpoolMeasureRequest(grossWeightG: additive.mergedValue),
    );
    _markPhysicalCounterApplied(idemKey);
    await _recordTrace(
      record: record,
      verdict: additive,
      localSnapshotJson: jsonEncode({
        'grossWeightG': grossWeightG,
        'baseline': baseline,
      }),
      serverSnapshotJson: jsonEncode({'weightTotalG': serverTotal}),
      resolvedSnapshotJson: additive.resolvedSnapshotJson,
    );
  }

  Future<void> _dispatchMeterReading(OutboxRecord record) async {
    final utilities = _utilitiesRepository;
    if (utilities == null) {
      throw StateError('utilitiesRepository not provided to SyncEngine');
    }
    final meterId = record.payload['meterId'] as String;
    final value = (record.payload['value'] as num).toDouble();
    final baseline = (record.payload['baselineValue'] as num).toDouble();
    final idemKey = record.idempotencyKey;
    if (_recentlyAppliedPhysicalCounterKeys.contains(idemKey)) {
      return;
    }
    final latest = await utilities.fetchLatestReading(meterId);
    final lastValue = latest == null
        ? baseline
        : (latest.value as num).toDouble();
    final merged = resolver.resolvePhysicalCounter(
      currentServerValue: lastValue,
      localValue: value,
      baselineValue: baseline,
      idempotencyKey: idemKey,
    );
    if (merged is RetryNextCycle) {
      throw _RetryRequestedSignal();
    }
    final additive = merged as AdditiveMerge;
    await utilities.createReading(
      meterId,
      MeterReadingCreate(
        value: additive.mergedValue,
        readingType: ReadingType.cumulative,
        readingAt: clock(),
      ),
    );
    _markPhysicalCounterApplied(idemKey);
    await _recordTrace(
      record: record,
      verdict: additive,
      localSnapshotJson: jsonEncode({'value': value, 'baseline': baseline}),
      serverSnapshotJson: jsonEncode({'lastValue': lastValue}),
      resolvedSnapshotJson: additive.resolvedSnapshotJson,
    );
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
    if (groupId == null || _disposed) return;

    state.value = SyncEngineState.pulling;
    lastError.value = null;
    try {
      final collected = <ItemSummary>[];
      var page = 1;
      const pageSize = 100;
      while (true) {
        final response = await itemsRepository.fetchItems(
          ItemsQuery(page: page, pageSize: pageSize),
        );
        collected.addAll(response.items);
        // An empty page ends the walk even if `total` says otherwise (rows
        // deleted mid-walk) — otherwise this loops forever.
        if (response.items.isEmpty || collected.length >= response.total) {
          break;
        }
        page++;
      }
      // The pages were fetched with whatever group header was active; if
      // the user switched group meanwhile they belong to another group.
      if (activeGroupId() != groupId) return;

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
    } catch (error, stackTrace) {
      _setError(error);
      developer.log('sync pull failed', error: error, stackTrace: stackTrace);
    } finally {
      if (!_disposed) {
        state.value = lastError.value == null
            ? SyncEngineState.idle
            : SyncEngineState.error;
      }
    }
  }

  /// Runs [flushOutbox] then [pullDeltas], in that order: the server may
  /// reject a pull-driven overwrite of a mutation it hasn't received yet,
  /// so outbox mutations must land first.
  Future<void> flushThenPull() async {
    await flushOutbox();
    if (state.value == SyncEngineState.error) return;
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
    _disposed = true;
    _retryTimer?.cancel();
    state.dispose();
    lastError.dispose();
  }

  void _setError(Object? error) {
    if (!_disposed) lastError.value = error;
  }
}

/// Internal control-flow sentinel — a ConflictResolver verdict of
/// retryNextCycle surfaces to the dispatch loop as a thrown signal so
/// the loop can break and leave the outbox row pending. Tests should
/// never observe this class directly.
class _RetryRequestedSignal implements Exception {
  const _RetryRequestedSignal();
}
