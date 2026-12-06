import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../offline/attachment_controller.dart';
import '../offline/outbox_controller.dart';
import '../offline/outbox_controller_provider.dart';
import '../offline/sync_engine.dart';
import '../offline/sync_engine_provider.dart';
import '../../l10n/app_localizations.dart';
import '../theme/hoomi_glass.dart';
import '../widgets/glass/glass.dart';
import 'connectivity_service.dart';
import 'force_offline_provider.dart';

export '../offline/attachment_controller.dart';

enum BannerStateKind {
  conflicts,
  offlineViewingCache,
  offlinePendingChanges,
  syncing,
  syncError,
}

sealed class BannerState {
  const BannerState({required this.kind});

  final BannerStateKind kind;

  const factory BannerState.offlineViewingCache() = OfflineViewingCacheState;
  const factory BannerState.offlinePendingChanges({required int count}) =
      OfflinePendingChangesState;
  const factory BannerState.syncing({
    required int completed,
    required int total,
  }) = SyncingState;
  const factory BannerState.syncError({Object? error}) = SyncErrorState;
  const factory BannerState.conflicts({required int count}) = ConflictsState;
}

final class OfflineViewingCacheState extends BannerState {
  const OfflineViewingCacheState()
    : super(kind: BannerStateKind.offlineViewingCache);
}

final class OfflinePendingChangesState extends BannerState {
  const OfflinePendingChangesState({required this.count})
    : super(kind: BannerStateKind.offlinePendingChanges);

  final int count;
}

final class SyncingState extends BannerState {
  const SyncingState({required this.completed, required this.total})
    : super(kind: BannerStateKind.syncing);

  final int completed;
  final int total;
}

/// Writes the server rejected as stale (or on an entity it deleted) are
/// parked and wait for the user's decision.
final class ConflictsState extends BannerState {
  const ConflictsState({required this.count})
    : super(kind: BannerStateKind.conflicts);

  final int count;
}

final class SyncErrorState extends BannerState {
  const SyncErrorState({this.error}) : super(kind: BannerStateKind.syncError);

  final Object? error;
}

/// Immutable inputs used to derive the one visible banner state.
class BannerSnapshot {
  const BannerSnapshot({
    required this.isOnline,
    required this.syncState,
    this.pendingChanges = 0,
    this.pendingConflicts = 0,
    this.pendingAttachments = 0,
    this.failedAttachments = 0,
    this.attachmentsActive = false,
    this.completedWork = 0,
    this.totalWork,
    this.lastError,
  });

  final bool isOnline;
  final SyncEngineState syncState;
  final int pendingChanges;

  /// Parked writes waiting for the user to resolve them.
  final int pendingConflicts;
  final int pendingAttachments;
  final int failedAttachments;
  final bool attachmentsActive;
  final int completedWork;
  final int? totalWork;
  final Object? lastError;

  int get pendingWork => pendingChanges + pendingAttachments;

  int get knownTotalWork => totalWork ?? pendingWork;

  /// Error > active work > conflicts to resolve > offline pending work >
  /// offline cache > hidden idle.
  BannerState? get state {
    if (lastError != null ||
        syncState == SyncEngineState.error ||
        failedAttachments > 0) {
      return SyncErrorState(error: lastError);
    }
    if (syncState == SyncEngineState.flushing ||
        syncState == SyncEngineState.pulling ||
        attachmentsActive) {
      return SyncingState(completed: completedWork, total: knownTotalWork);
    }
    if (pendingConflicts > 0) {
      return ConflictsState(count: pendingConflicts);
    }
    if (!isOnline && pendingWork > 0) {
      return OfflinePendingChangesState(count: pendingWork);
    }
    if (!isOnline) {
      return const OfflineViewingCacheState();
    }
    return null;
  }

  BannerSnapshot copyWith({
    bool? isOnline,
    SyncEngineState? syncState,
    int? pendingChanges,
    int? pendingConflicts,
    int? pendingAttachments,
    int? failedAttachments,
    bool? attachmentsActive,
    int? completedWork,
    int? totalWork,
    Object? lastError = _unset,
  }) {
    return BannerSnapshot(
      isOnline: isOnline ?? this.isOnline,
      syncState: syncState ?? this.syncState,
      pendingChanges: pendingChanges ?? this.pendingChanges,
      pendingConflicts: pendingConflicts ?? this.pendingConflicts,
      pendingAttachments: pendingAttachments ?? this.pendingAttachments,
      failedAttachments: failedAttachments ?? this.failedAttachments,
      attachmentsActive: attachmentsActive ?? this.attachmentsActive,
      completedWork: completedWork ?? this.completedWork,
      totalWork: totalWork ?? this.totalWork,
      lastError: identical(lastError, _unset) ? this.lastError : lastError,
    );
  }

  static Future<BannerSnapshot> fromControllers({
    required bool isOnline,
    required SyncEngine syncEngine,
    required OutboxController outbox,
    required AttachmentController attachments,
  }) async {
    final pendingChanges = (await outbox.pendingForActiveGroup()).length;
    final pendingConflicts = (await outbox.conflictsForActiveGroup()).length;
    return BannerSnapshot(
      isOnline: isOnline,
      syncState: syncEngine.state.value,
      pendingChanges: pendingChanges,
      pendingConflicts: pendingConflicts,
      pendingAttachments: attachments.pendingAttachmentCount,
      failedAttachments: attachments.failedAttachmentCount,
      attachmentsActive: attachments.isUploading,
      completedWork: attachments.completedAttachmentCount,
      totalWork: attachments.totalAttachmentCount == 0
          ? null
          : attachments.totalAttachmentCount,
      lastError: syncEngine.lastError.value,
    );
  }
}

const _unset = Object();

class BannerSnapshotController extends ChangeNotifier {
  BannerSnapshotController({
    required this.syncEngine,
    required this.outbox,
    required this.attachments,
    bool isOnline = true,
  }) : _snapshot = BannerSnapshot(
         isOnline: isOnline,
         syncState: syncEngine.state.value,
         lastError: syncEngine.lastError.value,
       ) {
    syncEngine.state.addListener(refresh);
    syncEngine.lastError.addListener(refresh);
    outbox.addListener(refresh);
    attachments.addListener(refresh);
    unawaited(refresh());
  }

  final SyncEngine syncEngine;
  final OutboxController outbox;
  final AttachmentController attachments;
  BannerSnapshot _snapshot;
  Future<void>? _refreshInFlight;
  bool _disposed = false;

  BannerSnapshot get snapshot => _snapshot;

  void setOnline(bool value) {
    if (_snapshot.isOnline == value) return;
    _snapshot = _snapshot.copyWith(isOnline: value);
    notifyListeners();
  }

  Future<void> refresh() {
    final existing = _refreshInFlight;
    if (existing != null) return existing;

    final future = () async {
      final next = await BannerSnapshot.fromControllers(
        isOnline: _snapshot.isOnline,
        syncEngine: syncEngine,
        outbox: outbox,
        attachments: attachments,
      );
      if (_disposed) return;
      _snapshot = next;
      notifyListeners();
    }();
    _refreshInFlight = future.whenComplete(() => _refreshInFlight = null);
    return _refreshInFlight!;
  }

  Future<void> resync() async {
    await syncEngine.flushThenPull();
    await attachments.resync();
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

final bannerSnapshotProvider = ChangeNotifierProvider<BannerSnapshotController>(
  (ref) {
    final controller = BannerSnapshotController(
      syncEngine: ref.watch(syncEngineProvider),
      outbox: ref.watch(outboxControllerProvider),
      attachments: ref.watch(attachmentControllerProvider),
      isOnline: ref.read(onlineStatusProvider).valueOrNull ?? true,
    );

    ref.listen<AsyncValue<bool>>(onlineStatusProvider, (_, next) {
      final online = next.valueOrNull;
      if (online != null) controller.setOnline(online);
    });
    // ChangeNotifierProvider already disposes the notifier; an extra
    // ref.onDispose(controller.dispose) double-disposes and throws in debug.
    return controller;
  },
);

/// Coalesces concurrent manual retries into the first in-flight operation.
class BannerRetryGuard {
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

/// App-wide sync/offline banner. It stays above the router and derives its
/// presentation from connectivity, the sync engine, and local queue counts.
class NetworkBanner extends ConsumerStatefulWidget {
  const NetworkBanner({
    super.key,
    required this.child,
    this.onOpenDiagnostics,
    this.onOpenConflicts,
    this.onResync,
  });

  final Widget child;
  final VoidCallback? onOpenDiagnostics;

  /// Opens the list of conflicts to resolve (the banner's "Resolve" action).
  final VoidCallback? onOpenConflicts;
  final Future<void> Function()? onResync;

  @override
  ConsumerState<NetworkBanner> createState() => _NetworkBannerState();
}

class _NetworkBannerState extends ConsumerState<NetworkBanner> {
  bool _isOnline = true;
  final _retryGuard = BannerRetryGuard();

  @override
  void initState() {
    super.initState();
    // Post-frame: the force-offline branch notifies bannerSnapshotProvider
    // synchronously, which Riverpod rejects while the tree is building.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkInitial();
    });
  }

  Future<void> _checkInitial() async {
    if (ref.read(forceOfflineProvider)) {
      if (!mounted) return;
      ref.read(bannerSnapshotProvider).setOnline(false);
      return;
    }
    final online = await ref.read(connectivityServiceProvider).checkOnline();
    if (!mounted) return;
    _isOnline = online;
    ref.read(bannerSnapshotProvider).setOnline(online);
  }

  Future<void> _retry() async {
    if (_retryGuard.isRunning) return;
    final controller = ref.read(bannerSnapshotProvider);
    setState(() {});
    try {
      await _retryGuard.run(widget.onResync ?? controller.resync);
    } finally {
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(bannerSnapshotProvider);
    final onlineAsync = ref.watch(onlineStatusProvider);
    final online = onlineAsync.valueOrNull ?? _isOnline;
    final snapshot = controller.snapshot.copyWith(isOnline: online);

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        _BannerTransition(
          snapshot: snapshot,
          retryRunning: _retryGuard.isRunning,
          onRetry: _retry,
          onOpenDiagnostics: widget.onOpenDiagnostics,
          onOpenConflicts: widget.onOpenConflicts,
        ),
        // A visible banner already sits under the status bar; don't let the
        // page pad for it a second time.
        Expanded(
          // Own semantics boundary: the route's modal barrier blocks the
          // semantics of everything painted before it up to the nearest
          // boundary, which dropped the banner's live region from the tree.
          child: Semantics(
            container: true,
            child: MediaQuery.removePadding(
              context: context,
              removeTop: snapshot.state != null,
              child: widget.child,
            ),
          ),
        ),
      ],
    );
  }
}

class _BannerTransition extends StatelessWidget {
  const _BannerTransition({
    required this.snapshot,
    required this.retryRunning,
    required this.onRetry,
    required this.onOpenDiagnostics,
    required this.onOpenConflicts,
  });

  final BannerSnapshot snapshot;
  final bool retryRunning;
  final VoidCallback onRetry;
  final VoidCallback? onOpenDiagnostics;
  final VoidCallback? onOpenConflicts;

  @override
  Widget build(BuildContext context) {
    final state = snapshot.state;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 180),
      child: state == null
          ? const SizedBox.shrink(key: ValueKey('hidden'))
          : _BannerContent(
              key: ValueKey(state.kind),
              state: state,
              snapshot: snapshot,
              retryRunning: retryRunning,
              onRetry: onRetry,
              onOpenDiagnostics: onOpenDiagnostics,
              onOpenConflicts: onOpenConflicts,
            ),
    );
  }
}

/// Compact glass strip under the status bar (the `HBanner` look, sized for
/// a top strip): info tone while offline / syncing, danger on sync errors.
class _BannerContent extends StatelessWidget {
  const _BannerContent({
    super.key,
    required this.state,
    required this.snapshot,
    required this.retryRunning,
    required this.onRetry,
    required this.onOpenDiagnostics,
    required this.onOpenConflicts,
  });

  final BannerState state;
  final BannerSnapshot snapshot;
  final bool retryRunning;
  final VoidCallback onRetry;
  final VoidCallback? onOpenDiagnostics;
  final VoidCallback? onOpenConflicts;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final (icon, label, toneKind, actionable) = switch (state) {
      ConflictsState(:final count) => (
        Icons.merge_type_rounded,
        l10n.conflictBannerCount(count),
        HTone.warn,
        true,
      ),
      OfflineViewingCacheState() => (
        Icons.cloud_off_rounded,
        l10n.syncBannerOffline,
        HTone.info,
        false,
      ),
      OfflinePendingChangesState(:final count) => (
        Icons.cloud_upload_rounded,
        l10n.syncBannerOfflinePending(count),
        HTone.info,
        true,
      ),
      SyncingState(:final completed, :final total) => (
        Icons.sync_rounded,
        l10n.syncBannerSyncing(completed, total),
        HTone.info,
        false,
      ),
      SyncErrorState() => (
        Icons.sync_problem_rounded,
        l10n.syncBannerError,
        HTone.danger,
        true,
      ),
    };
    final tone = g.tone(toneKind);
    // The conflict banner opens the conflict list, every other one the
    // sync diagnostics.
    final onAction = state is ConflictsState
        ? onOpenConflicts
        : onOpenDiagnostics;
    final actionLabel = state is ConflictsState
        ? l10n.conflictBannerResolve
        : l10n.syncBannerReview;
    final total = snapshot.knownTotalWork;
    final progress = state is SyncingState && total > 0
        ? (snapshot.completedWork / total).clamp(0.0, 1.0)
        : null;
    final radius = BorderRadius.circular(g.radius.clamp(10.0, 16.0).toDouble());

    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 2, 4, 2),
        child: Row(
          children: [
            Icon(icon, size: 20, color: tone.fg),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 13.5, weight: FontWeight.w700),
              ),
            ),
            if (actionable && onAction != null)
              ConstrainedBox(
                // HButton.small is 40 high; keep the 44 dp tap target.
                constraints: const BoxConstraints(minHeight: 44),
                child: HButton.ghost(
                  small: true,
                  label: actionLabel,
                  onPressed: onAction,
                ),
              ),
            if (state is SyncErrorState)
              SizedBox.square(
                dimension: 44,
                child: retryRunning
                    ? Center(
                        child: SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: tone.fg,
                          ),
                        ),
                      )
                    : _RetryButton(
                        label: l10n.syncBannerRetry,
                        color: tone.fg,
                        onPressed: onRetry,
                      ),
              ),
          ],
        ),
      ),
    );

    final strip = DecoratedBox(
      decoration: BoxDecoration(color: tone.bg, borderRadius: radius),
      child: ClipRRect(
        borderRadius: radius,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            row,
            if (progress != null)
              SizedBox(
                height: 3,
                child: LinearProgressIndicator(
                  value: progress,
                  color: tone.fg,
                  backgroundColor: Colors.transparent,
                ),
              ),
          ],
        ),
      ),
    );

    return Semantics(
      container: true,
      liveRegion: true,
      label: label,
      button: actionable && onAction != null,
      onTap: actionable ? onAction : null,
      // The banner sits above the Navigator, so there is no Material
      // ancestor for the ink of its buttons.
      child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 2),
            child: strip,
          ),
        ),
      ),
    );
  }
}

/// Round icon-only retry button. No tooltip: the banner sits above the
/// Navigator's Overlay, which tooltips need; the label goes to semantics.
class _RetryButton extends StatelessWidget {
  const _RetryButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final circle = BorderRadius.circular(999);
    return Semantics(
      container: true,
      button: true,
      label: label,
      onTap: onPressed,
      excludeSemantics: true,
      child: Pressable(
        onTap: onPressed,
        borderRadius: circle,
        child: Center(
          child: Icon(Icons.refresh_rounded, size: 22, color: color),
        ),
      ),
    );
  }
}
