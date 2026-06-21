import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum DebtListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class DebtListState {
  const DebtListState({required this.status, required this.debts, this.error});

  const DebtListState.initial()
    : status = DebtListStatus.initial,
      debts = const <DebtOut>[],
      error = null;

  final DebtListStatus status;
  final List<DebtOut> debts;
  final Object? error;

  DebtListState copyWith({
    DebtListStatus? status,
    List<DebtOut>? debts,
    Object? error,
    bool clearError = false,
  }) {
    return DebtListState(
      status: status ?? this.status,
      debts: debts ?? this.debts,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final debtListControllerProvider =
    StateNotifierProvider<DebtListController, DebtListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return DebtListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class DebtListController extends StateNotifier<DebtListState> {
  DebtListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const DebtListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: DebtListStatus.loading, clearError: true);
    try {
      final debts = await _repository.fetchDebts(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: DebtListStatus.loaded,
        debts: debts,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[DebtListController] load failed');
      state = state.copyWith(status: DebtListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[DebtListController] load failed');
      state = state.copyWith(status: DebtListStatus.error, error: error);
    }
  }

  Future<void> delete(String id) async {
    try {
      await _repository.deleteDebt(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.debts
          .where((d) => d.id != id)
          .toList(growable: false);
      state = state.copyWith(debts: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[DebtListController] delete failed');
      await load();
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[DebtListController] delete failed');
      await load();
    }
  }

  /// Settles the debt and replaces it in the list in-place (isPaid: true).
  Future<DebtOut> settle(String id) async {
    try {
      final updated = await _repository.settleDebt(
        id,
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      state = state.copyWith(
        debts: [
          for (final debt in state.debts)
            if (debt.id == updated.id) updated else debt,
        ],
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[DebtListController] settle failed');
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[DebtListController] settle failed');
      rethrow;
    }
  }
}
