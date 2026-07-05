import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingPrinterDetailStatus { initial, loading, loaded, notFound, failure }

enum PrintingPrinterMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingPrinterDetailState {
  const PrintingPrinterDetailState({
    required this.printerId,
    required this.status,
    this.printer,
    required this.mutationStatus,
    this.error,
  });

  const PrintingPrinterDetailState.initial(this.printerId)
    : status = PrintingPrinterDetailStatus.initial,
      printer = null,
      mutationStatus = PrintingPrinterMutationStatus.idle,
      error = null;

  final String printerId;
  final PrintingPrinterDetailStatus status;
  final PrinterOut? printer;
  final PrintingPrinterMutationStatus mutationStatus;
  final Object? error;

  PrintingPrinterDetailState copyWith({
    PrintingPrinterDetailStatus? status,
    PrinterOut? printer,
    bool clearPrinter = false,
    PrintingPrinterMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingPrinterDetailState(
      printerId: printerId,
      status: status ?? this.status,
      printer: clearPrinter ? null : (printer ?? this.printer),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingPrinterDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<PrintingPrinterDetailController, PrintingPrinterDetailState, String>((
      ref,
      printerId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingPrinterDetailController(
        printerId: printerId,
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingPrinterDetailController
    extends StateNotifier<PrintingPrinterDetailState> {
  PrintingPrinterDetailController({
    required String printerId,
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(PrintingPrinterDetailState.initial(printerId));

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  // ─── Load / Refresh ────────────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.printer == null
          ? PrintingPrinterDetailStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final printer = await _repository.fetchPrinter(
        state.printerId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: PrintingPrinterDetailStatus.loaded,
        printer: printer,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] load failed',
      );
      state = state.copyWith(
        status: state.printer == null
            ? PrintingPrinterDetailStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] load failed',
      );
      if (error is NotFoundException) {
        state = state.copyWith(
          status: PrintingPrinterDetailStatus.notFound,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: state.printer == null
            ? PrintingPrinterDetailStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  // ─── Update (PUT /printers/{id}) ──────────────────────────────────────────

  Future<PrinterOut> update(PrinterUpdate request) async {
    state = state.copyWith(
      mutationStatus: PrintingPrinterMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.updatePrinter(
        state.printerId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) {
        return updated;
      }
      state = state.copyWith(
        printer: updated,
        mutationStatus: PrintingPrinterMutationStatus.success,
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] update failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] update failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  // ─── Delete (DELETE /printers/{id}) ──────────────────────────────────────

  Future<void> delete() async {
    state = state.copyWith(
      mutationStatus: PrintingPrinterMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deletePrinter(
        state.printerId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.success,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] delete failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] delete failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
    }
  }

  // ─── Test connection (POST /printers/{id}/test) ──────────────────────────
  // Always returns HTTP 200; callers MUST inspect [PrinterTestResult.success]
  // first (divergence #4). The controller returns the result as-is without
  // throwing on success=false.

  Future<PrinterTestResult> testConnection() async {
    state = state.copyWith(
      mutationStatus: PrintingPrinterMutationStatus.submitting,
      clearError: true,
    );
    try {
      final result = await _repository.testSavedPrinterConnection(
        state.printerId,
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingPrinterMutationStatus.idle,
        );
      }
      return result;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] testConnection failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] testConnection failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  // ─── Toggle enabled (PUT /printers/{id}/toggle) ──────────────────────────

  Future<PrinterOut> toggleEnabled(bool enabled) async {
    state = state.copyWith(
      mutationStatus: PrintingPrinterMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.togglePrinter(
        state.printerId,
        enabled: enabled,
        cancelToken: _cancelToken,
      );
      if (!mounted) {
        return updated;
      }
      state = state.copyWith(
        printer: updated,
        mutationStatus: PrintingPrinterMutationStatus.idle,
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] toggleEnabled failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrinterDetailController] toggleEnabled failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrinterMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingPrinterMutationStatus.idle,
      clearError: true,
    );
  }
}
