import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show expensesDashboardProvider;
export '../../data/dashboard_expenses_provider.dart'
    show expensesDashboardProvider;
import 'dashboard_inline_error.dart';

/// Snapshot of the three stats rendered by [ExpensesDashboardSection].
class ExpensesDashboardStats {
  const ExpensesDashboardStats({
    required this.netThisMonthLabel,
    required this.activeBudgetsCount,
    required this.lowestBalanceLabel,
  });

  final String netThisMonthLabel;
  final int activeBudgetsCount;
  final String lowestBalanceLabel;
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesDashboardTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Flexible(
                child: TextButton(
                  onPressed: onSeeAll,
                  child: Text(
                    l10n.expensesDashboardSeeAll,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          state.when(
            data: (stats) {
              if (stats.activeBudgetsCount == 0 &&
                  stats.netThisMonthLabel.isEmpty &&
                  stats.lowestBalanceLabel.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.md,
                  ),
                  child: Text(
                    l10n.expensesDashboardEmpty,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                );
              }
              return _StatsGrid(stats: stats);
            },
            loading: () => const _StatsGridSkeleton(),
            error: (e, st) => DashboardInlineError(
              message: e.toString(),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    Widget cell(String value, String label) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: theme.textTheme.headlineSmall),
          const SizedBox(height: HoomiSpacing.xs),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        cell(stats.netThisMonthLabel, l10n.expensesDashboardNetThisMonth),
        cell(
          stats.activeBudgetsCount.toString(),
          l10n.expensesDashboardActiveBudgets,
        ),
        cell(stats.lowestBalanceLabel, l10n.expensesDashboardLowestBalance),
      ],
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

    return Row(
      children: [
        Expanded(child: shimmer()),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(child: shimmer()),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(child: shimmer()),
      ],
    );
  }
}
