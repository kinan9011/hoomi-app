import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingSpoolDetailStatus { initial, loading, loaded, notFound, failure }

enum PrintingMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingSpoolDetailState {
  const PrintingSpoolDetailState({
    required this.spoolId,
    required this.status,
    this.spool,
    required this.jobs,
    required this.mutationStatus,
    this.error,
  });

  const PrintingSpoolDetailState.initial(this.spoolId)
    : status = PrintingSpoolDetailStatus.initial,
      spool = null,
      jobs = const <PrintJobOut>[],
      mutationStatus = PrintingMutationStatus.idle,
      error = null;

  final String spoolId;
  final PrintingSpoolDetailStatus status;
  final SpoolOut? spool;
  final List<PrintJobOut> jobs;
  final PrintingMutationStatus mutationStatus;
  final Object? error;

  PrintingSpoolDetailState copyWith({
    PrintingSpoolDetailStatus? status,
    SpoolOut? spool,
    bool clearSpool = false,
    List<PrintJobOut>? jobs,
    PrintingMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingSpoolDetailState(
      spoolId: spoolId,
      status: status ?? this.status,
      spool: clearSpool ? null : (spool ?? this.spool),
      jobs: jobs ?? this.jobs,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingSpoolDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<PrintingSpoolDetailController, PrintingSpoolDetailState, String>((
      ref,
      spoolId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingSpoolDetailController(
        spoolId: spoolId,
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingSpoolDetailController
    extends StateNotifier<PrintingSpoolDetailState> {
  PrintingSpoolDetailController({
    required String spoolId,
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(PrintingSpoolDetailState.initial(spoolId));

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  // ─── Load / Refresh ─────────────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.spool == null
          ? PrintingSpoolDetailStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final results = await Future.wait([
        _repository.fetchSpool(state.spoolId, cancelToken: _cancelToken),
        _repository.fetchSpoolJobs(state.spoolId, cancelToken: _cancelToken),
      ]);
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingSpoolDetailStatus.loaded,
        spool: results[0] as SpoolOut,
        jobs: results[1] as List<PrintJobOut>,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolDetailController] load failed');
      state = state.copyWith(
        status: state.spool == null
            ? PrintingSpoolDetailStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolDetailController] load failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: PrintingSpoolDetailStatus.notFound,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: state.spool == null
            ? PrintingSpoolDetailStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  // ─── Weight Adjustment ──────────────────────────────────────────────────────

  Future<void> adjustWeight(WeightAdjustment request) async {
    final current = state.spool;
    if (current == null) {
      // No spool loaded — fall back to legacy endpoint.
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.submitting,
        clearError: true,
      );
      try {
        final updated = await _repository.adjustSpoolWeight(
          state.spoolId,
          request,
          cancelToken: _cancelToken,
        );
        if (!mounted) return;
        state = state.copyWith(
          spool: updated,
          mutationStatus: PrintingMutationStatus.success,
        );
      } on DioException catch (error) {
        if (error.type == DioExceptionType.cancel) return;
        if (!mounted) return;
        printError(
          error,
          null,
          '[PrintingSpoolDetailController] adjustWeight failed',
        );
        state = state.copyWith(
          mutationStatus: PrintingMutationStatus.failure,
          error: error,
        );
      } catch (error) {
        if (!mounted) return;
        printError(
          error,
          null,
          '[PrintingSpoolDetailController] adjustWeight failed',
        );
        state = state.copyWith(
          mutationStatus: PrintingMutationStatus.failure,
          error: error,
        );
      }
      return;
    }

    // No-op if value matches current.
    if ((request.weightUsed - current.weightUsed).abs() < 0.001) {
      return;
    }

    // Route through the atomic primitive with computed delta. Restoration
    // (negative delta) is rejected — the legacy absolute-setpoint PATCH
    // accepted new weight < current; the atomic primitive does not.
    final delta = request.weightUsed - current.weightUsed;
    if (delta < 0) {
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: Exception(
          'Cannot restore weight via consumption endpoint.',
        ),
      );
      return;
    }

    await useSpool(SpoolUseRequest(useWeightG: delta));
  }

  /// Atomic consumption by weight OR length. Routes through
  /// `POST /v1/printing/spools/{id}/use`. On 409 (optimistic-concurrency
  /// retry exhaustion) the [ConflictException] surfaces in [state.error]
  /// and the sheet shows the retry UI.
  Future<void> useSpool(SpoolUseRequest request) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.useSpool(
        state.spoolId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        spool: updated,
        mutationStatus: PrintingMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] useSpool failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] useSpool failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }

  /// Record a gross scale reading. Routes through
  /// `PUT /v1/printing/spools/{id}/measure`.
  Future<void> measureSpool(SpoolMeasureRequest request) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.measureSpool(
        state.spoolId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        spool: updated,
        mutationStatus: PrintingMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] measureSpool failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] measureSpool failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }

  // ─── Spool Update ──────────────────────────────────────────────────────────

  Future<void> updateSpool(SpoolUpdate request) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.updateSpool(
        state.spoolId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        spool: updated,
        mutationStatus: PrintingMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] updateSpool failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] updateSpool failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }

  // ─── Job CRUD ───────────────────────────────────────────────────────────────

  Future<void> addJob(PrintJobCreate request) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      final job = await _repository.createPrintJob(
        state.spoolId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        jobs: [job, ...state.jobs],
        mutationStatus: PrintingMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolDetailController] addJob failed');
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolDetailController] addJob failed');
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> updateJob(String jobId, PrintJobUpdate request) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.updatePrintJob(
        jobId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        jobs: state.jobs
            .map((j) => j.id == jobId ? updated : j)
            .toList(growable: false),
        mutationStatus: PrintingMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] updateJob failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] updateJob failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }

  Future<void> deleteJob(String jobId) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deletePrintJob(jobId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        jobs: state.jobs.where((j) => j.id != jobId).toList(growable: false),
        mutationStatus: PrintingMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] deleteJob failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingSpoolDetailController] deleteJob failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.idle,
      clearError: true,
    );
  }
}
