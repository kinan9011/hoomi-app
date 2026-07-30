## Task 12: Build TransactionCalendarView and TransactionCalendarDay

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_calendar_view.dart`
- Create: `lib/features/expenses/ui/widgets/transaction_calendar_day.dart`
- Test: `test/features/expenses/ui/widgets/transaction_calendar_view_test.dart`

**Interfaces:**
- `TransactionCalendarView({required TransactionCalendarState state, required void Function(DateTime day) onDayTap, required void Function(int year, int month) onMonthChange})`
- `TransactionCalendarDay({required DateTime day, required int count, required double income, required double expense, required VoidCallback onTap})`

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/transaction_calendar_view_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/transaction_calendar_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_calendar_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders 7-column grid and month header', (tester) async {
    final state = TransactionCalendarState.initial().copyWith(days: {
      DateTime(2026, 1, 15): [
        TransactionOut(
          id: 'tx1',
          type: TransactionType.expense,
          accountId: 'a1',
          amount: '10',
        ),
      ],
    });
    DateTime? tapped;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(
        body: TransactionCalendarView(
          state: state,
          onDayTap: (d) => tapped = d,
          onMonthChange: (_, __) {},
        ),
      ),
    ));
    expect(find.text('15'), findsOneWidget);
    await tester.tap(find.text('15'));
    expect(tapped, DateTime(2026, 1, 15));
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_calendar_view_test.dart`
Expected: FAIL — widget does not exist.

- [ ] **Step 3: Implement widgets**

```dart
// lib/features/expenses/ui/widgets/transaction_calendar_day.dart
import 'package:flutter/material.dart';

class TransactionCalendarDay extends StatelessWidget {
  const TransactionCalendarDay({
    super.key,
    required this.day,
    required this.count,
    required this.income,
    required this.expense,
    required this.onTap,
  });

  final DateTime day;
  final int count;
  final double income;
  final double expense;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
        ),
        padding: const EdgeInsets.all(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${day.day}',
                style: Theme.of(context).textTheme.bodyMedium),
            if (count > 0)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('$count', style: const TextStyle(fontSize: 10)),
              ),
            if (income > 0)
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            if (expense > 0)
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(top: 2),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
```

```dart
// lib/features/expenses/ui/widgets/transaction_calendar_view.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/transaction_calendar_controller.dart';
import '../../models/expenses_models.dart';
import 'transaction_calendar_day.dart';

class TransactionCalendarView extends StatelessWidget {
  const TransactionCalendarView({
    super.key,
    required this.state,
    required this.onDayTap,
    required this.onMonthChange,
  });

  final TransactionCalendarState state;
  final void Function(DateTime day) onDayTap;
  final void Function(int year, int month) onMonthChange;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(state.year, state.month, 1);
    final daysInMonth = DateTime(state.year, state.month + 1, 0).day;
    final leadingBlanks = first.weekday % 7;
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                final prev = state.month == 1
                    ? DateTime(state.year - 1, 12, 1)
                    : DateTime(state.year, state.month - 1, 1);
                onMonthChange(prev.year, prev.month);
              },
            ),
            Expanded(
              child: Center(
                child: Text(DateFormat.yMMMM().format(first)),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: () {
                final next = state.month == 12
                    ? DateTime(state.year + 1, 1, 1)
                    : DateTime(state.year, state.month + 1, 1);
                onMonthChange(next.year, next.month);
              },
            ),
          ],
        ),
        if (state.loading) const LinearProgressIndicator(),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 0.9,
          ),
          itemCount: leadingBlanks + daysInMonth,
          itemBuilder: (context, i) {
            if (i < leadingBlanks) return const SizedBox.shrink();
            final day = DateTime(state.year, state.month, i - leadingBlanks + 1);
            final list = state.days[day] ?? const <TransactionOut>[];
            final income = list
                .where((t) => t.type == TransactionType.income)
                .fold<double>(0, (s, t) => s + (double.tryParse(t.amount) ?? 0));
            final expense = list
                .where((t) => t.type == TransactionType.expense)
                .fold<double>(0, (s, t) => s + (double.tryParse(t.amount) ?? 0));
            return TransactionCalendarDay(
              day: day,
              count: list.length,
              income: income,
              expense: expense,
              onTap: () => onDayTap(day),
            );
          },
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_calendar_view_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_calendar_view.dart lib/features/expenses/ui/widgets/transaction_calendar_day.dart test/features/expenses/ui/widgets/transaction_calendar_view_test.dart
git commit -m "feat(expenses): calendar view + day widgets"
```

---

