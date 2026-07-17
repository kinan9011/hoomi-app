import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/recipe_models.dart';
import 'recipes_repository.dart';

// ─── Status Enum ─────────────────────────────────────────────────────────────

enum RecipeListStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class RecipeListState {
  const RecipeListState({
    required this.query,
    required this.recipes,
    required this.status,
    required this.isRefreshing,
    this.error,
  });

  const RecipeListState.initial()
    : query = const RecipeQuery(),
      recipes = const <RecipeOutSummary>[],
      status = RecipeListStatus.initial,
      isRefreshing = false,
      error = null;

  final RecipeQuery query;
  final List<RecipeOutSummary> recipes;
  final RecipeListStatus status;
  final bool isRefreshing;
  final Object? error;

  RecipeListState copyWith({
    RecipeQuery? query,
    List<RecipeOutSummary>? recipes,
    RecipeListStatus? status,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
  }) {
    return RecipeListState(
      query: query ?? this.query,
      recipes: recipes ?? this.recipes,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final recipeListControllerProvider =
    StateNotifierProvider<RecipeListController, RecipeListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = RecipeListController(
        repository: ref.read(recipesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            foodMutated: (_) => ref.invalidateSelf(),
            recipeMutated: (_) => ref.invalidateSelf(),
          );
        });
      });

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class RecipeListController extends StateNotifier<RecipeListState> {
  RecipeListController({
    required RecipesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const RecipeListState.initial());

  final RecipesRepository _repository;
  final CancelToken _cancelToken;
  int _requestId = 0;

  Future<void> load() async {
    await _loadPage(
      query: state.query,
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);

    try {
      await _loadPage(
        query: state.query,
        showLoadingState: state.recipes.isEmpty,
        refreshing: true,
      );
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> applyQuery(RecipeQuery query) async {
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> clearFilters() {
    return applyQuery(const RecipeQuery());
  }

  Future<void> _loadPage({
    required RecipeQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.recipes;

    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? RecipeListStatus.loading : state.status,
        clearError: true,
      );
    } else {
      state = state.copyWith(query: query, clearError: true);
    }

    try {
      final results = await _repository.fetchRecipes(
        query,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) return;

      state = state.copyWith(
        query: query,
        recipes: results,
        status: results.isEmpty
            ? RecipeListStatus.empty
            : RecipeListStatus.loaded,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[RecipeListController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? RecipeListStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
      return;
    } catch (error) {
      if (requestId != _requestId) return;

      printError(error, null, '[RecipeListController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? RecipeListStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }
}
