import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hidden_amount_text.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/account_list_controller.dart';
import '../data/budget_form_controller.dart';
import '../data/budget_list_controller.dart';
import '../data/budget_progress_controller.dart';
import '../data/category_list_controller.dart';
import '../data/expenses_repository.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';
import '../models/transaction_query.dart';
import 'expenses_budget_list_screen.dart';
import 'expenses_transaction_detail_screen.dart'
    show signedTransactionMoney, transactionIcon;
import 'widgets/category_tile.dart' show categoryIconFromName;

/// What a budget counts: its category / wallet over one period (end
/// exclusive, like the backend's `transaction_time < endTime`).
typedef BudgetSpendingKey = ({
  String? categoryId,
  String? walletId,
  DateTime start,
  DateTime end,
});

/// Read-only: the latest expenses a budget counts in its current period
/// ("Spent on {name}", `hoomi-details2.jsx:246`).
final budgetSpendingProvider = FutureProvider.autoDispose
    .family<List<TransactionOut>, BudgetSpendingKey>((ref, key) async {
      final out = await ref
          .read(expensesRepositoryProvider)
          .fetchTransactions(
            TransactionQuery(
              page: 1,
              pageSize: 20,
              categoryId: key.categoryId,
              accountId: key.walletId,
              type: TransactionType.expense,
              startTime: key.start,
              endTime: key.end,
            ),
          );
      return out.transactions;
    });

/// Days from today (UTC, like budget periods) until the exclusive [end];
/// 0 once the period is over.
int budgetDaysLeft(DateTime end, DateTime now) {
  final n = now.toUtc();
  final today = DateTime.utc(n.year, n.month, n.day);
  return math.max(0, end.difference(today).inDays);
}

/// Budget detail (`BudgetDetail`, `hoomi-details2.jsx:218`): ring hero,
/// left / over banner, limit stepper, the period's expenses and facts.
class ExpensesBudgetDetailScreen extends ConsumerWidget {
  const ExpensesBudgetDetailScreen({super.key, required this.budgetId});

  final String budgetId;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(budgetProgressControllerProvider(budgetId));
    ref.invalidate(budgetSpendingProvider);
    await ref.read(budgetListControllerProvider.notifier).load();
  }

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    await context.push(Routes.expensesBudgetEdit_(budgetId: budgetId));
    // Amount / period / category may have changed → recompute progress.
    ref.invalidate(budgetProgressControllerProvider(budgetId));
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    BudgetOut budget,
  ) async {
    final deleted = await confirmDeleteBudget(context, ref, budget);
    if (deleted && context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final listState = ref.watch(budgetListControllerProvider);
    final budget = listState.budgets.where((b) => b.id == budgetId).firstOrNull;

    if (budget == null) {
      final Widget body;
      if (listState.status == BudgetListStatus.error) {
        body = ErrorView(
          message: l10n.expensesBudgetListLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: () => ref.read(budgetListControllerProvider.notifier).load(),
        );
      } else if (listState.status == BudgetListStatus.loaded) {
        body = EmptyStateView(
          icon: Icons.search_off_rounded,
          title: l10n.expensesBudgetNotFound,
        );
      } else {
        body = const LoadingView();
      }
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            const GlassTopBar(leading: TopBarLeading.back, actions: []),
            Expanded(child: SafeArea(top: false, child: body)),
          ],
        ),
      );
    }

    final progress = ref.watch(budgetProgressControllerProvider(budgetId));
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: () => _refresh(ref),
        top: GlassTopBar(
          leading: TopBarLeading.back,
          actions: [
            HIconButton(
              icon: Icons.edit_outlined,
              label: l10n.expensesBudgetEditTitle,
              onPressed: () => _edit(context, ref),
            ),
            HIconButton(
              icon: Icons.delete_outline_rounded,
              label: l10n.expensesBudgetDeleteTitle,
              onPressed: () => _delete(context, ref, budget),
            ),
          ],
        ),
        children: [
          _BudgetDetailBody(
            budget: budget,
            progressState: progress,
            onRetry: () => ref
                .read(budgetProgressControllerProvider(budgetId).notifier)
                .load(),
          ),
        ],
      ),
    );
  }
}

class _BudgetDetailBody extends ConsumerWidget {
  const _BudgetDetailBody({
    required this.budget,
    required this.progressState,
    required this.onRetry,
  });

  final BudgetOut budget;
  final BudgetProgressState progressState;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final p = progressState.status == BudgetProgressStatus.loaded
        ? progressState.progress
        : null;
    final currency = p == null || p.currency.isEmpty
        ? budget.currency
        : p.currency;
    String money(double v) =>
        formatExpensesMoney(context, v, currency: currency);
    final category = budget.categoryId == null
        ? null
        : ref
              .watch(categoryListControllerProvider)
              .categories
              .where((c) => c.id == budget.categoryId)
              .firstOrNull;
    final wallet = budget.walletId == null
        ? null
        : ref
              .watch(accountListControllerProvider)
              .accounts
              .where((a) => a.id == budget.walletId)
              .firstOrNull;
    final start = p?.periodStartDate;
    final end = p?.periodEndDate;
    final period = start != null && end != null
        ? formatBudgetPeriod(context, start, end)
        : storedBudgetPeriod(context, budget);

    final Widget hero;
    if (progressState.status == BudgetProgressStatus.loading) {
      hero = const GlassCard(child: LoadingView());
    } else if (p == null) {
      hero = GlassCard(
        child: ErrorView(
          message: l10n.expensesBudgetProgressLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: onRetry,
        ),
      );
    } else {
      final over = p.remainingMajor < 0;
      final ratio = p.limitMajor > 0 ? p.spentMajor / p.limitMajor : 0.0;
      final percentText = NumberFormat.decimalPatternDigits(
        locale: Localizations.localeOf(context).toLanguageTag(),
        decimalDigits: 0,
      ).format(p.percent);
      final days = end == null ? 0 : budgetDaysLeft(end, DateTime.now());
      final ringColor = over
          ? g.danger.fg
          : HoomiColors.oklch(0.62, 0.15, HoomiModule.expenses.hue);
      hero = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlassCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Semantics(
                  label:
                      '${l10n.expensesBudgetProgressOf(money(p.spentMajor), money(p.limitMajor))}, '
                      '${l10n.expensesBudgetProgressLabel(percentText)}',
                  excludeSemantics: true,
                  child: HRing(
                    key: const ValueKey('budgetDetailRing'),
                    value: ratio,
                    size: 190,
                    color: ringColor,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              category == null
                                  ? Icons.savings_outlined
                                  : categoryIconFromName(category.icon),
                              size: 26,
                              color: g.inkSoft,
                            ),
                            Text(
                              money(p.spentMajor),
                              style: hText(
                                context,
                                26,
                                weight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              l10n.budgetDetailOfLimit(money(p.limitMajor)),
                              style: hText(context, 13, color: g.inkSoft),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  budget.name,
                  textAlign: TextAlign.center,
                  style: hText(context, 20, weight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                HPill(
                  tone: over ? HTone.danger : HTone.ok,
                  label: l10n.expensesBudgetProgressLabel(percentText),
                ),
              ],
            ),
          ),
          if (over)
            HBanner(
              tone: HTone.danger,
              icon: Icons.warning_amber_rounded,
              title: l10n.budgetDetailOver(money(-p.remainingMajor)),
              subtitle: days > 0 ? l10n.budgetDetailDaysLeft(days) : null,
            )
          else
            HBanner(
              tone: HTone.ok,
              icon: Icons.savings_outlined,
              title: l10n.expensesBudgetRemaining(money(p.remainingMajor)),
              subtitle: days > 0
                  ? l10n.budgetDetailPerDay(
                      days,
                      money(p.remainingMajor / days),
                    )
                  : null,
            ),
        ],
      );
    }

    return DetailLayout(
      hero: hero,
      body: [
        SecTitle(title: l10n.expensesBudgetLimitLabel),
        _LimitCard(budget: budget, currency: budget.currency),
        if (start != null && end != null) ...[
          SecTitle(title: l10n.budgetDetailSpentOn(budget.name)),
          _SpendingList(
            spendingKey: (
              categoryId: budget.categoryId,
              walletId: budget.walletId,
              start: start,
              end: end,
            ),
          ),
        ],
        SecTitle(title: l10n.txDetailDetails),
        HFacts(
          facts: [
            HFact(
              label: l10n.expensesBudgetRepeatCycleLabel,
              value: budgetCycleLabel(l10n, budget.repeatCycle),
              icon: Icons.repeat_rounded,
            ),
            HFact(
              label: l10n.expensesBudgetPeriodLabel,
              value: period,
              icon: Icons.date_range_outlined,
            ),
            if (budget.categoryId != null)
              HFact(
                label: l10n.expensesBudgetCategoryLabel,
                value: category?.name,
                icon: Icons.category_outlined,
              ),
            if (budget.walletId != null)
              HFact(
                label: l10n.expensesTransactionWalletLabel,
                value: wallet?.name,
                icon: Icons.account_balance_outlined,
              ),
          ],
        ),
      ],
    );
  }
}

// ─── Limit stepper ────────────────────────────────────────────────────────────

/// "Monthly limit" card (`hoomi-details2.jsx:240`): − / + change the limit by
/// 50 through the existing budget update (partial PUT, amount only).
class _LimitCard extends ConsumerStatefulWidget {
  const _LimitCard({required this.budget, required this.currency});

  final BudgetOut budget;
  final String currency;

  @override
  ConsumerState<_LimitCard> createState() => _LimitCardState();
}

class _LimitCardState extends ConsumerState<_LimitCard> {
  static const _step = 50.0;
  double? _pending;

  Future<void> _change(double delta) async {
    if (_pending != null) return;
    final budget = widget.budget;
    final next = math.max(_step, budget.amount + delta);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _pending = next);
    try {
      await ref
          .read(budgetFormControllerProvider(budget.id).notifier)
          .saveEdit(budget.id, BudgetUpdate(amount: next));
      await ref.read(budgetListControllerProvider.notifier).load();
      ref.invalidate(budgetProgressControllerProvider(budget.id));
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesBudgetSaveError)),
      );
    } finally {
      if (mounted) setState(() => _pending = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final amount = _pending ?? widget.budget.amount;
    final busy = _pending != null;
    final style = hText(context, 24, weight: FontWeight.w800);
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          HIconButton(
            icon: Icons.remove_rounded,
            label: l10n.budgetDetailLower,
            onPressed: busy || amount <= _step ? null : () => _change(-_step),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatExpensesMoney(context, amount, currency: widget.currency),
                key: const ValueKey('budgetDetailLimit'),
                maxLines: 1,
                style: style,
              ),
            ),
          ),
          const SizedBox(width: 12),
          HIconButton(
            icon: Icons.add_rounded,
            label: l10n.budgetDetailRaise,
            onPressed: busy ? null : () => _change(_step),
          ),
        ],
      ),
    );
  }
}

// ─── Spent on … ───────────────────────────────────────────────────────────────

class _SpendingList extends ConsumerWidget {
  const _SpendingList({required this.spendingKey});

  final BudgetSpendingKey spendingKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final async = ref.watch(budgetSpendingProvider(spendingKey));
    final accounts = ref.watch(accountListControllerProvider).accounts;
    final categories = ref.watch(categoryListControllerProvider).categories;
    final locale = Localizations.localeOf(context).toString();

    Widget message(String text) => GlassCard(
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: hText(context, 15, color: g.inkSoft),
      ),
    );

    return async.when(
      loading: () => const GlassCard(child: LoadingView()),
      error: (_, _) => message(l10n.expensesTransactionListLoadError),
      data: (txs) {
        if (txs.isEmpty) return message(l10n.budgetDetailNoSpending);
        return GlassList(
          children: [
            for (final (i, tx) in txs.indexed)
              Builder(
                builder: (context) {
                  final category = categories
                      .where((c) => c.id == tx.categoryId)
                      .firstOrNull;
                  final currency = accounts
                      .where((a) => a.id == tx.accountId)
                      .firstOrNull
                      ?.currency;
                  final title = tx.merchant.isNotEmpty
                      ? tx.merchant
                      : category?.name ?? l10n.expensesTransactionTypeExpense;
                  return HRow(
                    divider: i > 0,
                    onTap: () => context.push(
                      Routes.expensesTransactionDetail_(txId: tx.id),
                    ),
                    leading: HThumb(
                      icon: transactionIcon(tx, category),
                      hue: HoomiModule.expenses.hue,
                      size: 42,
                    ),
                    title: Text(title),
                    subtitle: tx.date == null
                        ? null
                        : Text(DateFormat.yMMMd(locale).format(tx.date!)),
                    trailing: HiddenAmountText(
                      text: signedTransactionMoney(
                        context,
                        tx,
                        currency: currency,
                      ),
                      hidden: tx.hideAmount,
                      revealKey: tx.id,
                      style: hText(context, 16, weight: FontWeight.w800),
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }
}
