import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/shopping_models.dart';

class ShoppingBudgetBar extends StatelessWidget {
  const ShoppingBudgetBar({super.key, required this.list});

  final ShoppingListOut list;

  Color _progressColor(HoomiColors colors, double ratio) {
    if (ratio >= 1.0) return colors.danger;
    if (ratio >= 0.80) return colors.warning;
    return colors.accent;
  }

  @override
  Widget build(BuildContext context) {
    if (list.budget == null) return const SizedBox.shrink();

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final budget = list.budget!.toDouble();
    final spent = (list.spent ?? 0).toDouble();
    final ratio = (spent / budget).clamp(0.0, 1.0);
    final color = _progressColor(colors, spent / budget);

    return Semantics(
      label: 'Budget: $spent of $budget spent',
      child: Container(
        color: colors.surface,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'Budget',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$spent / $budget',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              LinearProgressIndicator(
                value: ratio,
                minHeight: HoomiSpacing.xs,
                backgroundColor: colors.surfaceAlt,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
