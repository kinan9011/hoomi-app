import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/section_header.dart';
import '../../models/food_models.dart';
import 'food_item_card.dart';

class FoodRecentItemsSection extends StatelessWidget {
  const FoodRecentItemsSection({
    super.key,
    required this.items,
    required this.onSeeAll,
    required this.onOpenItem,
  });

  final List<FoodItemOut> items;
  final VoidCallback onSeeAll;
  final ValueChanged<String> onOpenItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          label: l10n.foodRecentItems,
          actionLabel: l10n.foodSeeAll,
          onAction: onSeeAll,
        ),
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
            child: Center(
              child: Text(
                l10n.foodItemsEmpty,
                style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ),
          )
        else
          Column(
            children: [
              for (var i = 0; i < items.take(5).length; i++) ...[
                if (i > 0)
                  Divider(height: 1, color: colors.hairlineSoft),
                FoodItemCard(
                  item: items[i],
                  onTap: () => onOpenItem(items[i].id),
                ),
              ],
            ],
          ),
      ],
    );
  }
}
