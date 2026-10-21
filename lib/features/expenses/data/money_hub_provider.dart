import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/time/hoomi_clock.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/expenses_models.dart';
import '../models/transaction_list_out.dart';
import '../models/transaction_query.dart';
import 'expenses_repository.dart';

/// Read-only data behind the Money hub hero, budgets and Recent list
/// (`hoomi-screens2.jsx:113`). Mirrors the Home Money widget
/// (`dashboard_expenses_provider.dart` `monthSpent`, `widget_bodies.dart`
/// `homeMonthBudget`); features may not import the dashboard, so the small
/// logic is repeated here. Wallets come from `accountListControllerProvider`
/// (live balances), categories from `categoryListControllerProvider`.
class MoneyHubData {
  const MoneyHubData({
    required this.currency,
    required this.spent,
    required this.budget,
    required this.budgets,
    required this.progress,
    required this.recent,
    required this.currencyByAccount,
  });

  /// Currency of [spent] and [budget]: the server's month total row for
  /// [moneyHeroCurrency] (never a client-side sum across currencies).
  final String currency;

  /// Expenses this month in major units; null when the month is empty.
  final double? spent;

  /// The month budget in [currency]: the overall monthly budget, else the
  /// sum of the monthly category budgets. Null when none is set up.
  final ({double limit, double? spent})? budget;

  final List<BudgetOut> budgets;

  /// Progress of (up to) the first 10 budgets, keyed by budget id; a failed
  /// fetch is simply absent.
  final Map<String, BudgetProgressOut> progress;

  /// The 6 newest transactions across all wallets.
  final List<TransactionOut> recent;

  /// Wallet id → ISO currency, so each Recent row uses its own wallet's.
  final Map<String, String> currencyByAccount;
}

/// The active collection's currency (`GroupInfo.currency`); null or empty
/// until the group has loaded or when none is set.
final moneyCollectionCurrencyProvider = Provider<String?>(
  (ref) => ref.watch(activeGroupNotifierProvider.select((g) => g?.currency)),
);

/// The Money hero's currency, shared by Home's Money widget and the Money
/// hub: the active collection's [collectionCurrency] when set, else the
/// first wallet's, else `EUR`.
String moneyHeroCurrency(
  String? collectionCurrency,
  List<AccountOut> accounts,
) {
  final code = collectionCurrency?.trim() ?? '';
  if (code.isNotEmpty) return code.toUpperCase();
  return accounts.isNotEmpty ? accounts.first.currency : 'EUR';
}

/// Expenses this month in the currency row for [primaryCurrency] (else the
/// first row; the legacy total when the server sent no rows).
(double, String)? moneyHubMonthSpent(
  TransactionListOut month,
  String primaryCurrency,
) {
  if (month.totalCount == 0) return null;
  final totals = month.totals;
  if (totals.isEmpty) {
    return (expensesMinorToMajor(month.totalExpense).abs(), primaryCurrency);
  }
  final row = totals.firstWhere(
    (t) => t.currency.toUpperCase() == primaryCurrency.toUpperCase(),
    orElse: () => totals.first,
  );
  return (expensesMinorToMajor(row.expense).abs(), row.currency);
}

/// The month budget in [currency] at [now] (same rule as Home's Money
/// widget): monthly budgets of that currency covering [now]; the overall
/// one (no category, no wallet) wins, else the category budgets are summed.
/// `spent` is null when a picked budget's progress is unknown.
({double limit, double? spent})? moneyHubMonthBudget(
  List<BudgetOut> budgets,
  Map<String, BudgetProgressOut> progress,
  String currency,
  DateTime now,
) {
  final code = currency.toUpperCase();
  bool current(BudgetOut b) {
    final p = progress[b.id];
    final start = p?.periodStartDate ?? _budgetDate(b.periodStart);
    final end = p?.periodEndDate ?? _budgetDate(b.periodEnd);
    // Unknown bounds: a monthly budget repeats, so it covers this month.
    if (start == null || end == null) return true;
    return !now.isBefore(start) && now.isBefore(end);
  }

  final monthly = [
    for (final b in budgets)
      if (b.repeatCycle == RepeatCycle.monthly &&
          b.currency.toUpperCase() == code &&
          current(b))
        b,
  ];
  final overall = monthly
      .where((b) => b.categoryId == null && b.walletId == null)
      .firstOrNull;
  final picked = overall != null
      ? [overall]
      : [
          for (final b in monthly)
            if (b.categoryId != null) b,
        ];
  if (picked.isEmpty) return null;
  var limit = 0.0;
  double? spent = 0;
  for (final b in picked) {
    final p = progress[b.id];
    limit += p != null && p.limitMajor > 0 ? p.limitMajor : b.amount;
    spent = p == null || spent == null ? null : spent + p.spentMajor;
  }
  return (limit: limit, spent: spent);
}

/// Budget bounds: unix ms (like progress rows) or an ISO date.
DateTime? _budgetDate(String raw) {
  final ms = int.tryParse(raw);
  if (ms != null) return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  return DateTime.tryParse(raw);
}

const _progressFetchCap = 10;

final moneyHubProvider = FutureProvider.autoDispose<MoneyHubData>((ref) async {
  // Refetch for the new collection after a switch.
  ref.watch(activeGroupIdProvider);
  final collectionCurrency = ref.watch(moneyCollectionCurrencyProvider);
  final repo = ref.watch(expensesRepositoryProvider);
  final now = HoomiClock.now();
  final results = await Future.wait<Object>([
    repo.fetchAccounts(),
    repo.fetchTransactions(
      const TransactionQuery(
        page: 1,
        pageSize: 6,
        sort: TransactionSort.date,
        sortDir: TransactionSortDir.desc,
      ),
    ),
    // Totals cover the whole filtered set, so the month needs its own
    // bounded query ([start, end) local time).
    repo.fetchTransactions(
      TransactionQuery(
        page: 1,
        pageSize: 1,
        startTime: DateTime(now.year, now.month),
        endTime: DateTime(now.year, now.month + 1),
      ),
    ),
    repo.fetchBudgets(),
  ]);
  final accounts = results[0] as List<AccountOut>;
  final recent = results[1] as TransactionListOut;
  final month = results[2] as TransactionListOut;
  final budgets = results[3] as List<BudgetOut>;

  final entries = await Future.wait(
    budgets.take(_progressFetchCap).map((b) async {
      try {
        return MapEntry(b.id, await repo.fetchBudgetProgress(b.id));
      } catch (_) {
        return null;
      }
    }),
  );
  final progress = Map.fromEntries(
    entries.whereType<MapEntry<String, BudgetProgressOut>>(),
  );

  final primary = moneyHeroCurrency(collectionCurrency, accounts);
  final spent = moneyHubMonthSpent(month, primary);
  final currency = spent?.$2 ?? primary;
  return MoneyHubData(
    currency: currency,
    spent: spent?.$1,
    budget: moneyHubMonthBudget(budgets, progress, currency, now),
    budgets: budgets,
    progress: progress,
    recent: recent.transactions.take(6).toList(growable: false),
    currencyByAccount: {for (final a in accounts) a.id: a.currency},
  );
});
