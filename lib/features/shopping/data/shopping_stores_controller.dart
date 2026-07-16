import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';
import 'shopping_lists_controller.dart' show ShoppingMutationStatus;
import 'shopping_repository.dart';

// ─── Status Enum ──────────────────────────────────────────────────────────────

enum ShoppingStoresStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ShoppingStoresState {
  const ShoppingStoresState({
    required this.stores,
    required this.status,
    this.error,
    required this.mutationStatus,
    this.mutationError,
  });

  const ShoppingStoresState.initial()
    : stores = const <StoreOut>[],
      status = ShoppingStoresStatus.initial,
      error = null,
      mutationStatus = ShoppingMutationStatus.idle,
      mutationError = null;

  final List<StoreOut> stores;
  final ShoppingStoresStatus status;
  final Object? error;
  final ShoppingMutationStatus mutationStatus;
  final Object? mutationError;

  ShoppingStoresState copyWith({
    List<StoreOut>? stores,
    ShoppingStoresStatus? status,
    Object? error,
    bool clearError = false,
    ShoppingMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return ShoppingStoresState(
      stores: stores ?? this.stores,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final shoppingStoresControllerProvider =
    StateNotifierProvider<ShoppingStoresController, ShoppingStoresState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ShoppingStoresController(
        repository: ref.read(shoppingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ShoppingStoresController extends StateNotifier<ShoppingStoresState> {
  ShoppingStoresController({
    required ShoppingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ShoppingStoresState.initial());

  final ShoppingRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: ShoppingStoresStatus.loading,
      clearError: true,
    );
    try {
      await _reload();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingStoresController] load failed');
      state = state.copyWith(
        status: ShoppingStoresStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingStoresController] load failed');
      state = state.copyWith(
        status: ShoppingStoresStatus.failure,
        error: error,
      );
    }
  }

  Future<void> retry() => load();

  Future<void> loadStoreDetail(String storeId) async {
    try {
      final store = await _repository.fetchStore(
        storeId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final nextStores = [
        ...state.stores.where((s) => s.id != storeId),
        store,
      ];
      state = state.copyWith(stores: nextStores);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[ShoppingStoresController] loadStoreDetail failed for $storeId',
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingStoresController] loadStoreDetail failed for $storeId',
      );
    }
  }

  Future<void> createStore(StoreCreate request) async {
    await _runMutation(() => _repository.createStore(request, cancelToken: _cancelToken));
  }

  Future<void> updateStore(String id, StoreUpdate request) async {
    if (state.mutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      mutationStatus: ShoppingMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      final updated = await _repository.updateStore(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final nextStores = state.stores
          .map((s) => s.id == id ? updated : s)
          .toList(growable: false);
      state = state.copyWith(
        stores: nextStores,
        mutationStatus: ShoppingMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingStoresController] updateStore failed');
      state = state.copyWith(
        mutationStatus: ShoppingMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingStoresController] updateStore failed');
      state = state.copyWith(
        mutationStatus: ShoppingMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteStore(String id) async {
    await _runMutation(() => _repository.deleteStore(id, cancelToken: _cancelToken));
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: ShoppingMutationStatus.idle,
      clearMutationError: true,
    );
  }

  Future<void> _reload() async {
    try {
      final result = await _repository.fetchStores(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        stores: result,
        status: result.isEmpty
            ? ShoppingStoresStatus.empty
            : ShoppingStoresStatus.loaded,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingStoresController] _reload failed');
      if (state.status == ShoppingStoresStatus.loading) {
        state = state.copyWith(
          status: ShoppingStoresStatus.failure,
          error: e,
        );
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingStoresController] _reload failed');
      if (state.status == ShoppingStoresStatus.loading) {
        state = state.copyWith(
          status: ShoppingStoresStatus.failure,
          error: error,
        );
      }
    }
  }

  Future<void> _runMutation(Future<void> Function() action) async {
    if (state.mutationStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      mutationStatus: ShoppingMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await action();
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: ShoppingMutationStatus.success);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingStoresController] mutation failed');
      state = state.copyWith(
        mutationStatus: ShoppingMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingStoresController] mutation failed');
      state = state.copyWith(
        mutationStatus: ShoppingMutationStatus.failure,
        mutationError: error,
      );
    }
  }
}