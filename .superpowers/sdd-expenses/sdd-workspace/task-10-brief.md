## Task 10: Build TransactionsFilterSheet (mobile bottom sheet)

**Files:**
- Create: `lib/features/expenses/ui/expenses_transactions_filter_sheet.dart`
- Test: `test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart`

**Interfaces:**
- Produces: `showTransactionsFilterSheet(BuildContext, WidgetRef)` → opens the existing `TransactionFilterBar` in a Material bottom sheet.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/transactions_query_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_filter_sheet.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_filter_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => const TransactionListOut(),
    );
  });

  testWidgets('sheet opens with filter bar inside', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (ctx) => ElevatedButton(
            onPressed: () => showTransactionsFilterSheet(ctx, _DummyRef()),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(TransactionFilterBar), findsOneWidget);
    expect(find.text('Reset'), findsOneWidget); // Apply row button
  });
}

class _DummyRef implements WidgetRef {
  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
```

NOTE: implementer will refactor this to accept a real `WidgetRef` from the calling context (the screen passes its `ref`).

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement sheet**

```dart
// lib/features/expenses/ui/expenses_transactions_filter_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/transactions_query_controller.dart';
import 'widgets/transaction_filter_bar.dart';

Future<void> showTransactionsFilterSheet(
  BuildContext context,
  WidgetRef ref, {
  String? initialAccountId,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (ctx) {
      return Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(transactionsQueryControllerProvider(initialAccountId));
          final controller =
              ref.read(transactionsQueryControllerProvider(initialAccountId).notifier);
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TransactionFilterBar(
                  state: state,
                  accounts: const [],
                  categories: const [],
                  tags: const [],
                  tagGroups: const [],
                  referenceLoading: false,
                  controller: controller,
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: state.hasActiveFilters ? controller.resetFilters : null,
                        child: const Text('Reset'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Apply'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
```

The implementer should pass `accounts/categories/tags/tagGroups` into the sheet from the calling screen via a refactor that adds optional params. Keep this initial version simple — Task 11 wiring passes the data through props.

- [ ] **Step 4: Update failing test to use real data flow**

Refactor `showTransactionsFilterSheet` to accept `accounts, categories, tags, tagGroups, referenceLoading` as named parameters. The screen in Task 11 wires them. The test passes empty lists.

- [ ] **Step 5: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart`
Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add lib/features/expenses/ui/expenses_transactions_filter_sheet.dart test/features/expenses/ui/expenses_transactions_filter_sheet_test.dart
git commit -m "feat(expenses): transactions filter sheet"
```

---

