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
    this.aislesCache = const <String, List<StoreAisle>>{},
    this.aisleMappingCache = const <String, Map<String, List<String>>>{},
  });

  const ShoppingStoresState.initial()
    : stores = const <StoreOut>[],
      status = ShoppingStoresStatus.initial,
      error = null,
      mutationStatus = ShoppingMutationStatus.idle,
      mutationError = null,
      aislesCache = const <String, List<StoreAisle>>{},
      aisleMappingCache = const <String, Map<String, List<String>>>{};

  final List<StoreOut> stores;
  final ShoppingStoresStatus status;
  final Object? error;
  final ShoppingMutationStatus mutationStatus;
  final Object? mutationError;
  // ponytail: client-side cache — useful for trip grouping when the detail
  // screen needs aisle layout before the controller's full state lands.
  final Map<String, List<StoreAisle>> aislesCache;
  final Map<String, Map<String, List<String>>> aisleMappingCache;

  ShoppingStoresState copyWith({
    List<StoreOut>? stores,
    ShoppingStoresStatus? status,
    Object? error,
    bool clearError = false,
    ShoppingMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
    Map<String, List<StoreAisle>>? aislesCache,
    Map<String, Map<String, List<String>>>? aisleMappingCache,
  }) {
    return ShoppingStoresState(
      stores: stores ?? this.stores,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
      aislesCache: aislesCache ?? this.aislesCache,
      aisleMappingCache: aisleMappingCache ?? this.aisleMappingCache,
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
      final nextAisles = Map<String, List<StoreAisle>>.from(
        state.aislesCache,
      )..[storeId] = store.aisles;
      final nextMapping = Map<String, Map<String, List<String>>>.from(
        state.aisleMappingCache,
      )..[storeId] = store.aisleCategoryMap;
      state = state.copyWith(
        stores: nextStores,
        aislesCache: nextAisles,
        aisleMappingCache: nextMapping,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[ShoppingStoresController] loadStoreDetail failed for $storeId',
      );
      state = state.copyWith(mutationError: e);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingStoresController] loadStoreDetail failed for $storeId',
      );
      state = state.copyWith(mutationError: error);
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
      final nextAisles = <String, List<StoreAisle>>{
        for (final s in result) s.id: s.aisles,
      };
      final nextMapping = <String, Map<String, List<String>>>{
        for (final s in result) s.id: s.aisleCategoryMap,
      };
      state = state.copyWith(
        stores: result,
        aislesCache: nextAisles,
        aisleMappingCache: nextMapping,
        status: result.isEmpty
            ? ShoppingStoresStatus.empty
            : ShoppingStoresStatus.loaded,
        clearError: true,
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
      } else {
        state = state.copyWith(error: e);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingStoresController] _reload failed');
      if (state.status == ShoppingStoresStatus.loading) {
        state = state.copyWith(
          status: ShoppingStoresStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(error: error);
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