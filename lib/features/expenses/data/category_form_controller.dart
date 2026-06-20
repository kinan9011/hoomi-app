import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (category id).

final categoryFormControllerProvider =
    StateNotifierProvider.family<
      CategoryFormController,
      AsyncValue<void>,
      String?
    >((ref, categoryId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return CategoryFormController(
        repository: ref.read(expensesRepositoryProvider),
        categoryId: categoryId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class CategoryFormController extends StateNotifier<AsyncValue<void>> {
  CategoryFormController({
    required ExpensesRepository repository,
    required String? categoryId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _categoryId = categoryId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _categoryId;
  final CancelToken _cancelToken;

  Future<CategoryOut> saveCreate(CategoryCreate request) async {
    state = const AsyncValue.loading();
    try {
      final category = await _repository.createCategory(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return category;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[CategoryFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[CategoryFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<CategoryOut> saveEdit(String id, CategoryUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final category = await _repository.updateCategory(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return category;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[CategoryFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[CategoryFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns categoryId when in edit mode, null when in create mode.
  String? get categoryId => _categoryId;
}
