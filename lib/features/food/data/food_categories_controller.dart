import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/food_models.dart';
import 'food_repository.dart';

enum FoodCategoriesStatus { initial, loading, loaded, empty, failure }

enum FoodCategoryMutationStatus { idle, submitting, success, failure }

enum FoodCategoryNameSort { asc, desc }

class FoodCategoriesState {
  const FoodCategoriesState({
    required this.categories,
    required this.status,
    this.error,
    required this.mutationStatus,
    this.mutationError,
    this.searchQuery = '',
    this.nameSort = FoodCategoryNameSort.asc,
  });

  const FoodCategoriesState.initial()
    : categories = const [],
      status = FoodCategoriesStatus.initial,
      error = null,
      mutationStatus = FoodCategoryMutationStatus.idle,
      mutationError = null,
      searchQuery = '',
      nameSort = FoodCategoryNameSort.asc;

  final List<FoodCategoryOut> categories;
  final FoodCategoriesStatus status;
  final Object? error;
  final FoodCategoryMutationStatus mutationStatus;
  final Object? mutationError;
  final String searchQuery;
  final FoodCategoryNameSort nameSort;

  List<FoodCategoryOut> get visibleCategories {
    final query = searchQuery.trim().toLowerCase();
    final filtered = query.isEmpty
        ? categories
        : categories
              .where(
                (c) =>
                    c.name.toLowerCase().contains(query) ||
                    c.description.toLowerCase().contains(query),
              )
              .toList(growable: false);
    final sorted = [...filtered];
    sorted.sort((a, b) {
      final cmp = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      return nameSort == FoodCategoryNameSort.asc ? cmp : -cmp;
    });
    return sorted;
  }

  FoodCategoriesState copyWith({
    List<FoodCategoryOut>? categories,
    FoodCategoriesStatus? status,
    Object? error,
    bool clearError = false,
    FoodCategoryMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
    String? searchQuery,
    FoodCategoryNameSort? nameSort,
  }) {
    return FoodCategoriesState(
      categories: categories ?? this.categories,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
      searchQuery: searchQuery ?? this.searchQuery,
      nameSort: nameSort ?? this.nameSort,
    );
  }
}

final foodCategoriesControllerProvider =
    StateNotifierProvider<FoodCategoriesController, FoodCategoriesState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return FoodCategoriesController(
        repository: ref.read(foodRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class FoodCategoriesController extends StateNotifier<FoodCategoriesState> {
  FoodCategoriesController({
    required FoodRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const FoodCategoriesState.initial());

  final FoodRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: FoodCategoriesStatus.loading,
      clearError: true,
    );
    try {
      final result = await _repository.fetchCategories(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        categories: result,
        status: result.isEmpty
            ? FoodCategoriesStatus.empty
            : FoodCategoriesStatus.loaded,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[FoodCategoriesController] load failed');
      state = state.copyWith(status: FoodCategoriesStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodCategoriesController] load failed');
      state = state.copyWith(
        status: FoodCategoriesStatus.failure,
        error: error,
      );
    }
  }

  Future<void> retry() => load();

  Future<void> createCategory(FoodCategoryCreate request) async {
    state = state.copyWith(
      mutationStatus: FoodCategoryMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.createCategory(request, cancelToken: _cancelToken);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: FoodCategoryMutationStatus.success,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[FoodCategoriesController] createCategory failed',
      );
      state = state.copyWith(
        mutationStatus: FoodCategoryMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> updateCategory(String id, FoodCategoryUpdate request) async {
    state = state.copyWith(
      mutationStatus: FoodCategoryMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.updateCategory(id, request, cancelToken: _cancelToken);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: FoodCategoryMutationStatus.success,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[FoodCategoriesController] updateCategory failed',
      );
      state = state.copyWith(
        mutationStatus: FoodCategoryMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteCategory(String id) async {
    state = state.copyWith(
      mutationStatus: FoodCategoryMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.deleteCategory(id, cancelToken: _cancelToken);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: FoodCategoryMutationStatus.success,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[FoodCategoriesController] deleteCategory failed',
      );
      state = state.copyWith(
        mutationStatus: FoodCategoryMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: FoodCategoryMutationStatus.idle,
      clearMutationError: true,
    );
  }

  void setSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void toggleNameSort() {
    state = state.copyWith(
      nameSort: state.nameSort == FoodCategoryNameSort.asc
          ? FoodCategoryNameSort.desc
          : FoodCategoryNameSort.asc,
    );
  }

  Future<void> _reload() async {
    try {
      final result = await _repository.fetchCategories(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        categories: result,
        status: result.isEmpty
            ? FoodCategoriesStatus.empty
            : FoodCategoriesStatus.loaded,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[FoodCategoriesController] _reload failed');
      // Keep current status — only update the list if successful
    }
  }
}
