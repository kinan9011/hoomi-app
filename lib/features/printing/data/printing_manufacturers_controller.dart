import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrintingManufacturersStatus { initial, loading, loaded, empty, failure }

enum PrintingManufacturersMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class PrintingManufacturersState {
  const PrintingManufacturersState({
    required this.status,
    required this.manufacturers,
    required this.mutationStatus,
    this.error,
  });

  const PrintingManufacturersState.initial()
    : status = PrintingManufacturersStatus.initial,
      manufacturers = const <ManufacturerOut>[],
      mutationStatus = PrintingManufacturersMutationStatus.idle,
      error = null;

  final PrintingManufacturersStatus status;
  final List<ManufacturerOut> manufacturers;
  final PrintingManufacturersMutationStatus mutationStatus;
  final Object? error;

  PrintingManufacturersState copyWith({
    PrintingManufacturersStatus? status,
    List<ManufacturerOut>? manufacturers,
    PrintingManufacturersMutationStatus? mutationStatus,
    Object? error,
    bool clearError = false,
  }) {
    return PrintingManufacturersState(
      status: status ?? this.status,
      manufacturers: manufacturers ?? this.manufacturers,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final printingManufacturersControllerProvider =
    StateNotifierProvider<
      PrintingManufacturersController,
      PrintingManufacturersState
    >((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return PrintingManufacturersController(
        repository: ref.read(printingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class PrintingManufacturersController
    extends StateNotifier<PrintingManufacturersState> {
  PrintingManufacturersController({
    required PrintingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const PrintingManufacturersState.initial());

  final PrintingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> refresh() => load();

  Future<void> load() async {
    state = state.copyWith(
      status: state.manufacturers.isEmpty
          ? PrintingManufacturersStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      final list = await _repository.fetchManufacturers(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: list.isEmpty
            ? PrintingManufacturersStatus.empty
            : PrintingManufacturersStatus.loaded,
        manufacturers: list,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[PrintingManufacturersController] load failed');
      state = state.copyWith(
        status: state.manufacturers.isEmpty
            ? PrintingManufacturersStatus.failure
            : state.status,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingManufacturersController] load failed');
      state = state.copyWith(
        status: state.manufacturers.isEmpty
            ? PrintingManufacturersStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  Future<ManufacturerOut> createManufacturer(ManufacturerCreate request) async {
    state = state.copyWith(
      mutationStatus: PrintingManufacturersMutationStatus.submitting,
      clearError: true,
    );
    try {
      final mfr = await _repository.createManufacturer(
        request,
        cancelToken: _cancelToken,
      );
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingManufacturersMutationStatus.success,
        );
      }
      return mfr;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingManufacturersController] createManufacturer failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingManufacturersMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingManufacturersController] createManufacturer failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingManufacturersMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<ManufacturerOut> updateManufacturer(
    String id,
    ManufacturerUpdate request,
  ) async {
    state = state.copyWith(
      mutationStatus: PrintingManufacturersMutationStatus.submitting,
      clearError: true,
    );
    try {
      final mfr = await _repository.updateManufacturer(
        id,
        request,
        cancelToken: _cancelToken,
      );
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingManufacturersMutationStatus.success,
        );
      }
      return mfr;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingManufacturersController] updateManufacturer failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingManufacturersMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingManufacturersController] updateManufacturer failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingManufacturersMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  Future<void> deleteManufacturer(String id) async {
    state = state.copyWith(
      mutationStatus: PrintingManufacturersMutationStatus.submitting,
      clearError: true,
    );
    try {
      await _repository.deleteManufacturer(id, cancelToken: _cancelToken);
      await load();
      if (mounted) {
        state = state.copyWith(
          mutationStatus: PrintingManufacturersMutationStatus.success,
        );
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingManufacturersController] deleteManufacturer failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingManufacturersMutationStatus.failure,
        error: error,
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[PrintingManufacturersController] deleteManufacturer failed',
      );
      state = state.copyWith(
        mutationStatus: PrintingManufacturersMutationStatus.failure,
        error: error,
      );
      rethrow;
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingManufacturersMutationStatus.idle,
      clearError: true,
    );
  }
}
