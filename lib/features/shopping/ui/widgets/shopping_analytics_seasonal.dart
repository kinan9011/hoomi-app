import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final formatters = ShoppingAnalyticsFormatters.of(context);
    final lastBought = item.lastBought == null
        ? l10n.shoppingAnalyticsLastBoughtUnknown
        : l10n.shoppingAnalyticsLastBoughtOn(formatters.date(item.lastBought!));
    final yearsBought = l10n.shoppingAnalyticsYearsBought(item.yearsBought);

    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: g.field,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: g.hair),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HThumb(
              icon: Icons.eco_outlined,
              hue: HoomiModule.shopping.hue,
              size: 40,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 15.5, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.shoppingAnalyticsSeasonalHistory(
                      lastBought,
                      yearsBought,
                    ),
                    style: hText(context, 13.5, color: g.inkSoft),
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
