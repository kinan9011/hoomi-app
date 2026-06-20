import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode (Phase 82); edit path reserved.

final fxTransferFormControllerProvider =
    StateNotifierProvider.family<
      FxTransferFormController,
      AsyncValue<void>,
      String?
    >((ref, txId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return FxTransferFormController(
        repository: ref.read(expensesRepositoryProvider),
        transactionId: txId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class FxTransferFormController extends StateNotifier<AsyncValue<void>> {
  FxTransferFormController({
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

  Future<TransactionOut> save(FxTransferCreate request) async {
    if (request.fxRate <= 0 ||
        request.sourceAmount <= 0 ||
        request.destAmount <= 0) {
      throw ArgumentError('fxRate/sourceAmount/destAmount must be positive');
    }
    state = const AsyncValue.loading();
    try {
      final transaction = await _repository.createFxTransfer(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return transaction;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[FxTransferFormController] save failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[FxTransferFormController] save failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns transactionId when in edit mode, null when in create mode.
  String? get transactionId => _transactionId;
}
