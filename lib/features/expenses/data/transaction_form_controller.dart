import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (tx id).

final transactionFormControllerProvider =
    StateNotifierProvider.family<
      TransactionFormController,
      AsyncValue<void>,
      String?
    >((ref, txId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return TransactionFormController(
        repository: ref.read(expensesRepositoryProvider),
        transactionId: txId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class TransactionFormController extends StateNotifier<AsyncValue<void>> {
  TransactionFormController({
    required ExpensesRepository repository,
    required String? transactionId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _transactionId = transactionId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _transactionId;
  final CancelToken _cancelToken;

  Future<TransactionOut> saveCreate(TransactionCreate request) async {
    state = const AsyncValue.loading();
    try {
      final transaction = await _repository.createTransaction(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return transaction;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<TransactionOut> saveEdit(String id, TransactionUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final transaction = await _repository.updateTransaction(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return transaction;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[TransactionFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<TransactionOut> uploadAttachment(
    String txId,
    String filePath,
    String fileName,
  ) async {
    state = const AsyncValue.loading();
    try {
      final transaction = await _repository.uploadAttachment(
        txId,
        filePath,
        fileName,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return transaction;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        st,
        '[TransactionFormController] uploadAttachment failed',
      );
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(
        error,
        st,
        '[TransactionFormController] uploadAttachment failed',
      );
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns transactionId when in edit mode, null when in create mode.
  String? get transactionId => _transactionId;
}
