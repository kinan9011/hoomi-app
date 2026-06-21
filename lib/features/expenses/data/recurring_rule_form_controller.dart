import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────
// Key is nullable String: null = create mode, non-null = edit mode (rule id).

final recurringRuleFormControllerProvider =
    StateNotifierProvider.family<
      RecurringRuleFormController,
      AsyncValue<void>,
      String?
    >((ref, ruleId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return RecurringRuleFormController(
        repository: ref.read(expensesRepositoryProvider),
        ruleId: ruleId,
        cancelToken: cancelToken,
      );
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class RecurringRuleFormController extends StateNotifier<AsyncValue<void>> {
  RecurringRuleFormController({
    required ExpensesRepository repository,
    required String? ruleId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _ruleId = ruleId,
       _cancelToken = cancelToken,
       super(const AsyncValue.data(null));

  final ExpensesRepository _repository;
  final String? _ruleId;
  final CancelToken _cancelToken;

  Future<RecurringRuleOut> saveCreate(RecurringRuleCreate request) async {
    state = const AsyncValue.loading();
    try {
      final rule = await _repository.createRecurringRule(
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return rule;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[RecurringRuleFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[RecurringRuleFormController] saveCreate failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  Future<RecurringRuleOut> saveEdit(
    String id,
    RecurringRuleUpdate request,
  ) async {
    state = const AsyncValue.loading();
    try {
      final rule = await _repository.updateRecurringRule(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) state = const AsyncValue.data(null);
      return rule;
    } on DioException catch (error, st) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, st, '[RecurringRuleFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    } catch (error, st) {
      if (!mounted) rethrow;
      printError(error, st, '[RecurringRuleFormController] saveEdit failed');
      state = AsyncValue.error(error, st);
      rethrow;
    }
  }

  /// Returns ruleId when in edit mode, null when in create mode.
  String? get ruleId => _ruleId;
}
