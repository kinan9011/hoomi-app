import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum CategoryListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class CategoryListState {
  const CategoryListState({
    required this.status,
    required this.categories,
    this.error,
  });

  const CategoryListState.initial()
    : status = CategoryListStatus.initial,
      categories = const <CategoryOut>[],
      error = null;

  final CategoryListStatus status;
  final List<CategoryOut> categories;
  final Object? error;

  CategoryListState copyWith({
    CategoryListStatus? status,
    List<CategoryOut>? categories,
    Object? error,
    bool clearError = false,
  }) {
    return CategoryListState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

// ponytail: autoDispose — refetches on screen entry so a transient load
// failure (offline, server hiccup) doesn't pin the error state forever,
// matching accountListControllerProvider / clustersListControllerProvider /
// envelopesListControllerProvider.
final categoryListControllerProvider =
    StateNotifierProvider.autoDispose<
      CategoryListController,
      CategoryListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return CategoryListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class CategoryListController extends StateNotifier<CategoryListState> {
  CategoryListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const CategoryListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    // Refreshes keep the current list on screen instead of flashing a spinner.
    state = state.copyWith(
      status: state.categories.isEmpty
          ? CategoryListStatus.loading
          : CategoryListStatus.loaded,
      clearError: true,
    );
    try {
      final categories = await _repository.fetchCategories(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: CategoryListStatus.loaded,
        categories: categories,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[CategoryListController] load failed');
      state = state.copyWith(status: CategoryListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[CategoryListController] load failed');
      state = state.copyWith(status: CategoryListStatus.error, error: error);
    }
  }

  /// Optimistic delete: removes the category (and its direct subcategories,
  /// which the backend deletes alongside it) immediately; restores the
  /// previous list on error.
  Future<void> delete(String id) async {
    final previous = state.categories;
    state = state.copyWith(
      categories: previous
          .where((c) => c.id != id && c.parentId != id)
          .toList(growable: false),
    );

    try {
      await _repository.deleteCategory(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      _restore(previous, error);
      rethrow;
    } catch (error) {
      _restore(previous, error);
      rethrow;
    }
  }

  void _restore(List<CategoryOut> previous, Object error) {
    if (!mounted) return;
    printError(error, null, '[CategoryListController] delete failed');
    state = state.copyWith(categories: previous, error: error);
  }
}
