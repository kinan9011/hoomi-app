import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/food_models.dart';
import 'food_repository.dart';

enum FoodCategoriesStatus { initial, loading, loaded, empty, failure }

enum FoodCategoryMutationStatus { idle, submitting, success, failure }

class FoodCategoriesState {
  const FoodCategoriesState({
    required this.categories,
    required this.status,
    this.error,
    required this.mutationStatus,
    this.mutationError,
  });

  const FoodCategoriesState.initial()
      : categories = const [],
        status = FoodCategoriesStatus.initial,
        error = null,
        mutationStatus = FoodCategoryMutationStatus.idle,
        mutationError = null;

  final List<FoodCategoryOut> categories;
  final FoodCategoriesStatus status;
  final Object? error;
  final FoodCategoryMutationStatus mutationStatus;
  final Object? mutationError;

  FoodCategoriesState copyWith({
    List<FoodCategoryOut>? categories,
    FoodCategoriesStatus? status,
    Object? error,
    bool clearError = false,
    FoodCategoryMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return FoodCategoriesState(
      categories: categories ?? this.categories,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
    );
  }
}

final foodCategoriesControllerProvider =
    StateNotifierProvider<FoodCategoriesController, FoodCategoriesState>((ref) {
  return FoodCategoriesController(
    repository: ref.read(foodRepositoryProvider),
  )..load();
});

class FoodCategoriesController
    extends StateNotifier<FoodCategoriesState> {
  FoodCategoriesController({required FoodRepository repository})
      : _repository = repository,
        super(const FoodCategoriesState.initial());

  final FoodRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      status: FoodCategoriesStatus.loading,
      clearError: true,
    );
    try {
      final result = await _repository.fetchCategories();
      if (!mounted) return;
      state = state.copyWith(
        categories: result,
        status: result.isEmpty
            ? FoodCategoriesStatus.empty
            : FoodCategoriesStatus.loaded,
        clearError: true,
      );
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
      await _repository.createCategory(request);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: FoodCategoryMutationStatus.success);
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
      await _repository.updateCategory(id, request);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: FoodCategoryMutationStatus.success);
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
      await _repository.deleteCategory(id);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: FoodCategoryMutationStatus.success);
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

  Future<void> _reload() async {
    try {
      final result = await _repository.fetchCategories();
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
