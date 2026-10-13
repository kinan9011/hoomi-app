import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

enum FoodBatchesStatus { initial, loading, loaded, empty, failure }

enum FoodBatchesMutationStatus { idle, submitting, success, failure }

class FoodBatchesState {
  const FoodBatchesState({
    required this.itemId,
    required this.status,
    required this.batches,
    required this.isRefreshing,
    this.error,
    this.mutationStatus = FoodBatchesMutationStatus.idle,
    this.mutationError,
  });

  const FoodBatchesState.initial(this.itemId)
    : status = FoodBatchesStatus.initial,
      batches = const <FoodItemBatchOut>[],
      isRefreshing = false,
      error = null,
      mutationStatus = FoodBatchesMutationStatus.idle,
      mutationError = null;

  final String itemId;
  final FoodBatchesStatus status;
  final List<FoodItemBatchOut> batches;
  final bool isRefreshing;
  final Object? error;
  final FoodBatchesMutationStatus mutationStatus;
  final Object? mutationError;

  FoodBatchesState copyWith({
    FoodBatchesStatus? status,
    List<FoodItemBatchOut>? batches,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    FoodBatchesMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return FoodBatchesState(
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

class FoodBatchesController extends StateNotifier<FoodBatchesState> {
  FoodBatchesController({
    required FoodRepository repository,
    required CancelToken cancelToken,
    required String itemId,
    void Function()? onMutated,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onMutated = onMutated,
       super(FoodBatchesState.initial(itemId));

  final FoodRepository _repository;
  final CancelToken _cancelToken;

  /// Reports a successful write so the item detail, list and stats reload
  /// (item quantity/expiry/price are aggregates over the batches).
  final void Function()? _onMutated;

  Future<void> load() async {
    state = state.copyWith(
      status: FoodBatchesStatus.loading,
      isRefreshing: false,
      clearError: true,
    );
    try {
      final results = await _repository.fetchBatches(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: results.isEmpty
            ? FoodBatchesStatus.empty
            : FoodBatchesStatus.loaded,
        batches: results,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[FoodBatchesController] load failed');
      state = state.copyWith(status: FoodBatchesStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodBatchesController] load failed');
      state = state.copyWith(status: FoodBatchesStatus.failure, error: error);
    }
  }

  /// Silent reload after a write made elsewhere; skipped while this
  /// controller is writing (the write reloads on its own).
  void reloadAfterExternalChange() {
    if (!mounted ||
        state.status == FoodBatchesStatus.initial ||
        state.mutationStatus == FoodBatchesMutationStatus.submitting) {
      return;
    }
    refresh();
  }

  Future<void> refresh() async {
    if (!mounted) return;
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      final results = await _repository.fetchBatches(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: results.isEmpty
            ? FoodBatchesStatus.empty
            : FoodBatchesStatus.loaded,
        batches: results,
        isRefreshing: false,
        clearError: true,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      if (!mounted) return;
      printError(error, null, '[FoodBatchesController] refresh failed');
      state = state.copyWith(isRefreshing: false, error: error);
    }
  }

  Future<void> addBatch(FoodItemBatchCreate request) async {
    state = state.copyWith(
      mutationStatus: FoodBatchesMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.createBatch(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(mutationStatus: FoodBatchesMutationStatus.success);
      _onMutated?.call();
      // Silent reload: keeps the list on screen instead of a spinner flash.
      await refresh();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[FoodBatchesController] addBatch failed');
      state = state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodBatchesController] addBatch failed');
      state = state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> updateBatch(String batchId, FoodItemBatchUpdate request) async {
    state = state.copyWith(
      mutationStatus: FoodBatchesMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.updateBatch(
        state.itemId,
        batchId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(mutationStatus: FoodBatchesMutationStatus.success);
      _onMutated?.call();
      // Silent reload: keeps the list on screen instead of a spinner flash.
      await refresh();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[FoodBatchesController] updateBatch failed');
      state = state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodBatchesController] updateBatch failed');
      state = state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteBatch(String batchId) async {
    state = state.copyWith(
      mutationStatus: FoodBatchesMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.deleteBatch(
        state.itemId,
        batchId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(mutationStatus: FoodBatchesMutationStatus.success);
      _onMutated?.call();
      // Silent reload: keeps the list on screen instead of a spinner flash.
      await refresh();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[FoodBatchesController] deleteBatch failed');
      state = state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodBatchesController] deleteBatch failed');
      state = state.copyWith(
        mutationStatus: FoodBatchesMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: FoodBatchesMutationStatus.idle,
      clearMutationError: true,
    );
  }
}

final foodBatchesControllerProvider = StateNotifierProvider.autoDispose
    .family<FoodBatchesController, FoodBatchesState, String>((ref, itemId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      late final FoodBatchesController controller;
      controller = FoodBatchesController(
        repository: ref.read(foodRepositoryProvider),
        cancelToken: cancelToken,
        itemId: itemId,
        onMutated: () => notifyFoodDataChanged(ref, source: controller),
      )..load();
      watchFoodDataChanges(
        ref,
        onChange: controller.reloadAfterExternalChange,
        owner: () => controller,
      );
      return controller;
    });
