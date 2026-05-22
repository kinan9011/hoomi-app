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
    final color = _categoryColor(category);

    return Semantics(
      label: 'Category: $category',
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
        child: Text(
          _localizedLabel(category, l10n),
          style: typo.labelStrong.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    );
  }
}

/// Returns the Material color for a given subscription category.
///
/// D-01 map: streaming=purple, software=blue, utilities=green,
/// insurance=orange, fitness=red, default=grey.
Color _categoryColor(String category) {
  return switch (category.toLowerCase()) {
    'streaming' => Colors.purple,
    'software' => Colors.blue,
    'utilities' => Colors.green,
    'insurance' => Colors.orange,
    'fitness' => Colors.red,
    _ => Colors.grey,
  };
}

String _localizedLabel(String category, AppLocalizations l10n) {
  if (category.isEmpty) return 'Other';
  return '${category[0].toUpperCase()}${category.substring(1)}';
}
