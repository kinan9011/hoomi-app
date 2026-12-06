import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Status / State ───────────────────────────────────────────────────────────

enum ExchangeRateHistoryStatus { initial, loading, loaded, error }

class ExchangeRateHistoryState {
  const ExchangeRateHistoryState({
    required this.status,
    required this.history,
    this.error,
  });

  const ExchangeRateHistoryState.initial()
    : status = ExchangeRateHistoryStatus.initial,
      history = const <RateHistoryOut>[],
      error = null;

  final ExchangeRateHistoryStatus status;
  final List<RateHistoryOut> history;
  final Object? error;

  ExchangeRateHistoryState copyWith({
    ExchangeRateHistoryStatus? status,
    List<RateHistoryOut>? history,
    Object? error,
    bool clearError = false,
  }) {
    return ExchangeRateHistoryState(
      status: status ?? this.status,
      history: history ?? this.history,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ────────────────────────────────────────────────────────────────

/// Family by [ExchangeRateHistoryQuery] (pair + range). Auto-fires `load()`
/// on first access. autoDispose so each pair/range the user flips through is
/// not cached forever and a revisit shows fresh snapshots.
final exchangeRateHistoryControllerProvider = StateNotifierProvider.autoDispose
    .family<
      ExchangeRateHistoryController,
      ExchangeRateHistoryState,
      ExchangeRateHistoryQuery
    >((ref, query) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ExchangeRateHistoryController(
        repository: ref.read(expensesRepositoryProvider),
        query: query,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ──────────────────────────────────────────────────────────────

class ExchangeRateHistoryController
    extends StateNotifier<ExchangeRateHistoryState> {
  ExchangeRateHistoryController({
    required ExpensesRepository repository,
    required ExchangeRateHistoryQuery query,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _query = query,
       _cancelToken = cancelToken,
       super(const ExchangeRateHistoryState.initial());

  final ExpensesRepository _repository;
  final ExchangeRateHistoryQuery _query;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: ExchangeRateHistoryStatus.loading,
      clearError: true,
    );
    try {
      final history = await _repository.fetchExchangeRateHistory(
        _query,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ExchangeRateHistoryStatus.loaded,
        history: history,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ExchangeRateHistoryController] load failed');
      state = state.copyWith(
        status: ExchangeRateHistoryStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExchangeRateHistoryController] load failed');
      state = state.copyWith(
        status: ExchangeRateHistoryStatus.error,
        error: error,
      );
    }
  }
}
