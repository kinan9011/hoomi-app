import 'dart:async';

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
    when(
      () => repo.fetchTransactionCalendar(
        query: any(named: 'query'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => CalendarOut(
        days: {
          '2026-01-15': [_tx('tx1')],
        },
      ),
    );
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionCalendarControllerProvider(null).notifier,
    );
    await notifier.loadMonth(2026, 1);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.loading, isFalse);
    expect(state.year, 2026);
    expect(state.month, 1);
    expect(state.days[DateTime(2026, 1, 15)], hasLength(1));
  });

  test('error path keeps previous days and sets error', () async {
    when(
      () => repo.fetchTransactionCalendar(
        query: any(named: 'query'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      final query = inv.namedArguments[#query] as Map<String, dynamic>;
      // January succeeds, every other month (incl. the initial current-month
      // load fired by the provider) fails.
      if (query['month'] == 1) {
        return CalendarOut(
          days: {
            '2026-01-15': [_tx('tx1')],
          },
        );
      }
      throw Exception('boom');
    });
    final container = ProviderContainer(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(
      transactionCalendarControllerProvider(null).notifier,
    );
    await notifier.loadMonth(2026, 1);
    final beforeError = container.read(
      transactionCalendarControllerProvider(null),
    );
    expect(beforeError.days[DateTime(2026, 1, 15)], hasLength(1));
    await notifier.loadMonth(2026, 2);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.error, isNotNull);
    expect(
      state.days[DateTime(2026, 1, 15)],
      hasLength(1),
      reason: 'previous days preserved across error',
    );
  });

  test(
    'a slower response for an older month never overwrites a newer one',
    () async {
      final januarySlow = Completer<CalendarOut>();
      when(
        () => repo.fetchTransactionCalendar(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) {
        final query = inv.namedArguments[#query] as Map<String, dynamic>;
        if (query['month'] == 1) return januarySlow.future;
        return Future.value(
          CalendarOut(
            days: {
              '${query['year']}-${query['month'].toString().padLeft(2, '0')}-03':
                  [_tx('feb')],
            },
          ),
        );
      });
      final container = ProviderContainer(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      final sub = container.listen(
        transactionCalendarControllerProvider(null),
        (_, _) {},
      );
      addTearDown(sub.close);
      final notifier = container.read(
        transactionCalendarControllerProvider(null).notifier,
      );
      final jan = notifier.loadMonth(2026, 1);
      await notifier.loadMonth(2026, 2);
      januarySlow.complete(
        CalendarOut(
          days: {
            '2026-01-15': [_tx('jan')],
          },
        ),
      );
      await jan;
      final state = container.read(transactionCalendarControllerProvider(null));
      expect(state.month, 2);
      expect(state.days.keys, [DateTime(2026, 2, 3)]);
      expect(state.loading, isFalse);
    },
  );
}
