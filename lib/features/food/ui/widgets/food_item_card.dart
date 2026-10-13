import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

class FoodItemCard extends StatelessWidget {
  const FoodItemCard({
    super.key,
    required this.item,
    required this.onTap,
    this.onMarkConsumed,
    this.onDelete,
    this.isBusy = false,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback? onMarkConsumed;
  final VoidCallback? onDelete;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final hasActions = onMarkConsumed != null || onDelete != null;
    final quantity = FoodMetaLine(
      icon: Icons.inventory_2_outlined,
      label: foodQuantityLabel(context, item),
    );
    final location = FoodMetaLine(
      icon: Icons.place_outlined,
      label: item.location?.name ?? l10n.foodDetailNoLocation,
    );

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
            side: BorderSide(color: colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isBusy ? null : onTap,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                hasActions || isBusy ? HoomiSpacing.xs : HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Narrow cards (phones, 2x text) stack the meta lines and
                  // shrink the avatar so the text column keeps its width.
                  final compact = constraints.maxWidth < 430;
                  final avatarSize = compact ? 44.0 : 52.0;
                  final menu = hasActions || isBusy
                      ? FoodItemActionsMenu(
                          isBusy: isBusy,
                          onMarkConsumed: onMarkConsumed,
                          onDelete: onDelete,
                        )
                      : null;
                  final stacked = foodCardShouldStack(
                    context,
                    constraints.maxWidth -
                        avatarSize -
                        HoomiSpacing.md -
                        (menu == null ? 0 : 56),
                  );
                  final name = Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  );
                  final details = <Widget>[
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      item.category?.name ?? l10n.foodNoCategory,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    if (compact) ...<Widget>[
                      quantity,
                      const SizedBox(height: HoomiSpacing.xs),
                      location,
                    ] else
                      Row(
                        children: <Widget>[
                          Expanded(child: quantity),
                          const SizedBox(width: HoomiSpacing.md),
                          Expanded(child: location),
                        ],
                      ),
                    const SizedBox(height: HoomiSpacing.sm),
                    FoodExpiryBadge(expiryDate: item.expiryDate),
                  ];

                  if (stacked) {
                    // Phone width + large text: avatar and menu on top, the
                    // name gets the full card width.
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            FoodItemAvatar(item: item, size: 40),
                            const Spacer(),
                            ?menu,
                          ],
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        name,
                        ...details,
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      FoodItemAvatar(item: item, size: avatarSize),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      end: HoomiSpacing.sm,
                                    ),
                                    child: name,
                                  ),
                                ),
                                ?menu,
                              ],
                            ),
                            ...details,
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
