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
    StateNotifierProvider.autoDispose<CategoryListController, CategoryListState>(
      (ref) {
        final cancelToken = CancelToken();
        ref.onDispose(cancelToken.cancel);
        return CategoryListController(
          repository: ref.read(expensesRepositoryProvider),
          cancelToken: cancelToken,
        )..load();
      },
    );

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
    state = state.copyWith(
      status: CategoryListStatus.loading,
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

  /// Optimistic delete: removes category from state immediately, re-inserts on error.
  Future<void> delete(String id) async {
    final removed = state.categories.where((c) => c.id == id).toList();
    final removedIndex = state.categories.indexWhere((c) => c.id == id);
    final updated = state.categories
        .where((c) => c.id != id)
        .toList(growable: false);
    state = state.copyWith(categories: updated);

    try {
      await _repository.deleteCategory(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[CategoryListController] delete failed');
      // Reinsert the removed category at original position
      if (removed.isNotEmpty) {
        final restored = List<CategoryOut>.from(state.categories);
        final insertAt = removedIndex.clamp(0, restored.length);
        restored.insert(insertAt, removed.first);
        state = state.copyWith(categories: restored, error: error);
      } else {
        state = state.copyWith(error: error);
      }
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[CategoryListController] delete failed');
      if (removed.isNotEmpty) {
        final restored = List<CategoryOut>.from(state.categories);
        final insertAt = removedIndex.clamp(0, restored.length);
        restored.insert(insertAt, removed.first);
        state = state.copyWith(categories: restored, error: error);
      } else {
        state = state.copyWith(error: error);
      }
      rethrow;
    }
  }
}
