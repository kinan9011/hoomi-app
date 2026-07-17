import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/supplies_models.dart';
import 'supplies_repository.dart';

enum SuppliesBatchesStatus { initial, loading, loaded, empty, failure }

enum SuppliesBatchesMutationStatus { idle, submitting, success, failure }

class SuppliesBatchesState {
  const SuppliesBatchesState({
    required this.itemId,
    required this.status,
    required this.batches,
    required this.isRefreshing,
    this.error,
    this.mutationStatus = SuppliesBatchesMutationStatus.idle,
    this.mutationError,
  });

  const SuppliesBatchesState.initial(this.itemId)
    : status = SuppliesBatchesStatus.initial,
      batches = const <SupplyItemBatchOut>[],
      isRefreshing = false,
      error = null,
      mutationStatus = SuppliesBatchesMutationStatus.idle,
      mutationError = null;

  final String itemId;
  final SuppliesBatchesStatus status;
  final List<SupplyItemBatchOut> batches;
  final bool isRefreshing;
  final Object? error;
  final SuppliesBatchesMutationStatus mutationStatus;
  final Object? mutationError;

  SuppliesBatchesState copyWith({
    SuppliesBatchesStatus? status,
    List<SupplyItemBatchOut>? batches,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    SuppliesBatchesMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return SuppliesBatchesState(
      itemId: itemId,
      status: status ?? this.status,
      batches: batches ?? this.batches,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
    );
  }
}

class SuppliesBatchesController extends StateNotifier<SuppliesBatchesState> {
  SuppliesBatchesController({
    required SuppliesRepository repository,
    required CancelToken cancelToken,
    required String itemId,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(SuppliesBatchesState.initial(itemId));

  final SuppliesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: SuppliesBatchesStatus.loading,
      isRefreshing: false,
      clearError: true,
    );
    try {
      final results = await _repository.fetchSupplyItemBatches(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: results.isEmpty
            ? SuppliesBatchesStatus.empty
            : SuppliesBatchesStatus.loaded,
        batches: results,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesBatchesController] load failed');
      state = state.copyWith(status: SuppliesBatchesStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesBatchesController] load failed');
      state = state.copyWith(
        status: SuppliesBatchesStatus.failure,
        error: error,
      );
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      final results = await _repository.fetchSupplyItemBatches(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: results.isEmpty
            ? SuppliesBatchesStatus.empty
            : SuppliesBatchesStatus.loaded,
        batches: results,
        isRefreshing: false,
        clearError: true,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesBatchesController] refresh failed');
      state = state.copyWith(isRefreshing: false, error: error);
    }
  }

  Future<void> addBatch(SupplyItemBatchCreate request) async {
    state = state.copyWith(
      mutationStatus: SuppliesBatchesMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.createSupplyItemBatch(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.success,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesBatchesController] addBatch failed');
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesBatchesController] addBatch failed');
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> updateBatch(
    String batchId,
    SupplyItemBatchUpdate request,
  ) async {
    state = state.copyWith(
      mutationStatus: SuppliesBatchesMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.updateSupplyItemBatch(
        state.itemId,
        batchId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.success,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesBatchesController] updateBatch failed');
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesBatchesController] updateBatch failed');
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteBatch(String batchId) async {
    state = state.copyWith(
      mutationStatus: SuppliesBatchesMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.deleteSupplyItemBatch(
        state.itemId,
        batchId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.success,
      );
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesBatchesController] deleteBatch failed');
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesBatchesController] deleteBatch failed');
      state = state.copyWith(
        mutationStatus: SuppliesBatchesMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: SuppliesBatchesMutationStatus.idle,
      clearMutationError: true,
    );
  }
}

final suppliesBatchesControllerProvider = StateNotifierProvider.autoDispose
    .family<SuppliesBatchesController, SuppliesBatchesState, String>((
      ref,
      itemId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SuppliesBatchesController(
        repository: ref.read(suppliesRepositoryProvider),
        cancelToken: cancelToken,
        itemId: itemId,
      )..load();
    });
