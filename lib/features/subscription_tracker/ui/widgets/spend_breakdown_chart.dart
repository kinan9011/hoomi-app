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
/// proportional to the maximum category spend in [breakdown]. If [breakdown]
/// is empty, renders [SizedBox.shrink()].
///
/// Note: intentionally does NOT use fl_chart per UI-SPEC D-01.
class SpendBreakdownChart extends StatelessWidget {
  const SpendBreakdownChart({super.key, required this.breakdown});

  final List<CategoryTotal> breakdown;

  @override
  Widget build(BuildContext context) {
    // T-65-03: guard empty list to avoid division-by-zero
    if (breakdown.isEmpty) return const SizedBox.shrink();

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final currencyFmt = NumberFormat.currency(symbol: '', decimalDigits: 2);

    // Sort descending by monthlyTotal
    final sorted = [...breakdown]
      ..sort((a, b) => b.monthlyTotal.compareTo(a.monthlyTotal));

    // T-65-03: guard zero maxAmount
    final maxAmount = sorted.first.monthlyTotal;
    if (maxAmount <= 0) return const SizedBox.shrink();

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final entry in sorted) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CategoryBadge(category: entry.category),
                  Text(
                    currencyFmt.format(entry.monthlyTotal),
                    style: typo.valueFigure.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Semantics(
                label:
                    '${entry.category}: ${currencyFmt.format(entry.monthlyTotal)}',
                child: LinearProgressIndicator(
                  // T-65-03: clamp value 0.0–1.0
                  value: (entry.monthlyTotal / maxAmount).clamp(0.0, 1.0),
                  minHeight: HoomiSpacing.xs,
                  backgroundColor: colors.surfaceAlt,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _categoryColor(entry.category),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
            ],
          ],
        ),
      ),
    );
  }
}

/// Returns the Material color for a given subscription category.
///
/// Mirrors the D-01 map in [CategoryBadge._categoryColor].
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
