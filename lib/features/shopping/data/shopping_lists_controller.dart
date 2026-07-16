import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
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
    required this.status,
    required this.isRefreshing,
    this.error,
    this.createStatus = ShoppingMutationStatus.idle,
    this.createError,
    this.deleteStatus = ShoppingMutationStatus.idle,
    this.deleteError,
  });

  const ShoppingListsState.initial()
    : query = const ShoppingListQuery(),
      items = const <ShoppingListOut>[],
      status = ShoppingListsStatus.initial,
      isRefreshing = false,
      error = null,
      createStatus = ShoppingMutationStatus.idle,
      createError = null,
      deleteStatus = ShoppingMutationStatus.idle,
      deleteError = null;

  final ShoppingListQuery query;
  final List<ShoppingListOut> items;
  final ShoppingListsStatus status;
  final bool isRefreshing;
  final Object? error;
  final ShoppingMutationStatus createStatus;
  final Object? createError;
  final ShoppingMutationStatus deleteStatus;
  final Object? deleteError;

  ShoppingListsState copyWith({
    ShoppingListQuery? query,
    List<ShoppingListOut>? items,
    ShoppingListsStatus? status,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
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
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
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
      query: state.query,
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(
      isRefreshing: true,
      clearError: true,
    );

    try {
      await _loadPage(
        query: state.query,
        showLoadingState: state.items.isEmpty,
        refreshing: true,
      );
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> applyFilters({
    ShoppingListStatus? status,
    bool? isTemplate,
  }) {
    return _applyQuery(
      ShoppingListQuery(
        status: status ?? state.query.status,
        isTemplate: isTemplate ?? state.query.isTemplate,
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
      await _applyQuery(state.query);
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
      await _repository.createFromTemplate(templateId, cancelToken: _cancelToken);
      state = state.copyWith(createStatus: ShoppingMutationStatus.success);
      await _applyQuery(state.query);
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
      await _applyQuery(state.query);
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
      await _applyQuery(state.query);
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
      );
    } else {
      state = state.copyWith(
        query: query,
        clearError: true,
      );
    }

    try {
      final lists = await _repository.fetchLists(query, cancelToken: _cancelToken);
      if (requestId != _requestId) return;

      state = state.copyWith(
        query: query,
        items: lists,
        status: lists.isEmpty
            ? ShoppingListsStatus.empty
            : ShoppingListsStatus.loaded,
        clearError: true,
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
