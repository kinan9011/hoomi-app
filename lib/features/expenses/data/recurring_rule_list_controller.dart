import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum RecurringRuleListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class RecurringRuleListState {
  const RecurringRuleListState({
    required this.status,
    required this.rules,
    this.error,
  });

  const RecurringRuleListState.initial()
    : status = RecurringRuleListStatus.initial,
      rules = const <RecurringRuleOut>[],
      error = null;

  final RecurringRuleListStatus status;
  final List<RecurringRuleOut> rules;
  final Object? error;

  RecurringRuleListState copyWith({
    RecurringRuleListStatus? status,
    List<RecurringRuleOut>? rules,
    Object? error,
    bool clearError = false,
  }) {
    return RecurringRuleListState(
      status: status ?? this.status,
      rules: rules ?? this.rules,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final recurringRuleListControllerProvider =
    StateNotifierProvider<RecurringRuleListController, RecurringRuleListState>((
      ref,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return RecurringRuleListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class RecurringRuleListController
    extends StateNotifier<RecurringRuleListState> {
  RecurringRuleListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const RecurringRuleListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: RecurringRuleListStatus.loading,
      clearError: true,
    );
    try {
      final rules = await _repository.fetchRecurringRules(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: RecurringRuleListStatus.loaded,
        rules: rules,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecurringRuleListController] load failed');
      state = state.copyWith(
        status: RecurringRuleListStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecurringRuleListController] load failed');
      state = state.copyWith(
        status: RecurringRuleListStatus.error,
        error: error,
      );
    }
  }

  Future<void> delete(String id) async {
    try {
      await _repository.deleteRecurringRule(id, cancelToken: _cancelToken);
      if (!mounted) return;
      final updated = state.rules
          .where((r) => r.id != id)
          .toList(growable: false);
      state = state.copyWith(rules: updated);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecurringRuleListController] delete failed');
      await load();
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecurringRuleListController] delete failed');
      await load();
    }
  }

  /// Toggles pause/resume for the rule and replaces it in the list in-place.
  Future<RecurringRuleOut> togglePause(String id) async {
    try {
      final updated = await _repository.pauseRecurringRule(
        id,
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      state = state.copyWith(
        rules: [
          for (final rule in state.rules)
            if (rule.id == updated.id) updated else rule,
        ],
      );
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[RecurringRuleListController] togglePause failed',
      );
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[RecurringRuleListController] togglePause failed',
      );
      rethrow;
    }
  }
}
