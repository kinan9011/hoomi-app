import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/recipe_models.dart';
import 'recipes_changed_provider.dart';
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
    this.hasMore = false,
    this.isLoadingMore = false,
  });

  const RecipeListState.initial()
    : query = const RecipeQuery(),
      recipes = const <RecipeOutSummary>[],
      status = RecipeListStatus.initial,
      isRefreshing = false,
      error = null,
      hasMore = false,
      isLoadingMore = false;

  /// The filters and sort; paging is added per request.
  final RecipeQuery query;
  final List<RecipeOutSummary> recipes;
  final RecipeListStatus status;
  final bool isRefreshing;
  final Object? error;

  /// The server may have more rows after [recipes] (paged lists only).
  final bool hasMore;
  final bool isLoadingMore;

  RecipeListState copyWith({
    RecipeQuery? query,
    List<RecipeOutSummary>? recipes,
    RecipeListStatus? status,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return RecipeListState(
      query: query ?? this.query,
      recipes: recipes ?? this.recipes,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final recipeListControllerProvider =
    StateNotifierProvider<RecipeListController, RecipeListState>(
      (ref) => _buildRecipeListController(
        ref,
        pageSize: RecipeQuery.defaultPageSize,
      ),
    );

/// Unfiltered, unpaged recipe list for pickers (meal-plan day sheet), so they
/// never inherit — or change — the search/filters of the main recipes screen.
final recipePickerControllerProvider =
    StateNotifierProvider.autoDispose<RecipeListController, RecipeListState>(
      (ref) => _buildRecipeListController(ref),
    );

RecipeListController _buildRecipeListController(Ref ref, {int? pageSize}) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  final controller = RecipeListController(
    repository: ref.read(recipesRepositoryProvider),
    cancelToken: cancelToken,
    pageSize: pageSize,
  )..load();

  // Refresh in place rather than `invalidateSelf()`: rebuilding the
  // controller would drop the user's search/filters (and kill any
  // in-flight request mid-way). Food stock changes move readiness.
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    next.whenData((event) {
      event.mapOrNull(
        foodMutated: (_) => controller.refresh(),
        recipeMutated: (_) => controller.refresh(),
      );
    });
  });
  // This app's own mutations, even when the socket is down.
  ref.listen<int>(recipesChangedProvider, (_, _) => controller.refresh());

  return controller;
}

// ─── Controller ───────────────────────────────────────────────────────────────

class RecipeListController extends StateNotifier<RecipeListState> {
  RecipeListController({
    required RecipesRepository repository,
    required CancelToken cancelToken,
    this.pageSize,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const RecipeListState.initial());

  final RecipesRepository _repository;
  final CancelToken _cancelToken;

  /// Rows per page; `null` loads the whole list in one unpaged request.
  final int? pageSize;
  int _requestId = 0;

  /// Max `pageSize` the server accepts.
  static const int _maxPageSize = 200;

  Future<void> load() async {
    await _loadPage(
      query: state.query,
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    if (!mounted) return;
    state = state.copyWith(isRefreshing: true, clearError: true);

    try {
      await _loadPage(
        query: state.query,
        showLoadingState: state.recipes.isEmpty,
        refreshing: true,
      );
    } finally {
      if (mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> applyQuery(RecipeQuery query) async {
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> clearFilters() {
    return applyQuery(const RecipeQuery());
  }

  /// Appends the next page. A reload started meanwhile wins: its rows are
  /// kept and this page is dropped.
  Future<void> loadMore() async {
    final size = pageSize;
    if (size == null ||
        !mounted ||
        !state.hasMore ||
        state.isLoadingMore ||
        state.status != RecipeListStatus.loaded) {
      return;
    }
    final requestId = _requestId;
    final loaded = state.recipes;
    state = state.copyWith(isLoadingMore: true);
    try {
      final next = await _repository.fetchRecipes(
        state.query.withPage(loaded.length ~/ size + 1, size),
        cancelToken: _cancelToken,
      );
      if (!mounted || requestId != _requestId) return;
      // Rows can shift between pages when recipes are added meanwhile.
      final seen = {for (final r in loaded) r.id};
      state = state.copyWith(
        recipes: [...loaded, ...next.where((r) => seen.add(r.id))],
        hasMore: next.length >= size,
        isLoadingMore: false,
      );
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      if (!mounted || requestId != _requestId) return;
      printError(error, null, '[RecipeListController] loadMore failed');
      state = state.copyWith(isLoadingMore: false);
    }
  }

  /// First-page size for a (re)load: a refresh re-reads every row already
  /// shown (up to the server max) so the list does not collapse to page one.
  int? _firstPageSize(bool refreshing) {
    final size = pageSize;
    if (size == null) return null;
    if (!refreshing) return size;
    final loaded = state.recipes.length;
    final pages = (loaded + size - 1) ~/ size;
    return (pages * size).clamp(size, _maxPageSize);
  }

  Future<void> _loadPage({
    required RecipeQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.recipes;
    final firstPageSize = _firstPageSize(refreshing);

    // A pending loadMore is superseded by this request (see loadMore).
    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? RecipeListStatus.loading : state.status,
        clearError: true,
        isLoadingMore: false,
      );
    } else {
      state = state.copyWith(
        query: query,
        clearError: true,
        isLoadingMore: false,
      );
    }

    try {
      final results = await _repository.fetchRecipes(
        firstPageSize == null ? query : query.withPage(1, firstPageSize),
        cancelToken: _cancelToken,
      );
      if (!mounted || requestId != _requestId) return;

      state = state.copyWith(
        query: query,
        recipes: results,
        status: results.isEmpty
            ? RecipeListStatus.empty
            : RecipeListStatus.loaded,
        clearError: true,
        hasMore: firstPageSize != null && results.length >= firstPageSize,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || requestId != _requestId) return;
      printError(e, null, '[RecipeListController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? RecipeListStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
      return;
    } catch (error) {
      if (!mounted || requestId != _requestId) return;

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
