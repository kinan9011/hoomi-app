import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/subscription_tracker_models.dart';
import 'subscription_tracker_repository.dart';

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

final subscriptionTrackerDetailControllerProvider = StateNotifierProvider
    .autoDispose
    .family<
      SubscriptionTrackerDetailController,
      SubscriptionTrackerDetailState,
      String
    >((ref, subscriptionId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SubscriptionTrackerDetailController(
        subscriptionId: subscriptionId,
        repository: ref.read(subscriptionTrackerRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class SubscriptionTrackerDetailController
    extends StateNotifier<SubscriptionTrackerDetailState> {
  SubscriptionTrackerDetailController({
    required String subscriptionId,
    required SubscriptionTrackerRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(SubscriptionTrackerDetailState.initial(subscriptionId));

  final SubscriptionTrackerRepository _repository;
  final CancelToken _cancelToken;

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
        .catchError((Object e) {
          if (e is DioException && e.type == DioExceptionType.cancel) {
            throw e;
          }
          return _SubResult(error: e);
        });
    final insightsFuture = _repository
        .fetchInsights(state.subscriptionId, cancelToken: _cancelToken)
        .then((i) => _InsightsResult(i: i))
        .catchError((Object e) {
          if (e is DioException && e.type == DioExceptionType.cancel) {
            throw e;
          }
          return _InsightsResult(error: e);
        });

    final results = await Future.wait<Object?>([
      subFuture,
      insightsFuture,
    ], eagerError: false);

    if (!mounted) return;
    final subResult = results[0] as _SubResult;
    final insightsResult = results[1] as _InsightsResult;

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

    // Insights: never fatal; UI degrades to base detail if absent.
    if (insightsResult.error != null) {
      printError(
        insightsResult.error!,
        null,
        '[SubscriptionTrackerDetailController] insights load failed',
      );
      state = state.copyWith(insightsStatus: InsightsLoadStatus.failure);
    } else if (insightsResult.i != null) {
      state = state.copyWith(
        insightsStatus: InsightsLoadStatus.loaded,
        insights: insightsResult.i,
      );
    }
  }

  // ─── Lifecycle Actions ───────────────────────────────────────────────────────

  Future<void> cancel() async {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.cancelSubscription(
        state.subscriptionId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SubscriptionTrackerDetailController] cancel failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] cancel failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> reactivate() async {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.reactivateSubscription(
        state.subscriptionId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SubscriptionTrackerDetailController] reactivate failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] reactivate failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> pause(DateTime? until) async {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.pauseSubscription(
        state.subscriptionId,
        pauseUntil: until,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerDetailController] pause failed');
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] pause failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> resume() async {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.resumeSubscription(
        state.subscriptionId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SubscriptionTrackerDetailController] resume failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] resume failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> update(TrackedSubscriptionUpdate request) async {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.updateSubscription(
        state.subscriptionId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SubscriptionTrackerDetailController] update failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] update failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> delete() async {
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerDetailMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deleteSubscription(
        state.subscriptionId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SubscriptionTrackerDetailController] delete failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SubscriptionTrackerDetailController] delete failed',
      );
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: error,
      );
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
