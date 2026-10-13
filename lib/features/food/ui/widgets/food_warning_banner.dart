import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

Color _semanticTone(BuildContext context, Color tone) {
  final colors = Theme.of(context).extension<HoomiColors>()!;
  return Theme.of(context).brightness == Brightness.light
      ? Color.lerp(tone, colors.ink, 0.65)!
      : tone;
}

class FoodWarningBanner extends StatelessWidget {
  const FoodWarningBanner({super.key, required this.warnings, this.onRefresh});

  final List<FoodWarningOut> warnings;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final foreground = _semanticTone(context, colors.danger);

    return Semantics(
      container: true,
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.danger.withValues(alpha: 0.08),
          border: Border.all(color: colors.danger.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        // Header row (icon, title, refresh) above full-width warning lines:
        // nesting the lines beside the icon and refresh button left them and
        // "Sicherheitswarnung" too narrow at 320dp / 2x text.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: colors.danger),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: FoodHeading(
                    l10n.foodWarningSafetyTitle,
                    style: textTheme.labelLarge?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (onRefresh != null)
                  IconButton(
                    icon: const Icon(Icons.refresh_outlined),
                    color: foreground,
                    tooltip: l10n.foodWarningRecheck,
                    onPressed: onRefresh,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            for (var index = 0; index < warnings.length; index++) ...[
              if (index > 0) const SizedBox(height: HoomiSpacing.xs),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 7),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: foreground,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      warnings[index].title,
                      style: textTheme.bodySmall?.copyWith(color: colors.ink),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
