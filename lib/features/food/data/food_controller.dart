import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/food_models.dart';
import 'food_detail_controller.dart';
import 'food_repository.dart';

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
    : query = const FoodItemQuery(),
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
    final controller = FoodController(
      repository: ref.read(foodRepositoryProvider),
      cancelToken: cancelToken,
    )..load();

    ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
      next.whenData((event) {
        event.mapOrNull(foodMutated: (_) => ref.invalidateSelf());
      });
    });

    return controller;
  },
);

// ─── Controller ───────────────────────────────────────────────────────────────

class FoodController extends StateNotifier<FoodState> {
  FoodController({
    required FoodRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const FoodState.initial());

  final FoodRepository _repository;
  final CancelToken _cancelToken;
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
      await _loadPage(
        query: state.query.copyWith(offset: 0),
        showLoadingState: state.items.isEmpty,
        refreshing: true,
      );
    } finally {
      state = state.copyWith(isRefreshing: false);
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
      final nextOffset = state.items.length;
      final nextQuery = state.query.copyWith(
        offset: nextOffset,
        limit: state.query.limit ?? 25,
      );
      final page = await _repository.fetchFoodItems(
        nextQuery,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) return;
      final combined = [...state.items, ...page.items];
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
        final trimmed = term.trim();
        if (trimmed.isEmpty) {
          unawaited(
            _applyQuery(state.query.copyWith(name: '', q: '', offset: 0)),
          );
        } else {
          unawaited(
            _applyQuery(
              state.query.copyWith(name: trimmed, q: trimmed, offset: 0),
            ),
          );
        }
      },
    );
  }

  Future<void> clearFilters() {
    return _applyQuery(const FoodItemQuery());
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
      state = state.copyWith(
        createStatus: FoodMutationStatus.success,
        lastCreatedItem: created,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FoodController] createItem failed');
      state = state.copyWith(
        createStatus: FoodMutationStatus.failure,
        createError: e,
      );
    } catch (error) {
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

  Future<void> markConsumed(String id) async {
    try {
      await _repository.markConsumed(id, cancelToken: _cancelToken);
      // Optimistic: drop from local list. WS event will reconcile if it differs.
      state = state.copyWith(
        items: state.items.where((i) => i.id != id).toList(growable: false),
        total: state.total > 0 ? state.total - 1 : 0,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FoodController] markConsumed failed');
    } catch (error) {
      printError(error, null, '[FoodController] markConsumed failed');
    }
  }

  // ─── Delete (quick action from list card) ────────────────────────────────────

  Future<void> deleteItem(String id) async {
    try {
      await _repository.deleteFoodItem(id, cancelToken: _cancelToken);
      state = state.copyWith(
        items: state.items.where((i) => i.id != id).toList(growable: false),
        total: state.total > 0 ? state.total - 1 : 0,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FoodController] deleteItem failed');
    } catch (error) {
      printError(error, null, '[FoodController] deleteItem failed');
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
  }) async {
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
        status: page.items.isEmpty ? FoodStatus.empty : FoodStatus.loaded,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[FoodController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: state.items.isEmpty ? FoodStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId) {
        return;
      }

      printError(error, null, '[FoodController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? FoodStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}
