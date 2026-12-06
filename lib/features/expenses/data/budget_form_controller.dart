import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (budget id).

final budgetFormControllerProvider =
    StateNotifierProvider.family<
      BudgetFormController,
      AsyncValue<void>,
      String?
    >((ref, budgetId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return BudgetFormController(
        repository: ref.read(expensesRepositoryProvider),
        budgetId: budgetId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class BudgetFormController extends StateNotifier<AsyncValue<void>> {
  BudgetFormController({
    required ExpensesRepository repository,
    required String? budgetId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _budgetId = budgetId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _budgetId;
  final CancelToken _cancelToken;

  Future<BudgetOut> saveCreate(BudgetCreate request) async {
    state = const AsyncValue.loading();
    try {
      final budget = await _repository.createBudget(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return budget;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[BudgetFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[BudgetFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<BudgetOut> saveEdit(String id, BudgetUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final budget = await _repository.updateBudget(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return budget;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[BudgetFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[BudgetFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns budgetId when in edit mode, null when in create mode.
  String? get budgetId => _budgetId;
}
