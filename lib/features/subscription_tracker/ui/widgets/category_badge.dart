import 'package:flutter/material.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../core/theme/hoomi_colors.dart';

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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = _categoryColor(category, isDark, colors);
    final labelText = _localizedLabel(category, l10n);

    return Semantics(
      label: labelText,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.20 : 0.12),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.3 : 0.2),
            width: 1,
          ),
        ),
        child: Text(
          labelText,
          style: typo.labelStrong.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}

/// Returns the color for a given subscription category.
Color _categoryColor(String category, bool isDark, HoomiColors colors) {
  switch (category.toLowerCase()) {
    case 'streaming':
      return isDark ? const Color(0xFFE040FB) : const Color(0xFF9C27B0);
    case 'software':
      return isDark ? const Color(0xFF448AFF) : const Color(0xFF2196F3);
    case 'utilities':
      return isDark ? const Color(0xFF69F0AE) : const Color(0xFF4CAF50);
    case 'insurance':
      return isDark ? const Color(0xFFFFAB40) : const Color(0xFFFF9800);
    case 'fitness':
      return isDark ? const Color(0xFFFF5252) : const Color(0xFFF44336);
    default:
      return colors.inkSoft;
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
