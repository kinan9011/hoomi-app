import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingPrintersStatus { initial, loading, loaded, empty, failure }

enum PrintingPrintersMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingPrintersState {
  const PrintingPrintersState({
    required this.status,
    required this.printers,
    required this.mutationStatus,
    this.error,
  });

  const PrintingPrintersState.initial()
    : status = PrintingPrintersStatus.initial,
      printers = const <PrinterOut>[],
      mutationStatus = PrintingPrintersMutationStatus.idle,
      error = null;

  final PrintingPrintersStatus status;
  final List<PrinterOut> printers;
  final PrintingPrintersMutationStatus mutationStatus;
  final Object? error;

  PrintingPrintersState copyWith({
    PrintingPrintersStatus? status,
    List<PrinterOut>? printers,
    PrintingPrintersMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingPrintersState(
      status: status ?? this.status,
      printers: printers ?? this.printers,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingPrintersControllerProvider =
    StateNotifierProvider<PrintingPrintersController, PrintingPrintersState>((
      ref,
    ) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingPrintersController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingPrintersController extends StateNotifier<PrintingPrintersState> {
  PrintingPrintersController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingPrintersState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  // ─── Load / Refresh ────────────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.printers.isEmpty
          ? PrintingPrintersStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final printers = await _repository.fetchPrinters(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: printers.isEmpty
            ? PrintingPrintersStatus.empty
            : PrintingPrintersStatus.loaded,
        printers: printers,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingPrintersController] load failed');
      state = state.copyWith(
        status: state.printers.isEmpty
            ? PrintingPrintersStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingPrintersController] load failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: state.printers.isEmpty
              ? PrintingPrintersStatus.failure
              : state.status,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: state.printers.isEmpty
            ? PrintingPrintersStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  // ─── Create (called by the form sheet in create mode) ─────────────────────

  Future<PrinterOut> createPrinter(PrinterCreate request) async {
    state = state.copyWith(
      mutationStatus: PrintingPrintersMutationStatus.submitting,
      clearError: true,
    );
    try {
      final printer = await _repository.createPrinter(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return printer;
      // Refresh so the new printer shows up in the list (covers the full
      // list shape, not just optimistic prepend — keeps DB as truth). A
      // load() failure (cancel, network blip) must NOT mask the successful
      // create — the user can pull-to-refresh.
      try {
        await load();
      } catch (_) {
        // ignore — the create itself succeeded
      }
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingPrintersMutationStatus.success,
        );
      }
      return printer;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrintersController] createPrinter failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrintersMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrintersController] createPrinter failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrintersMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  // ─── Toggle (uses dedicated /toggle endpoint, divergence #7+#19) ──────────

  /// Toggles the monitoring flag for [id] via PUT /toggle. Mutates local
  /// state on success and resets the mutation flag. Rethrows non-cancel
  /// errors so the UI can show a snackbar.
  Future<PrinterOut> toggleEnabled(String id, bool enabled) async {
    state = state.copyWith(
      mutationStatus: PrintingPrintersMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.togglePrinter(
        id,
        enabled: enabled,
        cancelToken: _cancelToken,
      );
      if (!mounted) {
        return updated;
      }
      final next = state.printers
          .map((p) => p.id == id ? updated : p)
          .toList(growable: false);
      state = state.copyWith(
        printers: next,
        mutationStatus: PrintingPrintersMutationStatus.idle,
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrintersController] toggleEnabled failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrintersMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrintersController] toggleEnabled failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrintersMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingPrintersMutationStatus.idle,
      clearError: true,
    );
  }

  // ─── Delete (DELETE /printers/{id}) ──────────────────────────────────────
  // Mirrors the spool pattern: route deletes through the list controller so
  // the list refreshes on success. The detail screen's delete() exists for
  // non-list callers but the UI flow should prefer this method.

  Future<void> deletePrinter(String id) async {
    state = state.copyWith(
      mutationStatus: PrintingPrintersMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deletePrinter(id, cancelToken: _cancelToken);
      if (!mounted) return;
      try {
        await load();
      } catch (_) {
        // ignore — delete succeeded even if the follow-up refresh failed
      }
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingPrintersMutationStatus.success,
        );
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrintersController] deletePrinter failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrintersMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingPrintersController] deletePrinter failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingPrintersMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }
}
