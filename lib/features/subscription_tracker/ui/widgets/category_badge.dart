import 'package:flutter/material.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';

/// Built-in category keys, in display order.
const List<String> kSubscriptionDefaultCategories = [
  'streaming',
  'software',
  'utilities',
  'insurance',
  'fitness',
  'other',
];

/// Localized label for a built-in category; custom categories keep their name.
String subscriptionCategoryLabel(AppLocalizations l10n, String category) {
  return switch (category.toLowerCase()) {
    'streaming' => l10n.subTrackerCategoryStreaming,
    'software' => l10n.subTrackerCategorySoftware,
    'utilities' => l10n.subTrackerCategoryUtilities,
    'insurance' => l10n.subTrackerCategoryInsurance,
    'fitness' => l10n.subTrackerCategoryFitness,
    'other' || '' => l10n.subTrackerCategoryOther,
    _ => category,
  };
}

/// Theme-token color for a category (light and dark aware via [HoomiColors]).
Color subscriptionCategoryColor(String category, HoomiColors colors) {
  return switch (category.toLowerCase()) {
    'streaming' => colors.accent,
    'software' => colors.info,
    'utilities' => colors.success,
    'insurance' => colors.warning,
    'fitness' => colors.danger,
    _ => colors.inkSoft,
  };
}

/// Tinted category pill. Ellipsizes instead of wrapping when space is short.
class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = subscriptionCategoryColor(category, colors);
    final labelText = subscriptionCategoryLabel(l10n, category);

    return Semantics(
      label: labelText,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.20 : 0.12),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.3 : 0.2),
          ),
        ),
        child: Text(
          labelText,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: typo.labelStrong.copyWith(
            fontWeight: FontWeight.w700,
            color: isDark ? color : Color.lerp(color, colors.ink, 0.25),
          ),
        ),
      ),
    );
  }
}
