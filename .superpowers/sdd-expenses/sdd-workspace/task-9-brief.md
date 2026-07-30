## Task 9: Build TransactionFilterBar widget

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_filter_bar.dart`
- Test: `test/features/expenses/ui/widgets/transaction_filter_bar_test.dart`

**Interfaces:**
- Produces: `TransactionFilterBar({required TransactionsQueryState state, required List<AccountOut> accounts, required List<CategoryOut> categories, required List<TagOut> tags, required List<TagGroupOut> tagGroups, bool referenceLoading, required TransactionsQueryController controller, bool inline = true})`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/transaction_filter_bar_test.dart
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

  Widget wrap(Widget child) => ProviderScope(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: Scaffold(body: child),
        ),
      );

  testWidgets('search field updates keyword with debounce', (tester) async {
    await tester.pumpWidget(wrap(Consumer(builder: (context, ref, _) {
      return TransactionFilterBar(
        state: ref.watch(transactionsQueryControllerProvider(null)),
        accounts: const [],
        categories: const [],
        tags: const [],
        tagGroups: const [],
        referenceLoading: false,
        controller: ref.read(transactionsQueryControllerProvider(null).notifier),
      );
    })));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'lunch');
    await tester.pump(const Duration(milliseconds: 350));
    final state = tester.element(find.byType(TransactionFilterBar))
        .read(transactionsQueryControllerProvider(null));
    expect(state.query.keyword, 'lunch');
  });

  testWidgets('type dropdown toggles filter', (tester) async {
    await tester.pumpWidget(wrap(Consumer(builder: (context, ref, _) {
      return TransactionFilterBar(
        state: ref.watch(transactionsQueryControllerProvider(null)),
        accounts: const [],
        categories: const [],
        tags: const [],
        tagGroups: const [],
        referenceLoading: false,
        controller: ref.read(transactionsQueryControllerProvider(null).notifier),
      );
    })));
    await tester.pump();
    await tester.tap(find.text('Type'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Expense').last);
    await tester.pumpAndSettle();
    final state = tester.element(find.byType(TransactionFilterBar))
        .read(transactionsQueryControllerProvider(null));
    expect(state.query.type, TransactionType.expense);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_filter_bar_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement widget**

```dart
// lib/features/expenses/ui/widgets/transaction_filter_bar.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';
import '../../data/transactions_query_controller.dart';
import 'transaction_tag_picker.dart';

class TransactionFilterBar extends StatefulWidget {
  const TransactionFilterBar({
    super.key,
    required this.state,
    required this.accounts,
    required this.categories,
    required this.tags,
    required this.tagGroups,
    required this.referenceLoading,
    required this.controller,
  });

  final TransactionsQueryState state;
  final List<AccountOut> accounts;
  final List<CategoryOut> categories;
  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final bool referenceLoading;
  final TransactionsQueryController controller;

  @override
  State<TransactionFilterBar> createState() => _TransactionFilterBarState();
}

class _TransactionFilterBarState extends State<TransactionFilterBar> {
  late final TextEditingController _keyword;
  Timer? _keywordDebounce;

  @override
  void initState() {
    super.initState();
    _keyword = TextEditingController(text: widget.state.query.keyword ?? '');
  }

  @override
  void didUpdateWidget(covariant TransactionFilterBar old) {
    super.didUpdateWidget(old);
    if (widget.state.query.keyword != _keyword.text) {
      _keyword.text = widget.state.query.keyword ?? '';
    }
  }

  @override
  void dispose() {
    _keywordDebounce?.cancel();
    _keyword.dispose();
    super.dispose();
  }

  void _onKeywordChanged(String value) {
    _keywordDebounce?.cancel();
    _keywordDebounce = Timer(const Duration(milliseconds: 300), () {
      widget.controller.updateKeyword(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = widget.state.query;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: TextField(
                controller: _keyword,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search',
                  border: OutlineInputBorder(),
                ),
                onChanged: _onKeywordChanged,
              ),
            ),
            const SizedBox(width: 8),
            DropdownButton<String?>(
              value: q.accountId,
              hint: const Text('Account'),
              onChanged: widget.referenceLoading
                  ? null
                  : (v) => widget.controller.updateAccount(v),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('All accounts')),
                ...widget.accounts.map((a) => DropdownMenuItem(
                      value: a.id,
                      child: Text(a.name, overflow: TextOverflow.ellipsis),
                    )),
              ],
            ),
            const SizedBox(width: 8),
            DropdownButton<String?>(
              value: q.categoryId,
              hint: const Text('Category'),
              onChanged: widget.referenceLoading
                  ? null
                  : (v) => widget.controller.updateCategory(v),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('All categories')),
                ...widget.categories.map((c) => DropdownMenuItem(
                      value: c.id,
                      child: Text(c.name, overflow: TextOverflow.ellipsis),
                    )),
              ],
            ),
            const SizedBox(width: 8),
            DropdownButton<TransactionType?>(
              value: q.type,
              hint: const Text('Type'),
              onChanged: (v) => widget.controller.updateType(v),
              items: const [
                DropdownMenuItem<TransactionType?>(value: null, child: Text('All')),
                DropdownMenuItem(value: TransactionType.modifyBalance, child: Text('Modify balance')),
                DropdownMenuItem(value: TransactionType.income, child: Text('Income')),
                DropdownMenuItem(value: TransactionType.expense, child: Text('Expense')),
                DropdownMenuItem(value: TransactionType.transfer, child: Text('Transfer')),
              ],
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            OutlinedButton.icon(
              onPressed: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 1)),
                  initialDateRange: q.startTime != null && q.endTime != null
                      ? DateTimeRange(start: q.startTime!, end: q.endTime!.subtract(const Duration(days: 1)))
                      : null,
                );
                if (picked != null) {
                  widget.controller.updateDates(
                    start: DateTime(picked.start.year, picked.start.month, picked.start.day),
                    end: DateTime(picked.end.year, picked.end.month, picked.end.day + 1),
                  );
                }
              },
              icon: const Icon(Icons.calendar_today, size: 16),
              label: Text(
                q.startTime == null
                    ? 'All dates'
                    : '${DateFormat.yMd().format(q.startTime!)} → ${DateFormat.yMd().format(q.endTime!.subtract(const Duration(days: 1)))}',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TransactionTagPicker(
                tags: widget.tags,
                tagGroups: widget.tagGroups,
                selectedIds: q.tagIds,
                mode: q.tagFilterMode,
                onTagsChanged: (ids) =>
                    widget.controller.updateTags(ids, q.tagFilterMode),
                onModeChanged: widget.controller.updateTagMode,
                disabled: widget.referenceLoading,
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            DropdownButton<TransactionSort>(
              value: q.sort,
              onChanged: (v) =>
                  widget.controller.updateSort(v ?? TransactionSort.date, q.sortDir),
              items: const [
                DropdownMenuItem(value: TransactionSort.date, child: Text('Date')),
                DropdownMenuItem(value: TransactionSort.amount, child: Text('Amount')),
                DropdownMenuItem(value: TransactionSort.type, child: Text('Type')),
              ],
            ),
            IconButton(
              icon: Icon(q.sortDir == TransactionSortDir.asc
                  ? Icons.arrow_upward
                  : Icons.arrow_downward),
              onPressed: () => widget.controller.updateSort(
                  q.sort,
                  q.sortDir == TransactionSortDir.asc
                      ? TransactionSortDir.desc
                      : TransactionSortDir.asc),
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Reset filters',
              icon: const Icon(Icons.filter_alt_off),
              onPressed: widget.state.hasActiveFilters
                  ? widget.controller.resetFilters
                  : null,
            ),
          ]),
        ],
      ),
    );
  }
}
```

Add `import 'dart:async';` at the top.

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_filter_bar_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_filter_bar.dart test/features/expenses/ui/widgets/transaction_filter_bar_test.dart
git commit -m "feat(expenses): transaction filter bar"
```

---

