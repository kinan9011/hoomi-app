import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/supplies_models.dart';
import 'supplies_repository.dart';
import 'supplies_sync.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum SuppliesDetailStatus { initial, loading, loaded, notFound, failure }

enum SuppliesMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class SuppliesDetailState {
  const SuppliesDetailState({
    required this.itemId,
    required this.status,
    this.detail,
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.batchStatus,
    this.batchError,
    required this.restockStatus,
    this.restockError,
    required this.consumeStatus,
    this.consumeError,
  });

  const SuppliesDetailState.initial(this.itemId)
    : status = SuppliesDetailStatus.initial,
      detail = null,
      isRefreshing = false,
      error = null,
      deleteStatus = SuppliesMutationStatus.idle,
      deleteError = null,
      batchStatus = SuppliesMutationStatus.idle,
      batchError = null,
      restockStatus = SuppliesMutationStatus.idle,
      restockError = null,
      consumeStatus = SuppliesMutationStatus.idle,
      consumeError = null;

  final String itemId;
  final SuppliesDetailStatus status;
  final SupplyItemOut? detail;
  final bool isRefreshing;
  final Object? error;
  final SuppliesMutationStatus deleteStatus;
  final Object? deleteError;
  final SuppliesMutationStatus batchStatus;
  final Object? batchError;
  final SuppliesMutationStatus restockStatus;
  final Object? restockError;
  final SuppliesMutationStatus consumeStatus;
  final Object? consumeError;

  bool get hasLoadedDetail => detail != null;

  SuppliesDetailState copyWith({
    SuppliesDetailStatus? status,
    SupplyItemOut? detail,
    bool clearDetail = false,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    SuppliesMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
    SuppliesMutationStatus? batchStatus,
    Object? batchError,
    bool clearBatchError = false,
    SuppliesMutationStatus? restockStatus,
    Object? restockError,
    bool clearRestockError = false,
    SuppliesMutationStatus? consumeStatus,
    Object? consumeError,
    bool clearConsumeError = false,
  }) {
    return SuppliesDetailState(
      itemId: itemId,
      status: status ?? this.status,
      detail: clearDetail ? null : (detail ?? this.detail),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      batchStatus: batchStatus ?? this.batchStatus,
      batchError: clearBatchError ? null : (batchError ?? this.batchError),
      restockStatus: restockStatus ?? this.restockStatus,
      restockError: clearRestockError
          ? null
          : (restockError ?? this.restockError),
      consumeStatus: consumeStatus ?? this.consumeStatus,
      consumeError: clearConsumeError
          ? null
          : (consumeError ?? this.consumeError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final suppliesDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<SuppliesDetailController, SuppliesDetailState, String>((
      ref,
      itemId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      late final SuppliesDetailController controller;
      controller = SuppliesDetailController(
        itemId: itemId,
        repository: ref.read(suppliesRepositoryProvider),
        cancelToken: cancelToken,
        onWrite: () => notifySuppliesDataChanged(ref, source: controller),
      )..load();
      watchSuppliesDataChanges(
        ref,
        onChange: controller.reloadSilently,
        owner: () => controller,
      );
      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class SuppliesDetailController extends StateNotifier<SuppliesDetailState> {
  SuppliesDetailController({
    required String itemId,
    required SuppliesRepository repository,
    required CancelToken cancelToken,
    void Function()? onWrite,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onWrite = onWrite,
       super(SuppliesDetailState.initial(itemId));

  final SuppliesRepository _repository;
  final CancelToken _cancelToken;

  /// Reports a successful write so the list/category screens reload.
  final void Function()? _onWrite;

  void _notifyWrite() => _onWrite?.call();

  /// The last delete/restock/consume was saved offline and will sync later.
  bool get lastWriteQueued => _lastWriteQueued;
  bool _lastWriteQueued = false;

  /// Runs [write]; a write queued offline counts as done.
  Future<void> _writeOrQueue(Future<Object?> Function() write) async {
    _lastWriteQueued = false;
    try {
      await write();
    } on QueuedOfflineException {
      _lastWriteQueued = true;
    }
  }

  // ─── Load / Refresh / Retry ─────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.detail == null
          ? SuppliesDetailStatus.loading
          : state.status,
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

  /// Reloads after a write elsewhere. A failure keeps the shown detail; a
  /// deletion elsewhere turns into the not-found state.
  Future<void> reloadSilently() async {
    if (!mounted || state.detail == null) return;
    await _loadDetail(refreshing: true);
  }

  // ─── Delete Item ─────────────────────────────────────────────────────────────

  Future<void> deleteItem() async {
    state = state.copyWith(
      deleteStatus: SuppliesMutationStatus.submitting,
      clearDeleteError: true,
    );

    try {
      await _writeOrQueue(
        () => _repository.deleteSupplyItem(
          state.itemId,
          cancelToken: _cancelToken,
        ),
      );
      if (!mounted) return;
      state = state.copyWith(
        deleteStatus: SuppliesMutationStatus.success,
        clearDetail: true,
      );
      _notifyWrite();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SuppliesDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: SuppliesMutationStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      printError(error, null, '[SuppliesDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: SuppliesMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: SuppliesMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  // ─── Restock ─────────────────────────────────────────────────────────────────

  Future<void> restockItem(SupplyRestockRequest request) async {
    state = state.copyWith(
      restockStatus: SuppliesMutationStatus.submitting,
      clearRestockError: true,
    );

    try {
      await _writeOrQueue(
        () => _repository.restockSupplyItem(
          state.itemId,
          request,
          cancelToken: _cancelToken,
        ),
      );
      _notifyWrite();
      // The write succeeded: report success even if the reload failed, or a
      // retry would restock twice.
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(restockStatus: SuppliesMutationStatus.success);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesDetailController] restockItem failed');
      state = state.copyWith(
        restockStatus: SuppliesMutationStatus.failure,
        restockError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesDetailController] restockItem failed');
      state = state.copyWith(
        restockStatus: SuppliesMutationStatus.failure,
        restockError: error,
      );
    }
  }

  void clearRestockFeedback() {
    state = state.copyWith(
      restockStatus: SuppliesMutationStatus.idle,
      clearRestockError: true,
    );
  }

  // ─── Consume ─────────────────────────────────────────────────────────────────

  Future<bool> consumeItem(SupplyConsumeRequest request) async {
    state = state.copyWith(
      consumeStatus: SuppliesMutationStatus.submitting,
      clearConsumeError: true,
    );

    try {
      await _writeOrQueue(
        () => _repository.consumeSupplyItem(
          state.itemId,
          request,
          cancelToken: _cancelToken,
        ),
      );
      _notifyWrite();
      // The write succeeded: report success even if the reload failed, or a
      // retry would consume twice.
      await _loadDetail(refreshing: true);
      if (!mounted) return false;
      state = state.copyWith(consumeStatus: SuppliesMutationStatus.success);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[SuppliesDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: SuppliesMutationStatus.failure,
        consumeError: e,
      );
      return false;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[SuppliesDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: SuppliesMutationStatus.failure,
        consumeError: error,
      );
      return false;
    }
  }

  void clearConsumeFeedback() {
    state = state.copyWith(
      consumeStatus: SuppliesMutationStatus.idle,
      clearConsumeError: true,
    );
  }

  // ─── Batch CRUD ───────────────────────────────────────────────────────────────

  Future<void> addBatch(SupplyItemBatchCreate request) => _runBatchMutation(
    () => _repository.createSupplyItemBatch(
      state.itemId,
      request,
      cancelToken: _cancelToken,
    ),
  );

  Future<void> updateBatch(String batchId, SupplyItemBatchUpdate request) =>
      _runBatchMutation(
        () => _repository.updateSupplyItemBatch(
          state.itemId,
          batchId,
          request,
          cancelToken: _cancelToken,
        ),
      );

  Future<void> deleteBatch(String batchId) => _runBatchMutation(
    () => _repository.deleteSupplyItemBatch(
      state.itemId,
      batchId,
      cancelToken: _cancelToken,
    ),
  );

  void clearBatchFeedback() {
    state = state.copyWith(
      batchStatus: SuppliesMutationStatus.idle,
      clearBatchError: true,
    );
  }

  // ─── Private helpers ─────────────────────────────────────────────────────────

  Future<void> _loadDetail({required bool refreshing}) async {
    try {
      final detail = await _repository.fetchSupplyItem(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: SuppliesDetailStatus.loaded,
        detail: detail,
        isRefreshing: false,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesDetailController] _loadDetail failed');
      state = state.copyWith(
        status: SuppliesDetailStatus.failure,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesDetailController] _loadDetail failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: SuppliesDetailStatus.notFound,
          isRefreshing: false,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: SuppliesDetailStatus.failure,
        error: error,
        isRefreshing: false,
      );
    }
  }

  Future<void> _runBatchMutation(Future<void> Function() action) async {
    state = state.copyWith(
      batchStatus: SuppliesMutationStatus.submitting,
      clearBatchError: true,
    );

    try {
      await action();
      _notifyWrite();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      state = state.copyWith(batchStatus: SuppliesMutationStatus.success);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SuppliesDetailController] _runBatchMutation failed',
      );
      state = state.copyWith(
        batchStatus: SuppliesMutationStatus.failure,
        batchError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SuppliesDetailController] _runBatchMutation failed',
      );
      state = state.copyWith(
        batchStatus: SuppliesMutationStatus.failure,
        batchError: error,
      );
    }
  }
}
