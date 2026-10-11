import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show budgetProgressProvider;
export '../../data/dashboard_expenses_provider.dart'
    show budgetProgressProvider;
import 'dashboard_inline_error.dart';

class BudgetProgressRow {
  const BudgetProgressRow({
    required this.label,
    required this.percentUsed,
    required this.onTap,
  });

  final String label;
  final double percentUsed;
  final VoidCallback onTap;
}

/// Top 3 active budgets by proximity to limit.
///
/// [budgetProgressProvider] itself lives in `dashboard_expenses_provider.dart`
/// — this file only owns the row model and the presentation widget.
class BudgetProgressWidget extends ConsumerWidget {
  const BudgetProgressWidget({
    super.key,
    required this.onManage,
    required this.onRetry,
  });

  final VoidCallback onManage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(budgetProgressProvider);

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesBudgetsTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              TextButton(
                onPressed: onManage,
                child: Text(l10n.expensesBudgetsManage),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          state.when(
            data: (rows) => rows.isEmpty
                ? EmptyStateView(
                    icon: Icons.savings_outlined,
                    title: l10n.expensesBudgetsEmpty,
                  )
                : Column(
                    children: [for (final row in rows) _BudgetRow(row: row)],
                  ),
            loading: () => const _BudgetSkeleton(),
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

class _BudgetRow extends StatelessWidget {
  const _BudgetRow({required this.row});

  final BudgetProgressRow row;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final clamped = row.percentUsed.clamp(0.0, 1.0).toDouble();

    return Semantics(
      label: '${row.label}, ${(clamped * 100).toStringAsFixed(0)} percent used',
      button: true,
      child: InkWell(
        onTap: row.onTap,
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.sm,
              vertical: HoomiSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(row.label, style: theme.textTheme.bodyMedium),
                    ),
                    Text(
                      '${(clamped * 100).toStringAsFixed(0)}%',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                  child: LinearProgressIndicator(
                    value: clamped,
                    minHeight: 6,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      clamped > 0.9
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BudgetSkeleton extends StatelessWidget {
  const _BudgetSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        3,
        (i) => Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          child: Container(
            height: 28,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
            ),
          ),
        ),
      ),
    );
  }
}
