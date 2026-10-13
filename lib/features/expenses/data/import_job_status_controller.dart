// Phase 22 (v2.3) — Async import job polling controller.
//
// Replaces the synchronous `/import/confirm` flow with a poll-based loop
// against `/import/jobs/{id}`. Polling uses bounded exponential backoff
// (1s → 2s → 4s, capped at ~10s, jittered) and auto-stops on terminal
// status (`completed` / `failed`). A 30-iteration-with-no-update guard
// surfaces an error instead of an infinite spinner.
//
// The controller is a plain `StateNotifier` (not `AsyncNotifier`) — the
// existing expenses module consistently uses StateNotifier, and we want
// manual control over the polling lifecycle (start, retry, cancel).

import 'dart:async';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_v23_models.dart';
import 'expenses_repository.dart';

// ─── State ────────────────────────────────────────────────────────────────────

enum ImportJobPollStatus {
  /// No job is being tracked yet.
  idle,

  /// Polling is in flight (after submit / retry).
  polling,

  /// Job reached `completed` — terminal success.
  completed,

  /// Job reached `failed` — terminal error.
  failed,

  /// Polling stopped because updatedAtMs did not advance for 30 iterations.
  stalled,

  /// Polling was cancelled by the user.
  cancelled,
}

class ImportJobPollState {
  const ImportJobPollState({
    required this.status,
    required this.jobId,
    required this.iterations,
    required this.noProgressCount,
    required this.lastError,
    required this.job,
  });

  const ImportJobPollState.initial()
    : status = ImportJobPollStatus.idle,
      jobId = null,
      iterations = 0,
      noProgressCount = 0,
      lastError = null,
      job = null;

  final ImportJobPollStatus status;
  final String? jobId;
  final int iterations;
  final int noProgressCount;
  final Object? lastError;
  final ImportJobOut? job;

  ImportJobPollState copyWith({
    ImportJobPollStatus? status,
    String? jobId,
    int? iterations,
    int? noProgressCount,
    Object? lastError,
    bool clearError = false,
    ImportJobOut? job,
  }) {
    return ImportJobPollState(
      status: status ?? this.status,
      jobId: jobId ?? this.jobId,
      iterations: iterations ?? this.iterations,
      noProgressCount: noProgressCount ?? this.noProgressCount,
      lastError: clearError ? null : (lastError ?? this.lastError),
      job: job ?? this.job,
    );
  }
}

// ─── Controller ──────────────────────────────────────────────────────────────

class ImportJobStatusController extends StateNotifier<ImportJobPollState> {
  ImportJobStatusController({
    required ExpensesRepository repository,
    Duration? backoffMin,
    Duration? backoffMax,
    int stallThreshold = 30,
    int maxConsecutiveErrors = 8,
    Random? random,
  }) : _repository = repository,
       _backoffMin = backoffMin ?? const Duration(seconds: 1),
       _backoffMax = backoffMax ?? const Duration(seconds: 10),
       _stallThreshold = stallThreshold,
       _maxConsecutiveErrors = maxConsecutiveErrors,
       _rng = random ?? Random(),
       super(const ImportJobPollState.initial());

  final ExpensesRepository _repository;
  final Duration _backoffMin;
  final Duration _backoffMax;
  final int _stallThreshold;
  final int _maxConsecutiveErrors;
  final Random _rng;

  CancelToken? _cancelToken;
  Timer? _timer;
  int _consecutiveNoProgress = 0;
  int _consecutiveErrors = 0;
  int _lastUpdatedAtMs = 0;

  /// Bounded exponential backoff with jitter: `min(maxDelay, base * 2^n)`
  /// and ±25% jitter, capped at [_backoffMax].
  Duration nextBackoff(int iteration) {
    final base = _backoffMin.inMilliseconds * (1 << iteration.clamp(0, 12));
    final capped = base.clamp(
      _backoffMin.inMilliseconds,
      _backoffMax.inMilliseconds,
    );
    final jitter = (_rng.nextDouble() - 0.5) * capped * 0.5;
    final ms = (capped + jitter).round().clamp(
      _backoffMin.inMilliseconds,
      _backoffMax.inMilliseconds,
    );
    return Duration(milliseconds: ms);
  }

  /// Start (or restart) polling for the given job id. Idempotent — calling
  /// with the same job id while polling continues the loop.
  void start(String jobId) {
    cancel(reason: null);
    _cancelToken = CancelToken();
    _consecutiveNoProgress = 0;
    _consecutiveErrors = 0;
    _lastUpdatedAtMs = 0;
    // Build a fresh state (copyWith cannot null out `job`) so a restart for
    // a different job never shows the previous job's counters.
    state = ImportJobPollState(
      status: ImportJobPollStatus.polling,
      jobId: jobId,
      iterations: 0,
      noProgressCount: 0,
      lastError: null,
      job: state.jobId == jobId ? state.job : null,
    );
    _schedulePoll(iteration: 0);
  }

  /// Retry a failed job — server resets status to `pending`. Remounts the
  /// polling controller on the same job id.
  Future<void> retry() async {
    final jobId = state.jobId;
    if (jobId == null || jobId.isEmpty) return;
    try {
      final reset = await _repository.retryImportJob(
        jobId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      start(jobId);
      // Surface the reset row immediately so the UI doesn't flash empty.
      state = state.copyWith(job: reset);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ImportJobStatusController] retry failed');
      state = state.copyWith(lastError: e);
    } catch (e, st) {
      if (!mounted) return;
      printError(e, st, '[ImportJobStatusController] retry failed');
      state = state.copyWith(lastError: e);
    }
  }

  /// Resume polling the current job after a stall or a manual stop. Unlike
  /// [retry] this does not ask the server to re-run anything — the backend
  /// rejects retry (409) for jobs that are still pending/processing.
  void resume() {
    final jobId = state.jobId;
    if (jobId == null || jobId.isEmpty) return;
    start(jobId);
  }

  /// Stop polling and mark the state as cancelled. Safe to call from any
  /// point in the lifecycle.
  void cancel({ImportJobPollStatus? reason}) {
    _timer?.cancel();
    _timer = null;
    _cancelToken?.cancel('cancelled by user');
    _cancelToken = null;
    if (!mounted) return;
    state = state.copyWith(
      status: reason ?? ImportJobPollStatus.cancelled,
      clearError: true,
    );
  }

  void _schedulePoll({required int iteration}) {
    if (!mounted) return;
    if (_cancelToken == null || _cancelToken!.isCancelled) return;
    if (state.status != ImportJobPollStatus.polling) return;
    final delay = nextBackoff(iteration);
    _timer?.cancel();
    _timer = Timer(delay, () => _pollOnce(iteration));
  }

  Future<void> _pollOnce(int iteration) async {
    final jobId = state.jobId;
    if (jobId == null || _cancelToken == null) return;
    try {
      final job = await _repository.fetchImportJob(
        jobId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      _consecutiveErrors = 0;
      // Detect "no progress" by comparing updatedAtMs.
      final updatedAt = job.updatedAtMs;
      if (updatedAt == _lastUpdatedAtMs && _lastUpdatedAtMs != 0) {
        _consecutiveNoProgress += 1;
      } else {
        _consecutiveNoProgress = 0;
        _lastUpdatedAtMs = updatedAt;
      }
      state = state.copyWith(
        job: job,
        iterations: iteration + 1,
        noProgressCount: _consecutiveNoProgress,
        clearError: true,
      );
      // Terminal?
      final terminal = switch (job.status) {
        'completed' => ImportJobPollStatus.completed,
        'failed' => ImportJobPollStatus.failed,
        'cancelled' => ImportJobPollStatus.cancelled,
        _ => null,
      };
      if (terminal != null) {
        state = state.copyWith(status: terminal);
        _timer?.cancel();
        return;
      }
      // Stall?
      if (_consecutiveNoProgress >= _stallThreshold) {
        state = state.copyWith(status: ImportJobPollStatus.stalled);
        _timer?.cancel();
        return;
      }
      _schedulePoll(iteration: iteration + 1);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ImportJobStatusController] poll failed');
      _onPollError(e, iteration);
    } catch (e, st) {
      if (!mounted) return;
      printError(e, st, '[ImportJobStatusController] poll failed');
      _onPollError(e, iteration);
    }
  }

  /// Transient failures keep polling (with backoff). A run of
  /// [_maxConsecutiveErrors] failures (e.g. 404 job-not-found, auth loss, or
  /// a long outage) stops the loop as `stalled` so the UI can offer a resume
  /// instead of spinning forever — the success-path stall guard never fires
  /// when every request fails.
  void _onPollError(Object e, int iteration) {
    _consecutiveErrors += 1;
    if (_consecutiveErrors >= _maxConsecutiveErrors) {
      _timer?.cancel();
      state = state.copyWith(status: ImportJobPollStatus.stalled, lastError: e);
      return;
    }
    state = state.copyWith(lastError: e);
    _schedulePoll(iteration: iteration + 1);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cancelToken?.cancel('disposed');
    _cancelToken = null;
    super.dispose();
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

/// One polling controller per import job. Use `ref.read(...notifier).start(id)`
/// from the wizard after enqueueing.
final importJobStatusControllerProvider = StateNotifierProvider.autoDispose
    .family<ImportJobStatusController, ImportJobPollState, String>((
      ref,
      jobId,
    ) {
      // StateNotifierProvider disposes the notifier itself (which cancels
      // the timer + in-flight request); registering `controller.dispose` in
      // `ref.onDispose` as well double-disposes and trips StateNotifier's
      // debug assertion.
      return ImportJobStatusController(
        repository: ref.read(expensesRepositoryProvider),
      )..start(jobId);
    });
