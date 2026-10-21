import 'package:flutter/widgets.dart' show Locale, SizedBox;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_expenses_provider.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/money_hub_provider.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockExpensesRepository extends Mock implements ExpensesRepository {}

/// The active collection, without the network.
class _Group extends ActiveGroupNotifier {
  _Group(GroupInfo group) {
    state = group;
  }
}

BudgetOut _budget(String id) => BudgetOut(
  id: id,
  groupId: 'g',
  name: 'Budget $id',
  amount: 100,
  currency: 'EUR',
  periodStart: '2026-10-01',
  periodEnd: '2026-10-31',
  repeatCycle: RepeatCycle.none,
  rollover: false,
);

BudgetProgressOut _progress(double percent) => BudgetProgressOut(
  spent: '0',
  limit: '10000',
  percent: percent,
  remaining: '0',
  currency: 'EUR',
  periodStart: '2026-10-01',
  periodEnd: '2026-10-31',
);

void main() {
  test('currentMonthRange is [first of month, first of next month)', () {
    final (start, end) = currentMonthRange(DateTime(2026, 12, 15, 10));
    expect(start, DateTime(2026, 12));
    expect(end, DateTime(2027, 1));
  });

  test('relativeDayLabel is localized and calendar-day based', () {
    final now = DateTime(2026, 10, 12, 0, 30);
    final en = lookupAppLocalizations(const Locale('en'));
    final de = lookupAppLocalizations(const Locale('de'));

    expect(relativeDayLabel(null, en, now), '');
    expect(
      relativeDayLabel(DateTime(2026, 10, 12, 23), en, now),
      en.expensesTransactionToday,
    );
    // 23:59 yesterday is 31 minutes ago but still "yesterday".
    expect(
      relativeDayLabel(DateTime(2026, 10, 11, 23, 59), en, now),
      en.expensesTransactionYesterday,
    );
    expect(
      relativeDayLabel(DateTime(2026, 10, 9), de, now),
      de.syncDiagnosticsDaysAgo(3),
    );
  });

  test('monthNet reads the per-currency totals (D5)', () {
    expect(monthNet(const TransactionListOut(), 'EUR'), isNull);
    // Older server: no totals[] rows, legacy single total.
    expect(
      monthNet(
        const TransactionListOut(totalCount: 2, totalNet: '1250'),
        'EUR',
      ),
      (12.5, 'EUR'),
    );
    const multi = TransactionListOut(
      totalCount: 3,
      totals: [
        TransactionCurrencyTotal(currency: 'USD', net: '-500'),
        TransactionCurrencyTotal(currency: 'EUR', net: '2000'),
      ],
    );
    expect(monthNet(multi, 'eur'), (20.0, 'EUR'));
    // No row in the primary currency: first row, in its own currency.
    expect(monthNet(multi, 'GBP'), (-5.0, 'USD'));
  });

  test('monthSpent reads the expense of the same currency row', () {
    // No transactions this month.
    expect(monthSpent(const TransactionListOut(), 'EUR'), isNull);
    // Empty totals[]: the legacy single total.
    expect(
      monthSpent(
        const TransactionListOut(totalCount: 2, totalExpense: '1250'),
        'EUR',
      ),
      12.5,
    );
    const multi = TransactionListOut(
      totalCount: 3,
      totals: [
        TransactionCurrencyTotal(currency: 'USD', expense: '500'),
        TransactionCurrencyTotal(currency: 'EUR', expense: '-128400'),
      ],
    );
    // Currency match (case-insensitive); the sign is dropped.
    expect(monthSpent(multi, 'eur'), 1284.0);
    // No row in the primary currency: the first row, like monthNet.
    expect(monthSpent(multi, 'GBP'), 5.0);
  });

  test('topBudgetsByProximity orders by percent used, unknown last', () {
    final budgets = [_budget('a'), _budget('b'), _budget('c'), _budget('d')];
    final top = topBudgetsByProximity(budgets, {
      'b': _progress(40),
      'c': _progress(120),
      'd': _progress(75),
    });
    expect(top.map((b) => b.id), ['c', 'd', 'b']);
  });

  test(
    'net this month comes from a month-bounded query, not the all-time list',
    () async {
      final repo = _MockExpensesRepository();
      when(() => repo.fetchAccounts()).thenAnswer(
        (_) async => [
          const AccountOut(id: 'acc', name: 'Main', currency: 'USD'),
        ],
      );
      when(() => repo.fetchBudgets()).thenAnswer((_) async => const []);
      final queries = <TransactionQuery>[];
      when(() => repo.fetchTransactions(any())).thenAnswer((inv) async {
        final q = inv.positionalArguments.first as TransactionQuery;
        queries.add(q);
        // All-time list vs this month: different totals.
        return q.startTime == null
            ? const TransactionListOut(totalNet: '999900')
            : const TransactionListOut(totalNet: '-2550', totalCount: 3);
      });

      final container = ProviderContainer(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);
      final sub = container.listen(expensesDashboardRawProvider, (_, _) {});
      addTearDown(sub.close);

      final data = await container.read(expensesDashboardRawProvider.future);

      expect(data.netThisMonth, -25.5);
      expect(data.primaryCurrency, 'USD');
      final monthQuery = queries.singleWhere((q) => q.startTime != null);
      final (start, end) = currentMonthRange(DateTime.now());
      expect(monthQuery.startTime, start);
      expect(monthQuery.endTime, end);
      final recentQuery = queries.singleWhere((q) => q.startTime == null);
      expect(recentQuery.pageSize, 5);
      expect(recentQuery.sortDir, TransactionSortDir.desc);
    },
  );

  setUpAll(() {
    registerFallbackValue(TransactionQuery.empty());
  });

  group('hero currency (W9)', () {
    const gbp = AccountOut(id: 'g', name: 'Pounds', currency: 'GBP');

    Future<ExpensesDashboardData> load(
      String? collectionCurrency,
      List<AccountOut> accounts, {
      GroupInfo? group,
    }) async {
      final repo = _MockExpensesRepository();
      when(() => repo.fetchAccounts()).thenAnswer((_) async => accounts);
      when(() => repo.fetchBudgets()).thenAnswer((_) async => const []);
      when(() => repo.fetchTransactions(any())).thenAnswer((inv) async {
        final q = inv.positionalArguments.first as TransactionQuery;
        return q.startTime == null
            ? const TransactionListOut()
            : TransactionListOut(
                totalCount: 2,
                totals: [
                  TransactionCurrencyTotal(currency: 'GBP', expense: '1000'),
                  TransactionCurrencyTotal(currency: 'USD', expense: '2500'),
                ],
              );
      });
      final container = ProviderContainer(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(repo),
          if (group != null)
            // The real source: the active collection's GroupInfo.
            activeGroupNotifierProvider.overrideWith((ref) => _Group(group))
          else
            moneyCollectionCurrencyProvider.overrideWithValue(
              collectionCurrency,
            ),
        ],
      );
      addTearDown(container.dispose);
      final sub = container.listen(expensesDashboardRawProvider, (_, _) {});
      addTearDown(sub.close);
      return container.read(expensesDashboardRawProvider.future);
    }

    test('Home money uses the collection currency when set', () async {
      final d = await load('USD', const [gbp]);
      expect(d.primaryCurrency, 'USD');
      expect(d.netCurrency, 'USD');
      expect(d.spentThisMonth, 25);
    });

    test('the active GroupInfo.currency reaches Home money', () async {
      final d = await load(null, const [
        gbp,
      ], group: const GroupInfo(id: 'g1', name: 'Home', currency: 'usd'));
      expect(d.netCurrency, 'USD');
      expect(d.spentThisMonth, 25);
    });

    test('then the first wallet, then EUR', () async {
      final wallet = await load(null, const [gbp]);
      expect(wallet.netCurrency, 'GBP');
      expect(wallet.spentThisMonth, 10);
      final none = await load('', const []);
      expect(none.primaryCurrency, 'EUR');
    });
  });

  group('derived providers', () {
    TransactionOut tx(String id, String accountId, TransactionType type) =>
        TransactionOut(
          id: id,
          type: type,
          accountId: accountId,
          amount: '1250',
          transactionTime: DateTime(
            2026,
            10,
            1,
          ).millisecondsSinceEpoch.toString(),
        );

    ProviderContainer containerFor(ExpensesDashboardData data) {
      final container = ProviderContainer(
        overrides: [
          expensesDashboardRawProvider.overrideWith((ref) async => data),
          goRouterProvider.overrideWithValue(
            GoRouter(
              routes: [GoRoute(path: '/', builder: (_, _) => const SizedBox())],
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    Future<T> read<T>(
      ProviderContainer c,
      ProviderListenable<AsyncValue<T>> provider,
    ) async {
      final sub = c.listen(provider, (_, _) {});
      addTearDown(sub.close);
      await c.read(expensesDashboardRawProvider.future);
      return c.read(provider).requireValue;
    }

    final usd = const AccountOut(
      id: 'usd',
      name: 'US',
      currency: 'USD',
      balance: '-500',
    );
    final jpy = const AccountOut(
      id: 'jpy',
      name: 'JP',
      currency: 'JPY',
      balance: '90000',
    );

    test('recent rows use their own account currency and raw values', () async {
      final c = containerFor(
        ExpensesDashboardData(
          accounts: [usd, jpy],
          budgets: const [],
          budgetProgress: const {},
          recentTransactions: [
            tx('t1', 'jpy', TransactionType.income),
            tx('t2', 'unknown', TransactionType.expense),
          ],
          netThisMonth: 1,
          primaryCurrency: 'USD',
        ),
      );
      final rows = await read(c, recentTransactionsProvider);
      expect(rows.first.currency, 'JPY');
      expect(rows.first.amount, 12.5);
      expect(rows.first.type, TransactionType.income);
      expect(rows.first.date, DateTime(2026, 10, 1));
      expect(rows.last.currency, 'USD', reason: 'falls back to primary');
      expect(rows.last.isExpense, isTrue);
    });

    test(
      'recent rows pass hideAmount and the transaction id through',
      () async {
        final c = containerFor(
          ExpensesDashboardData(
            accounts: [usd],
            budgets: const [],
            budgetProgress: const {},
            recentTransactions: [
              tx(
                'hidden',
                'usd',
                TransactionType.expense,
              ).copyWith(hideAmount: true),
              tx('shown', 'usd', TransactionType.expense),
            ],
            netThisMonth: 1,
            primaryCurrency: 'USD',
          ),
        );
        final rows = await read(c, recentTransactionsProvider);
        expect(rows.first.hideAmount, isTrue);
        expect(rows.first.transactionId, 'hidden');
        expect(rows.first.amount, 12.5, reason: 'real value is kept');
        expect(rows.last.hideAmount, isFalse);
        expect(rows.last.transactionId, 'shown');
      },
    );

    test('low balance alerts carry balance and currency', () async {
      final c = containerFor(
        ExpensesDashboardData(
          accounts: [usd, jpy],
          budgets: const [],
          budgetProgress: const {},
          recentTransactions: const [],
          netThisMonth: null,
          primaryCurrency: 'USD',
        ),
      );
      final alerts = await read(c, lowBalanceAlertsProvider);
      expect(alerts, hasLength(1));
      expect(alerts.single.balance, -5);
      expect(alerts.single.currency, 'USD');
    });

    test('budgets: closest to limit first, missing progress is null', () async {
      final c = containerFor(
        ExpensesDashboardData(
          accounts: const [],
          budgets: [_budget('a'), _budget('b'), _budget('c'), _budget('d')],
          budgetProgress: {'b': _progress(40), 'c': _progress(95)},
          recentTransactions: const [],
          netThisMonth: null,
          primaryCurrency: 'EUR',
        ),
      );
      final rows = await read(c, budgetProgressProvider);
      expect(rows.map((r) => r.label), ['Budget c', 'Budget b', 'Budget a']);
      expect(rows[0].percentUsed, closeTo(0.95, 1e-9));
      expect(rows[2].percentUsed, isNull);
    });
  });
}
