import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/food_models.dart';
import 'food_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum FoodDetailStatus { initial, loading, loaded, notFound, failure }

enum FoodMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class FoodDetailState {
  const FoodDetailState({
    required this.itemId,
    required this.status,
    this.detail,
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.batchStatus,
    this.batchError,
    required this.consumeStatus,
    this.consumeError,
  });


  const FoodDetailState.initial(this.itemId)
    : status = FoodDetailStatus.initial,
      detail = null,
      isRefreshing = false,
      error = null,
      deleteStatus = FoodMutationStatus.idle,
      deleteError = null,
      batchStatus = FoodMutationStatus.idle,
      batchError = null,
      consumeStatus = FoodMutationStatus.idle,
      consumeError = null;

  final String itemId;
  final FoodDetailStatus status;
  final FoodItemOut? detail;
  final bool isRefreshing;
  final Object? error;
  final FoodMutationStatus deleteStatus;
  final Object? deleteError;
  final FoodMutationStatus batchStatus;
  final Object? batchError;
  final FoodMutationStatus consumeStatus;
  final Object? consumeError;

  bool get hasLoadedDetail => detail != null;

  FoodDetailState copyWith({
    FoodDetailStatus? status,
    FoodItemOut? detail,
    bool clearDetail = false,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    FoodMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
    FoodMutationStatus? batchStatus,
    Object? batchError,
    bool clearBatchError = false,
    FoodMutationStatus? consumeStatus,
    Object? consumeError,
    bool clearConsumeError = false,
  }) {
    return FoodDetailState(
      itemId: itemId,
      status: status ?? this.status,
      detail: clearDetail ? null : (detail ?? this.detail),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      batchStatus: batchStatus ?? this.batchStatus,
      batchError: clearBatchError ? null : (batchError ?? this.batchError),
      consumeStatus: consumeStatus ?? this.consumeStatus,
      consumeError:
          clearConsumeError ? null : (consumeError ?? this.consumeError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final foodDetailControllerProvider = StateNotifierProvider.autoDispose.family<
    FoodDetailController,
    FoodDetailState,
    String>((ref, itemId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return FoodDetailController(
    itemId: itemId,
    repository: ref.read(foodRepositoryProvider),
    cancelToken: cancelToken,
  )..load();
});

// ─── Controller ───────────────────────────────────────────────────────────────

class FoodDetailController extends StateNotifier<FoodDetailState> {
  FoodDetailController({
    required String itemId,
    required FoodRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(FoodDetailState.initial(itemId));

  final FoodRepository _repository;
  final CancelToken _cancelToken;

  // ─── Load / Refresh / Retry ─────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status:
          state.detail == null ? FoodDetailStatus.loading : state.status,
      clearError: true,
    );
    await _loadDetail(refreshing: false);
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _loadDetail(refreshing: true);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  // ─── Delete Item ─────────────────────────────────────────────────────────────

  Future<void> deleteItem() async {
    state = state.copyWith(
      deleteStatus: FoodMutationStatus.submitting,
      clearDeleteError: true,
    );

    try {
      await _repository.deleteFoodItem(state.itemId, cancelToken: _cancelToken);
      state = state.copyWith(
        deleteStatus: FoodMutationStatus.success,
        clearDetail: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FoodDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: FoodMutationStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      printError(error, null, '[FoodDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: FoodMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: FoodMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  // ─── Consume ─────────────────────────────────────────────────────────────────

  Future<void> consumeItem(ConsumeRequest request) async {
    state = state.copyWith(
      consumeStatus: FoodMutationStatus.submitting,
      clearConsumeError: true,
    );

    try {
      await _repository.consumeFoodItem(state.itemId, request, cancelToken: _cancelToken);
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != FoodDetailStatus.failure) {
        state = state.copyWith(consumeStatus: FoodMutationStatus.success);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: FoodMutationStatus.failure,
        consumeError: error,
      );
    }
  }

  void clearConsumeFeedback() {
    state = state.copyWith(
      consumeStatus: FoodMutationStatus.idle,
      clearConsumeError: true,
    );
  }

  // ─── Batch CRUD ───────────────────────────────────────────────────────────────

  Future<void> addBatch(FoodItemBatchCreate request) =>
      _runBatchMutation(() => _repository.createBatch(state.itemId, request, cancelToken: _cancelToken));

  Future<void> updateBatch(String batchId, FoodItemBatchUpdate request) =>
      _runBatchMutation(
        () => _repository.updateBatch(state.itemId, batchId, request, cancelToken: _cancelToken),
      );

  Future<void> deleteBatch(String batchId) =>
      _runBatchMutation(
        () => _repository.deleteBatch(state.itemId, batchId, cancelToken: _cancelToken),
      );

  void clearBatchFeedback() {
    state = state.copyWith(
      batchStatus: FoodMutationStatus.idle,
      clearBatchError: true,
    );
  }

  // ─── Private helpers ─────────────────────────────────────────────────────────

  Future<void> _loadDetail({required bool refreshing}) async {
    try {
      final detail = await _repository.fetchFoodItem(state.itemId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: FoodDetailStatus.loaded,
        detail: detail,
        isRefreshing: false,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[FoodDetailController] _loadDetail failed');
      if (e is NotFoundException) {
        state = state.copyWith(
          status: FoodDetailStatus.notFound,
          isRefreshing: false,
          error: e,
        );
        return;
      }
      state = state.copyWith(
        status: state.detail == null ? FoodDetailStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodDetailController] _loadDetail failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: FoodDetailStatus.notFound,
          isRefreshing: false,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status:
            state.detail == null ? FoodDetailStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }

  Future<void> _runBatchMutation(Future<void> Function() action) async {
    state = state.copyWith(
      batchStatus: FoodMutationStatus.submitting,
      clearBatchError: true,
    );

    try {
      await action();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != FoodDetailStatus.failure) {
        state = state.copyWith(batchStatus: FoodMutationStatus.success);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodDetailController] _runBatchMutation failed');
      state = state.copyWith(
        batchStatus: FoodMutationStatus.failure,
        batchError: error,
      );
    }
  }
}
