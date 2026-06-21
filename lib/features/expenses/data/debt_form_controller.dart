import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (debt id).

final debtFormControllerProvider =
    StateNotifierProvider.family<DebtFormController, AsyncValue<void>, String?>(
      (ref, debtId) {
        final cancelToken = CancelToken();
        ref.onDispose(cancelToken.cancel);
        return DebtFormController(
          repository: ref.read(expensesRepositoryProvider),
          debtId: debtId,
          cancelToken: cancelToken,
        );
      },
    );

// ─── Controller ───────────────────────────────────────────────────────────────

class DebtFormController extends StateNotifier<AsyncValue<void>> {
  DebtFormController({
    required ExpensesRepository repository,
    required String? debtId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _debtId = debtId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _debtId;
  final CancelToken _cancelToken;

  Future<DebtOut> saveCreate(DebtCreate request) async {
    state = const AsyncValue.loading();
    try {
      final debt = await _repository.createDebt(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return debt;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[DebtFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[DebtFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<DebtOut> saveEdit(String id, DebtUpdate request) async {
    state = const AsyncValue.loading();
    try {
      final debt = await _repository.updateDebt(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return debt;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[DebtFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[DebtFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns debtId when in edit mode, null when in create mode.
  String? get debtId => _debtId;
}
