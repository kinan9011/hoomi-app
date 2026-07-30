## Task 6: Add TransactionCalendarController

**Files:**
- Create: `lib/features/expenses/data/transaction_calendar_controller.dart`
- Test: `test/features/expenses/data/transaction_calendar_controller_test.dart`

**Interfaces:**
- Produces: `TransactionCalendarState`, `TransactionCalendarController`, `transactionCalendarControllerProvider(String? initialAccountId)`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/data/transaction_calendar_controller_test.dart
import 'package:dio/dio.dart';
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
            cancelToken: any(named: 'cancelToken')))
        ).thenAnswer((_) async => CalendarOut(days: {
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
    when(() => repo.fetchTransactionCalendar(
            query: any(named: 'query'),
            cancelToken: any(named: 'cancelToken')))
        ).thenThrow(Exception('boom'));
    final container = ProviderContainer(overrides: [
      expensesRepositoryProvider.overrideWithValue(repo),
    ]);
    addTearDown(container.dispose);
    final notifier =
        container.read(transactionCalendarControllerProvider(null).notifier);
    await notifier.loadMonth(2026, 1);
    final state = container.read(transactionCalendarControllerProvider(null));
    expect(state.error, isNotNull);
    expect(state.days, isEmpty);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transaction_calendar_controller_test.dart`
Expected: FAIL — controller does not exist.

- [ ] **Step 3: Implement controller**

```dart
// lib/features/expenses/data/transaction_calendar_controller.dart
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
  }) =>
      TransactionCalendarState(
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
  })  : _repository = repository,
        _cancelToken = cancelToken,
        _accountId = accountId,
        super(TransactionCalendarState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;
  final String? _accountId;

  Future<void> loadMonth(int year, int month) async {
    state = state.copyWith(year: year, month: month, loading: true, clearError: true);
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
      state = state.copyWith(days: days, loading: false);
    } catch (error, st) {
      printError(error, st, '[TransactionCalendarController] loadMonth failed');
      state = state.copyWith(loading: false, error: error);
    }
  }
}

final transactionCalendarControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionCalendarController, TransactionCalendarState, String?>(
  (ref, accountId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    final controller = TransactionCalendarController(
      repository: ref.read(expensesRepositoryProvider),
      cancelToken: cancelToken,
      accountId: accountId,
    );
    controller.loadMonth(DateTime.now().year, DateTime.now().month);
    return controller;
  },
);
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/data/transaction_calendar_controller_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/data/transaction_calendar_controller.dart test/features/expenses/data/transaction_calendar_controller_test.dart
git commit -m "feat(expenses): add calendar controller"
```

---

