import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../models/subscription_tracker_models.dart';
import 'category_badge.dart';

/// Per-category spend breakdown using [LinearProgressIndicator] rows.
///
/// Renders each [CategoryTotal] as a label row + progress bar. Bars are
/// proportional to the maximum category spend in [breakdown].
class SpendBreakdownChart extends StatelessWidget {
  const SpendBreakdownChart({super.key, required this.breakdown});

  final List<CategoryTotal> breakdown;

  @override
  Widget build(BuildContext context) {
    if (breakdown.isEmpty) return const SizedBox.shrink();

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final currencyFmt = NumberFormat.currency(symbol: '', decimalDigits: 2);

    final sorted = [...breakdown]
      ..sort((a, b) => b.monthlyTotal.compareTo(a.monthlyTotal));

    final maxAmount = sorted.first.monthlyTotal;
    if (maxAmount <= 0) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sorted.length; i++) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CategoryBadge(category: sorted[i].category),
              Text(
                currencyFmt.format(sorted[i].monthlyTotal),
                style: typo.valueFigure.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Semantics(
            label: '${sorted[i].category}: ${currencyFmt.format(sorted[i].monthlyTotal)}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.xl),
              child: LinearProgressIndicator(
                value: (sorted[i].monthlyTotal / maxAmount).clamp(0.0, 1.0),
                minHeight: 8, // A bit thicker for better appearance
                backgroundColor: colors.surfaceAlt,
                valueColor: AlwaysStoppedAnimation<Color>(
                  _categoryColor(sorted[i].category, colors),
                ),
              ),
            ),
          ),
          if (i < sorted.length - 1)
            const SizedBox(height: HoomiSpacing.md),
        ],
      ],
    );
  }
}

/// Returns the Material color for a given subscription category.
Color _categoryColor(String category, HoomiColors colors) {
  return switch (category.toLowerCase()) {
    'streaming' => const Color(0xFF9C27B0), // Purple
    'software' => const Color(0xFF2196F3),  // Blue
    'utilities' => const Color(0xFF4CAF50), // Green
    'insurance' => const Color(0xFFFF9800), // Orange
    'fitness' => const Color(0xFFF44336),   // Red
    _ => colors.inkSoft,
  };
}
