import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';
import 'category_badge.dart';
import 'subscription_list_enums.dart';

/// Per-category monthly spend as labelled progress bars, largest first.
///
/// The backend sends one row per (category, currency); each row shows its
/// own currency and its bar is scaled against the largest row of that
/// currency (amounts in different currencies are not comparable).
class SpendBreakdownChart extends StatelessWidget {
  const SpendBreakdownChart({super.key, required this.breakdown});

  final List<CategoryTotal> breakdown;

  @override
  Widget build(BuildContext context) {
    if (breakdown.isEmpty) return const SizedBox.shrink();

    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;

    final sorted = [
      for (final row in breakdown)
        if (row.monthlyTotal > 0) row,
    ]..sort((a, b) => b.monthlyTotal.compareTo(a.monthlyTotal));
    if (sorted.isEmpty) return const SizedBox.shrink();
    final maxByCurrency = <String, double>{};
    for (final row in sorted) {
      maxByCurrency.putIfAbsent(row.currency, () => row.monthlyTotal);
    }

    String amountText(CategoryTotal row) => row.currency.isEmpty
        ? formatSubscriptionNumber(context, row.monthlyTotal)
        : formatSubscriptionMoney(context, row.monthlyTotal, row.currency);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sorted.length; i++) ...[
          if (i > 0) const SizedBox(height: HoomiSpacing.md),
          Semantics(
            container: true,
            label: l10n.subTrackerCategorySpendSemantics(
              subscriptionCategoryLabel(l10n, sorted[i].category),
              amountText(sorted[i]),
            ),
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Wrap (not Row) so a long label and amount stack on narrow
                // widths instead of squeezing the badge.
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    CategoryBadge(category: sorted[i].category),
                    Text(
                      amountText(sorted[i]),
                      maxLines: 1,
                      softWrap: false,
                      style: typo.valueFigure.copyWith(
                        color: colors.ink,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                  child: LinearProgressIndicator(
                    value:
                        (sorted[i].monthlyTotal /
                                maxByCurrency[sorted[i].currency]!)
                            .clamp(0.0, 1.0),
                    minHeight: 8,
                    backgroundColor: colors.surfaceAlt,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      subscriptionCategoryColor(sorted[i].category, colors),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
