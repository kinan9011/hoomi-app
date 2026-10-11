import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

class TransactionCalendarState {
  const TransactionCalendarState({
    required this.year,
    required this.month,
    required this.days,
    required this.loading,
    this.error,
  });

  factory TransactionCalendarState.initial() {
    final now = DateTime.now();
    return TransactionCalendarState(
      year: now.year,
      month: now.month,
      days: const <DateTime, List<TransactionOut>>{},
      loading: false,
    );
  }

  final int year;
  final int month;
  final Map<DateTime, List<TransactionOut>> days;
  final bool loading;
  final Object? error;

  TransactionCalendarState copyWith({
    int? year,
    int? month,
    Map<DateTime, List<TransactionOut>>? days,
    bool? loading,
    Object? error,
    bool clearError = false,
  }) => TransactionCalendarState(
    year: year ?? this.year,
    month: month ?? this.month,
    days: days ?? this.days,
    loading: loading ?? this.loading,
    error: clearError ? null : (error ?? this.error),
  );
}

class TransactionCalendarController
    extends StateNotifier<TransactionCalendarState> {
  TransactionCalendarController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
    String? accountId,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _accountId = accountId,
       super(TransactionCalendarState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String? _accountId;

  Future<void> loadMonth(int year, int month) async {
    state = state.copyWith(
      year: year,
      month: month,
      loading: true,
      clearError: true,
    );
    try {
      final out = await _repository.fetchTransactionCalendar(
        query: {
          'year': year,
          'month': month,
          if (_accountId != null) 'accountId': _accountId,
        },
        cancelToken: _cancelToken,
      );
      final days = <DateTime, List<TransactionOut>>{};
      out.days.forEach((key, list) {
        final parts = key.split('-');
        if (parts.length != 3) return;
        final d = DateTime(
          int.parse(parts[0]),
          int.parse(parts[1]),
          int.parse(parts[2]),
        );
        days[d] = list;
      });
      if (!mounted) return;
      state = state.copyWith(days: days, loading: false);
    } catch (error, st) {
      printError(error, st, '[TransactionCalendarController] loadMonth failed');
      if (!mounted) return;
      state = state.copyWith(loading: false, error: error);
    }
  }
}

final transactionCalendarControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionCalendarController, TransactionCalendarState, String?>((
      ref,
      accountId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = TransactionCalendarController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
        accountId: accountId,
      );
      controller.loadMonth(DateTime.now().year, DateTime.now().month);
      return controller;
    });
