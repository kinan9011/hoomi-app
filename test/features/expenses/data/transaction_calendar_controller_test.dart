import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_calendar_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

TransactionOut _tx(String id) => TransactionOut(
      id: id,
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '10',
      transactionTime: '1700000000000',
    );

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
  });

  test('loadMonth populates days from backend', () async {
    when(() => repo.fetchTransactionCalendar(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => CalendarOut(days: {
          '2026-01-15': [_tx('tx1')],
        }));
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionCalendarControllerProvider(null).notifier);
    await notifier.loadMonth(2026, 1);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.loading, isFalse);
    expect(state.year, 2026);
    expect(state.month, 1);
    expect(state.days[DateTime(2026, 1, 15)], hasLength(1));
  });

  test('error path keeps previous days and sets error', () async {
    var callCount = 0;
    when(() => repo.fetchTransactionCalendar(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async {
      callCount += 1;
      if (callCount == 1) {
        return CalendarOut(days: {
          '2026-01-15': [_tx('tx1')],
        });
      }
      throw Exception('boom');
    });
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionCalendarControllerProvider(null).notifier);
    await notifier.loadMonth(2026, 1);
    final beforeError = container.read(transactionCalendarControllerProvider(null));
    expect(beforeError.days[DateTime(2026, 1, 15)], hasLength(1));
    await notifier.loadMonth(2026, 2);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.error, isNotNull);
    expect(state.days[DateTime(2026, 1, 15)], hasLength(1),
        reason: 'previous days preserved across error');
  });
}
