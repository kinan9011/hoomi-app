import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../expenses/data/expenses_repository.dart';
import '../../expenses/models/expenses_models.dart';
import '../../expenses/models/transaction_list_out.dart';
import '../../expenses/models/transaction_query.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/locale_notifier.dart';
import '../../../l10n/app_localizations.dart';
import '../ui/widgets/budget_progress_widget.dart';
import '../ui/widgets/expenses_dashboard_section.dart';
import '../ui/widgets/low_balance_alert_widget.dart';
import '../ui/widgets/recent_transactions_widget.dart';

/// Raw data backing the 4 expenses dashboard widgets, fetched once and
/// reshaped per-widget below so the dashboard makes one round of requests
/// instead of 4.
class ExpensesDashboardData {
  const ExpensesDashboardData({
    required this.accounts,
    required this.budgets,
    required this.budgetProgress,
    required this.recentTransactions,
    required this.netThisMonth,
    required this.primaryCurrency,
    String? netCurrency,
    this.spentThisMonth,
  }) : netCurrency = netCurrency ?? primaryCurrency;

  final List<AccountOut> accounts;
  final List<BudgetOut> budgets;

  /// Progress for the first 10 budgets, keyed by budget id. A budget whose
  /// progress fetch failed is simply absent — the widget shows it without a
  /// percentage rather than hiding the whole section.
  final Map<String, BudgetProgressOut> budgetProgress;
  final List<TransactionOut> recentTransactions;

  /// Net (income − expenses) this month in major units; null when there
  /// were no transactions this month, so the section can show its empty
  /// state instead of a formatted zero.
  final double? netThisMonth;
  final String primaryCurrency;

  /// ISO code of [netThisMonth].
  final String netCurrency;

  /// Expenses this month in major units, in [netCurrency]; null when there
  /// were no transactions this month (Home's Money widget).
  final double? spentThisMonth;
}

/// Net this month from the server's per-currency `totals` (D5): the
/// [primaryCurrency] row, else the first row; the legacy `totalNet` when the
/// server sent no rows. Null when the month has no transactions.
@visibleForTesting
(double, String)? monthNet(TransactionListOut month, String primaryCurrency) {
  if (month.totalCount == 0) return null;
  final totals = month.totals;
  if (totals.isEmpty) {
    return (expensesMinorToMajor(month.totalNet), primaryCurrency);
  }
  final row = totals.firstWhere(
    (t) => t.currency.toUpperCase() == primaryCurrency.toUpperCase(),
    orElse: () => totals.first,
  );
  return (expensesMinorToMajor(row.net), row.currency);
}

/// Expenses this month in the same currency row [monthNet] picks.
@visibleForTesting
double? monthSpent(TransactionListOut month, String primaryCurrency) {
  if (month.totalCount == 0) return null;
  final totals = month.totals;
  if (totals.isEmpty) return expensesMinorToMajor(month.totalExpense).abs();
  final row = totals.firstWhere(
    (t) => t.currency.toUpperCase() == primaryCurrency.toUpperCase(),
    orElse: () => totals.first,
  );
  return expensesMinorToMajor(row.expense).abs();
}

/// `[start, end)` of the calendar month containing [now], local time —
/// the backend's transaction date filters are inclusive start, exclusive end.
@visibleForTesting
(DateTime start, DateTime end) currentMonthRange(DateTime now) =>
    (DateTime(now.year, now.month), DateTime(now.year, now.month + 1));

const _budgetProgressFetchCap = 10;

final expensesDashboardRawProvider =
    FutureProvider.autoDispose<ExpensesDashboardData>((ref) async {
      // Refetch for the new collection after a switch.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final repo = ref.watch(expensesRepositoryProvider);
      final (monthStart, monthEnd) = currentMonthRange(DateTime.now());

      // Independent requests run in parallel (Future.wait also keeps a
      // second failure from surfacing as an unhandled async error); budget
      // progress needs the budget list first.
      final results = await Future.wait<Object>([
        repo.fetchAccounts(),
        repo.fetchTransactions(
          const TransactionQuery(
            page: 1,
            pageSize: 5,
            sort: TransactionSort.date,
            sortDir: TransactionSortDir.desc,
          ),
        ),
        // Totals cover the whole filtered set, so "net this month" needs its
        // own month-bounded query (the unfiltered one is all-time).
        repo.fetchTransactions(
          TransactionQuery(
            page: 1,
            pageSize: 1,
            startTime: monthStart,
            endTime: monthEnd,
          ),
        ),
        repo.fetchBudgets(),
      ]);
      final accounts = results[0] as List<AccountOut>;
      final txList = results[1] as TransactionListOut;
      final monthTotals = results[2] as TransactionListOut;
      final budgets = results[3] as List<BudgetOut>;

      // Progress for (up to) the first [_budgetProgressFetchCap] budgets so
      // the widget can show the ones closest to their limit.
      final progressEntries = await Future.wait(
        budgets.take(_budgetProgressFetchCap).map((b) async {
          try {
            return MapEntry(b.id, await repo.fetchBudgetProgress(b.id));
          } catch (_) {
            return null;
          }
        }),
      );

      final primaryCurrency = accounts.isNotEmpty
          ? accounts.first.currency
          : 'EUR';
      final net = monthNet(monthTotals, primaryCurrency);

      return ExpensesDashboardData(
        accounts: accounts,
        budgets: budgets,
        budgetProgress: Map.fromEntries(
          progressEntries.whereType<MapEntry<String, BudgetProgressOut>>(),
        ),
        recentTransactions: txList.transactions,
        netThisMonth: net?.$1,
        primaryCurrency: primaryCurrency,
        netCurrency: net?.$2,
        spentThisMonth: monthSpent(monthTotals, primaryCurrency),
      );
    });

/// Localizations for labels built outside the widget tree: the user's
/// chosen language, else the device language, else English.
AppLocalizations _l10n(Ref ref) {
  final chosen = ref.watch(localeNotifierProvider);
  final languageCode =
      (chosen ?? PlatformDispatcher.instance.locale).languageCode;
  final supported = AppLocalizations.supportedLocales.any(
    (l) => l.languageCode == languageCode,
  );
  return lookupAppLocalizations(Locale(supported ? languageCode : 'en'));
}

String _money(num amount, String currency, String locale) {
  try {
    return NumberFormat.simpleCurrency(
      locale: locale,
      name: currency.toUpperCase(),
    ).format(amount);
  } catch (_) {
    return NumberFormat.simpleCurrency(locale: 'en').format(amount);
  }
}

@visibleForTesting
String relativeDayLabel(DateTime? date, AppLocalizations l10n, DateTime now) {
  if (date == null) return '';
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  // Calendar-day difference; `Duration.inDays` is off by one across DST.
  final diff = DateTime.utc(
    today.year,
    today.month,
    today.day,
  ).difference(DateTime.utc(day.year, day.month, day.day)).inDays;
  if (diff == 0) return l10n.expensesTransactionToday;
  if (diff == 1) return l10n.expensesTransactionYesterday;
  if (diff > 1 && diff < 7) return l10n.syncDiagnosticsDaysAgo(diff);
  try {
    return DateFormat.MMMd(l10n.localeName).format(date);
  } catch (_) {
    // Date symbols for the locale not loaded yet (they are loaded with the
    // Material localizations); en_US is always available.
    return DateFormat.MMMd().format(date);
  }
}

String _transactionTypeLabel(TransactionType t, AppLocalizations l10n) =>
    switch (t) {
      TransactionType.income => l10n.expensesTransactionTypeIncome,
      TransactionType.expense => l10n.expensesTransactionTypeExpense,
      TransactionType.transfer => l10n.expensesTransactionTypeTransfer,
      TransactionType.modifyBalance =>
        l10n.expensesTransactionTypeModifyBalance,
    };

/// Stats grid: net this month, active budget count, lowest account balance.
final expensesDashboardProvider =
    Provider.autoDispose<AsyncValue<ExpensesDashboardStats>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      final locale = _l10n(ref).localeName;
      return async.whenData((d) {
        var lowestLabel = '';
        AccountOut? lowest;
        if (d.accounts.isNotEmpty) {
          lowest = d.accounts.reduce(
            (a, b) => a.displayBalance < b.displayBalance ? a : b,
          );
          lowestLabel = _money(lowest.displayBalance, lowest.currency, locale);
        }
        return ExpensesDashboardStats(
          netThisMonthLabel: switch (d.netThisMonth) {
            final net? => _money(net, d.netCurrency, locale),
            null => '',
          },
          activeBudgetsCount: d.budgets.length,
          lowestBalanceLabel: lowestLabel,
          netThisMonth: d.netThisMonth,
          currency: d.netCurrency,
          lowestBalance: lowest?.displayBalance,
          lowestBalanceCurrency: lowest?.currency,
        );
      });
    });

/// The 3 budgets closest to (or furthest over) their limit; budgets whose
/// progress is unknown come last, in server order.
@visibleForTesting
List<BudgetOut> topBudgetsByProximity(
  List<BudgetOut> budgets,
  Map<String, BudgetProgressOut> progress,
) {
  final indexed = budgets.indexed.toList()
    ..sort((a, b) {
      final pa = progress[a.$2.id]?.percent;
      final pb = progress[b.$2.id]?.percent;
      if (pa == null && pb == null) return a.$1.compareTo(b.$1);
      if (pa == null) return 1;
      if (pb == null) return -1;
      final byPercent = pb.compareTo(pa);
      return byPercent != 0 ? byPercent : a.$1.compareTo(b.$1);
    });
  return [for (final e in indexed.take(3)) e.$2];
}

/// Top-3 budgets, tapping a row opens its detail screen.
final budgetProgressProvider =
    Provider.autoDispose<AsyncValue<List<BudgetProgressRow>>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      final router = ref.watch(goRouterProvider);
      return async.whenData((d) {
        return [
          for (final b in topBudgetsByProximity(d.budgets, d.budgetProgress))
            BudgetProgressRow(
              label: b.name,
              // Null (not 0 %) when the progress request failed, so the
              // widget can say so instead of showing an empty bar.
              percentUsed: switch (d.budgetProgress[b.id]) {
                final p? => p.percent / 100,
                null => null,
              },
              onTap: () =>
                  router.push(Routes.expensesBudgetDetail_(budgetId: b.id)),
            ),
        ];
      });
    });

/// Accounts with a negative balance — surfaced above the expenses section.
final lowBalanceAlertsProvider =
    Provider.autoDispose<AsyncValue<List<LowBalanceAlert>>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      final router = ref.watch(goRouterProvider);
      final locale = _l10n(ref).localeName;
      return async.whenData((d) {
        return [
          for (final a in d.accounts)
            if (a.displayBalance < 0)
              LowBalanceAlert(
                accountLabel: a.name,
                balanceLabel: _money(a.displayBalance, a.currency, locale),
                balance: a.displayBalance,
                currency: a.currency,
                onTap: () => router.push(Routes.expensesWallets_),
              ),
        ];
      });
    });

/// 5 most recent transactions across all accounts, each in its own
/// account's currency (not the first account's).
final recentTransactionsProvider =
    Provider.autoDispose<AsyncValue<List<RecentTransactionRow>>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      final router = ref.watch(goRouterProvider);
      final l10n = _l10n(ref);
      return async.whenData((d) {
        final now = DateTime.now();
        final currencyByAccount = {
          for (final a in d.accounts) a.id: a.currency,
        };
        return [
          for (final tx in d.recentTransactions)
            _recentRow(
              tx,
              currency: currencyByAccount[tx.accountId] ?? d.primaryCurrency,
              l10n: l10n,
              now: now,
              onTap: () =>
                  router.push(Routes.expensesTransactionDetail_(txId: tx.id)),
            ),
        ];
      });
    });

RecentTransactionRow _recentRow(
  TransactionOut tx, {
  required String currency,
  required AppLocalizations l10n,
  required DateTime now,
  required void Function() onTap,
}) => RecentTransactionRow(
  payeeLabel: tx.merchant.isNotEmpty
      ? tx.merchant
      : (tx.comment.isNotEmpty
            ? tx.comment
            : _transactionTypeLabel(tx.type, l10n)),
  amountLabel: _money(tx.displayAmount, currency, l10n.localeName),
  relativeDateLabel: relativeDayLabel(tx.date, l10n, now),
  isExpense: tx.type == TransactionType.expense,
  onTap: onTap,
  type: tx.type,
  amount: tx.displayAmount,
  currency: currency,
  date: tx.date,
  hideAmount: tx.hideAmount,
  transactionId: tx.id,
);
