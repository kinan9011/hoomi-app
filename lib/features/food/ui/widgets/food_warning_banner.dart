import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

class FoodWarningBanner extends StatelessWidget {
  const FoodWarningBanner({
    super.key,
    required this.warnings,
    this.onRefresh,
  });

  final List<FoodWarningOut> warnings;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: colors.danger.withValues(alpha: 0.08),
        border: Border(
          left: BorderSide(color: colors.danger, width: 3),
        ),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_outlined, color: colors.danger),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.foodWarningSafetyTitle,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.danger,
                  ),
                ),
                Text(
                  warnings.first.title,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (warnings.length > 1)
                  Text(
                    l10n.foodWarningViewAll(warnings.length),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.accent),
                  ),
              ],
            ),
          ),
          if (onRefresh != null)
            IconButton(
              icon: const Icon(Icons.refresh_outlined, size: 18),
              tooltip: 'Re-check warnings',
              onPressed: onRefresh,
            ),
        ],
      ),
    );
  }
}
