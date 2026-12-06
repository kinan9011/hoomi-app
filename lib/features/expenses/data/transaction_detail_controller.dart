import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

final transactionDetailControllerProvider =
    StateNotifierProvider.family<
      TransactionDetailController,
      AsyncValue<TransactionOut>,
      String
    >((ref, txId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TransactionDetailController(
        repository: ref.read(expensesRepositoryProvider),
        txId: txId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TransactionDetailController
    extends StateNotifier<AsyncValue<TransactionOut>> {
  TransactionDetailController({
    required ExpensesRepository repository,
    required String txId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _txId = txId,
       _cancelToken = cancelToken,
       super(const AsyncValue.loading());

  final ExpensesRepository _repository;
  final String _txId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    try {
      final transaction = await _repository.fetchTransaction(
        _txId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = AsyncValue.data(transaction);
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, st, '[TransactionDetailController] load failed');
      state = AsyncValue.error(error, st);
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[TransactionDetailController] load failed');
      state = AsyncValue.error(error, st);
    }
  }

  Future<void> reload() async {
    state = const AsyncValue.loading();
    await load();
  }
}
