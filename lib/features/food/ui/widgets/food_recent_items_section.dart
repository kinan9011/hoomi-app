import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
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
            child: EmptyStateView(
              icon: Icons.inventory_2_outlined,
              title: l10n.foodItemsEmpty,
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, item) in items.take(5).indexed) ...[
                // Cards are already outlined; spacing reads cleaner than
                // a divider between two borders.
                if (index > 0) const SizedBox(height: HoomiSpacing.sm),
                FoodItemCard(item: item, onTap: () => onOpenItem(item.id)),
              ],
            ],
          ),
      ],
    );
  }
}
