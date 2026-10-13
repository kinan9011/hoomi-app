import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── State ────────────────────────────────────────────────────────────────────

enum CategoryReorderStatus { loading, loaded, error, saving }

class CategoryReorderState {
  const CategoryReorderState({
    required this.status,
    required this.categories,
    required this.error,
  });

  const CategoryReorderState.initial()
    : status = CategoryReorderStatus.loading,
      categories = const <CategoryOut>[],
      error = null;

  final CategoryReorderStatus status;
  final List<CategoryOut> categories;
  final Object? error;

  CategoryReorderState copyWith({
    CategoryReorderStatus? status,
    List<CategoryOut>? categories,
    Object? error,
    bool clearError = false,
  }) {
    return CategoryReorderState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Controller ───────────────────────────────────────────────────────────────

class CategoryReorderController extends StateNotifier<CategoryReorderState> {
  CategoryReorderController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const CategoryReorderState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  /// Fetches the current category order (GET /categories is display_order
  /// sorted). Called when the screen opens.
  Future<void> load() async {
    state = state.copyWith(
      status: CategoryReorderStatus.loading,
      clearError: true,
    );
    try {
      final categories = await _repository.fetchCategories(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      seedFrom(categories);
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, st, '[CategoryReorderController] load failed');
      state = state.copyWith(status: CategoryReorderStatus.error, error: error);
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[CategoryReorderController] load failed');
      state = state.copyWith(status: CategoryReorderStatus.error, error: error);
    }
  }

  /// Public entry: parent screen seeds with already-fetched categories.
  void seedFrom(List<CategoryOut> categories) {
    state = state.copyWith(
      status: CategoryReorderStatus.loaded,
      categories: List<CategoryOut>.unmodifiable(categories),
      clearError: true,
    );
  }

  /// Optimistic local reorder (oldIndex → newIndex semantics).
  void reorder(int oldIndex, int newIndex) {
    final list = List<CategoryOut>.from(state.categories);
    if (oldIndex < 0 || oldIndex >= list.length) return;
    final adjustedNew = newIndex > oldIndex ? newIndex - 1 : newIndex;
    final item = list.removeAt(oldIndex);
    final insertAt = adjustedNew.clamp(0, list.length);
    list.insert(insertAt, item);
    state = state.copyWith(categories: list);
  }

  /// Persist current order via PUT /categories/reorder. Returns true on
  /// success so the screen only closes when the order was actually saved.
  Future<bool> save() async {
    state = state.copyWith(status: CategoryReorderStatus.saving);
    try {
      final items = <ReorderItem>[
        for (var i = 0; i < state.categories.length; i++)
          ReorderItem(id: state.categories[i].id, displayOrder: i),
      ];
      await _repository.reorderCategories(
        ReorderRequest(items: items),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        status: CategoryReorderStatus.loaded,
        clearError: true,
      );
      return true;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(error, st, '[CategoryReorderController] save failed');
      state = state.copyWith(status: CategoryReorderStatus.error, error: error);
      return false;
    } catch (error, st) {
      if (!mounted) return false;
      printError(error, st, '[CategoryReorderController] save failed');
      state = state.copyWith(status: CategoryReorderStatus.error, error: error);
      return false;
    }
  }

  /// POST /categories/reset-defaults; replace local state with returned list.
  Future<bool> resetDefaults() async {
    state = state.copyWith(status: CategoryReorderStatus.saving);
    try {
      final fresh = await _repository.resetCategoryDefaults(
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        status: CategoryReorderStatus.loaded,
        categories: List<CategoryOut>.unmodifiable(fresh),
        clearError: true,
      );
      return true;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(error, st, '[CategoryReorderController] reset failed');
      state = state.copyWith(status: CategoryReorderStatus.error, error: error);
      return false;
    } catch (error, st) {
      if (!mounted) return false;
      printError(error, st, '[CategoryReorderController] reset failed');
      state = state.copyWith(status: CategoryReorderStatus.error, error: error);
      return false;
    }
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

// autoDispose + load(): previously nothing ever seeded this provider in the
// app, so the reorder screen always showed "No categories to reorder".
final categoryReorderControllerProvider =
    StateNotifierProvider.autoDispose<
      CategoryReorderController,
      CategoryReorderState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return CategoryReorderController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });
