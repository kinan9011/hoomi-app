import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingCompletionSummary extends ConsumerWidget {
  const ShoppingCompletionSummary({
    super.key,
    required this.list,
    this.onLogExpense,
  });

  final ShoppingListOut list;

  /// Wave 4 cross-module link: opens expense create prefilled with the
  /// list's actual total. Null when the expenses module isn't usable.
  final VoidCallback? onLogExpense;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currency = ref.watch(shoppingCurrencyProvider);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final hasBudget = list.budget > 0;
    final rawBudgetRatio = hasBudget ? list.actualTotal / list.budget : 0.0;
    final budgetProgress = rawBudgetRatio.clamp(0.0, 1.0);

    return SafeArea(
      child: Align(
        alignment: AlignmentDirectional.bottomCenter,
        child: ConstrainedBox(
          constraints: shoppingModalConstraints(context),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.task_alt, size: 48, color: colors.success),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.shoppingCompletionTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  list.name,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                _SummaryRow(
                  label: l10n.shoppingEstimatedTotal,
                  value: formatShoppingMinorAmount(
                    context,
                    list.estimatedTotal,
                    currency: currency,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                _SummaryRow(
                  label: l10n.shoppingActualTotal,
                  value: formatShoppingMinorAmount(
                    context,
                    list.actualTotal,
                    currency: currency,
                  ),
                  emphasized: true,
                ),
                if (hasBudget) ...[
                  const SizedBox(height: HoomiSpacing.lg),
                  Semantics(
                    label: l10n.shoppingBudgetProgressSemantics(
                      formatShoppingMinorAmount(
                        context,
                        list.actualTotal,
                        currency: currency,
                      ),
                      formatShoppingMinorAmount(
                        context,
                        list.budget,
                        currency: currency,
                      ),
                    ),
                    value: '${(budgetProgress * 100).round()}%',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                      child: LinearProgressIndicator(
                        value: budgetProgress,
                        minHeight: 8,
                        backgroundColor:
                            theme.colorScheme.surfaceContainerHighest,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          rawBudgetRatio > 1 ? colors.danger : colors.success,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _SummaryRow(
                    label: l10n.shoppingBudgetLabel,
                    value: formatShoppingMinorAmount(
                      context,
                      list.budget,
                      currency: currency,
                    ),
                  ),
                ],
                if (onLogExpense != null && list.actualTotal > 0) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  OutlinedButton.icon(
                    onPressed: onLogExpense,
                    icon: const Icon(Icons.receipt_long_outlined),
                    label: Text(l10n.shoppingLogExpenseAction),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.lg),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(l10n.shoppingDone),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: HoomiSpacing.md),
        Text(
          value,
          style:
              (emphasized
                      ? theme.textTheme.titleMedium
                      : theme.textTheme.bodyLarge)
                  ?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
