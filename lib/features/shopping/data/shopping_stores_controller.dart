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
    required this.aislesCache,
    required this.aisleMappingCache,
  });

  const ShoppingStoresState.initial()
    : stores = const <StoreOut>[],
      status = ShoppingStoresStatus.initial,
      error = null,
      mutationStatus = ShoppingMutationStatus.idle,
      mutationError = null,
      aislesCache = const <String, List<AisleOut>>{},
      aisleMappingCache = const <String, StoreCategoryMapping>{};

  final List<StoreOut> stores;
  final ShoppingStoresStatus status;
  final Object? error;
  final ShoppingMutationStatus mutationStatus;
  final Object? mutationError;
  final Map<String, List<AisleOut>> aislesCache;
  final Map<String, StoreCategoryMapping> aisleMappingCache;

  ShoppingStoresState copyWith({
    List<StoreOut>? stores,
    ShoppingStoresStatus? status,
    Object? error,
    bool clearError = false,
    ShoppingMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
    Map<String, List<AisleOut>>? aislesCache,
    Map<String, StoreCategoryMapping>? aisleMappingCache,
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
        aislesCache: Map.of(state.aislesCache)..remove(id),
        aisleMappingCache: Map.of(state.aisleMappingCache)..remove(id),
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

  Future<void> loadAisles(String storeId, {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        state.aislesCache.containsKey(storeId) &&
        state.aislesCache[storeId]!.isNotEmpty) {
      return;
    }
    try {
      final result = await _repository.fetchAisles(storeId, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = Map<String, List<AisleOut>>.of(state.aislesCache)
        ..[storeId] = result;
      state = state.copyWith(aislesCache: updated);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingStoresController] loadAisles failed for $storeId');
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ShoppingStoresController] loadAisles failed for $storeId',
      );
    }
  }

  Future<void> createAisle(String storeId, AisleCreate request) async {
    await _runMutation(() => _repository.createAisle(storeId, request, cancelToken: _cancelToken));
    await loadAisles(storeId, forceRefresh: true);
  }

  Future<void> updateAisle(
    String storeId,
    String aisleId,
    AisleUpdate request,
  ) async {
    await _runMutation(
      () => _repository.updateAisle(storeId, aisleId, request, cancelToken: _cancelToken),
    );
    await loadAisles(storeId, forceRefresh: true);
  }

  Future<void> deleteAisle(String storeId, String aisleId) async {
    await _runMutation(() => _repository.deleteAisle(storeId, aisleId, cancelToken: _cancelToken));
    await loadAisles(storeId, forceRefresh: true);
  }

  // ─── Aisle Category Mapping ────────────────────────────────────────────────────

  Future<void> loadAisleMapping(String storeId) async {
    try {
      final mapping = await _repository.fetchAisleMapping(storeId, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = Map<String, StoreCategoryMapping>.of(state.aisleMappingCache)
        ..[storeId] = mapping;
      state = state.copyWith(aisleMappingCache: updated);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[ShoppingStoresController] loadAisleMapping failed');
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ShoppingStoresController] loadAisleMapping failed');
    }
  }

  Future<void> updateAisleMappingStore(
    String storeId,
    StoreCategoryMapping mapping,
  ) async {
    await _runMutation(
      () => _repository.updateAisleMapping(storeId, mapping, cancelToken: _cancelToken),
    );
    await loadAisleMapping(storeId);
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
