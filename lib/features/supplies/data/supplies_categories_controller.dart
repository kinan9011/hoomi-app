import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/supplies_models.dart';
import 'supplies_repository.dart';
import 'supplies_sync.dart';

enum SuppliesCategoriesStatus { initial, loading, loaded, empty, failure }

enum SuppliesCategoryMutationStatus { idle, submitting, success, failure }

enum SuppliesCategoryNameSort { asc, desc }

class SuppliesCategoriesState {
  const SuppliesCategoriesState({
    required this.categories,
    required this.status,
    this.error,
    required this.mutationStatus,
    this.mutationError,
    this.searchQuery = '',
    this.nameSort = SuppliesCategoryNameSort.asc,
  });

  const SuppliesCategoriesState.initial()
    : categories = const [],
      status = SuppliesCategoriesStatus.initial,
      error = null,
      mutationStatus = SuppliesCategoryMutationStatus.idle,
      mutationError = null,
      searchQuery = '',
      nameSort = SuppliesCategoryNameSort.asc;

  final List<SupplyCategoryOut> categories;
  final SuppliesCategoriesStatus status;
  final Object? error;
  final SuppliesCategoryMutationStatus mutationStatus;
  final Object? mutationError;
  final String searchQuery;
  final SuppliesCategoryNameSort nameSort;

  List<SupplyCategoryOut> get visibleCategories {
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
      return nameSort == SuppliesCategoryNameSort.asc ? cmp : -cmp;
    });
    return sorted;
  }

  SuppliesCategoriesState copyWith({
    List<SupplyCategoryOut>? categories,
    SuppliesCategoriesStatus? status,
    Object? error,
    bool clearError = false,
    SuppliesCategoryMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
    String? searchQuery,
    SuppliesCategoryNameSort? nameSort,
  }) {
    return SuppliesCategoriesState(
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

final suppliesCategoriesControllerProvider =
    StateNotifierProvider<
      SuppliesCategoriesController,
      SuppliesCategoriesState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      late final SuppliesCategoriesController controller;
      controller = SuppliesCategoriesController(
        repository: ref.read(suppliesRepositoryProvider),
        cancelToken: cancelToken,
        onWrite: () => notifySuppliesDataChanged(ref, source: controller),
      )..load();
      // Item writes change item counts; category writes change item labels.
      watchSuppliesDataChanges(
        ref,
        onChange: controller.reloadSilently,
        owner: () => controller,
      );
      return controller;
    });

class SuppliesCategoriesController
    extends StateNotifier<SuppliesCategoriesState> {
  SuppliesCategoriesController({
    required SuppliesRepository repository,
    required CancelToken cancelToken,
    void Function()? onWrite,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onWrite = onWrite,
       super(const SuppliesCategoriesState.initial());

  final SuppliesRepository _repository;
  final CancelToken _cancelToken;

  /// Reports a successful write so item screens show renamed/removed
  /// categories.
  final void Function()? _onWrite;

  /// True when another category already uses [name] (case-insensitive).
  /// The form checks first; the server's unique index answers 409.
  bool isNameTaken(String name, {String? exceptId}) {
    final wanted = name.trim().toLowerCase();
    return state.categories.any(
      (c) => c.id != exceptId && c.name.trim().toLowerCase() == wanted,
    );
  }

  Future<void> reloadSilently() => _reload();

  Future<void> load() async {
    state = state.copyWith(
      status: SuppliesCategoriesStatus.loading,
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
            ? SuppliesCategoriesStatus.empty
            : SuppliesCategoriesStatus.loaded,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesCategoriesController] load failed');
      state = state.copyWith(
        status: SuppliesCategoriesStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesCategoriesController] load failed');
      state = state.copyWith(
        status: SuppliesCategoriesStatus.failure,
        error: error,
      );
    }
  }

  Future<void> retry() => load();

  Future<void> createCategory(SupplyCategoryCreate request) async {
    state = state.copyWith(
      mutationStatus: SuppliesCategoryMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.createCategory(request, cancelToken: _cancelToken);
      _onWrite?.call();
      await _reload();
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SuppliesCategoriesController] createCategory failed',
      );
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SuppliesCategoriesController] createCategory failed',
      );
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> updateCategory(String id, SupplyCategoryUpdate request) async {
    state = state.copyWith(
      mutationStatus: SuppliesCategoryMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.updateCategory(id, request, cancelToken: _cancelToken);
      _onWrite?.call();
      await _reload();
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SuppliesCategoriesController] updateCategory failed',
      );
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SuppliesCategoriesController] updateCategory failed',
      );
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteCategory(String id) async {
    state = state.copyWith(
      mutationStatus: SuppliesCategoryMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.deleteCategory(id, cancelToken: _cancelToken);
      _onWrite?.call();
      await _reload();
      if (!mounted) return;
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.success,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[SuppliesCategoriesController] deleteCategory failed',
      );
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[SuppliesCategoriesController] deleteCategory failed',
      );
      state = state.copyWith(
        mutationStatus: SuppliesCategoryMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: SuppliesCategoryMutationStatus.idle,
      clearMutationError: true,
    );
  }

  void setSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void toggleNameSort() {
    state = state.copyWith(
      nameSort: state.nameSort == SuppliesCategoryNameSort.asc
          ? SuppliesCategoryNameSort.desc
          : SuppliesCategoryNameSort.asc,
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
            ? SuppliesCategoriesStatus.empty
            : SuppliesCategoriesStatus.loaded,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesCategoriesController] _reload failed');
      // Keep current status — only update the list if successful
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesCategoriesController] _reload failed');
      // Keep current status — only update the list if successful
    }
  }
}
