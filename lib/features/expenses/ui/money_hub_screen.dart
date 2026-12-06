import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/time/hoomi_clock.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hidden_amount_text.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/account_list_controller.dart';
import '../data/category_list_controller.dart';
import '../data/money_hub_provider.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';
import 'expenses_account_list_screen.dart' show WalletThumb, formatWalletMoney;
import 'expenses_transaction_detail_screen.dart' show signedTransactionMoney;
import 'widgets/category_tile.dart' show categoryIconFromName;
import 'widgets/expense_quick_sheet.dart';

const _module = HoomiModule.expenses;

/// [amount] in [currency] with `−` (U+2212) when negative (`eur(n)`,
/// `hoomi-core.jsx:119`).
String _money(BuildContext context, double amount, String currency) {
  final abs = formatExpensesMoney(context, amount.abs(), currency: currency);
  return amount < 0 ? '−$abs' : abs;
}

/// Pushes [route] and refetches the hub when it returns: the pushed screen
/// may have added, edited or deleted transactions, budgets or wallets, and
/// `refreshTransactionViews` does not reach [moneyHubProvider].
Future<void> _open(BuildContext context, String route) async {
  final container = ProviderScope.containerOf(context, listen: false);
  await context.push(route);
  container.invalidate(moneyHubProvider);
}

/// Calendar days from today to the end of [now]'s month, today included.
int _daysToGo(DateTime now) => DateTime.utc(
  now.year,
  now.month + 1,
).difference(DateTime.utc(now.year, now.month, now.day)).inDays;

/// Money hub — the `/expenses` root (`ExpensesScreen`,
/// `hoomi-screens2.jsx:113-163`): spend hero, wallets, budgets, recent
/// transactions and every other expenses screen under "Money tools". The
/// shell draws the top bar (`show_drawer`).
class MoneyHubScreen extends ConsumerWidget {
  const MoneyHubScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    await Future.wait<void>([
      ref.refresh(moneyHubProvider.future).then((_) {}, onError: (_) {}),
      ref.read(accountListControllerProvider.notifier).load(),
      ref.read(categoryListControllerProvider.notifier).load(),
    ]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final accounts = ref.watch(accountListControllerProvider);
    final categories = {
      for (final c in ref.watch(categoryListControllerProvider).categories)
        c.id: c,
    };
    final hub = ref.watch(moneyHubProvider);
    final data = hub.valueOrNull;
    String month;
    try {
      month = DateFormat.yMMMM(l10n.localeName).format(HoomiClock.now());
    } catch (_) {
      month = DateFormat.yMMMM().format(HoomiClock.now());
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      // Like the old wallets root: adding needs a wallet to book on.
      floatingActionButton: accounts.activeAccounts.isEmpty
          ? null
          : HFab(
              label: l10n.moneyHubAddExpense,
              onPressed: () => showExpenseQuickSheet(context),
            ),
      body: GlassScreen(
        onRefresh: () => _refresh(ref),
        children: [
          BigTitle(
            title: _module.shortLabel(l10n),
            subtitle: month,
            module: _module,
          ),
          if (data != null)
            _Hero(data: data)
          else if (hub.hasError)
            GlassCard(
              child: ErrorView(
                message: l10n.moneyHubLoadError,
                retryLabel: l10n.commonRetry,
                onRetry: () => ref.invalidate(moneyHubProvider),
              ),
            )
          else
            const _Loading(),
          SecTitle(
            title: l10n.expensesWalletsTitle,
            actionLabel: l10n.moneyHubManage,
            onAction: () => _open(context, Routes.expensesWallets_),
          ),
          _Wallets(state: accounts),
          if (data != null && data.budgets.isNotEmpty) ...[
            SecTitle(title: l10n.moneyHubBudgets),
            GlassList(
              children: [
                for (final b in data.budgets.take(5))
                  _BudgetRow(
                    budget: b,
                    progress: data.progress[b.id],
                    icon: categoryIconFromName(
                      categories[b.categoryId]?.icon ?? '',
                    ),
                  ),
              ],
            ),
          ],
          SecTitle(
            title: l10n.moneyHubRecent,
            actionLabel: l10n.moneyHubSeeAll,
            onAction: () => _open(context, Routes.expensesTransactionsList_),
          ),
          if (data != null)
            data.recent.isEmpty
                ? GlassCard(
                    child: Text(
                      l10n.moneyHubNoRecent,
                      style: hText(context, 15, color: context.glass.inkSoft),
                    ),
                  )
                : GlassList(
                    children: [
                      for (final tx in data.recent)
                        _RecentRow(
                          tx: tx,
                          category: categories[tx.categoryId],
                          currency:
                              data.currencyByAccount[tx.accountId] ??
                              data.currency,
                        ),
                    ],
                  ),
          SecTitle(title: l10n.moneyHubTools),
          const _MoneyTools(),
          // Clearance so the FAB never covers the last row (wave 7/8 roots).
          const SizedBox(height: 120),
        ],
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const GlassCard(
    child: SizedBox(
      height: 120,
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}

/// "Spent this month" card. Totals are never masked: hidden transaction
/// amounts still count in aggregates (`HiddenAmountText`).
class _Hero extends StatelessWidget {
  const _Hero({required this.data});

  final MoneyHubData data;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    String money(double v) => _money(context, v, data.currency);
    final plan = data.budget;
    final spent = data.spent ?? plan?.spent ?? 0;
    final limit = plan?.limit ?? 0;
    // Bar and "left" measure what the budget itself counts.
    final used = plan?.spent ?? spent;
    final left = limit - used;
    final line = hText(context, 14, weight: FontWeight.w700);

    return GlassCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.moneyHubSpentThisMonth,
            style: hText(
              context,
              14.5,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 12),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                money(spent),
                maxLines: 1,
                style: hText(
                  context,
                  40,
                  weight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),
            ),
          ),
          if (limit > 0) ...[
            HBar(
              value: used / limit,
              hue: _module.hue,
              height: 12,
              semanticLabel: l10n.moneyHubSpentThisMonth,
            ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              runSpacing: 4,
              children: [
                Text(
                  left >= 0
                      ? l10n.homeExpensesLeft(money(left))
                      : l10n.moneyHubOverBudget(money(-left)),
                  style: line.copyWith(
                    color: left >= 0 ? g.ok.fg : g.danger.fg,
                  ),
                ),
                Text(
                  l10n.moneyHubBudgetDaysLeft(
                    money(limit),
                    _daysToGo(HoomiClock.now()),
                  ),
                  style: line.copyWith(color: g.inkSoft),
                ),
              ],
            ),
          ] else
            HButton.tonal(
              icon: Icons.savings_rounded,
              label: l10n.moneyHubSetBudget,
              onPressed: () => _open(context, Routes.expensesBudgetCreate_),
            ),
        ],
      ),
    );
  }
}

/// 150 px wallet cards in a horizontal strip; balance in danger when
/// negative. Empty: the old root's "No wallets yet" + Add Wallet.
class _Wallets extends ConsumerWidget {
  const _Wallets({required this.state});

  final AccountListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final wallets = state.activeAccounts;
    if (wallets.isEmpty) {
      return switch (state.status) {
        AccountListStatus.error => GlassCard(
          child: ErrorView(
            message: l10n.expensesWalletsLoadError,
            retryLabel: l10n.commonRetry,
            onRetry: () =>
                ref.read(accountListControllerProvider.notifier).load(),
          ),
        ),
        AccountListStatus.loaded => GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.expensesWalletsEmpty,
                style: hText(context, 16, weight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.expensesWalletsEmptyBody,
                style: hText(context, 14, color: g.inkSoft),
              ),
              const SizedBox(height: 12),
              HButton.tonal(
                icon: Icons.add_card_rounded,
                label: l10n.expensesAddWalletCta,
                onPressed: () => _open(context, Routes.expensesWalletCreate_),
              ),
            ],
          ),
        ),
        _ => const _Loading(),
      };
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, w) in wallets.indexed) ...[
              if (i > 0) const SizedBox(width: 10),
              SizedBox(
                width: 150,
                child: _WalletCard(wallet: w, balance: state.balanceOf(w)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({required this.wallet, required this.balance});

  final AccountOut wallet;
  final double balance;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.all(14),
      onTap: () => _open(context, Routes.expensesWalletDetail_(id: wallet.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          WalletThumb(account: wallet, size: 40),
          const SizedBox(height: 12),
          Text(
            wallet.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: hText(
              context,
              14,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              formatWalletMoney(context, balance, currency: wallet.currency),
              maxLines: 1,
              style: hText(
                context,
                20,
                weight: FontWeight.w800,
                color: balance < 0 ? g.danger.fg : g.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Budget row: icon, name, "spent of limit" or a danger "Over by" pill,
/// then the bar. Opens the budget detail.
class _BudgetRow extends StatelessWidget {
  const _BudgetRow({
    required this.budget,
    required this.progress,
    required this.icon,
  });

  final BudgetOut budget;
  final BudgetProgressOut? progress;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final p = progress;
    String money(double v) => _money(context, v, budget.currency);
    final limit = p != null && p.limitMajor > 0 ? p.limitMajor : budget.amount;
    final spent = p?.spentMajor;
    final over = spent != null && spent > limit;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () =>
            _open(context, Routes.expensesBudgetDetail_(budgetId: budget.id)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(icon, color: g.inkSoft, size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      budget.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 15.5, weight: FontWeight.w800),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: over
                        ? HPill(
                            tone: HTone.danger,
                            icon: Icons.warning_rounded,
                            label: l10n.expensesBudgetOverBy(
                              money(spent - limit),
                            ),
                          )
                        : Text(
                            spent == null
                                ? money(limit)
                                : l10n.moneyHubSpentOf(
                                    money(spent),
                                    money(limit),
                                  ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: hText(
                              context,
                              14,
                              weight: FontWeight.w700,
                              color: g.inkSoft,
                            ),
                          ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              HBar(
                value: spent == null || limit <= 0 ? 0 : spent / limit,
                hue: _module.hue,
                semanticLabel: budget.name,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One of the 6 newest transactions; a hidden amount stays masked until
/// tapped (`HiddenAmountText`, reveal shared with the other screens).
class _RecentRow extends StatelessWidget {
  const _RecentRow({
    required this.tx,
    required this.category,
    required this.currency,
  });

  final TransactionOut tx;
  final CategoryOut? category;
  final String currency;

  String _typeLabel(AppLocalizations l10n) => switch (tx.type) {
    TransactionType.income => l10n.expensesTransactionTypeIncome,
    TransactionType.expense => l10n.expensesTransactionTypeExpense,
    TransactionType.transfer => l10n.expensesTransactionTypeTransfer,
    TransactionType.modifyBalance => l10n.expensesTransactionTypeModifyBalance,
  };

  String _day(AppLocalizations l10n) {
    final date = tx.date;
    if (date == null) return '';
    final now = HoomiClock.now();
    final diff = DateTime.utc(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime.utc(date.year, date.month, date.day)).inDays;
    if (diff == 0) return l10n.expensesTransactionToday;
    if (diff == 1) return l10n.expensesTransactionYesterday;
    try {
      return DateFormat.MMMd(l10n.localeName).format(date);
    } catch (_) {
      return DateFormat.MMMd().format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final income = tx.type == TransactionType.income;
    final title = tx.merchant.isNotEmpty
        ? tx.merchant
        : tx.comment.isNotEmpty
        ? tx.comment
        : category?.name ?? _typeLabel(l10n);
    final sub = [
      if (category != null) category!.name,
      _day(l10n),
    ].where((s) => s.isNotEmpty).join(' · ');

    return HRow(
      leading: HThumb(
        icon: category != null
            ? categoryIconFromName(category!.icon)
            : income
            ? Icons.south_west_rounded
            : Icons.receipt_long_rounded,
        hue: _module.hue,
        size: 44,
      ),
      title: Text(title),
      subtitle: sub.isEmpty
          ? null
          : Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 140),
        child: HiddenAmountText(
          // `+` only for income, `−` for expenses, transfers and balance
          // changes unsigned (as in `TransactionListRow`).
          text: signedTransactionMoney(context, tx, currency: currency),
          hidden: tx.hideAmount,
          revealKey: tx.id,
          style: hText(
            context,
            16,
            weight: FontWeight.w800,
            color: income ? g.ok.fg : g.ink,
          ),
        ),
      ),
      onTap: () =>
          _open(context, Routes.expensesTransactionDetail_(txId: tx.id)),
    );
  }
}

/// Every other expenses screen (the drawer's sub-pages plus the ones that
/// were only reachable through the settings hub).
class _MoneyTools extends StatelessWidget {
  const _MoneyTools();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final tools = <(IconData, String, String)>[
      (
        Icons.swap_horiz_rounded,
        l10n.drawerSubTransactions,
        Routes.expensesTransactionsList_,
      ),
      (
        Icons.category_rounded,
        l10n.drawerSubCategories,
        Routes.expensesCategories_,
      ),
      (Icons.savings_rounded, l10n.drawerSubBudgets, Routes.expensesBudgets_),
      (
        Icons.mail_rounded,
        l10n.expensesEnvelopesTitle,
        Routes.expensesEnvelopes_,
      ),
      (Icons.local_offer_rounded, l10n.drawerSubTags, Routes.expensesTags_),
      (
        Icons.description_rounded,
        l10n.drawerSubTemplates,
        Routes.expensesTemplates_,
      ),
      (
        Icons.bar_chart_rounded,
        l10n.expensesStatisticsTitle,
        Routes.expensesStatistics_,
      ),
      (Icons.map_rounded, l10n.expensesMapTitle, Routes.expensesMap_),
      (Icons.hub_rounded, l10n.expensesClustersTitle, Routes.expensesClusters_),
      (
        Icons.query_stats_rounded,
        l10n.expensesExplorersTitle,
        Routes.expensesExplorers_,
      ),
      (
        Icons.currency_exchange_rounded,
        l10n.expensesExchangeRatesTitle,
        Routes.expensesExchangeRates_,
      ),
      (
        Icons.upload_file_rounded,
        l10n.expensesImportTitle,
        Routes.expensesImport_,
      ),
      (Icons.tune_rounded, l10n.drawerSubFormat, Routes.expensesFormat_),
      (Icons.smart_toy_rounded, l10n.expensesMcpTitle, Routes.expensesMcp_),
      (
        Icons.settings_rounded,
        l10n.expensesSettingsTitle,
        Routes.expensesSettings_,
      ),
    ];
    return GlassList(
      children: [
        for (final (icon, label, route) in tools)
          HRow(
            leading: HThumb(icon: icon, hue: _module.hue, size: 40),
            title: Text(label),
            trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
            onTap: () => _open(context, route),
          ),
      ],
    );
  }
}
