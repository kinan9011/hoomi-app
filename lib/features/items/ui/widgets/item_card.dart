import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isSelectionMode,
    this.onLongPress,
    this.onTap,
  });

  final ItemSummary item;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currencyFormat = NumberFormat.simpleCurrency(locale: locale);
    final value = item.insuranceValue ?? item.purchasePrice;

    return Semantics(
      selected: isSelected,
      child: GestureDetector(
        onLongPress: onLongPress,
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(
              color: isSelected
                  ? theme.colorScheme.primary
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: HoomiCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ItemThumbnail(
                      hasImage:
                          item.thumbnailId != null || item.imageId != null,
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            item.location?.name ?? l10n.itemsNoLocation,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check_circle,
                        color: theme.colorScheme.primary,
                      ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.itemsQuantityValue(item.quantity),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  value == null
                      ? l10n.itemsNoValue
                      : l10n.totalValue(currencyFormat.format(value)),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  children: item.tags
                      .take(2)
                      .map((tag) => Chip(label: Text(tag.name)))
                      .toList(growable: false),
                ),
                if (item.tags.isEmpty)
                  Text(
                    l10n.itemsNoTags,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemThumbnail extends StatelessWidget {
  const _ItemThumbnail({required this.hasImage});

  final bool hasImage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Icon(hasImage ? Icons.photo_outlined : Icons.inventory_2_outlined),
    );
  }
}
