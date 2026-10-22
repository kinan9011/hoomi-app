import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/connectivity_service.dart';
import '../network/network_banner.dart';
import 'conflict_record_store.dart';
import 'conflict_record_store_provider.dart';
import 'hoomi_offline_database.dart';
import 'offline_database_provider.dart';
import 'outbox_controller.dart';
import 'outbox_controller_provider.dart';
import 'sync_engine.dart';
import 'sync_engine_provider.dart';

/// Immutable snapshot of everything the sync diagnostics screen needs to
/// render. Recomputed when the underlying controllers emit (OFFUX-03,
/// D-08). Never exposes raw payload JSON, request paths, or auth data.
@immutable
class SyncDiagnosticsState {
  const SyncDiagnosticsState({
    required this.isOnline,
    required this.engineState,
    required this.lastError,
    required this.pendingMutations,
    required this.failedMutations,
    required this.pendingAttachments,
    required this.failedAttachments,
    required this.attachmentsActive,
    required this.completedAttachments,
    required this.totalAttachments,
    required this.unreviewedConflicts,
    required this.moduleTimestamps,
    required this.lastSuccessfulSync,
    required this.resyncRunning,
    this.retryAllSupported = true,
    this.pendingConflicts = const <ConflictRecordData>[],
  });

  final bool isOnline;
  final SyncEngineState engineState;
  final Object? lastError;
  final List<OutboxRecord> pendingMutations;
  final List<OutboxRecord> failedMutations;
  final int pendingAttachments;
  final int failedAttachments;
  final bool attachmentsActive;
  final int completedAttachments;
  final int totalAttachments;
  final List<ConflictRecordData> unreviewedConflicts;

  /// Conflicts still waiting for the user to resolve them.
  final List<ConflictRecordData> pendingConflicts;
  final Map<String, DateTime> moduleTimestamps;
  final DateTime? lastSuccessfulSync;
  final bool resyncRunning;
  final bool retryAllSupported;

  bool get isResyncRunning => resyncRunning;

  bool get hasAnyFailures =>
      failedMutations.isNotEmpty ||
      failedAttachments > 0 ||
      engineState == SyncEngineState.error ||
      lastError != null;

  bool get hasAnyWork =>
      pendingMutations.isNotEmpty ||
      failedMutations.isNotEmpty ||
      pendingAttachments > 0 ||
      failedAttachments > 0 ||
      attachmentsActive ||
      engineState == SyncEngineState.flushing ||
      engineState == SyncEngineState.pulling;

  bool get hasNeverSynced => lastSuccessfulSync == null;

  SyncDiagnosticsState copyWith({
    bool? isOnline,
    SyncEngineState? engineState,
    Object? lastError,
    List<OutboxRecord>? pendingMutations,
    List<OutboxRecord>? failedMutations,
    int? pendingAttachments,
    int? failedAttachments,
    bool? attachmentsActive,
    int? completedAttachments,
    int? totalAttachments,
    List<ConflictRecordData>? unreviewedConflicts,
    List<ConflictRecordData>? pendingConflicts,
    Map<String, DateTime>? moduleTimestamps,
    DateTime? lastSuccessfulSync,
    bool? resyncRunning,
    bool? retryAllSupported,
  }) {
    return SyncDiagnosticsState(
      isOnline: isOnline ?? this.isOnline,
      engineState: engineState ?? this.engineState,
      lastError: lastError ?? this.lastError,
      pendingMutations: pendingMutations ?? this.pendingMutations,
      failedMutations: failedMutations ?? this.failedMutations,
      pendingAttachments: pendingAttachments ?? this.pendingAttachments,
      failedAttachments: failedAttachments ?? this.failedAttachments,
      attachmentsActive: attachmentsActive ?? this.attachmentsActive,
      completedAttachments: completedAttachments ?? this.completedAttachments,
      totalAttachments: totalAttachments ?? this.totalAttachments,
      unreviewedConflicts: unreviewedConflicts ?? this.unreviewedConflicts,
      pendingConflicts: pendingConflicts ?? this.pendingConflicts,
      moduleTimestamps: moduleTimestamps ?? this.moduleTimestamps,
      lastSuccessfulSync: lastSuccessfulSync ?? this.lastSuccessfulSync,
      resyncRunning: resyncRunning ?? this.resyncRunning,
      retryAllSupported: retryAllSupported ?? this.retryAllSupported,
    );
  }

  static const empty = SyncDiagnosticsState(
    isOnline: true,
    engineState: SyncEngineState.idle,
    lastError: null,
    pendingMutations: <OutboxRecord>[],
    failedMutations: <OutboxRecord>[],
    pendingAttachments: 0,
    failedAttachments: 0,
    attachmentsActive: false,
    completedAttachments: 0,
    totalAttachments: 0,
    unreviewedConflicts: <ConflictRecordData>[],
    moduleTimestamps: <String, DateTime>{},
    lastSuccessfulSync: null,
    resyncRunning: false,
  );
}

/// Single-flight guard used by the diagnostics screen. Mirrors the
/// banner's [BannerRetryGuard] — both call sites coalesce duplicate manual
/// retries into the same in-flight run.
class DiagnosticsRetryGuard {
  Future<void>? _inFlight;

  bool get isRunning => _inFlight != null;

  Future<void> run(Future<void> Function() action) {
    final existing = _inFlight;
    if (existing != null) return existing;

    late Future<void> flight;
    flight = Future<void>.sync(action).whenComplete(() {
      if (identical(_inFlight, flight)) _inFlight = null;
    });
    _inFlight = flight;
    return flight;
  }
}

/// Owns the live [SyncDiagnosticsState] for the screen. Subscribes to the
/// outbox controller, the attachment controller, and the sync engine's
/// state/lastError notifiers so any transition re-derives the snapshot.
/// Conflict records are re-read on demand (after a sync cycle finishes)
/// because the conflict store does not yet expose a stream seam; the
/// diagnostics screen calls [refresh] explicitly when the user lands on
/// the screen and after any retry action.
class SyncDiagnosticsController extends ChangeNotifier {
  SyncDiagnosticsController({
    required this.syncEngine,
    required this.outbox,
    required this.attachments,
    required this.conflictStore,
    required this.db,
    required this.activeGroupId,
    bool isOnline = true,
  }) : _state = SyncDiagnosticsState.empty.copyWith(isOnline: isOnline) {
    syncEngine.state.addListener(refresh);
    syncEngine.lastError.addListener(refresh);
    outbox.addListener(refresh);
    attachments.addListener(refresh);
    unawaited(refresh());
  }

  final SyncEngine syncEngine;
  final OutboxController outbox;
  final AttachmentController attachments;
  final ConflictRecordStore conflictStore;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DiagnosticsRetryGuard _retryGuard = DiagnosticsRetryGuard();

  SyncDiagnosticsState _state;
  bool _disposed = false;
  Future<void>? _refreshInFlight;
  bool _refreshAgain = false;

  SyncDiagnosticsState get state => _state;

  bool get isResyncRunning => _retryGuard.isRunning;

  void setOnline(bool value) {
    if (_state.isOnline == value) return;
    _state = _state.copyWith(isOnline: value);
    notifyListeners();
  }

  Future<void> refresh() {
    final existing = _refreshInFlight;
    if (existing != null) {
      // The in-flight build may already have read the old rows; run once
      // more after it so this change is not lost until the next event.
      _refreshAgain = true;
      return existing;
    }

    final future = () async {
      do {
        _refreshAgain = false;
        try {
          final next = await _buildState();
          if (_disposed) return;
          _state = next;
          notifyListeners();
        } catch (error, stackTrace) {
          // Listener-driven and unawaited: never let a DB read error
          // escape as an unhandled async error. Keep the last snapshot.
          developer.log(
            'sync diagnostics refresh failed',
            error: error,
            stackTrace: stackTrace,
          );
        }
      } while (_refreshAgain && !_disposed);
    }();
    _refreshInFlight = future.whenComplete(() {
      if (identical(_refreshInFlight, future)) _refreshInFlight = null;
    });
    return _refreshInFlight!;
  }

  Future<SyncDiagnosticsState> _buildState() async {
    final groupId = activeGroupId();
    final pending = await outbox.pendingForActiveGroup();
    final failed = await outbox.failedForActiveGroup();
    final unreviewed = groupId == null
        ? const <ConflictRecordData>[]
        : await conflictStore.unreviewedForGroup(groupId: groupId);
    final pendingConflicts = groupId == null
        ? const <ConflictRecordData>[]
        : await conflictStore.pendingForGroup(groupId: groupId);
    final moduleTimestamps = await _loadModuleTimestamps(groupId);
    final lastSuccess = await _loadLastSuccessfulSync(groupId);
    return SyncDiagnosticsState(
      isOnline: _state.isOnline,
      engineState: syncEngine.state.value,
      lastError: syncEngine.lastError.value,
      pendingMutations: pending,
      failedMutations: failed,
      pendingAttachments: attachments.pendingAttachmentCount,
      failedAttachments: attachments.failedAttachmentCount,
      attachmentsActive: attachments.isUploading,
      completedAttachments: attachments.completedAttachmentCount,
      totalAttachments: attachments.totalAttachmentCount,
      unreviewedConflicts: unreviewed,
      pendingConflicts: pendingConflicts,
      moduleTimestamps: moduleTimestamps,
      lastSuccessfulSync: lastSuccess,
      resyncRunning: _retryGuard.isRunning,
    );
  }

  Future<Map<String, DateTime>> _loadModuleTimestamps(int? groupId) async {
    if (groupId == null) return const {};
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.deleted.equals(0));
    final rows = await query.get();
    final out = <String, DateTime>{};
    for (final row in rows) {
      final ts = DateTime.fromMillisecondsSinceEpoch(row.updatedAt);
      final existing = out[row.entityType];
      if (existing == null || ts.isAfter(existing)) {
        out[row.entityType] = ts;
      }
    }
    return out;
  }

  Future<DateTime?> _loadLastSuccessfulSync(int? groupId) async {
    if (groupId == null) return null;
    final query = db.select(db.syncCursors)
      ..where((t) => t.groupId.equals(groupId));
    final rows = await query.get();
    if (rows.isEmpty) return null;
    DateTime? latest;
    for (final row in rows) {
      final ts = DateTime.fromMillisecondsSinceEpoch(row.updatedAt);
      if (latest == null || ts.isAfter(latest)) {
        latest = ts;
      }
    }
    return latest;
  }

  /// Reset every failed outbox row to pending, then run the engine's
  /// push-before-pull cycle. Uses the single-flight guard so duplicate
  /// taps do not start a second cycle.
  Future<void> retryAll() async {
    if (_retryGuard.isRunning) return;
    final failedIds = _state.failedMutations.map((r) => r.id).toList();
    for (final id in failedIds) {
      await outbox.retryOne(id);
    }
    await runResync();
  }

  /// Run a single manual resync. Identical semantics to the banner's
  /// retry — `flushThenPull` + `AttachmentController.resync` (D-07,
  /// OFFUX-02).
  Future<void> runResync() async {
    if (_retryGuard.isRunning) return;
    _state = _state.copyWith(resyncRunning: true);
    // Don't notify here — `refresh()` at the end will pick up the
    // engine/attachment transitions. Avoids redundant rebuilds and
    // avoids re-entrancy on the ChangeNotifierProviderElement listener.
    await _retryGuard.run(() async {
      try {
        await syncEngine.flushThenPull();
      } finally {
        await attachments.resync();
      }
    });
    _state = _state.copyWith(resyncRunning: _retryGuard.isRunning);
    await refresh();
  }

  /// Retry a single failed outbox row by id.
  Future<void> retryOne(String id) async {
    await outbox.retryOne(id);
    await runResync();
  }

  /// Mark a single conflict record reviewed (existing affordance).
  Future<void> markConflictReviewed(String id) async {
    await conflictStore.markReviewed(id: id, reviewedAt: DateTime.now());
    await refresh();
  }

  @override
  void dispose() {
    _disposed = true;
    syncEngine.state.removeListener(refresh);
    syncEngine.lastError.removeListener(refresh);
    outbox.removeListener(refresh);
    attachments.removeListener(refresh);
    super.dispose();
  }
}

final syncDiagnosticsControllerProvider =
    ChangeNotifierProvider<SyncDiagnosticsController>((ref) {
      final controller = SyncDiagnosticsController(
        syncEngine: ref.watch(syncEngineProvider),
        outbox: ref.watch(outboxControllerProvider),
        attachments: ref.watch(attachmentControllerProvider),
        conflictStore: ref.watch(conflictRecordStoreProvider),
        db: ref.watch(appDatabaseProvider),
        activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
        isOnline: ref.read(onlineStatusProvider).valueOrNull ?? true,
      );

      ref.listen<AsyncValue<bool>>(onlineStatusProvider, (_, next) {
        final online = next.valueOrNull;
        if (online != null) controller.setOnline(online);
      });
      // ChangeNotifierProviderElement.runOnDispose already disposes the
      // notifier; registering `ref.onDispose(controller.dispose)` here
      // would double-dispose and throw in debug.
      return controller;
    });
