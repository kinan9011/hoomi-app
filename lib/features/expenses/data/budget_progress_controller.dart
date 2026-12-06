import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── State ────────────────────────────────────────────────────────────────────

enum BudgetProgressStatus { loading, loaded, error }

class BudgetProgressState {
  const BudgetProgressState({
    required this.status,
    required this.progress,
    required this.error,
  });

  const BudgetProgressState.initial()
    : status = BudgetProgressStatus.loading,
      progress = null,
      error = null;

  final BudgetProgressStatus status;
  final BudgetProgressOut? progress;
  final Object? error;

  BudgetProgressState copyWith({
    BudgetProgressStatus? status,
    BudgetProgressOut? progress,
    Object? error,
    bool clearError = false,
    bool clearProgress = false,
  }) {
    return BudgetProgressState(
      status: status ?? this.status,
      progress: clearProgress ? null : (progress ?? this.progress),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Controller ───────────────────────────────────────────────────────────────

class BudgetProgressController extends StateNotifier<BudgetProgressState> {
  BudgetProgressController({
    required ExpensesRepository repository,
    required String budgetId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _budgetId = budgetId,
       _cancelToken = cancelToken,
       super(const BudgetProgressState.initial());

  final ExpensesRepository _repository;
  final String _budgetId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: BudgetProgressStatus.loading,
      clearError: true,
    );
    try {
      final p = await _repository.fetchBudgetProgress(
        _budgetId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: BudgetProgressStatus.loaded,
        progress: p,
        clearError: true,
      );
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, st, '[BudgetProgressController] load failed');
      state = state.copyWith(
        status: BudgetProgressStatus.error,
        error: error,
        clearProgress: true,
      );
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[BudgetProgressController] load failed');
      state = state.copyWith(
        status: BudgetProgressStatus.error,
        error: error,
        clearProgress: true,
      );
    }
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

// autoDispose: progress depends on transactions added elsewhere, so a cached
// instance would show stale "spent" values for the whole app session.
final budgetProgressControllerProvider = StateNotifierProvider.autoDispose
    .family<BudgetProgressController, BudgetProgressState, String>((
      ref,
      budgetId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = BudgetProgressController(
        repository: ref.read(expensesRepositoryProvider),
        budgetId: budgetId,
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });
