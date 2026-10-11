import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../expenses/data/expenses_repository.dart';
import '../../expenses/models/expenses_models.dart';
import '../../expenses/models/transaction_query.dart';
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
  });

  final List<AccountOut> accounts;
  final List<BudgetOut> budgets;

  /// Progress for the first 3 budgets, keyed by budget id. A budget whose
  /// progress fetch failed is simply absent — the widget shows it without a
  /// percentage rather than hiding the whole section.
  final Map<String, BudgetProgressOut> budgetProgress;
  final List<TransactionOut> recentTransactions;
  final double netThisMonth;
  final String primaryCurrency;
}

final expensesDashboardRawProvider =
    FutureProvider.autoDispose<ExpensesDashboardData>((ref) async {
      final repo = ref.watch(expensesRepositoryProvider);

      final accounts = await repo.fetchAccounts();
      final budgets = await repo.fetchBudgets();
      final topBudgets = budgets.take(3).toList(growable: false);
      final progressEntries = await Future.wait(
        topBudgets.map((b) async {
          try {
            return MapEntry(b.id, await repo.fetchBudgetProgress(b.id));
          } catch (_) {
            return null;
          }
        }),
      );
      final txList = await repo.fetchTransactions(
        const TransactionQuery(
          page: 1,
          pageSize: 5,
          sort: TransactionSort.date,
          sortDir: TransactionSortDir.desc,
        ),
      );

      final primaryCurrency = accounts.isNotEmpty
          ? accounts.first.currency
          : 'usd';

      return ExpensesDashboardData(
        accounts: accounts,
        budgets: budgets,
        budgetProgress: Map.fromEntries(
          progressEntries.whereType<MapEntry<String, BudgetProgressOut>>(),
        ),
        recentTransactions: txList.transactions,
        netThisMonth: double.tryParse(txList.totalNet) ?? 0,
        primaryCurrency: primaryCurrency,
      );
    });

String _money(num amount, String currency) =>
    NumberFormat.simpleCurrency(name: currency).format(amount);

String _relativeDay(DateTime? date) {
  if (date == null) return '';
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Yesterday';
  if (diff > 1 && diff < 7) return '$diff days ago';
  return DateFormat.MMMd().format(date);
}

/// Stats grid: net this month, active budget count, lowest account balance.
final expensesDashboardProvider =
    Provider.autoDispose<AsyncValue<ExpensesDashboardStats>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      return async.whenData((d) {
        var lowestLabel = '';
        if (d.accounts.isNotEmpty) {
          final lowest = d.accounts.reduce(
            (a, b) =>
                (double.tryParse(a.balance) ?? 0) <
                    (double.tryParse(b.balance) ?? 0)
                ? a
                : b,
          );
          lowestLabel = _money(
            double.tryParse(lowest.balance) ?? 0,
            lowest.currency,
          );
        }
        return ExpensesDashboardStats(
          netThisMonthLabel: _money(d.netThisMonth, d.primaryCurrency),
          activeBudgetsCount: d.budgets.length,
          lowestBalanceLabel: lowestLabel,
        );
      });
    });

/// Top-3 budgets, tapping a row opens its detail screen.
final budgetProgressProvider =
    Provider.autoDispose<AsyncValue<List<BudgetProgressRow>>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      final router = ref.watch(goRouterProvider);
      return async.whenData((d) {
        return [
          for (final b in d.budgets.take(3))
            BudgetProgressRow(
              label: b.name,
              percentUsed: (d.budgetProgress[b.id]?.percent ?? 0) / 100,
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
      return async.whenData((d) {
        return [
          for (final a in d.accounts)
            if ((double.tryParse(a.balance) ?? 0) < 0)
              LowBalanceAlert(
                accountLabel: a.name,
                balanceLabel: _money(
                  double.tryParse(a.balance) ?? 0,
                  a.currency,
                ),
                onTap: () => router.push(Routes.expensesWallets_),
              ),
        ];
      });
    });

/// 5 most recent transactions across all accounts.
final recentTransactionsProvider =
    Provider.autoDispose<AsyncValue<List<RecentTransactionRow>>>((ref) {
      final async = ref.watch(expensesDashboardRawProvider);
      final router = ref.watch(goRouterProvider);
      return async.whenData((d) {
        return [
          for (final tx in d.recentTransactions)
            RecentTransactionRow(
              payeeLabel: tx.merchant.isNotEmpty
                  ? tx.merchant
                  : (tx.comment.isNotEmpty ? tx.comment : tx.type.name),
              amountLabel: _money(
                double.tryParse(tx.amount) ?? 0,
                d.primaryCurrency,
              ),
              relativeDateLabel: _relativeDay(tx.date),
              isExpense: tx.type == TransactionType.expense,
              onTap: () =>
                  router.push(Routes.expensesTransactionDetail_(txId: tx.id)),
            ),
        ];
      });
    });
