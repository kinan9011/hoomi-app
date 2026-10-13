import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../offline/attachment_controller.dart';
import '../offline/outbox_controller.dart';
import '../offline/outbox_controller_provider.dart';
import '../offline/sync_engine.dart';
import '../offline/sync_engine_provider.dart';
import '../../l10n/app_localizations.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';
import 'connectivity_service.dart';
import 'force_offline_provider.dart';

export '../offline/attachment_controller.dart';

enum BannerStateKind {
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
  final int pendingAttachments;
  final int failedAttachments;
  final bool attachmentsActive;
  final int completedWork;
  final int? totalWork;
  final Object? lastError;

  int get pendingWork => pendingChanges + pendingAttachments;

  int get knownTotalWork => totalWork ?? pendingWork;

  /// Error > active work > offline pending work > offline cache > hidden idle.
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
    return BannerSnapshot(
      isOnline: isOnline,
      syncState: syncEngine.state.value,
      pendingChanges: pendingChanges,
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
    this.onResync,
  });

  final Widget child;
  final VoidCallback? onOpenDiagnostics;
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
        ),
        // A visible banner already sits under the status bar; don't let the
        // page pad for it a second time.
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: snapshot.state != null,
            child: widget.child,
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
  });

  final BannerSnapshot snapshot;
  final bool retryRunning;
  final VoidCallback onRetry;
  final VoidCallback? onOpenDiagnostics;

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
            ),
    );
  }
}

class _BannerContent extends StatelessWidget {
  const _BannerContent({
    super.key,
    required this.state,
    required this.snapshot,
    required this.retryRunning,
    required this.onRetry,
    required this.onOpenDiagnostics,
  });

  final BannerState state;
  final BannerSnapshot snapshot;
  final bool retryRunning;
  final VoidCallback onRetry;
  final VoidCallback? onOpenDiagnostics;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final l10n = AppLocalizations.of(context)!;
    final (icon, label, tone, actionable) = switch (state) {
      OfflineViewingCacheState() => (
        Icons.cloud_off_outlined,
        l10n.syncBannerOffline,
        colors.inkSoft,
        false,
      ),
      OfflinePendingChangesState(:final count) => (
        Icons.cloud_upload_outlined,
        l10n.syncBannerOfflinePending(count),
        colors.warning,
        true,
      ),
      SyncingState(:final completed, :final total) => (
        Icons.sync,
        l10n.syncBannerSyncing(completed, total),
        colors.accent,
        false,
      ),
      SyncErrorState() => (
        Icons.sync_problem_outlined,
        l10n.syncBannerError,
        colors.danger,
        true,
      ),
    };
    final total = snapshot.knownTotalWork;
    final progress = total > 0
        ? (snapshot.completedWork / total).clamp(0.0, 1.0)
        : null;

    final banner = Semantics(
      container: true,
      liveRegion: true,
      label: label,
      button: actionable && onOpenDiagnostics != null,
      onTap: actionable ? onOpenDiagnostics : null,
      child: Material(
        color: tone.withValues(alpha: 0.12),
        child: SafeArea(
          bottom: false,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 28),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
              child: Row(
                children: [
                  Icon(icon, size: 16, color: tone),
                  const SizedBox(width: HoomiSpacing.xs),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: tone,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (actionable && onOpenDiagnostics != null)
                    TextButton(
                      onPressed: onOpenDiagnostics,
                      child: Text(l10n.syncBannerReview),
                    ),
                  if (state is SyncErrorState)
                    SizedBox.square(
                      dimension: 48,
                      child: retryRunning
                          ? const Center(
                              child: SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          // No tooltip: the banner sits above the Navigator's
                          // Overlay, which tooltips need.
                          : IconButton(
                              onPressed: onRetry,
                              icon: Icon(
                                Icons.refresh,
                                semanticLabel: l10n.syncBannerRetry,
                              ),
                            ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (progress == null || state is! SyncingState) return banner;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        banner,
        SizedBox(
          height: HoomiSpacing.xs,
          child: LinearProgressIndicator(value: progress, color: tone),
        ),
      ],
    );
  }
}
