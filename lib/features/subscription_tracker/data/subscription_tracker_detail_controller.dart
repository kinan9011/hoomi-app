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
    this.error,
  });

  const SubscriptionTrackerDetailState.initial(this.subscriptionId)
    : status = SubscriptionTrackerDetailStatus.initial,
      detail = null,
      mutationStatus = SubscriptionTrackerDetailMutationStatus.idle,
      error = null;

  final String subscriptionId;
  final SubscriptionTrackerDetailStatus status;
  final TrackedSubscriptionOut? detail;
  final SubscriptionTrackerDetailMutationStatus mutationStatus;
  final Object? error;

  SubscriptionTrackerDetailState copyWith({
    SubscriptionTrackerDetailStatus? status,
    TrackedSubscriptionOut? detail,
    SubscriptionTrackerDetailMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return SubscriptionTrackerDetailState(
      subscriptionId: subscriptionId,
      status: status ?? this.status,
      detail: detail ?? this.detail,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final subscriptionTrackerDetailControllerProvider = StateNotifierProvider.autoDispose.family<
    SubscriptionTrackerDetailController,
    SubscriptionTrackerDetailState,
    String>((ref, subscriptionId) {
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
      clearError: true,
    );

    try {
      final subscription =
          await _repository.fetchSubscription(state.subscriptionId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: SubscriptionTrackerDetailStatus.loaded,
        detail: subscription,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerDetailController] load failed');
      state = state.copyWith(
        status: state.detail == null
            ? SubscriptionTrackerDetailStatus.failure
            : state.status,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SubscriptionTrackerDetailController] load failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: SubscriptionTrackerDetailStatus.notFound,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: state.detail == null
            ? SubscriptionTrackerDetailStatus.failure
            : state.status,
        error: error,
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
      final updated =
          await _repository.cancelSubscription(state.subscriptionId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerDetailController] cancel failed');
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SubscriptionTrackerDetailController] cancel failed');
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
      final updated =
          await _repository.reactivateSubscription(state.subscriptionId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerDetailController] reactivate failed');
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SubscriptionTrackerDetailController] reactivate failed');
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
      printError(error, null, '[SubscriptionTrackerDetailController] pause failed');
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
      final updated =
          await _repository.resumeSubscription(state.subscriptionId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        detail: updated,
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerDetailController] resume failed');
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SubscriptionTrackerDetailController] resume failed');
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
      printError(e, null, '[SubscriptionTrackerDetailController] update failed');
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SubscriptionTrackerDetailController] update failed');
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
      await _repository.deleteSubscription(state.subscriptionId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SubscriptionTrackerDetailController] delete failed');
      state = state.copyWith(
        mutationStatus: SubscriptionTrackerDetailMutationStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SubscriptionTrackerDetailController] delete failed');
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
