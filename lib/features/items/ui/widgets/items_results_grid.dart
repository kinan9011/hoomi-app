import 'package:flutter/material.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/item_models.dart';
import 'item_card.dart';

class ItemsResultsGrid extends StatelessWidget {
  const ItemsResultsGrid({
    super.key,
    required this.items,
    required this.selectedItemIds,
    required this.isSelectionMode,
    required this.onLongPressItem,
    required this.onTapSelectedItem,
    required this.onOpenItem,
  });

  final List<ItemSummary> items;
  final Set<String> selectedItemIds;
  final bool isSelectionMode;
  final ValueChanged<String> onLongPressItem;
  final ValueChanged<String> onTapSelectedItem;
  final ValueChanged<String> onOpenItem;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final breakpoint = constraints.breakpoint;
        if (breakpoint == LayoutBreakpoint.compact) {
          return Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(height: HoomiSpacing.md),
                ItemCard(
                  item: items[i],
                  isSelected: selectedItemIds.contains(items[i].id),
                  isSelectionMode: isSelectionMode,
                  onLongPress: () => onLongPressItem(items[i].id),
                  onTap: isSelectionMode
                      ? () => onTapSelectedItem(items[i].id)
                      : () => onOpenItem(items[i].id),
                ),
              ],
            ],
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 320,
            mainAxisSpacing: HoomiSpacing.md,
            crossAxisSpacing: HoomiSpacing.md,
            childAspectRatio: 1.08,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return ItemCard(
              item: item,
              isSelected: selectedItemIds.contains(item.id),
              isSelectionMode: isSelectionMode,
              onLongPress: () => onLongPressItem(item.id),
              onTap: isSelectionMode
                  ? () => onTapSelectedItem(item.id)
                  : () => onOpenItem(item.id),
            );
          },
        );
      },
    );
  }
}
