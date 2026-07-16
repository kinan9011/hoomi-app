import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

class ShoppingBudgetBar extends StatelessWidget {
  const ShoppingBudgetBar({super.key, required this.list});
  final ShoppingListOut list;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final budget = list.budget;
    if (budget <= 0) return const SizedBox.shrink();
    final spent = list.actualTotal > 0 ? list.actualTotal : list.estimatedTotal;
    final ratio = budget == 0 ? 0.0 : (spent / budget).clamp(0.0, 1.0);
    final color = ratio >= 1.0
        ? colors.danger
        : ratio >= 0.8
            ? colors.warning
            : colors.success;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Budget',
                style: textTheme.labelSmall
                    ?.copyWith(color: colors.inkMuted),
              ),
              Text(
                '${(spent / 100).toStringAsFixed(2)} / '
                '${(budget / 100).toStringAsFixed(2)}',
                style: textTheme.labelSmall?.copyWith(color: colors.ink),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(HoomiSpacing.xs),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              backgroundColor: colors.surfaceAlt,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}
