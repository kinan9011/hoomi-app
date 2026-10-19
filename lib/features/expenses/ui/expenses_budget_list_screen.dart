import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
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

/// Progress colour: green < 75 % ≤ amber < 100 % ≤ red.
Color budgetProgressColor(double ratio, HoomiColors colors) {
  if (ratio >= 1.0) return colors.danger;
  if (ratio >= 0.75) return colors.warning;
  return colors.success;
}

/// Spent / limit / remaining block shared by list tiles and the detail
/// screen. [progress] values are minor units on the wire (see model).
class BudgetProgressSummary extends StatelessWidget {
  const BudgetProgressSummary({
    super.key,
    required this.progress,
    required this.currency,
    this.barHeight = 6,
  });

  final BudgetProgressOut progress;
  final String currency;
  final double barHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final ratio = progress.percent / 100;
    final color = budgetProgressColor(ratio, colors);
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
    final small = Theme.of(context).textTheme.bodySmall;

    return Semantics(
      label:
          '${l10n.expensesBudgetProgressOf(spent, limit)}, '
          '${l10n.expensesBudgetProgressLabel(percentText)}, $remainingText',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinearProgressIndicator(
            value: ratio.clamp(0.0, 1.0),
            color: color,
            backgroundColor: colors.hairlineSoft,
            minHeight: barHeight,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesBudgetProgressOf(spent, limit),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: small?.copyWith(color: colors.ink),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Text(
                l10n.expensesBudgetProgressLabel(percentText),
                style: small?.copyWith(
                  color: ratio >= 1.0 ? colors.danger : colors.inkMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            remainingText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: small?.copyWith(
              color: remaining < 0 ? colors.danger : colors.inkMuted,
              fontWeight: remaining < 0 ? FontWeight.w600 : null,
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
  var confirmed = false;
  await showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline_rounded,
      title: l10n.expensesBudgetDeleteTitle,
      description: l10n.expensesBudgetDeleteBody,
      destructiveLabel: l10n.expensesBudgetDeleteConfirm,
      keepLabel: l10n.expensesBudgetDeleteCancel,
      onConfirm: () => confirmed = true,
    ),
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

/// Budget list screen — shows all budgets with per-tile progress indicator.
class ExpensesBudgetListScreen extends ConsumerWidget {
  const ExpensesBudgetListScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(budgetListControllerProvider);

    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(l10n.expensesBudgetTitle)) : null,
      floatingActionButton: FloatingActionButton.extended(
        tooltip: l10n.expensesBudgetAddTitle,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(Routes.expensesBudgetCreate_),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesBudgetAddTitle),
      ),
      body: SafeArea(child: _BudgetListBody(state: state)),
    );
  }
}

// ─── Body ──────────────────────────────────────────────────────────────────────

class _BudgetListBody extends ConsumerWidget {
  const _BudgetListBody({required this.state});

  final BudgetListState state;

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(budgetProgressControllerProvider);
    await ref.read(budgetListControllerProvider.notifier).load();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    switch (state.status) {
      case BudgetListStatus.initial:
      case BudgetListStatus.loading:
        return const LoadingView();
      case BudgetListStatus.error:
        return ErrorView(
          message: l10n.expensesBudgetListLoadError,
          retryLabel: l10n.commonRetry,
          onRetry: () => ref.read(budgetListControllerProvider.notifier).load(),
        );
      case BudgetListStatus.loaded:
        if (state.budgets.isEmpty) {
          return EmptyStateView(
            icon: Icons.account_balance_wallet_outlined,
            title: l10n.expensesBudgetListEmpty,
            subtitle: l10n.expensesBudgetListEmptyBody,
            action: FilledButton.icon(
              icon: const Icon(Icons.add),
              onPressed: () => context.push(Routes.expensesBudgetCreate_),
              label: Text(l10n.expensesBudgetAddTitle),
            ),
          );
        }
        return HoomiOneUiResponsiveContent(
          child: RefreshIndicator(
            onRefresh: () => _refresh(ref),
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    child: HoomiOneUiViewingHeader(
                      title: l10n.expensesBudgetTitle,
                      subtitle: '',
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.only(
                    bottom: HoomiSpacing.xl2 + HoomiSpacing.xl2, // FAB room
                  ),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, i) => _BudgetTile(budget: state.budgets[i]),
                      childCount: state.budgets.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
    }
  }
}

// ─── Budget Tile ───────────────────────────────────────────────────────────────

class _BudgetTile extends ConsumerWidget {
  const _BudgetTile({required this.budget});

  final BudgetOut budget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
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

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiOneUi.minimumSideMargin,
        vertical: HoomiSpacing.xs,
      ),
      child: HoomiOneUiFocusBlock(
        onTap: () =>
            context.push(Routes.expensesBudgetDetail_(budgetId: budget.id)),
        child: InkWell(
          onLongPress: () => confirmDeleteBudget(context, ref, budget),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      budget.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Chip(
                    label: Text(
                      budgetCycleLabel(l10n, budget.repeatCycle),
                      style: TextStyle(fontSize: 12, color: colors.inkMuted),
                    ),
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    backgroundColor: colors.surfaceAlt,
                    side: BorderSide.none,
                  ),
                ],
              ),
              if (period != null) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  period,
                  style: TextStyle(fontSize: 12, color: colors.inkMuted),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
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
                  style: TextStyle(fontSize: 12, color: colors.danger),
                ),
                _ => LinearProgressIndicator(
                  minHeight: 6,
                  backgroundColor: colors.hairlineSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
              },
              if (progress == null) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  formatExpensesMoney(
                    context,
                    budget.amount,
                    currency: budget.currency,
                  ),
                  style: TextStyle(fontSize: 12, color: colors.inkMuted),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
