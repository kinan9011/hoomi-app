import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ExchangeRatesListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class ExchangeRatesListState {
  const ExchangeRatesListState({
    required this.status,
    required this.rates,
    required this.refreshResults,
    this.error,
    this.lastRefreshed,
  });

  const ExchangeRatesListState.initial()
    : status = ExchangeRatesListStatus.initial,
      rates = const <ExchangeRateOut>[],
      refreshResults = const <RateFetchResult>[],
      error = null,
      lastRefreshed = null;

  final ExchangeRatesListStatus status;
  final List<ExchangeRateOut> rates;
  final List<RateFetchResult> refreshResults;
  final Object? error;
  final DateTime? lastRefreshed;

  ExchangeRatesListState copyWith({
    ExchangeRatesListStatus? status,
    List<ExchangeRateOut>? rates,
    List<RateFetchResult>? refreshResults,
    Object? error,
    bool clearError = false,
    DateTime? lastRefreshed,
  }) {
    return ExchangeRatesListState(
      status: status ?? this.status,
      rates: rates ?? this.rates,
      refreshResults: refreshResults ?? this.refreshResults,
      error: clearError ? null : (error ?? this.error),
      lastRefreshed: lastRefreshed ?? this.lastRefreshed,
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final exchangeRatesListControllerProvider = StateNotifierProvider<
  ExchangeRatesListController,
  ExchangeRatesListState
>((ref) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return ExchangeRatesListController(
    repository: ref.read(expensesRepositoryProvider),
    cancelToken: cancelToken,
  )..load();
});

// ─── Controller ───────────────────────────────────────────────────────────────

class ExchangeRatesListController
    extends StateNotifier<ExchangeRatesListState> {
  ExchangeRatesListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ExchangeRatesListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: ExchangeRatesListStatus.loading,
      clearError: true,
    );
    try {
      final rates = await _repository.fetchExchangeRates(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ExchangeRatesListStatus.loaded,
        rates: rates,
        lastRefreshed: DateTime.now(),
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ExchangeRatesListController] load failed',
      );
      state = state.copyWith(
        status: ExchangeRatesListStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ExchangeRatesListController] load failed',
      );
      state = state.copyWith(
        status: ExchangeRatesListStatus.error,
        error: error,
      );
    }
  }

  Future<List<RateFetchResult>> refresh() async {
    try {
      final results = await _repository.refreshExchangeRates(
        cancelToken: _cancelToken,
      );
      if (!mounted) return results;
      state = state.copyWith(refreshResults: results);
      // Re-pull cached rates to reflect updated values after refresh.
      await load();
      return results;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[ExchangeRatesListController] refresh failed',
      );
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[ExchangeRatesListController] refresh failed',
      );
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<ExchangeRateOut> setCustom(
    String from,
    String to,
    SetExchangeRateRequest request,
  ) async {
    try {
      final updated = await _repository.setCustomExchangeRate(
        from,
        to,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      final next = <ExchangeRateOut>[
        for (final r in state.rates)
          if (r.fromCurrency == updated.fromCurrency &&
              r.toCurrency == updated.toCurrency)
            updated
          else
            r,
      ];
      // Insert if not present (first time setting this pair).
      final exists = next.any(
        (r) =>
            r.fromCurrency == updated.fromCurrency &&
            r.toCurrency == updated.toCurrency,
      );
      if (!exists) next.add(updated);
      state = state.copyWith(rates: next);
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[ExchangeRatesListController] setCustom failed',
      );
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(
        error,
        null,
        '[ExchangeRatesListController] setCustom failed',
      );
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}
