import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show expensesDashboardProvider;
export '../../data/dashboard_expenses_provider.dart'
    show expensesDashboardProvider;
import 'dashboard_expenses_format.dart';
import 'dashboard_inline_error.dart';

/// Snapshot of the three stats rendered by [ExpensesDashboardSection].
///
/// The `*Label` fields are pre-formatted fallbacks. When the raw values
/// ([netThisMonth], [lowestBalance]) are provided they are formatted here in
/// the current locale instead, and drive the positive/negative coloring.
class ExpensesDashboardStats {
  const ExpensesDashboardStats({
    required this.netThisMonthLabel,
    required this.activeBudgetsCount,
    required this.lowestBalanceLabel,
    this.netThisMonth,
    this.currency,
    this.lowestBalance,
    this.lowestBalanceCurrency,
  });

  final String netThisMonthLabel;
  final int activeBudgetsCount;
  final String lowestBalanceLabel;

  /// Net (income − expenses) this month, major units, in [currency].
  final double? netThisMonth;

  /// ISO code of [netThisMonth].
  final String? currency;

  /// Lowest account balance, major units, in [lowestBalanceCurrency].
  final double? lowestBalance;
  final String? lowestBalanceCurrency;

  /// Nothing to show: no budgets, no accounts and no movement this month.
  bool get isEmpty =>
      activeBudgetsCount == 0 &&
      lowestBalance == null &&
      lowestBalanceLabel.trim().isEmpty &&
      (netThisMonth == null
          ? netThisMonthLabel.trim().isEmpty
          : netThisMonth == 0);
}

/// Expenses dashboard section — 3-cell stat grid with header.
///
/// [expensesDashboardProvider] itself lives in `dashboard_expenses_provider.dart`
/// — this file only owns the stats model and the presentation widget.
class ExpensesDashboardSection extends ConsumerWidget {
  const ExpensesDashboardSection({
    super.key,
    required this.onSeeAll,
    required this.onRetry,
  });

  final VoidCallback onSeeAll;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(expensesDashboardProvider);

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.expensesDashboardTitle,
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: TextButton(
                  onPressed: onSeeAll,
                  child: Text(
                    l10n.expensesDashboardSeeAll,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          state.when(
            // Keep showing the last stats while a refresh is in flight.
            skipLoadingOnRefresh: true,
            skipLoadingOnReload: true,
            data: (stats) {
              if (stats.isEmpty) {
                return EmptyStateView(
                  icon: Icons.account_balance_wallet_outlined,
                  title: l10n.expensesDashboardEmpty,
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.md,
                  ),
                  iconSize: 32,
                );
              }
              return _StatsGrid(stats: stats);
            },
            loading: () => const _StatsGridSkeleton(),
            error: (e, st) => DashboardInlineError(
              message: userErrorMessage(e, l10n.dashboardExpensesLoadError),
              retryLabel: l10n.expensesDashboardRetry,
              onRetry: onRetry,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.stats});

  final ExpensesDashboardStats stats;

  /// Minimum (unscaled) width of one stat cell before the grid switches from
  /// three columns to a stacked list.
  static const double _minCellWidth = 104;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;

    Color? signColor(double? value) {
      if (value == null || value == 0) return null;
      return value < 0 ? colors.danger : colors.success;
    }

    final net = dashboardMoneyLabel(
      context,
      amount: stats.netThisMonth,
      currency: stats.currency,
      fallback: stats.netThisMonthLabel,
    );
    final lowest = dashboardMoneyLabel(
      context,
      amount: stats.lowestBalance,
      currency: stats.lowestBalanceCurrency ?? stats.currency,
      fallback: stats.lowestBalanceLabel,
    );
    final cells = [
      (
        value: net,
        label: l10n.expensesDashboardNetThisMonth,
        color: signColor(stats.netThisMonth),
      ),
      (
        value: '${stats.activeBudgetsCount}',
        label: l10n.expensesDashboardActiveBudgets,
        color: null,
      ),
      (
        value: lowest,
        label: l10n.expensesDashboardLowestBalance,
        color: (stats.lowestBalance ?? 0) < 0 ? colors.danger : null,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final minCell = MediaQuery.textScalerOf(context).scale(_minCellWidth);
        final columns =
            constraints.maxWidth >= minCell * 3 + HoomiSpacing.sm * 2;

        if (columns) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, c) in cells.indexed) ...[
                if (i > 0) const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DashboardAmountText(
                          c.value,
                          alignment: AlignmentDirectional.centerStart,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: c.color,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          c.label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          );
        }

        // Narrow / large text: one stat per line, label then value.
        return Column(
          children: [
            for (final (i, c) in cells.indexed) ...[
              if (i > 0) const Divider(height: HoomiSpacing.md),
              MergeSemantics(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        c.label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: DashboardAmountText(
                        c.value,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: c.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _StatsGridSkeleton extends StatelessWidget {
  const _StatsGridSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget shimmer() => Container(
      height: 32,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
    );

    return ExcludeSemantics(
      child: Row(
        children: [
          Expanded(child: shimmer()),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(child: shimmer()),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(child: shimmer()),
        ],
      ),
    );
  }
}
