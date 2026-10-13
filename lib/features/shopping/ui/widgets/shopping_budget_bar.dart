import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingBudgetBar extends ConsumerWidget {
  const ShoppingBudgetBar({super.key, required this.list});

  final ShoppingListOut list;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budget = list.budget;
    if (budget <= 0) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final spent = list.actualTotal > 0 ? list.actualTotal : list.estimatedTotal;
    final rawRatio = spent / budget;
    final progress = rawRatio.clamp(0.0, 1.0);
    final progressColor = rawRatio >= 1.0
        ? colors.danger
        : rawRatio >= 0.8
        ? colors.warning
        : colors.success;
    final currency = ref.watch(shoppingCurrencyProvider);
    final spentLabel = formatShoppingMinorAmount(
      context,
      spent,
      currency: currency,
    );
    final budgetLabel = formatShoppingMinorAmount(
      context,
      budget,
      currency: currency,
    );

    return Semantics(
      label: l10n.shoppingBudgetProgressSemantics(spentLabel, budgetLabel),
      value: '${(progress * 100).round()}%',
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          HoomiSpacing.xs,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  l10n.shoppingBudgetLabel,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    l10n.shoppingBudgetSpentOf(spentLabel, budgetLabel),
                    textAlign: TextAlign.end,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
