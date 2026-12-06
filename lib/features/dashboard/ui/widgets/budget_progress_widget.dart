import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_expenses_provider.dart'
    show budgetProgressProvider;
export '../../data/dashboard_expenses_provider.dart'
    show budgetProgressProvider;
import 'dashboard_expenses_format.dart' show dashboardMissingValue;
import 'dashboard_inline_error.dart';

class BudgetProgressRow {
  const BudgetProgressRow({
    required this.label,
    required this.percentUsed,
    required this.onTap,
  });

  final String label;

  /// Fraction of the limit spent (1.0 = 100 %). May exceed 1 when over
  /// budget; null when the progress could not be loaded.
  final double? percentUsed;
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
      style: HoomiCardStyle.glass,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.expensesBudgetsTitle,
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Flexible(
                child: TextButton(
                  onPressed: onManage,
                  child: Text(
                    l10n.expensesBudgetsManage,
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
                    icon: Icons.savings_outlined,
                    title: l10n.expensesBudgetsEmpty,
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.md,
                    ),
                    iconSize: 32,
                  )
                : Column(
                    children: [for (final row in rows) _BudgetRow(row: row)],
                  ),
            loading: () => const _BudgetSkeleton(),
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

class _BudgetRow extends StatelessWidget {
  const _BudgetRow({required this.row});

  final BudgetProgressRow row;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final locale = Localizations.localeOf(context).toString();

    final raw = row.percentUsed;
    final known = raw != null && raw.isFinite;
    // The bar is clamped to 0–100 %, the label shows the real value
    // (e.g. 135 %) so overspending is never hidden.
    final barValue = known ? raw.clamp(0.0, 1.0).toDouble() : 0.0;
    final over = known && raw > 1.0;
    final percentText = known
        ? NumberFormat.percentPattern(locale).format(raw)
        : dashboardMissingValue;

    final Color barColor;
    if (!known) {
      barColor = theme.colorScheme.outlineVariant;
    } else if (raw >= 1.0) {
      barColor = colors.danger;
    } else if (raw >= 0.8) {
      barColor = colors.warning;
    } else {
      barColor = colors.accent;
    }

    final semantics = known
        ? [
            l10n.dashboardBudgetUsedSemantics(row.label, percentText),
            if (over) l10n.dashboardBudgetOverLimit,
          ].join('. ')
        : '${row.label}. ${l10n.dashboardBudgetNoProgress}';

    final largeText = HoomiOneUi.isLargeText(context);
    final label = Text(
      row.label,
      style: theme.textTheme.bodyMedium,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
    final warning = [
      if (over) ...[
        Icon(Icons.warning_amber_rounded, size: 16, color: colors.danger),
        const SizedBox(width: HoomiSpacing.xs),
      ],
    ];
    final percent = Text(
      percentText,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.labelLarge?.copyWith(
        color: over ? colors.danger : theme.colorScheme.onSurfaceVariant,
        fontWeight: over ? FontWeight.w700 : null,
      ),
    );

    return Semantics(
      label: semantics,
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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (largeText)
                  // At 2x text a wide value ("1.250 %") leaves the label no
                  // room beside it, so the value drops under the label.
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      label,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ...warning,
                          Flexible(child: percent),
                        ],
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(child: label),
                      const SizedBox(width: HoomiSpacing.sm),
                      ...warning,
                      percent,
                    ],
                  ),
                const SizedBox(height: HoomiSpacing.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                  child: LinearProgressIndicator(
                    value: barValue,
                    minHeight: 6,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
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
    return ExcludeSemantics(
      child: Column(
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
      ),
    );
  }
}
