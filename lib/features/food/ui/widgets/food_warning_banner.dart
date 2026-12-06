import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

/// Recall warnings in the glass danger banner look (`HBanner`), with the
/// "Re-check warnings" action.
class FoodWarningBanner extends StatelessWidget {
  const FoodWarningBanner({super.key, required this.warnings, this.onRefresh});

  final List<FoodWarningOut> warnings;
  final VoidCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final foreground = g.danger.fg;

    return Semantics(
      container: true,
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: g.danger.bg,
          borderRadius: BorderRadius.circular(g.radius),
        ),
        // Header row (icon, title, refresh) above full-width warning lines:
        // nesting the lines beside the icon and refresh button left them and
        // "Sicherheitswarnung" too narrow at 320dp / 2x text.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning_rounded, color: foreground),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: FoodHeading(
                    l10n.foodWarningSafetyTitle,
                    style: hText(
                      context,
                      15,
                      weight: FontWeight.w800,
                      color: foreground,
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
                      style: hText(context, 14, color: g.ink),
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
