import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/budget_list_controller.dart';
import '../data/budget_progress_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_money.dart';

// ─── Shared budget display helpers (also used by the detail screen) ──────────

/// Localized label for a budget repeat cycle (`none` is a custom period).
String budgetCycleLabel(AppLocalizations l10n, RepeatCycle cycle) {
  return switch (cycle) {
    RepeatCycle.none => l10n.expensesBudgetPeriodCustom,
    RepeatCycle.weekly => l10n.expensesBudgetPeriodWeekly,
    RepeatCycle.monthly => l10n.expensesBudgetPeriodMonthly,
    RepeatCycle.quarterly => l10n.expensesBudgetPeriodQuarterly,
    RepeatCycle.yearly => l10n.expensesBudgetPeriodYearly,
  };
}

/// Formats a budget period. Budget periods are UTC-midnight instants and the
/// end is exclusive on the backend (`transaction_time < periodEnd`), so the
/// last included day is `end - 1 day`.
String formatBudgetPeriod(
  BuildContext context,
  DateTime start,
  DateTime endExclusive,
) {
  final fmt = DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag());
  var lastDay = endExclusive.subtract(const Duration(days: 1));
  if (lastDay.isBefore(start)) lastDay = start;
  return '${fmt.format(start)} – ${fmt.format(lastDay)}';
}

/// Period of a stored budget (RFC 3339 strings), or null when unparsable.
String? storedBudgetPeriod(BuildContext context, BudgetOut budget) {
  final start = DateTime.tryParse(budget.periodStart);
  final end = DateTime.tryParse(budget.periodEnd);
  if (start == null || end == null) return null;
  return formatBudgetPeriod(context, start.toUtc(), end.toUtc());
}

/// Progress hue: module green < 75 % ≤ warn amber < 100 % ≤ danger red
/// (the glass warn / danger tone hues).
double budgetProgressHue(double ratio) {
  if (ratio >= 1.0) return 25;
  if (ratio >= 0.75) return 70;
  return HoomiModule.expenses.hue;
}

/// Spent / limit / remaining block shared by list tiles. [progress] values
/// are minor units on the wire (see model).
class BudgetProgressSummary extends StatelessWidget {
  const BudgetProgressSummary({
    super.key,
    required this.progress,
    required this.currency,
    this.barHeight = 8,
  });

  final BudgetProgressOut progress;
  final String currency;
  final double barHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final ratio = progress.percent / 100;
    final spent = formatExpensesMoney(
      context,
      progress.spentMajor,
      currency: currency,
    );
    final limit = formatExpensesMoney(
      context,
      progress.limitMajor,
      currency: currency,
    );
    final remaining = progress.remainingMajor;
    final percentText = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toLanguageTag(),
      decimalDigits: 0,
    ).format(progress.percent);
    final remainingText = remaining < 0
        ? l10n.expensesBudgetOverBy(
            formatExpensesMoney(context, -remaining, currency: currency),
          )
        : l10n.expensesBudgetRemaining(
            formatExpensesMoney(context, remaining, currency: currency),
          );
    final over = ratio >= 1.0;

    return Semantics(
      label:
          '${l10n.expensesBudgetProgressOf(spent, limit)}, '
          '${l10n.expensesBudgetProgressLabel(percentText)}, $remainingText',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HBar(
            value: ratio < 0 ? 0 : ratio,
            hue: budgetProgressHue(ratio),
            height: barHeight,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesBudgetProgressOf(spent, limit),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 14, weight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 8),
              // Flexible: "{percent} % verbraucht" at 2x text outgrows 320 px.
              Flexible(
                child: Text(
                  l10n.expensesBudgetProgressLabel(percentText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w700,
                    color: over ? g.danger.fg : g.inkSoft,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            remainingText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: hText(
              context,
              13,
              weight: remaining < 0 ? FontWeight.w700 : FontWeight.w500,
              color: remaining < 0 ? g.danger.fg : g.inkSoft,
            ),
          ),
        ],
      ),
    );
  }
}

/// Confirms and deletes a budget. Returns true when it was deleted.
Future<bool> confirmDeleteBudget(
  BuildContext context,
  WidgetRef ref,
  BudgetOut budget,
) async {
  final l10n = AppLocalizations.of(context)!;
  final confirmed = await ConfirmDeleteSheet.show(
    context,
    icon: Icons.delete_outline_rounded,
    title: l10n.expensesBudgetDeleteTitle,
    description: l10n.expensesBudgetDeleteBody,
    destructiveLabel: l10n.expensesBudgetDeleteConfirm,
    keepLabel: l10n.expensesBudgetDeleteCancel,
  );
  if (!confirmed || !context.mounted) return false;
  final messenger = ScaffoldMessenger.of(context);
  try {
    await ref.read(budgetListControllerProvider.notifier).delete(budget.id);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.expensesBudgetDeletedSuccess)),
    );
    return true;
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.expensesBudgetDeleteError)),
    );
    return false;
  }
}

// ─── Screen ───────────────────────────────────────────────────────────────────

/// Budget list (List pattern): title with count, one glass card per budget
/// with its live progress, "New Budget" FAB. The shell draws the back bar.
class ExpensesBudgetListScreen extends ConsumerWidget {
  const ExpensesBudgetListScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(budgetProgressControllerProvider);
    await ref.read(budgetListControllerProvider.notifier).load();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(budgetListControllerProvider);
    final loaded = state.status == BudgetListStatus.loaded;

    final Widget body;
    if (state.status == BudgetListStatus.error) {
      body = ErrorView(
        message: l10n.expensesBudgetListLoadError,
        retryLabel: l10n.commonRetry,
        onRetry: () => ref.read(budgetListControllerProvider.notifier).load(),
      );
    } else if (!loaded) {
      body = const LoadingView();
    } else if (state.budgets.isEmpty) {
      body = EmptyStateView(
        icon: Icons.account_balance_wallet_outlined,
        title: l10n.expensesBudgetListEmpty,
        subtitle: l10n.expensesBudgetListEmptyBody,
        action: HButton(
          icon: Icons.add_rounded,
          label: l10n.expensesBudgetAddTitle,
          onPressed: () => context.push(Routes.expensesBudgetCreate_),
        ),
      );
    } else {
      body = GlassScreen(
        bottomBar: false,
        onRefresh: () => _refresh(ref),
        children: [
          BigTitle(
            title: l10n.expensesBudgetTitle,
            subtitle: l10n.budgetListCount(state.budgets.length),
            module: HoomiModule.expenses,
          ),
          for (final budget in state.budgets)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _BudgetTile(budget: budget),
            ),
          // FAB room.
          const SizedBox(height: 72),
        ],
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: HFab(
        label: l10n.expensesBudgetAddTitle,
        onPressed: () => context.push(Routes.expensesBudgetCreate_),
      ),
      body: body,
    );
  }
}

// ─── Budget Tile ───────────────────────────────────────────────────────────────

class _BudgetTile extends ConsumerWidget {
  const _BudgetTile({required this.budget});

  final BudgetOut budget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final progressState = ref.watch(
      budgetProgressControllerProvider(budget.id),
    );
    final progress = progressState.status == BudgetProgressStatus.loaded
        ? progressState.progress
        : null;

    // Repeating budgets are evaluated over the *current* cycle, which the
    // progress endpoint reports; fall back to the stored period.
    final start = progress?.periodStartDate;
    final end = progress?.periodEndDate;
    final period = start != null && end != null
        ? formatBudgetPeriod(context, start, end)
        : storedBudgetPeriod(context, budget);
    final over = progress != null && progress.percent >= 100;

    return GlassCard(
      onTap: () =>
          context.push(Routes.expensesBudgetDetail_(budgetId: budget.id)),
      onLongPress: () => confirmDeleteBudget(context, ref, budget),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              HThumb(
                icon: over
                    ? Icons.warning_amber_rounded
                    : Icons.savings_outlined,
                hue: over ? 25 : HoomiModule.expenses.hue,
                size: 42,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      budget.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 16, weight: FontWeight.w700),
                    ),
                    if (period != null)
                      Text(period, style: hText(context, 13, color: g.inkSoft)),
                    const SizedBox(height: 6),
                    HPill(label: budgetCycleLabel(l10n, budget.repeatCycle)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          switch (progressState.status) {
            BudgetProgressStatus.loaded when progress != null =>
              BudgetProgressSummary(
                progress: progress,
                currency: progress.currency.isEmpty
                    ? budget.currency
                    : progress.currency,
              ),
            BudgetProgressStatus.error => Text(
              l10n.expensesBudgetProgressLoadError,
              style: hText(context, 13, color: g.danger.fg),
            ),
            _ => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    minHeight: 8,
                    color: g.accent,
                    backgroundColor: g.field,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  formatExpensesMoney(
                    context,
                    budget.amount,
                    currency: budget.currency,
                  ),
                  style: hText(context, 13, color: g.inkSoft),
                ),
              ],
            ),
          },
        ],
      ),
    );
  }
}
