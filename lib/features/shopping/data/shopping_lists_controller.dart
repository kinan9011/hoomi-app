import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../models/shopping_models.dart';
import 'shopping_repository.dart';

// ─── Status Enums ─────────────────────────────────────────────────────────────

enum ShoppingListsStatus { initial, loading, loaded, empty, failure }

enum ShoppingMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ShoppingListsState {
  const ShoppingListsState({
    required this.query,
    required this.items,
    required this.total,
    required this.status,
    required this.isRefreshing,
    required this.isLoadingMore,
    this.error,
    this.appendError,
    this.createStatus = ShoppingMutationStatus.idle,
    this.createError,
    this.deleteStatus = ShoppingMutationStatus.idle,
    this.deleteError,
  });

  const ShoppingListsState.initial()
    : query = const ShoppingListQuery(),
      items = const <ShoppingListOut>[],
      total = 0,
      status = ShoppingListsStatus.initial,
      isRefreshing = false,
      isLoadingMore = false,
      error = null,
      appendError = null,
      createStatus = ShoppingMutationStatus.idle,
      createError = null,
      deleteStatus = ShoppingMutationStatus.idle,
      deleteError = null;

  final ShoppingListQuery query;
  final List<ShoppingListOut> items;
  final int total;
  final ShoppingListsStatus status;
  final bool isRefreshing;
  final bool isLoadingMore;
  final Object? error;
  final Object? appendError;
  final ShoppingMutationStatus createStatus;
  final Object? createError;
  final ShoppingMutationStatus deleteStatus;
  final Object? deleteError;

  bool get hasMore => items.length < total;

  ShoppingListsState copyWith({
    ShoppingListQuery? query,
    List<ShoppingListOut>? items,
    int? total,
    ShoppingListsStatus? status,
    bool? isRefreshing,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
    Object? appendError,
    bool clearAppendError = false,
    ShoppingMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    ShoppingMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
  }) {
    return ShoppingListsState(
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
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final shoppingListsControllerProvider =
    StateNotifierProvider<ShoppingListsController, ShoppingListsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = ShoppingListsController(
        repository: ref.read(shoppingRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            shoppingMutated: (_) => ref.invalidateSelf(),
          );
        });
      });

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ShoppingListsController extends StateNotifier<ShoppingListsState> {
  ShoppingListsController({
    required ShoppingRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ShoppingListsState.initial());

  final ShoppingRepository _repository;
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

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;

    final requestId = ++_requestId;
    state = state.copyWith(isLoadingMore: true, clearAppendError: true);
    try {
      final nextPage =
          (state.items.length / (state.query.pageSize ?? 25)).floor() + 1;
      final nextQuery = state.query.copyWith(
        page: nextPage,
        pageSize: state.query.pageSize ?? 25,
      );
      final page = await _repository.fetchLists(nextQuery, cancelToken: _cancelToken);
      if (requestId != _requestId) return;
      final combined = [...state.items, ...page.items];
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        status: combined.isEmpty
            ? ShoppingListsStatus.empty
            : ShoppingListsStatus.loaded,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[ShoppingListsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: e);
    } catch (error) {
      if (requestId != _requestId) return;
      printError(error, null, '[ShoppingListsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: error);
    } finally {
      if (mounted && requestId == _requestId && state.isLoadingMore) {
        state = state.copyWith(isLoadingMore: false);
      }
    }
  }

  Future<void> applyFilters({
    ShoppingListStatus? status,
    String? search,
    int? pageSize,
  }) {
    return _applyQuery(
      state.query.copyWith(
        status: status ?? state.query.status,
        search: search ?? state.query.search,
        pageSize: pageSize ?? state.query.pageSize,
        page: 1,
      ),
    );
  }

  Future<void> clearFilters() {
    return _applyQuery(const ShoppingListQuery());
  }

  Future<void> createList(ShoppingListCreate request) async {
    if (state.createStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      createStatus: ShoppingMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      await _repository.createList(request, cancelToken: _cancelToken);
      state = state.copyWith(createStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query.copyWith(page: 1));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ShoppingListsController] createList failed');
      state = state.copyWith(
        createStatus: ShoppingMutationStatus.failure,
        createError: e,
      );
    } catch (error) {
      printError(error, null, '[ShoppingListsController] createList failed');
      state = state.copyWith(
        createStatus: ShoppingMutationStatus.failure,
        createError: error,
      );
    }
  }

  Future<void> createListFromTemplate(String templateId) async {
    if (state.createStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      createStatus: ShoppingMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      await _repository.createListFromTemplate(templateId, cancelToken: _cancelToken);
      state = state.copyWith(createStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query.copyWith(page: 1));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ShoppingListsController] createListFromTemplate failed');
      state = state.copyWith(
        createStatus: ShoppingMutationStatus.failure,
        createError: e,
      );
    } catch (error) {
      printError(
        error,
        null,
        '[ShoppingListsController] createListFromTemplate failed',
      );
      state = state.copyWith(
        createStatus: ShoppingMutationStatus.failure,
        createError: error,
      );
    }
  }

  Future<void> deleteList(String id) async {
    if (state.deleteStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.submitting,
      clearDeleteError: true,
    );
    try {
      await _repository.deleteList(id, cancelToken: _cancelToken);
      state = state.copyWith(deleteStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query.copyWith(page: 1));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ShoppingListsController] deleteList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      printError(error, null, '[ShoppingListsController] deleteList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  Future<void> completeList(String id) async {
    if (state.deleteStatus == ShoppingMutationStatus.submitting) return;
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.submitting,
      clearDeleteError: true,
    );
    try {
      await _repository.completeList(id, cancelToken: _cancelToken);
      state = state.copyWith(deleteStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query.copyWith(page: 1));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ShoppingListsController] completeList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      printError(error, null, '[ShoppingListsController] completeList failed');
      state = state.copyWith(
        deleteStatus: ShoppingMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: ShoppingMutationStatus.idle,
      clearCreateError: true,
    );
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      deleteStatus: ShoppingMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  Future<void> _applyQuery(ShoppingListQuery query) async {
    _searchDebounce?.cancel();
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> _loadPage({
    required ShoppingListQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.items;

    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty
            ? ShoppingListsStatus.loading
            : state.status,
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
      final page = await _repository.fetchLists(query, cancelToken: _cancelToken);
      if (requestId != _requestId) return;

      state = state.copyWith(
        query: query,
        items: page.items,
        total: page.total,
        status: page.items.isEmpty
            ? ShoppingListsStatus.empty
            : ShoppingListsStatus.loaded,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;

      printError(e, null, '[ShoppingListsController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? ShoppingListsStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId) return;

      printError(error, null, '[ShoppingListsController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? ShoppingListsStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}
