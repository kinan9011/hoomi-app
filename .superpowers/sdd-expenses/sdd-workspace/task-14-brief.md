## Task 14: Build ExpensesTransactionsAllScreen and swap routes

**Files:**
- Create: `lib/features/expenses/ui/expenses_transactions_all_screen.dart`
- Modify: `lib/core/routing/screen_factories.dart:320-336`
- Delete: `lib/features/expenses/ui/expenses_transaction_list_screen.dart` (replaced by shared screen)
- Test: `test/features/expenses/ui/expenses_transactions_all_screen_test.dart`
- Modify: `test/routing/route_generator_test.dart` (if wallet route factory changes)
- Modify: `test/features/expenses/expenses_transaction_amount_screens_test.dart` (legacy screen test → new screen test)

**Interfaces:**
- `ExpensesTransactionsAllScreen({String? initialAccountId, bool showAppBar})` is the new shared screen.
- `/expenses/transactions` → `ExpensesTransactionsAllScreen()`.
- `/expenses/wallets/:id/transactions` → `ExpensesTransactionsAllScreen(initialAccountId: :id)`.

- [ ] **Step 1: Write failing screen test**

```dart
// test/features/expenses/ui/expenses_transactions_all_screen_test.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_all_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    registerFallbackValue(<String, dynamic>{});
  });

  Widget wrap(Widget child, {String? initialAccountId}) => ProviderScope(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: ExpensesTransactionsAllScreen(initialAccountId: initialAccountId),
          routes: {
            Routes.expensesTransactionCreate_: (_) => const Scaffold(body: Text('create')),
            Routes.expensesTransactionDetail_: (_) => const Scaffold(body: Text('detail')),
          },
        ),
      );

  testWidgets('renders summary cards, totals, and FAB', (tester) async {
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '50',
            merchant: 'Acme',
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '50',
        totalNet: '-50',
      ),
    );
    when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => [
              AccountOut(
                id: 'a1',
                name: 'Main',
                currency: 'usd',
                accountType: 'cash',
                status: AccountStatus.active,
                balance: '0',
              ),
            ]);
    await tester.pumpWidget(wrap(const SizedBox()));
    await tester.pumpAndSettle();
    expect(find.text('All Transactions'), findsOneWidget);
    expect(find.text('-50'), findsOneWidget);
  });

  testWidgets('account filter pins when initialAccountId set', (tester) async {
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => const TransactionListOut(),
    );
    when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => []);
    await tester.pumpWidget(wrap(const SizedBox(), initialAccountId: 'a1'));
    await tester.pumpAndSettle();
    verify(() => repo.fetchTransactions(
          any(that: predicate<TransactionQuery>((q) => q.accountId == 'a1')),
          cancelToken: any(named: 'cancelToken'),
        )).called(greaterThan(0));
  });

  testWidgets('tapping row opens detail route', (tester) async {
    when(() => repo.fetchTransactions(any(),
        cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '50',
            merchant: 'Acme',
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '50',
        totalNet: '-50',
      ),
    );
    when(() => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => []);
    await tester.pumpWidget(wrap(const SizedBox()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acme'));
    await tester.pumpAndSettle();
    expect(find.text('detail'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_all_screen_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement screen**

```dart
// lib/features/expenses/ui/expenses_transactions_all_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/tag_groups_list_controller.dart';
import '../data/tags_list_controller.dart';
import '../data/transaction_calendar_controller.dart';
import '../data/transaction_list_controller.dart';
import '../data/transactions_query_controller.dart';
import '../models/expenses_models.dart';
import '../models/transaction_query.dart';
import 'expenses_transactions_filter_sheet.dart';
import 'widgets/export_dialog.dart';
import 'widgets/transaction_calendar_view.dart';
import 'widgets/transaction_filter_bar.dart';
import 'widgets/transaction_list_row.dart';
import 'widgets/transaction_pagination.dart';
import 'widgets/transaction_selection_bar.dart';
import 'widgets/transaction_table.dart';
import 'widgets/transaction_totals_card.dart';

class ExpensesTransactionsAllScreen extends ConsumerStatefulWidget {
  const ExpensesTransactionsAllScreen({
    super.key,
    this.initialAccountId,
    this.showAppBar = false,
  });

  final String? initialAccountId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesTransactionsAllScreen> createState() =>
      _ExpensesTransactionsAllScreenState();
}

class _ExpensesTransactionsAllScreenState
    extends ConsumerState<ExpensesTransactionsAllScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 1024;
    final isTablet = width >= 600 && width < 1024;

    final listState = ref.watch(transactionListControllerProvider(widget.initialAccountId));
    final queryState = ref.watch(transactionsQueryControllerProvider(widget.initialAccountId));
    final listController =
        ref.read(transactionListControllerProvider(widget.initialAccountId).notifier);
    final queryController =
        ref.read(transactionsQueryControllerProvider(widget.initialAccountId).notifier);

    final accounts = ref.watch(accountListControllerProvider).activeAccounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final tagsState = ref.watch(tagsListControllerProvider);
    final groupsState = ref.watch(tagGroupsListControllerProvider);
    final referenceLoading = tagsState.status.name == 'loading' ||
        groupsState.status.name == 'loading';

    final accountsById = {for (final a in accounts) a.id: a};
    final categoriesById = {for (final c in categories) c.id: c};

    Widget body;
    if (listState is TransactionListInitial ||
        (listState is TransactionListLoading &&
            listState is! TransactionListReady)) {
      body = const LoadingView();
    } else if (listState is TransactionListError &&
        listState.stale == null) {
      body = ErrorView(
        message: listState.message,
        onRetry: listController.load,
      );
    } else {
      final ready = listState is TransactionListReady
          ? listState
          : (listState is TransactionListError
              ? TransactionListReady(
                  activeQuery: listState.activeQuery,
                  data: listState.stale!,
                  selectedIds: const <String>{})
              : null);
      if (ready == null) {
        body = const LoadingView();
      } else {
        body = RefreshIndicator(
          onRefresh: listController.refresh,
          child: _buildContent(
            context,
            ready,
            queryState,
            queryController,
            accounts,
            accountsById,
            categories,
            categoriesById,
            tagsState.tags,
            groupsState.groups,
            referenceLoading,
            colors,
            l10n,
            isWide,
            isTablet,
          ),
        );
      }
    }

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.expensesTransactionsTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () => context.push(
                    '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.download),
                  onPressed: () => showExportDialog(
                    context,
                    filters: queryState.query,
                    selectedIds: ready?.selectedIds.toList(),
                  ),
                ),
              ],
            )
          : null,
      floatingActionButton: widget.showAppBar
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push(
                '${Routes.expensesTransactionCreate_}?accountId=${widget.initialAccountId ?? ''}',
              ),
              icon: const Icon(Icons.add),
              label: Text(l10n.expensesTransactionAddTitle),
            ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(child: body),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    TransactionListReady ready,
    TransactionsQueryState queryState,
    TransactionsQueryController queryController,
    List<AccountOut> accounts,
    Map<String, AccountOut> accountsById,
    List<CategoryOut> categories,
    Map<String, CategoryOut> categoriesById,
    List<TagOut> tags,
    List<TagGroupOut> tagGroups,
    bool referenceLoading,
    HoomiColors colors,
    AppLocalizations l10n,
    bool isWide,
    bool isTablet,
  ) {
    final listController =
        ref.read(transactionListControllerProvider(widget.initialAccountId).notifier);
    final data = ready.data;
    final selected = ready.selectedIds;
    final empty = data.transactions.isEmpty;
    final view = queryState.view;

    final totalsCard = TransactionTotalsCard(
      data: data,
      selectedCount: selected.length,
      view: view,
      onViewChanged: queryController.setView,
    );

    final filterBar = TransactionFilterBar(
      state: queryState,
      accounts: accounts,
      categories: categories,
      tags: tags,
      tagGroups: tagGroups,
      referenceLoading: referenceLoading,
      controller: queryController,
    );

    Widget listArea;
    if (view == TransactionView.list) {
      if (empty) {
        listArea = EmptyStateView(
          icon: Icons.receipt_long_outlined,
          title: l10n.expensesTransactionListEmpty,
          subtitle: l10n.expensesTransactionListEmptyBody,
        );
      } else if (isWide || isTablet) {
        listArea = TransactionTable(
          data: data,
          accountsById: accountsById,
          categoriesById: categoriesById,
          selectedIds: selected,
          onToggleRow: listController.toggleSelection,
          onEdit: (id) => context.push(
            '${Routes.expensesTransactionEdit_(txId: id)}?accountId=${widget.initialAccountId ?? ''}',
          ),
          onDelete: (id) async {
            await listController.deleteOne(id);
          },
          onTap: (id) => context.push(
            Routes.expensesTransactionDetail_(txId: id),
          ),
        );
      } else {
        final grouped = _groupByDate(data.transactions);
        listArea = ListView.builder(
          itemCount: grouped.length,
          itemBuilder: (context, i) {
            final entry = grouped.entries.elementAt(i);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: colors.surface,
                  padding: const EdgeInsets.all(HoomiSpacing.sm),
                  child: Text(entry.key,
                      style: Theme.of(context).textTheme.titleSmall),
                ),
                ...entry.value.map((tx) => TransactionListRow(
                      tx: tx,
                      account: accountsById[tx.accountId],
                      category: categoriesById[tx.categoryId ?? ''],
                      onTap: () => context.push(
                        Routes.expensesTransactionDetail_(txId: tx.id),
                      ),
                      onEdit: () => context.push(
                        '${Routes.expensesTransactionEdit_(txId: tx.id)}?accountId=${widget.initialAccountId ?? ''}',
                      ),
                      onDelete: () async {
                        await listController.deleteOne(tx.id);
                      },
                    )),
              ],
            );
          },
        );
      }
    } else {
      final calState = ref.watch(transactionCalendarControllerProvider(widget.initialAccountId));
      listArea = TransactionCalendarView(
        state: calState,
        onDayTap: (day) {
          queryController.updateDates(
            start: DateTime(day.year, day.month, day.day),
            end: DateTime(day.year, day.month, day.day + 1),
          );
          queryController.setView(TransactionView.list);
        },
        onMonthChange: (year, month) {
          ref
              .read(transactionCalendarControllerProvider(widget.initialAccountId).notifier)
              .loadMonth(year, month);
        },
      );
    }

    final pagination = TransactionPagination(
      query: queryState.query,
      totalCount: data.totalCount,
      onPageSizeChanged: queryController.updatePageSize,
      onPrev: listController.prevPage,
      onNext: listController.nextPage,
    );

    final selectionBar = selected.isEmpty
        ? const SizedBox.shrink()
        : TransactionSelectionBar(
            selectedCount: selected.length,
            onClear: listController.clearSelection,
            onDelete: () async {
              await listController.deleteSelected();
            },
          );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 320, child: filterBar),
          const VerticalDivider(width: 1),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: totalsCard,
                ),
                if (selectionBar is! SizedBox) selectionBar,
                Expanded(child: listArea),
                pagination,
              ],
            ),
          ),
        ],
      );
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Row(
            children: [
              Expanded(child: totalsCard),
              IconButton(
                icon: const Icon(Icons.filter_alt),
                onPressed: () => showTransactionsFilterSheet(
                  context,
                  ref,
                  initialAccountId: widget.initialAccountId,
                ),
              ),
            ],
          ),
        ),
        if (selectionBar is! SizedBox) selectionBar,
        Expanded(child: listArea),
        pagination,
      ],
    );
  }

  Map<String, List<TransactionOut>> _groupByDate(List<TransactionOut> txs) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final Map<String, List<TransactionOut>> map = {};
    for (final tx in txs) {
      final d = tx.date;
      String key;
      if (d == null) {
        key = '-';
      } else {
        final dd = DateTime(d.year, d.month, d.day);
        if (dd == today) {
          key = 'Today';
        } else if (dd == yesterday) {
          key = 'Yesterday';
        } else {
          key = DateFormat.yMMMd().format(d);
        }
      }
      map.putIfAbsent(key, () => []).add(tx);
    }
    return map;
  }
}
```

- [ ] **Step 4: Swap route factory**

Replace `lib/core/routing/screen_factories.dart:320-336`:

```dart
'expensesWalletTransactions': (c, s) =>
    ExpensesTransactionsAllScreen(initialAccountId: s.pathParameters['id']!),
'expensesTransactionsList': (c, s) =>
    const ExpensesTransactionsAllScreen(),
```

Update imports:

```dart
import '../../features/expenses/ui/expenses_transactions_all_screen.dart';
```

- [ ] **Step 5: Delete legacy screen**

```bash
cd /home/kinan/Other/Develope/hoomi_app && git rm lib/features/expenses/ui/expenses_transaction_list_screen.dart
```

Update `lib/features/expenses/ui/expenses_account_detail_screen.dart` to navigate to `Routes.expensesTransactionList_` (global) or keep the wallet route via the new screen.

- [ ] **Step 6: Update legacy screen test**

Replace `test/features/expenses/expenses_transaction_amount_screens_test.dart` references from `ExpensesTransactionListScreen` to `ExpensesTransactionsAllScreen` and `transactionListControllerProvider('account1')` → `transactionListControllerProvider(null)` (or override with `initialAccountId: 'account1'`).

- [ ] **Step 7: Update route generator test**

In `test/routing/route_generator_test.dart`, expect `/expenses/transactions` to render the new screen (no longer the placeholder).

- [ ] **Step 8: Run new screen test + touched tests**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/expenses_transactions_all_screen_test.dart test/features/expenses/expenses_transaction_amount_screens_test.dart test/routing/route_generator_test.dart`
Expected: PASS.

- [ ] **Step 9: Commit**

```bash
git add lib/features/expenses/ui/expenses_transactions_all_screen.dart lib/core/routing/screen_factories.dart test/features/expenses/ui/expenses_transactions_all_screen_test.dart test/features/expenses/expenses_transaction_amount_screens_test.dart test/routing/route_generator_test.dart
git rm lib/features/expenses/ui/expenses_transaction_list_screen.dart
git commit -m "feat(expenses): all-transactions screen + route swap"
```

---

