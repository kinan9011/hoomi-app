import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/supplies_models.dart';
import 'supplies_detail_controller.dart';
import 'supplies_repository.dart';
import 'supplies_sync.dart';

// ─── Status Enum ─────────────────────────────────────────────────────────────

enum SuppliesStatus { initial, loading, loaded, empty, failure }

// Sort keys; the names are the `sort` values of GET /supplies/items.
enum SuppliesSortKey { name, quantity, category, location, expiry, price }

// ─── State ────────────────────────────────────────────────────────────────────

class SuppliesState {
  const SuppliesState({
    required this.query,
    required this.items,
    required this.total,
    required this.status,
    required this.isRefreshing,
    required this.isLoadingMore,
    this.error,
    this.appendError,
    this.createStatus = SuppliesMutationStatus.idle,
    this.createError,
    this.sortKey = SuppliesSortKey.name,
    this.sortAsc = true,
  });

  const SuppliesState.initial()
    : query = const SupplyItemQuery(),
      items = const <SupplyItemOut>[],
      total = 0,
      status = SuppliesStatus.initial,
      isRefreshing = false,
      isLoadingMore = false,
      error = null,
      appendError = null,
      createStatus = SuppliesMutationStatus.idle,
      createError = null,
      sortKey = SuppliesSortKey.name,
      sortAsc = true;

  final SupplyItemQuery query;
  final List<SupplyItemOut> items;
  final int total;
  final SuppliesStatus status;
  final bool isRefreshing;
  final bool isLoadingMore;
  final Object? error;
  final Object? appendError;
  final SuppliesMutationStatus createStatus;
  final Object? createError;
  final SuppliesSortKey sortKey;
  final bool sortAsc;

  bool get hasMore => items.length < total;

  SuppliesState copyWith({
    SupplyItemQuery? query,
    List<SupplyItemOut>? items,
    int? total,
    SuppliesStatus? status,
    bool? isRefreshing,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
    Object? appendError,
    bool clearAppendError = false,
    SuppliesMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    SuppliesSortKey? sortKey,
    bool? sortAsc,
  }) {
    return SuppliesState(
      query: query ?? this.query,
      items: items ?? this.items,
      total: total ?? this.total,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      appendError: clearAppendError ? null : (appendError ?? this.appendError),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      sortKey: sortKey ?? this.sortKey,
      sortAsc: sortAsc ?? this.sortAsc,
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final suppliesControllerProvider =
    StateNotifierProvider<SuppliesController, SuppliesState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      late final SuppliesController controller;
      controller = SuppliesController(
        repository: ref.read(suppliesRepositoryProvider),
        cancelToken: cancelToken,
        onWrite: () => notifySuppliesDataChanged(ref, source: controller),
      )..load();

      // Group switch rebuilds the provider; writes elsewhere and other
      // devices' writes reload silently, keeping search/filters/sort.
      watchSuppliesDataChanges(
        ref,
        onChange: controller.reloadSilently,
        owner: () => controller,
      );

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class SuppliesController extends StateNotifier<SuppliesState> {
  SuppliesController({
    required SuppliesRepository repository,
    required CancelToken cancelToken,
    void Function()? onWrite,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onWrite = onWrite,
       super(const SuppliesState.initial());

  final SuppliesRepository _repository;
  final CancelToken _cancelToken;

  /// Reports a successful write so the detail/category screens reload.
  final void Function()? _onWrite;
  int _requestId = 0;

  void _notifyWrite() => _onWrite?.call();

  /// The last update/delete/restock was saved offline and will sync later.
  bool get lastWriteQueued => _lastWriteQueued;
  bool _lastWriteQueued = false;

  Future<void> load() async {
    await _loadPage(
      query: state.query.copyWith(page: 1),
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(
      isRefreshing: true,
      clearError: true,
      clearAppendError: true,
    );

    try {
      await _loadPage(
        query: state.query.copyWith(page: 1),
        showLoadingState: state.items.isEmpty,
        refreshing: true,
      );
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  /// Reloads the first page without a loading state or error banner churn
  /// (another screen or device changed supplies).
  Future<void> reloadSilently() {
    if (!mounted || state.status == SuppliesStatus.initial) {
      return Future<void>.value();
    }
    return _loadPage(
      query: state.query.copyWith(page: 1),
      showLoadingState: false,
      refreshing: true,
    );
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) {
      return;
    }

    final requestId = ++_requestId;
    state = state.copyWith(isLoadingMore: true, clearAppendError: true);
    try {
      final pageSize = state.query.pageSize ?? 25;
      final nextPage = (state.items.length ~/ pageSize) + 1;
      final nextQuery = state.query.copyWith(
        page: nextPage,
        pageSize: pageSize,
      );
      final page = await _repository.fetchSupplyItems(
        nextQuery,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) return;
      // After a local delete the page window shifts by one; skip rows that
      // are already shown instead of duplicating them.
      final shown = {for (final item in state.items) item.id};
      final combined = [
        ...state.items,
        ...page.items.where((item) => !shown.contains(item.id)),
      ];
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        status: combined.isEmpty ? SuppliesStatus.empty : SuppliesStatus.loaded,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[SuppliesController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: e);
    } catch (error) {
      if (requestId != _requestId) return;
      printError(error, null, '[SuppliesController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: error);
    } finally {
      if (mounted && requestId == _requestId && state.isLoadingMore) {
        state = state.copyWith(isLoadingMore: false);
      }
    }
  }

  /// Replaces the server-side filters. Null clears a filter (the old
  /// "null keeps the current value" rule made "All categories" and "Clear
  /// filters" no-ops).
  Future<void> applyFilters({
    required String? categoryId,
    required String? locationId,
    required bool lowStock,
  }) {
    return _applyQuery(
      state.query.copyWith(
        categoryId: categoryId,
        locationId: locationId,
        lowStock: lowStock ? true : null,
        page: 1,
      ),
    );
  }

  Future<void> clearFilters() {
    return _applyQuery(
      SupplyItemQuery(
        search: state.query.search,
        sort: state.query.sort,
        order: state.query.order,
      ),
    );
  }

  /// Server-side search over name, description and category name. A no-op
  /// when the term did not change.
  Future<void> search(String value) {
    final term = value.trim();
    if (term == (state.query.search ?? '')) return Future<void>.value();
    return _applyQuery(
      state.query.copyWith(search: term.isEmpty ? null : term, page: 1),
    );
  }

  /// Server-side sort, so the order holds across every page.
  Future<void> applySort(SuppliesSortKey key, bool asc) {
    state = state.copyWith(sortKey: key, sortAsc: asc);
    return _applyQuery(
      state.query.copyWith(
        sort: key.name,
        order: asc ? 'asc' : 'desc',
        page: 1,
      ),
    );
  }

  Future<bool> createItem(SupplyItemCreate request) async {
    if (state.createStatus == SuppliesMutationStatus.submitting) return false;
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      final created = await _repository.createSupplyItem(
        request,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        items: [created, ...state.items],
        total: state.total + 1,
        status: SuppliesStatus.loaded,
        createStatus: SuppliesMutationStatus.success,
      );
      _notifyWrite();
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[SuppliesController] createItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: e,
      );
      return false;
    } catch (error) {
      printError(error, null, '[SuppliesController] createItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: error,
      );
      return false;
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.idle,
      clearCreateError: true,
    );
  }

  // ─── Update Item ──────────────────────────────────────────────────────────────

  Future<bool> updateItem(String id, SupplyItemUpdate request) async {
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.submitting,
      clearCreateError: true,
    );
    _lastWriteQueued = false;
    try {
      SupplyItemOut? updated;
      try {
        updated = await _repository.updateSupplyItem(
          id,
          request,
          cancelToken: _cancelToken,
        );
      } on QueuedOfflineException {
        _lastWriteQueued = true;
      }
      final next = [
        for (final it in state.items)
          if (it.id == id)
            updated ??
                it.copyWith(
                  name: request.name,
                  description: request.description,
                  unit: request.unit,
                  lowStockThreshold: request.lowStockThreshold,
                  notes: request.notes,
                  icon: request.icon,
                )
          else
            it,
      ];
      state = state.copyWith(
        items: next,
        createStatus: SuppliesMutationStatus.success,
      );
      _notifyWrite();
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[SuppliesController] updateItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: e,
      );
      return false;
    } catch (error) {
      printError(error, null, '[SuppliesController] updateItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: error,
      );
      return false;
    }
  }

  // ─── Delete Item ──────────────────────────────────────────────────────────────

  Future<bool> deleteItem(String id) async {
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.submitting,
      clearCreateError: true,
    );
    _lastWriteQueued = false;
    try {
      try {
        await _repository.deleteSupplyItem(id, cancelToken: _cancelToken);
      } on QueuedOfflineException {
        _lastWriteQueued = true;
      }
      final next = [
        for (final it in state.items)
          if (it.id != id) it,
      ];
      state = state.copyWith(
        items: next,
        total: (state.total - 1).clamp(0, 1 << 30),
        status: next.isEmpty ? SuppliesStatus.empty : SuppliesStatus.loaded,
        createStatus: SuppliesMutationStatus.success,
      );
      _notifyWrite();
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[SuppliesController] deleteItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: e,
      );
      return false;
    } catch (error) {
      printError(error, null, '[SuppliesController] deleteItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: error,
      );
      return false;
    }
  }

  // ─── Restock Item ─────────────────────────────────────────────────────────────

  Future<bool> restockItem(String id, num quantity) async {
    state = state.copyWith(
      createStatus: SuppliesMutationStatus.submitting,
      clearCreateError: true,
    );
    _lastWriteQueued = false;
    try {
      SupplyItemOut? updated;
      try {
        updated = await _repository.restockSupplyItem(
          id,
          SupplyRestockRequest(quantity: quantity),
          cancelToken: _cancelToken,
        );
      } on QueuedOfflineException {
        _lastWriteQueued = true;
      }
      final next = [
        for (final it in state.items)
          if (it.id == id)
            updated ?? it.copyWith(quantity: it.quantity + quantity)
          else
            it,
      ];
      state = state.copyWith(
        items: next,
        createStatus: SuppliesMutationStatus.success,
      );
      _notifyWrite();
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printError(e, null, '[SuppliesController] restockItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: e,
      );
      return false;
    } catch (error) {
      printError(error, null, '[SuppliesController] restockItem failed');
      state = state.copyWith(
        createStatus: SuppliesMutationStatus.failure,
        createError: error,
      );
      return false;
    }
  }

  Future<void> _applyQuery(SupplyItemQuery query) async {
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> _loadPage({
    required SupplyItemQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.items;

    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? SuppliesStatus.loading : state.status,
        clearError: true,
        clearAppendError: true,
      );
    } else {
      state = state.copyWith(
        query: query,
        clearError: true,
        clearAppendError: true,
      );
    }

    try {
      final page = await _repository.fetchSupplyItems(
        query,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) {
        return;
      }

      state = state.copyWith(
        query: query,
        items: page.items,
        total: page.total,
        status: page.items.isEmpty
            ? SuppliesStatus.empty
            : SuppliesStatus.loaded,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) {
        return;
      }
      printError(e, null, '[SuppliesController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? SuppliesStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId) {
        return;
      }

      printError(error, null, '[SuppliesController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? SuppliesStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}
