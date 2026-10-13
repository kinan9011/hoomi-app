import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../models/food_models.dart';
import 'food_detail_controller.dart';
import 'food_repository.dart';
import 'food_sync.dart';

/// Page size of the food list. The server default (12) is too small for a
/// grid on a tablet; 200 is the server maximum.
const int kFoodPageSize = 25;
const int _kFoodMaxPageSize = 200;

// ─── Status Enum ─────────────────────────────────────────────────────────────

enum FoodStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class FoodState {
  const FoodState({
    required this.query,
    required this.items,
    required this.total,
    required this.status,
    required this.isRefreshing,
    required this.isLoadingMore,
    this.error,
    this.appendError,
    this.createStatus = FoodMutationStatus.idle,
    this.createError,
    this.lastCreatedItem,
  });

  const FoodState.initial()
    : query = const FoodItemQuery(limit: kFoodPageSize),
      items = const <FoodItemOut>[],
      total = 0,
      status = FoodStatus.initial,
      isRefreshing = false,
      isLoadingMore = false,
      error = null,
      appendError = null,
      createStatus = FoodMutationStatus.idle,
      createError = null,
      lastCreatedItem = null;

  final FoodItemQuery query;
  final List<FoodItemOut> items;
  final int total;
  final FoodStatus status;
  final bool isRefreshing;
  final bool isLoadingMore;
  final Object? error;
  final Object? appendError;
  final FoodMutationStatus createStatus;
  final Object? createError;
  final FoodItemOut? lastCreatedItem;

  bool get hasMore => items.length < total;

  FoodState copyWith({
    FoodItemQuery? query,
    List<FoodItemOut>? items,
    int? total,
    FoodStatus? status,
    bool? isRefreshing,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
    Object? appendError,
    bool clearAppendError = false,
    FoodMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    FoodItemOut? lastCreatedItem,
    bool clearLastCreatedItem = false,
  }) {
    return FoodState(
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
      lastCreatedItem: clearLastCreatedItem
          ? null
          : (lastCreatedItem ?? this.lastCreatedItem),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final foodControllerProvider = StateNotifierProvider<FoodController, FoodState>(
  (ref) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    late final FoodController controller;
    controller = FoodController(
      repository: ref.read(foodRepositoryProvider),
      cancelToken: cancelToken,
      onMutated: () => notifyFoodDataChanged(ref, source: controller),
    )..load();

    // Group switch rebuilds the controller; other writes (this device or,
    // via WebSocket, others) reload the list keeping search/filters/sort.
    watchFoodDataChanges(
      ref,
      onChange: () => unawaited(controller.refresh()),
      owner: () => controller,
    );

    return controller;
  },
);

// ─── Controller ───────────────────────────────────────────────────────────────

class FoodController extends StateNotifier<FoodState> {
  FoodController({
    required FoodRepository repository,
    required CancelToken cancelToken,
    void Function()? onMutated,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onMutated = onMutated,
       super(const FoodState.initial());

  final FoodRepository _repository;
  final CancelToken _cancelToken;

  /// Reports a successful write so stats, detail, batches… reload.
  final void Function()? _onMutated;

  int get _pageSize => state.query.limit ?? kFoodPageSize;
  Timer? _searchDebounce;
  int _requestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    await _loadPage(
      query: state.query.copyWith(offset: 0),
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
      // Reload every page already shown so a refresh (pull, WebSocket,
      // another screen's write) does not collapse the list to page one.
      final loaded = state.items.length;
      await _loadPage(
        query: state.query.copyWith(offset: 0),
        showLoadingState: state.items.isEmpty,
        refreshing: true,
        fetchLimit: loaded > _pageSize
            ? loaded.clamp(_pageSize, _kFoodMaxPageSize).toInt()
            : null,
      );
    } finally {
      if (mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) {
      return;
    }

    final requestId = ++_requestId;
    state = state.copyWith(isLoadingMore: true, clearAppendError: true);
    try {
      final nextQuery = state.query.copyWith(
        offset: state.items.length,
        limit: _pageSize,
      );
      final page = await _repository.fetchFoodItems(
        nextQuery,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) return;
      // A write between pages shifts offsets; never show an item twice.
      final seen = {for (final item in state.items) item.id};
      final combined = [
        ...state.items,
        ...page.items.where((item) => seen.add(item.id)),
      ];
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        status: combined.isEmpty ? FoodStatus.empty : FoodStatus.loaded,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[FoodController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: e);
    } catch (error) {
      if (requestId != _requestId) return;
      printError(error, null, '[FoodController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: error);
    } finally {
      if (mounted && requestId == _requestId && state.isLoadingMore) {
        state = state.copyWith(isLoadingMore: false);
      }
    }
  }

  // Replaces each provided filter; pass null to clear. Call clearFilters() to
  // reset every filter plus search in one shot.
  Future<void> applyFilters({
    String? categoryId,
    String? locationId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    int? limit,
  }) {
    return _applyQuery(
      state.query.copyWith(
        categoryId: categoryId,
        locationId: locationId,
        expired: expired,
        expiringSoon: expiringSoon,
        lowStock: lowStock,
        limit: limit ?? state.query.limit,
        offset: 0,
      ),
    );
  }

  Future<void> setLocationFilter(String? locationId) {
    return _applyQuery(state.query.copyWith(locationId: locationId, offset: 0));
  }

  void setSearch(String term) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () {
        // `q` alone: the server ANDs `name` with `q`, so sending both
        // restricted the search to names and hid description/notes hits.
        final trimmed = term.trim();
        if (!mounted || (state.query.q ?? '') == trimmed) return;
        unawaited(
          _applyQuery(
            state.query.copyWith(
              q: trimmed.isEmpty ? null : trimmed,
              name: null,
              offset: 0,
            ),
          ),
        );
      },
    );
  }

  /// Server-side sort over every page (see [FoodItemQuery] for the keys);
  /// [order] is `asc` or `desc`, null = the key's server default.
  Future<void> setSort(String? sort, {String? order}) {
    return _applyQuery(
      state.query.copyWith(sort: sort, order: order, offset: 0),
    );
  }

  /// Items with an unconsumed batch expiring in (today, today+[days]] in the
  /// group's time zone — the window the expiry stats count. Null clears it.
  Future<void> setExpiresWithinDays(int? days) {
    return _applyQuery(
      state.query.copyWith(expiresWithinDays: days, offset: 0),
    );
  }

  /// Resets every filter and the search; keeps the sort and page size.
  Future<void> clearFilters() {
    return _applyQuery(
      FoodItemQuery(
        limit: _pageSize,
        sort: state.query.sort,
        order: state.query.order,
      ),
    );
  }

  Future<void> createItem(FoodItemCreate request) async {
    if (state.createStatus == FoodMutationStatus.submitting) return;
    state = state.copyWith(
      createStatus: FoodMutationStatus.submitting,
      clearCreateError: true,
      clearLastCreatedItem: true,
    );
    try {
      final created = await _repository.createFoodItem(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        createStatus: FoodMutationStatus.success,
        lastCreatedItem: created,
      );
      _onMutated?.call();
      unawaited(refresh());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[FoodController] createItem failed');
      state = state.copyWith(
        createStatus: FoodMutationStatus.failure,
        createError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodController] createItem failed');
      state = state.copyWith(
        createStatus: FoodMutationStatus.failure,
        createError: error,
      );
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: FoodMutationStatus.idle,
      clearCreateError: true,
      clearLastCreatedItem: true,
    );
  }

  // ─── Mark Consumed (quick action from list card) ─────────────────────────────

  /// Consumes the earliest-expiring active batch (`PUT …/mark-consumed`).
  ///
  /// The row is replaced with the server's copy, then the list reloads: a
  /// fully consumed item drops out (the list hides consumed items). Throws
  /// on failure (cancellation excepted) so the caller can tell the user; a
  /// 409 means every batch was already consumed.
  Future<void> markConsumed(String id) async {
    try {
      final updated = await _repository.markConsumed(
        id,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        items: [for (final item in state.items) item.id == id ? updated : item],
      );
      _onMutated?.call();
      // Re-apply the active filters (a consumed item may no longer match).
      unawaited(refresh());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FoodController] markConsumed failed');
      rethrow;
    } catch (error) {
      printError(error, null, '[FoodController] markConsumed failed');
      rethrow;
    }
  }

  // ─── Delete (quick action from list card) ────────────────────────────────────

  /// Deletes the item. Throws on failure (cancellation excepted).
  Future<void> deleteItem(String id) async {
    try {
      await _repository.deleteFoodItem(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final remaining = state.items
          .where((i) => i.id != id)
          .toList(growable: false);
      state = state.copyWith(
        items: remaining,
        total: remaining.length < state.items.length && state.total > 0
            ? state.total - 1
            : state.total,
        status: remaining.isEmpty ? FoodStatus.empty : state.status,
      );
      _onMutated?.call();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FoodController] deleteItem failed');
      rethrow;
    } catch (error) {
      printError(error, null, '[FoodController] deleteItem failed');
      rethrow;
    }
  }

  Future<void> _applyQuery(FoodItemQuery query) async {
    _searchDebounce?.cancel();
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> _loadPage({
    required FoodItemQuery query,
    required bool showLoadingState,
    required bool refreshing,
    int? fetchLimit,
  }) async {
    if (!mounted) return;
    final requestId = ++_requestId;
    final previousItems = state.items;

    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? FoodStatus.loading : state.status,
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
      final page = await _repository.fetchFoodItems(
        fetchLimit == null ? query : query.copyWith(limit: fetchLimit),
        cancelToken: _cancelToken,
      );
      if (!mounted || requestId != _requestId) {
        return;
      }

      state = state.copyWith(
        query: query,
        items: page.items,
        total: page.total,
        status: page.items.isEmpty ? FoodStatus.empty : FoodStatus.loaded,
        // Supersedes an in-flight loadMore (its result is dropped).
        isLoadingMore: false,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || requestId != _requestId) return;
      printError(e, null, '[FoodController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: state.items.isEmpty ? FoodStatus.failure : state.status,
        error: e,
        isRefreshing: false,
        isLoadingMore: false,
      );
    } catch (error) {
      if (!mounted || requestId != _requestId) {
        return;
      }

      printError(error, null, '[FoodController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? FoodStatus.failure : state.status,
        error: error,
        isRefreshing: false,
        isLoadingMore: false,
      );
    }
  }
}
