import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';
import 'subscription_tracker_repository.dart';
import 'subscription_tracker_sync.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum SubscriptionTrackerDetailStatus {
  initial,
  loading,
  loaded,
  notFound,
  failure,
}

enum SubscriptionTrackerDetailMutationStatus {
  idle,
  submitting,
  success,
  failure,
}

// ─── State ────────────────────────────────────────────────────────────────────

class SubscriptionTrackerDetailState {
  const SubscriptionTrackerDetailState({
    required this.subscriptionId,
    required this.status,
    this.detail,
    required this.mutationStatus,
    required this.insightsStatus,
    this.insights,
    this.error,
  });

  const SubscriptionTrackerDetailState.initial(this.subscriptionId)
    : status = SubscriptionTrackerDetailStatus.initial,
      detail = null,
      mutationStatus = SubscriptionTrackerDetailMutationStatus.idle,
      insightsStatus = InsightsLoadStatus.initial,
      insights = null,
      error = null;

  final String subscriptionId;
  final SubscriptionTrackerDetailStatus status;
  final TrackedSubscriptionOut? detail;
  final SubscriptionTrackerDetailMutationStatus mutationStatus;
  final InsightsLoadStatus insightsStatus;
  final SubscriptionDetailInsights? insights;
  final Object? error;

  SubscriptionTrackerDetailState copyWith({
    SubscriptionTrackerDetailStatus? status,
    TrackedSubscriptionOut? detail,
    SubscriptionTrackerDetailMutationStatus? mutationStatus,
    InsightsLoadStatus? insightsStatus,
    SubscriptionDetailInsights? insights,
    Object? error,
    bool clearError = false,
  }) {
    return SubscriptionTrackerDetailState(
      subscriptionId: subscriptionId,
      status: status ?? this.status,
      detail: detail ?? this.detail,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      insightsStatus: insightsStatus ?? this.insightsStatus,
      insights: insights ?? this.insights,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

enum InsightsLoadStatus { initial, loading, loaded, failure }

// ─── Provider ─────────────────────────────────────────────────────────────────

/// Rebuilt on active-group / user switch. Writes made elsewhere on this
/// device (list, import, another detail page) trigger a silent reload.
final subscriptionTrackerDetailControllerProvider = StateNotifierProvider
    .autoDispose
    .family<
      SubscriptionTrackerDetailController,
      SubscriptionTrackerDetailState,
      String
    >((ref, subscriptionId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final revision = ref.read(
        subscriptionTrackerDataRevisionProvider.notifier,
      );
      late final SubscriptionTrackerDetailController controller;
      watchSubscriptionTrackerChanges(
        ref,
        onChange: () => controller.reloadIfPresent(),
        owner: () => controller,
      );
      controller = SubscriptionTrackerDetailController(
        subscriptionId: subscriptionId,
        repository: ref.read(subscriptionTrackerRepositoryProvider),
        cancelToken: cancelToken,
        // Captured now: the global notifier outlives this (possibly already
        // disposed) provider when a write completes after the page closed.
        onDataChanged: (source) => revision.bump(source: source),
      )..load();
      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

/// Every mutation returns `true` on success and `false` on failure (or when
/// another mutation is still running). On failure [SubscriptionTrackerDetailState.
/// error] holds the error (usually an `AppException` with a server message)
/// and `mutationStatus` is `failure`. On success the list, stats, upcoming
/// and history providers are notified.
class SubscriptionTrackerDetailController
    extends StateNotifier<SubscriptionTrackerDetailState> {
  SubscriptionTrackerDetailController({
    required String subscriptionId,
    required SubscriptionTrackerRepository repository,
    required CancelToken cancelToken,
    void Function(Object source)? onDataChanged,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onDataChanged = onDataChanged,
       super(SubscriptionTrackerDetailState.initial(subscriptionId));

  final SubscriptionTrackerRepository _repository;
  final CancelToken _cancelToken;
  final void Function(Object source)? _onDataChanged;
  bool _deleted = false;

  // ─── Load ────────────────────────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.detail == null
          ? SubscriptionTrackerDetailStatus.loading
          : state.status,
      insightsStatus: state.insights == null
          ? InsightsLoadStatus.loading
          : state.insightsStatus,
      clearError: true,
    );

    final subFuture = _repository
        .fetchSubscription(state.subscriptionId, cancelToken: _cancelToken)
        .then((s) => _SubResult(s: s))
        .catchError((Object e) => _SubResult(error: e));
    final insightsFuture = _repository
        .fetchInsights(state.subscriptionId, cancelToken: _cancelToken)
        .then((i) => _InsightsResult(i: i))
        .catchError((Object e) => _InsightsResult(error: e));

    final subResult = await subFuture;
    final insightsResult = await insightsFuture;
    if (!mounted) return;
    if (_isCancel(subResult.error) || _isCancel(insightsResult.error)) return;

    // Subscription: 404 is fatal; other errors preserve existing data.
    if (subResult.error != null) {
      if (subResult.error is NotFoundException) {
        state = state.copyWith(
          status: SubscriptionTrackerDetailStatus.notFound,
          error: subResult.error,
        );
        return;
      }
      state = state.copyWith(
        status: state.detail == null
            ? SubscriptionTrackerDetailStatus.failure
            : state.status,
        error: subResult.error,
      );
    } else if (subResult.s != null) {
      state = state.copyWith(
        status: SubscriptionTrackerDetailStatus.loaded,
        detail: subResult.s,
        clearError: true,
      );
    }

    _applyInsights(insightsResult);
  }

  /// Silent reload after a write made elsewhere; skipped once deleted.
  Future<void> reloadIfPresent() async {
    if (_deleted || !mounted) return;
    await load();
  }

  Future<void> _reloadInsights() async {
    final result = await _repository
        .fetchInsights(state.subscriptionId, cancelToken: _cancelToken)
        .then((i) => _InsightsResult(i: i))
        .catchError((Object e) => _InsightsResult(error: e));
    if (!mounted || _isCancel(result.error)) return;
    _applyInsights(result);
  }

  void _applyInsights(_InsightsResult result) {
    // Insights: never fatal; UI degrades to base detail if absent.
    if (result.error != null) {
      printError(
        result.error!,
        null,
        '[SubscriptionTrackerDetailController] insights load failed',
      );
      state = state.copyWith(insightsStatus: InsightsLoadStatus.failure);
    } else if (result.i != null) {
      state = state.copyWith(
        insightsStatus: InsightsLoadStatus.loaded,
        insights: result.i,
      );
    }
  }

  static bool _isCancel(Object? e) =>
      e is DioException && e.type == DioExceptionType.cancel;

  // ─── Lifecycle Actions ───────────────────────────────────────────────────────

  Future<bool> cancel() => _mutate(
    'cancel',
    () => _repository.cancelSubscription(
      state.subscriptionId,
      cancelToken: _cancelToken,
    ),
  );

  Future<bool> reactivate() => _mutate(
    'reactivate',
    () => _repository.reactivateSubscription(
      state.subscriptionId,
      cancelToken: _cancelToken,
    ),
  );

  /// [until] is a calendar day (null = paused indefinitely).
  Future<bool> pause(DateTime? until) => _mutate(
    'pause',
    () => _repository.pauseSubscription(
      state.subscriptionId,
      pauseUntil: until,
      cancelToken: _cancelToken,
    ),
  );

  Future<bool> resume() => _mutate(
    'resume',
    () => _repository.resumeSubscription(
      state.subscriptionId,
      cancelToken: _cancelToken,
    ),
  );

  Future<bool> update(TrackedSubscriptionUpdate request) => _mutate(
    'update',
    () => _repository.updateSubscription(
      state.subscriptionId,
      request,
      cancelToken: _cancelToken,
    ),
  );

  Future<bool> delete() async {
    final ok = await _mutate('delete', () async {
      await _repository.deleteSubscription(
        state.subscriptionId,
        cancelToken: _cancelToken,
      );
      return null;
    });
    return ok;
  }

  /// Runs one write. A null result (delete) leaves [state.detail] as is.
  Future<bool> _mutate(
    String label,
    Future<TrackedSubscriptionOut?> Function() request,
  ) async {
    if (state.mutationStatus ==
        SubscriptionTrackerDetailMutationStatus.submitting) {
      return false;
    }
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await request();
      if (label == 'delete') _deleted = true;
      if (!mounted) {
        _onDataChanged?.call(this);
        return true;
      }
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
      _onDataChanged?.call(this);
      // Price history / activity changed with the write.
      if (!_deleted) unawaited(_reloadInsights());
      return true;
    } catch (error) {
      if (!mounted) return false;
      if (_isCancel(error)) {
        state = state.copyWith(
          mutationStatus: SubscriptionTrackerDetailMutationStatus.idle,
        );
        return false;
      }
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] $label failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
      return false;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.idle,
      clearError: true,
    );
  }
}

class _SubResult {
  const _SubResult({this.s, this.error});
  final TrackedSubscriptionOut? s;
  final Object? error;
}

class _InsightsResult {
  const _InsightsResult({this.i, this.error});
  final SubscriptionDetailInsights? i;
  final Object? error;
}
