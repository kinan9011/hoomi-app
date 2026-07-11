import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum TransactionListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class TransactionListState {
  const TransactionListState({
    required this.status,
    required this.transactions,
    this.error,
  });

  const TransactionListState.initial()
    : status = TransactionListStatus.initial,
      transactions = const <TransactionOut>[],
      error = null;

  final TransactionListStatus status;
  final List<TransactionOut> transactions;
  final Object? error;

  TransactionListState copyWith({
    TransactionListStatus? status,
    List<TransactionOut>? transactions,
    Object? error,
    bool clearError = false,
  }) {
    return TransactionListState(
      status: status ?? this.status,
      transactions: transactions ?? this.transactions,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final transactionListControllerProvider =
    StateNotifierProvider.family<
      TransactionListController,
      TransactionListState,
      String
    >((ref, accountId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TransactionListController(
        repository: ref.read(expensesRepositoryProvider),
        accountId: accountId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TransactionListController extends StateNotifier<TransactionListState> {
  TransactionListController({
    required ExpensesRepository repository,
    required String accountId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _accountId = accountId,
       _cancelToken = cancelToken,
       super(const TransactionListState.initial());

  final ExpensesRepository _repository;
  final String _accountId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: TransactionListStatus.loading,
      clearError: true,
    );
    try {
      final transactions = await _repository.fetchTransactions(
        query: {'accountId': _accountId},
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: TransactionListStatus.loaded,
        transactions: transactions,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TransactionListController] load failed');
      state = state.copyWith(status: TransactionListStatus.error, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TransactionListController] load failed');
      state = state.copyWith(status: TransactionListStatus.error, error: error);
    }
  }

  Future<void> delete(String id) async {
    try {
      await _repository.deleteTransaction(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.transactions
          .where((t) => t.id != id)
          .toList(growable: false);
      state = state.copyWith(transactions: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[TransactionListController] delete failed');
      state = state.copyWith(error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[TransactionListController] delete failed');
      state = state.copyWith(error: error);
    }
  }
}
