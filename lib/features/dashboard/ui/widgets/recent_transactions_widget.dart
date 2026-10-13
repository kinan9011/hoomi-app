import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hidden_amount_text.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_models.dart' show TransactionType;
import '../../data/dashboard_expenses_provider.dart'
    show recentTransactionsProvider;
export '../../data/dashboard_expenses_provider.dart'
    show recentTransactionsProvider;
import 'dashboard_expenses_format.dart';
import 'dashboard_inline_error.dart';

class RecentTransactionRow {
  const RecentTransactionRow({
    required this.payeeLabel,
    required this.amountLabel,
    required this.relativeDateLabel,
    required this.isExpense,
    required this.onTap,
    this.type,
    this.amount,
    this.currency,
    this.date,
    this.hideAmount = false,
    this.transactionId,
  });

  final String payeeLabel;

  /// Pre-formatted fallback, used when [amount] is null.
  final String amountLabel;

  /// Pre-formatted fallback, used when [date] is null.
  final String relativeDateLabel;
  final bool isExpense;
  final VoidCallback onTap;

  /// Exact transaction type; refines [isExpense] (income vs transfer).
  final TransactionType? type;

  /// Unsigned amount in major units, in [currency] (the account currency).
  final double? amount;
  final String? currency;
  final DateTime? date;

  /// The transaction's `hideAmount` flag: the amount is masked until tapped.
  final bool hideAmount;

  /// Transaction id, used to remember a reveal for the session.
  final String? transactionId;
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.expensesRecentTitle,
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
            skipLoadingOnReload: true,
            data: (rows) => rows.isEmpty
                ? EmptyStateView(
                    icon: Icons.receipt_long,
                    title: l10n.expensesRecentEmpty,
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.md,
                    ),
                    iconSize: 32,
                  )
                : Column(
                    children: [
                      for (final row in rows) _TransactionRow(row: row),
                    ],
                  ),
            loading: () => const _ListSkeleton(),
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

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.row});

  final RecentTransactionRow row;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;

    final type = row.type ?? (row.isExpense ? TransactionType.expense : null);
    final (Color color, IconData icon, String sign) = switch (type) {
      TransactionType.expense => (
        colors.danger,
        Icons.arrow_upward_rounded,
        '−',
      ),
      TransactionType.income => (
        colors.success,
        Icons.arrow_downward_rounded,
        '+',
      ),
      TransactionType.transfer => (
        theme.colorScheme.onSurface,
        Icons.swap_horiz_rounded,
        '',
      ),
      _ => (theme.colorScheme.onSurface, Icons.receipt_long_outlined, ''),
    };

    // The sign is only added to amounts formatted here; the legacy label is
    // shown as given since it may already carry one.
    final amountText = row.amount == null
        ? row.amountLabel
        : '$sign${dashboardMoneyLabel(context, amount: row.amount!.abs(), currency: row.currency, fallback: row.amountLabel)}';
    final dateText = dashboardRelativeDayLabel(
      context,
      date: row.date,
      fallback: row.relativeDateLabel,
    );

    return Semantics(
      label: l10n.dashboardTransactionSemantics(
        row.payeeLabel,
        HiddenAmountText.semanticsAmount(
          context,
          amount: amountText,
          hidden: row.hideAmount,
          revealKey: row.transactionId,
        ),
        dateText,
      ),
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: row.onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.sm,
              vertical: HoomiSpacing.sm,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        row.payeeLabel,
                        style: theme.textTheme.bodyMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (dateText.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          dateText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  flex: 2,
                  child: HiddenAmountText(
                    text: amountText,
                    hidden: row.hideAmount,
                    revealKey: row.transactionId,
                    builder: (context, text) => DashboardAmountText(
                      text,
                      style: theme.textTheme.titleSmall?.copyWith(color: color),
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

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Column(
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
      ),
    );
  }
}
