import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum BudgetListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class BudgetListState {
  const BudgetListState({
    required this.status,
    required this.budgets,
    this.error,
  });

  const BudgetListState.initial()
    : status = BudgetListStatus.initial,
      budgets = const <BudgetOut>[],
      error = null;

  final BudgetListStatus status;
  final List<BudgetOut> budgets;
  final Object? error;

  BudgetListState copyWith({
    BudgetListStatus? status,
    List<BudgetOut>? budgets,
    Object? error,
    bool clearError = false,
  }) {
    return BudgetListState(
      status: status ?? this.status,
      budgets: budgets ?? this.budgets,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final budgetListControllerProvider =
    StateNotifierProvider<BudgetListController, BudgetListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return BudgetListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class BudgetListController extends StateNotifier<BudgetListState> {
  BudgetListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const BudgetListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    // Refreshes keep the current list on screen instead of flashing a spinner.
    state = state.copyWith(
      status: state.budgets.isEmpty
          ? BudgetListStatus.loading
          : BudgetListStatus.loaded,
      clearError: true,
    );
    try {
      final budgets = await _repository.fetchBudgets(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: BudgetListStatus.loaded,
        budgets: budgets,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[BudgetListController] load failed');
      state = state.copyWith(status: BudgetListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[BudgetListController] load failed');
      state = state.copyWith(status: BudgetListStatus.error, error: error);
    }
  }

  /// Deletes a budget and drops it from the list. Rethrows on failure (after
  /// re-syncing the list) so the UI can tell the user it did not work.
  Future<void> delete(String id) async {
    try {
      await _repository.deleteBudget(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.budgets
          .where((b) => b.id != id)
          .toList(growable: false);
      state = state.copyWith(budgets: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) rethrow;
      printError(error, null, '[BudgetListController] delete failed');
      await load();
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[BudgetListController] delete failed');
      await load();
      rethrow;
    }
  }
}
