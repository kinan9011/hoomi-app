import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_analytics_common.dart';

/// Items usually bought this month in earlier years, laid out 1–3 per row.
class ShoppingAnalyticsSeasonalCard extends StatelessWidget {
  const ShoppingAnalyticsSeasonalCard({super.key, required this.result});

  final SeasonalResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ShoppingAnalyticsCard(
      child: result.suggestions.isEmpty
          ? ShoppingAnalyticsEmptyState(
              icon: Icons.auto_awesome_outlined,
              message: l10n.shoppingAnalyticsNoSeasonal,
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 840
                    ? 3
                    : constraints.maxWidth >= 520
                    ? 2
                    : 1;
                // Floor so float rounding never pushes the last tile of a row
                // onto the next one.
                final itemWidth =
                    ((constraints.maxWidth - HoomiSpacing.md * (columns - 1)) /
                            columns)
                        .floorToDouble();
                return Wrap(
                  spacing: HoomiSpacing.md,
                  runSpacing: HoomiSpacing.md,
                  children: [
                    for (final item in result.suggestions)
                      SizedBox(
                        width: itemWidth,
                        child: _SeasonalItemTile(item: item),
                      ),
                  ],
                );
              },
            ),
    );
  }
}

class _SeasonalItemTile extends StatelessWidget {
  const _SeasonalItemTile({required this.item});

  final SeasonalItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final formatters = ShoppingAnalyticsFormatters.of(context);
    final lastBought = item.lastBought == null
        ? l10n.shoppingAnalyticsLastBoughtUnknown
        : l10n.shoppingAnalyticsLastBoughtOn(formatters.date(item.lastBought!));
    final yearsBought = l10n.shoppingAnalyticsYearsBought(item.yearsBought);

    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.accentSoft,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          border: Border.all(color: colors.accent.withValues(alpha: 0.24)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.eco_outlined, color: colors.accent),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.shoppingAnalyticsSeasonalHistory(
                      lastBought,
                      yearsBought,
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
