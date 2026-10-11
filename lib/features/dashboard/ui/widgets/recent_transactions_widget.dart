import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show recentTransactionsProvider;
export '../../data/dashboard_expenses_provider.dart'
    show recentTransactionsProvider;
import 'dashboard_inline_error.dart';

class RecentTransactionRow {
  const RecentTransactionRow({
    required this.payeeLabel,
    required this.amountLabel,
    required this.relativeDateLabel,
    required this.isExpense,
    required this.onTap,
  });

  final String payeeLabel;
  final String amountLabel;
  final String relativeDateLabel;
  final bool isExpense;
  final VoidCallback onTap;
}

/// Vertical list of the 5 most recent expenses transactions.
///
/// [recentTransactionsProvider] itself lives in `dashboard_expenses_provider.dart`
/// — this file only owns the row model and the presentation widget.
class RecentTransactionsWidget extends ConsumerWidget {
  const RecentTransactionsWidget({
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
    final state = ref.watch(recentTransactionsProvider);

    return HoomiCard(
      style: HoomiCardStyle.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesRecentTitle,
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
            data: (rows) => rows.isEmpty
                ? EmptyStateView(
                    icon: Icons.receipt_long,
                    title: l10n.expensesRecentEmpty,
                  )
                : Column(
                    children: [
                      for (final row in rows) _TransactionRow(row: row),
                    ],
                  ),
            loading: () => const _ListSkeleton(),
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

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.row});

  final RecentTransactionRow row;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = row.isExpense
        ? theme.colorScheme.error
        : theme.colorScheme.tertiary;

    return Semantics(
      label: '${row.payeeLabel}, ${row.amountLabel}, ${row.relativeDateLabel}',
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
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(row.payeeLabel, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 2),
                      Text(
                        row.relativeDateLabel,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(
                  row.amountLabel,
                  style: theme.textTheme.titleSmall?.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        3,
        (i) => Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          child: Container(
            height: 36,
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
