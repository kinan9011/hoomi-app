import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingFilamentsStatus { initial, loading, loaded, empty, failure }

enum PrintingFilamentMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingFilamentsState {
  const PrintingFilamentsState({
    required this.status,
    required this.filaments,
    required this.mutationStatus,
    this.error,
  });

  const PrintingFilamentsState.initial()
    : status = PrintingFilamentsStatus.initial,
      filaments = const <FilamentOut>[],
      mutationStatus = PrintingFilamentMutationStatus.idle,
      error = null;

  final PrintingFilamentsStatus status;
  final List<FilamentOut> filaments;
  final PrintingFilamentMutationStatus mutationStatus;
  final Object? error;

  PrintingFilamentsState copyWith({
    PrintingFilamentsStatus? status,
    List<FilamentOut>? filaments,
    PrintingFilamentMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingFilamentsState(
      status: status ?? this.status,
      filaments: filaments ?? this.filaments,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingFilamentsControllerProvider =
    StateNotifierProvider<PrintingFilamentsController, PrintingFilamentsState>((
      ref,
    ) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingFilamentsController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingFilamentsController
    extends StateNotifier<PrintingFilamentsState> {
  PrintingFilamentsController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingFilamentsState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.filaments.isEmpty
          ? PrintingFilamentsStatus.loading
          : state.status,
      clearError: true,
    );

    try {
      final filaments = await _repository.fetchFilaments(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: filaments.isEmpty
            ? PrintingFilamentsStatus.empty
            : PrintingFilamentsStatus.loaded,
        filaments: filaments,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingFilamentsController] load failed');
      state = state.copyWith(
        status: state.filaments.isEmpty
            ? PrintingFilamentsStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingFilamentsController] load failed');
      state = state.copyWith(
        status: state.filaments.isEmpty
            ? PrintingFilamentsStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<void> refresh() => load();

  Future<FilamentOut> createFilament(FilamentCreate request) async {
    state = state.copyWith(
      mutationStatus: PrintingFilamentMutationStatus.submitting,
      clearError: true,
    );
    try {
      final filament = await _repository.createFilament(
        request,
        cancelToken: _cancelToken,
      );
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingFilamentMutationStatus.success,
        );
      }
      return filament;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingFilamentsController] createFilament failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingFilamentsController] createFilament failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<FilamentOut> updateFilament(String id, FilamentUpdate request) async {
    state = state.copyWith(
      mutationStatus: PrintingFilamentMutationStatus.submitting,
      clearError: true,
    );
    try {
      final filament = await _repository.updateFilament(
        id,
        request,
        cancelToken: _cancelToken,
      );
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingFilamentMutationStatus.success,
        );
      }
      return filament;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingFilamentsController] updateFilament failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingFilamentsController] updateFilament failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  /// Rethrows on failure, like [PrintingManufacturersController]'s delete.
  Future<void> deleteFilament(String id) async {
    state = state.copyWith(
      mutationStatus: PrintingFilamentMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deleteFilament(id, cancelToken: _cancelToken);
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingFilamentMutationStatus.success,
        );
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingFilamentsController] deleteFilament failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingFilamentsController] deleteFilament failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingFilamentMutationStatus.idle,
      clearError: true,
    );
  }
}
