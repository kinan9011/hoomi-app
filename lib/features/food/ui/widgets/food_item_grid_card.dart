import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

class FoodItemGridCard extends StatelessWidget {
  const FoodItemGridCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
    this.isBusy = false,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback onMarkConsumed;
  final VoidCallback onDelete;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final expiry = FoodExpiryInfo.of(context, item.expiryDate);
    final palette = expiry.containerColors(colorScheme);

    return Semantics(
      button: true,
      label: foodItemSemanticsLabel(context, item),
      child: AnimatedOpacity(
        opacity: isBusy ? 0.62 : 1,
        duration: const Duration(milliseconds: 180),
        child: Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: colorScheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            side: BorderSide(
              color: expiry.isExpired
                  ? colorScheme.error.withValues(alpha: 0.55)
                  : colorScheme.outlineVariant,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isBusy ? null : onTap,
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      FoodItemAvatar(item: item, size: 48),
                      const Spacer(),
                      FoodItemActionsMenu(
                        isBusy: isBusy,
                        icon: Icons.more_horiz,
                        onMarkConsumed: onMarkConsumed,
                        onDelete: onDelete,
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    item.category?.name ?? l10n.foodNoCategory,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  FoodMetaLine(
                    icon: Icons.inventory_2_outlined,
                    label: foodQuantityLabel(context, item),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  FoodMetaLine(
                    icon: Icons.place_outlined,
                    label: item.location?.name ?? l10n.foodDetailNoLocation,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: HoomiSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: palette.background,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusXs,
                      ),
                    ),
                    child: FoodMetaLine(
                      icon: expiry.icon,
                      label: expiry.label,
                      color: palette.foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
