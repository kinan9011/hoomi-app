import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';
import 'shopping_lists_controller.dart' show ShoppingMutationStatus;
import 'shopping_repository.dart';

// ─── Status Enum ──────────────────────────────────────────────────────────────

enum ShoppingStoresStatus { initial, loading, loaded, empty, failure }

/// Result of [ShoppingStoresController.loadStoreDetail].
enum StoreDetailLoadResult { loaded, notFound, failed }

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
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
    );
  }
}

// ─── List helpers ─────────────────────────────────────────────────────────────

enum ShoppingStoresSort { name, recentlyUpdated }

/// Filters [stores] by [query] (name or address, case-insensitive) and sorts
/// them. Name sort is case-insensitive so a store renamed in place lands where
/// the user expects instead of where the backend's last fetch put it.
List<StoreOut> filterAndSortStores(
  List<StoreOut> stores, {
  required String query,
  required ShoppingStoresSort sort,
}) {
  final needle = query.trim().toLowerCase();
  final result = [
    for (final store in stores)
      if (needle.isEmpty ||
          store.name.toLowerCase().contains(needle) ||
          store.address.toLowerCase().contains(needle))
        store,
  ];
  int byName(StoreOut a, StoreOut b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());
  switch (sort) {
    case ShoppingStoresSort.name:
      result.sort(byName);
    case ShoppingStoresSort.recentlyUpdated:
      result.sort((a, b) {
        final at = a.updatedAt ?? a.createdAt;
        final bt = b.updatedAt ?? b.createdAt;
        if (at == null && bt == null) return byName(a, b);
        if (at == null) return 1;
        if (bt == null) return -1;
        final cmp = bt.compareTo(at);
        return cmp != 0 ? cmp : byName(a, b);
      });
  }
  return result;
}

// ─── Aisle id helpers ─────────────────────────────────────────────────────────

var _aisleIdCounter = 0;

/// Client-generated aisle id. The aisle→category map is keyed by aisle id
/// before the store is saved, so new aisles need an id up front. The backend
/// keeps it, assigns a UUID only to an empty id and rejects duplicates (422).
String newStoreAisleId() =>
    'a${DateTime.now().microsecondsSinceEpoch}-${_aisleIdCounter++}';

/// Aisle ids key the aisle→category map and trip grouping, and the editors use
/// them as widget keys. Stores saved before the backend validated aisle ids
/// can still carry null, empty or duplicate ids, so give those a fresh id and
/// move any mapping keyed by the aisle name onto it.
({List<StoreAisle> aisles, Map<String, List<String>> categoryMap})
normalizeStoreAisles(
  List<StoreAisle> aisles,
  Map<String, List<String>> categoryMap,
) {
  final seen = <String>{};
  final nextMap = Map<String, List<String>>.of(categoryMap);
  final nextAisles = <StoreAisle>[];
  for (final aisle in aisles) {
    final id = aisle.id;
    if (id != null && id.isNotEmpty && seen.add(id)) {
      nextAisles.add(aisle);
      continue;
    }
    final freshId = newStoreAisleId();
    seen.add(freshId);
    final legacy = nextMap.remove(aisle.name);
    if (legacy != null) nextMap[freshId] = legacy;
    nextAisles.add(aisle.copyWith(id: freshId));
  }
  return (aisles: nextAisles, categoryMap: nextMap);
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
  Future<void>? _inFlightLoad;

  /// Loads the store list. Concurrent calls (initial load + pull-to-refresh)
  /// share one request instead of racing each other.
  Future<void> load() => _inFlightLoad ??= _load().whenComplete(() {
    _inFlightLoad = null;
  });

  Future<void> retry() => load();

  Future<void> _load() async {
    state = state.copyWith(
      status: ShoppingStoresStatus.loading,
      clearError: true,
    );
    try {
      final result = await _repository.fetchStores(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        stores: result,
        status: result.isEmpty
            ? ShoppingStoresStatus.empty
            : ShoppingStoresStatus.loaded,
        clearError: true,
      );
    } catch (error, stackTrace) {
      if (_isCancel(error) || !mounted) return;
      printError(error, stackTrace, '[ShoppingStoresController] load failed');
      state = state.copyWith(
        status: ShoppingStoresStatus.failure,
        error: error,
      );
    }
  }

  /// Fetches one store and merges it into [ShoppingStoresState.stores]. A 404
  /// drops the store locally (deleted on another device).
  Future<StoreDetailLoadResult> loadStoreDetail(String storeId) async {
    try {
      final store = await _repository.fetchStore(
        storeId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return StoreDetailLoadResult.failed;
      state = state.copyWith(stores: _upsert(state.stores, store));
      return StoreDetailLoadResult.loaded;
    } on NotFoundException {
      if (!mounted) return StoreDetailLoadResult.notFound;
      state = state.copyWith(
        stores: state.stores
            .where((s) => s.id != storeId)
            .toList(growable: false),
      );
      return StoreDetailLoadResult.notFound;
    } catch (error, stackTrace) {
      if (_isCancel(error) || !mounted) return StoreDetailLoadResult.failed;
      printError(
        error,
        stackTrace,
        '[ShoppingStoresController] loadStoreDetail failed for $storeId',
      );
      return StoreDetailLoadResult.failed;
    }
  }

  /// Returns the created store, or null when the request failed or another
  /// store mutation was still running.
  Future<StoreOut?> createStore(StoreCreate request) async {
    StoreOut? created;
    final ok = await _runMutation(() async {
      created = await _repository.createStore(
        request,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        stores: _upsert(state.stores, created!),
        status: ShoppingStoresStatus.loaded,
      );
    });
    return ok ? created : null;
  }

  /// Applies [request] optimistically (so reordering aisles does not snap
  /// back while the request is in flight) and rolls back on failure.
  Future<bool> updateStore(String id, StoreUpdate request) {
    return _runMutation(() async {
      final previous = state.stores;
      final current = previous.where((s) => s.id == id).firstOrNull;
      if (current != null) {
        state = state.copyWith(
          stores: _upsert(
            previous,
            current.copyWith(
              name: request.name,
              description: request.description,
              address: request.address,
              color: request.color,
              aisles: request.aisles,
              aisleCategoryMap: request.aisleCategoryMap,
            ),
          ),
        );
      }
      try {
        final updated = await _repository.updateStore(
          id,
          request,
          cancelToken: _cancelToken,
        );
        if (!mounted) return;
        state = state.copyWith(stores: _upsert(state.stores, updated));
      } catch (_) {
        if (mounted) state = state.copyWith(stores: previous);
        rethrow;
      }
    });
  }

  Future<bool> deleteStore(String id) {
    return _runMutation(() async {
      await _repository.deleteStore(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final remaining = state.stores
          .where((s) => s.id != id)
          .toList(growable: false);
      state = state.copyWith(
        stores: remaining,
        status: remaining.isEmpty
            ? ShoppingStoresStatus.empty
            : ShoppingStoresStatus.loaded,
      );
    });
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: ShoppingMutationStatus.idle,
      clearMutationError: true,
    );
  }

  /// Replaces the store with the same id in place (keeps list order) or
  /// appends it.
  List<StoreOut> _upsert(List<StoreOut> stores, StoreOut store) {
    final index = stores.indexWhere((s) => s.id == store.id);
    if (index == -1) return <StoreOut>[...stores, store];
    return <StoreOut>[...stores]..[index] = store;
  }

  Future<bool> _runMutation(Future<void> Function() action) async {
    if (state.mutationStatus == ShoppingMutationStatus.submitting) return false;
    state = state.copyWith(
      mutationStatus: ShoppingMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await action();
      if (!mounted) return false;
      state = state.copyWith(mutationStatus: ShoppingMutationStatus.success);
      return true;
    } catch (error, stackTrace) {
      if (!mounted) return false;
      if (_isCancel(error)) {
        state = state.copyWith(mutationStatus: ShoppingMutationStatus.idle);
        return false;
      }
      printError(
        error,
        stackTrace,
        '[ShoppingStoresController] mutation failed',
      );
      state = state.copyWith(
        mutationStatus: ShoppingMutationStatus.failure,
        mutationError: error,
      );
      return false;
    }
  }

  bool _isCancel(Object error) =>
      error is DioException && error.type == DioExceptionType.cancel;
}
