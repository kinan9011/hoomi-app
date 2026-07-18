import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../l10n/app_localizations.dart';

/// Color-coded category pill using the D-01 hardcoded category-to-color map.
///
/// Renders a rounded container with a 15% opacity tinted background and
/// a strong label using the category's brand color.
class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = _categoryColor(category, isDark);
    final labelText = _localizedLabel(category, l10n);

    return Semantics(
      label: labelText,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.25 : 0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.4 : 0.2),
            width: 1,
          ),
        ),
        child: Text(
          labelText,
          style: typo.labelStrong.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}

/// Returns the Material color for a given subscription category.
Color _categoryColor(String category, bool isDark) {
  switch (category.toLowerCase()) {
    case 'streaming':
      return isDark ? Colors.purpleAccent : Colors.purple;
    case 'software':
      return isDark ? Colors.blueAccent : Colors.blue;
    case 'utilities':
      return isDark ? Colors.greenAccent : Colors.green;
    case 'insurance':
      return isDark ? Colors.orangeAccent : Colors.orange;
    case 'fitness':
      return isDark ? Colors.redAccent : Colors.red;
    default:
      return isDark ? Colors.grey.shade400 : Colors.grey.shade700;
  }
}

String _localizedLabel(String category, AppLocalizations l10n) {
  return switch (category.toLowerCase()) {
    'streaming' => l10n.subTrackerCategoryStreaming,
    'software' => l10n.subTrackerCategorySoftware,
    'utilities' => l10n.subTrackerCategoryUtilities,
    'insurance' => l10n.subTrackerCategoryInsurance,
    'fitness' => l10n.subTrackerCategoryFitness,
    'other' => l10n.subTrackerCategoryOther,
    _ => l10n.subTrackerCategoryOther,
  };
}
