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
  });

  const ShoppingStoresState.initial()
    : stores = const <StoreOut>[],
      status = ShoppingStoresStatus.initial,
      error = null,
      mutationStatus = ShoppingMutationStatus.idle,
      mutationError = null,
      aislesCache = const <String, List<AisleOut>>{};

  final List<StoreOut> stores;
  final ShoppingStoresStatus status;
  final Object? error;
  final ShoppingMutationStatus mutationStatus;
  final Object? mutationError;
  final Map<String, List<AisleOut>> aislesCache;

  ShoppingStoresState copyWith({
    List<StoreOut>? stores,
    ShoppingStoresStatus? status,
    Object? error,
    bool clearError = false,
    ShoppingMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
    Map<String, List<AisleOut>>? aislesCache,
  }) {
    return ShoppingStoresState(
      stores: stores ?? this.stores,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
      aislesCache: aislesCache ?? this.aislesCache,
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final shoppingStoresControllerProvider =
    StateNotifierProvider<ShoppingStoresController, ShoppingStoresState>((ref) {
      return ShoppingStoresController(
        repository: ref.read(shoppingRepositoryProvider),
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ShoppingStoresController extends StateNotifier<ShoppingStoresState> {
  ShoppingStoresController({required ShoppingRepository repository})
    : _repository = repository,
      super(const ShoppingStoresState.initial());

  final ShoppingRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      status: ShoppingStoresStatus.loading,
      clearError: true,
    );
    try {
      await _reload();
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
    await _runMutation(() => _repository.createStore(request));
  }

  Future<void> updateStore(String id, StoreUpdate request) async {
    await _runMutation(() => _repository.updateStore(id, request));
  }

  Future<void> deleteStore(String id) async {
    await _runMutation(() => _repository.deleteStore(id));
  }

  Future<void> loadAisles(String storeId, {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        state.aislesCache.containsKey(storeId) &&
        state.aislesCache[storeId]!.isNotEmpty) {
      return;
    }
    try {
      final result = await _repository.fetchAisles(storeId);
      if (!mounted) return;
      final updated = Map<String, List<AisleOut>>.of(state.aislesCache)
        ..[storeId] = result;
      state = state.copyWith(aislesCache: updated);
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
    await _runMutation(() => _repository.createAisle(storeId, request));
    await loadAisles(storeId, forceRefresh: true);
  }

  Future<void> updateAisle(
    String storeId,
    String aisleId,
    AisleUpdate request,
  ) async {
    await _runMutation(
      () => _repository.updateAisle(storeId, aisleId, request),
    );
    await loadAisles(storeId, forceRefresh: true);
  }

  Future<void> deleteAisle(String storeId, String aisleId) async {
    await _runMutation(() => _repository.deleteAisle(storeId, aisleId));
    await loadAisles(storeId, forceRefresh: true);
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: ShoppingMutationStatus.idle,
      clearMutationError: true,
    );
  }

  Future<void> _reload() async {
    try {
      final result = await _repository.fetchStores();
      if (!mounted) return;
      state = state.copyWith(
        stores: result,
        status: result.isEmpty
            ? ShoppingStoresStatus.empty
            : ShoppingStoresStatus.loaded,
      );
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
