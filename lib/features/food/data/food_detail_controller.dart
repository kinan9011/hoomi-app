import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/food_models.dart';
import 'food_repository.dart';
import 'food_sync.dart';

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
      consumeError: clearConsumeError
          ? null
          : (consumeError ?? this.consumeError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final foodDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<FoodDetailController, FoodDetailState, String>((ref, itemId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      late final FoodDetailController controller;
      controller = FoodDetailController(
        itemId: itemId,
        repository: ref.read(foodRepositoryProvider),
        cancelToken: cancelToken,
        onMutated: () => notifyFoodDataChanged(ref, source: controller),
      )..load();
      watchFoodDataChanges(
        ref,
        onChange: controller.reloadAfterExternalChange,
        owner: () => controller,
      );
      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class FoodDetailController extends StateNotifier<FoodDetailState> {
  FoodDetailController({
    required String itemId,
    required FoodRepository repository,
    required CancelToken cancelToken,
    void Function()? onMutated,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onMutated = onMutated,
       super(FoodDetailState.initial(itemId));

  final FoodRepository _repository;
  final CancelToken _cancelToken;

  /// Reports a successful write so the list, stats, batches… reload.
  final void Function()? _onMutated;

  /// Silent reload after a write made elsewhere (another screen, another
  /// device). Skipped before the first load and while this controller is
  /// writing — the write reloads on its own.
  void reloadAfterExternalChange() {
    if (!mounted || state.detail == null) return;
    if (state.deleteStatus == FoodMutationStatus.submitting ||
        state.deleteStatus == FoodMutationStatus.success ||
        state.batchStatus == FoodMutationStatus.submitting ||
        state.consumeStatus == FoodMutationStatus.submitting) {
      return;
    }
    unawaited(refresh());
  }

  // ─── Load / Refresh / Retry ─────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.detail == null ? FoodDetailStatus.loading : state.status,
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
      if (!mounted) return;
      state = state.copyWith(
        deleteStatus: FoodMutationStatus.success,
        clearDetail: true,
      );
      _onMutated?.call();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[FoodDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: FoodMutationStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      if (!mounted) return;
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

  Future<bool> consumeItem(ConsumeRequest request) async {
    state = state.copyWith(
      consumeStatus: FoodMutationStatus.submitting,
      clearConsumeError: true,
    );

    try {
      // The response is the updated item (FEFO across batches); a second
      // GET is not needed, and a failed reload must not report a consume
      // that already happened as failed (a retry would consume twice).
      final updated = await _repository.consumeFoodItem(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(
        status: FoodDetailStatus.loaded,
        detail: updated,
        consumeStatus: FoodMutationStatus.success,
        clearError: true,
      );
      _onMutated?.call();
      return true;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(error, null, '[FoodDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: FoodMutationStatus.failure,
        consumeError: error,
      );
      return false;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[FoodDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: FoodMutationStatus.failure,
        consumeError: error,
      );
      return false;
    }
  }

  void clearConsumeFeedback() {
    state = state.copyWith(
      consumeStatus: FoodMutationStatus.idle,
      clearConsumeError: true,
    );
  }

  // ─── Update Item ─────────────────────────────────────────────────────────────

  /// `PUT /food/items/{id}` — replaces every field (send the full form).
  /// Updates [FoodDetailState.detail] with the server copy and notifies the
  /// other food providers. Throws on failure; 409 = duplicate name.
  Future<FoodItemOut> updateItem(FoodItemUpdate request) async {
    final updated = await _repository.updateFoodItem(
      state.itemId,
      request,
      cancelToken: _cancelToken,
    );
    if (mounted) {
      state = state.copyWith(
        status: FoodDetailStatus.loaded,
        detail: updated,
        clearError: true,
      );
    }
    _onMutated?.call();
    return updated;
  }

  // ─── Batch CRUD ───────────────────────────────────────────────────────────────

  Future<void> addBatch(FoodItemBatchCreate request) =>
      _runBatchMutation(() async {
        final created = await _repository.createBatch(
          state.itemId,
          request,
          cancelToken: _cancelToken,
        );
        return (List<FoodItemBatchOut> batches) => [...batches, created];
      });

  Future<void> updateBatch(String batchId, FoodItemBatchUpdate request) =>
      _runBatchMutation(() async {
        final updated = await _repository.updateBatch(
          state.itemId,
          batchId,
          request,
          cancelToken: _cancelToken,
        );
        return (List<FoodItemBatchOut> batches) => [
          for (final b in batches) b.id == batchId ? updated : b,
        ];
      });

  Future<void> deleteBatch(String batchId) => _runBatchMutation(() async {
    await _repository.deleteBatch(
      state.itemId,
      batchId,
      cancelToken: _cancelToken,
    );
    return (List<FoodItemBatchOut> batches) => [
      for (final b in batches)
        if (b.id != batchId) b,
    ];
  });

  void clearBatchFeedback() {
    state = state.copyWith(
      batchStatus: FoodMutationStatus.idle,
      clearBatchError: true,
    );
  }

  // ─── Private helpers ─────────────────────────────────────────────────────────

  Future<bool> _loadDetail({required bool refreshing}) async {
    try {
      final detail = await _repository.fetchFoodItem(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;
      state = state.copyWith(
        status: FoodDetailStatus.loaded,
        detail: detail,
        isRefreshing: false,
        clearError: true,
      );
      return true;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return false;
      }
      if (!mounted) return false;
      printError(error, null, '[FoodDetailController] _loadDetail failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: FoodDetailStatus.notFound,
          isRefreshing: false,
          error: error,
        );
        return false;
      }
      state = state.copyWith(
        status: state.detail == null ? FoodDetailStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
      return false;
    }
  }

  /// Runs a batch write, then reloads the item (quantity, earliest expiry
  /// and price are server aggregates over the batches). The write decides
  /// success: if only the reload fails, the batch list is patched locally
  /// and the aggregates recomputed the way the server does, so the user is
  /// not told a saved batch failed (a retry would duplicate it).
  Future<void> _runBatchMutation(
    Future<List<FoodItemBatchOut> Function(List<FoodItemBatchOut>)> Function()
    action,
  ) async {
    state = state.copyWith(
      batchStatus: FoodMutationStatus.submitting,
      clearBatchError: true,
    );

    try {
      final patch = await action();
      if (!mounted) return;
      final refreshed = await _loadDetail(refreshing: true);
      if (!mounted) return;
      final current = state.detail;
      if (!refreshed && current != null) {
        state = state.copyWith(
          detail: foodItemWithBatches(current, patch(current.batches)),
        );
      }
      state = state.copyWith(
        batchStatus: FoodMutationStatus.success,
        clearBatchError: true,
      );
      _onMutated?.call();
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      if (!mounted) return;
      printError(
        error,
        null,
        '[FoodDetailController] _runBatchMutation failed',
      );
      state = state.copyWith(
        batchStatus: FoodMutationStatus.failure,
        batchError: error,
      );
    }
  }
}

/// [item] with [batches] and the item-level aggregates the server derives
/// from them: quantity = sum of active batches, expiryDate = earliest active
/// expiry, price = newest batch's price, consumedAt set only when every
/// batch is consumed.
FoodItemOut foodItemWithBatches(
  FoodItemOut item,
  List<FoodItemBatchOut> batches,
) {
  final active = batches.where((b) => b.consumedAt == null).toList();
  num quantity = 0;
  DateTime? earliest;
  for (final b in active) {
    quantity += b.quantity;
    final expiry = b.expiryDate;
    if (expiry != null && (earliest == null || expiry.isBefore(earliest))) {
      earliest = expiry;
    }
  }
  final allConsumed = batches.isNotEmpty && active.isEmpty;
  return item.copyWith(
    batches: batches,
    quantity: quantity,
    expiryDate: earliest,
    price: batches.isEmpty ? item.price : batches.last.price,
    consumedAt: allConsumed ? batches.last.consumedAt : null,
  );
}
