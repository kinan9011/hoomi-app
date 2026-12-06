import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

/// Pantry list row on a glass card: thumb, name, category, quantity and
/// location lines, expiry pill and the Mark consumed / Delete menu.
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
    final g = context.glass;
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
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 180),
        child: GlassCard(
          onTap: isBusy ? null : onTap,
          padding: EdgeInsetsDirectional.fromSTEB(
            14,
            14,
            hasActions || isBusy ? 4 : 14,
            14,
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
                    14 -
                    (menu == null ? 0 : 56),
              );
              final name = Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 16, weight: FontWeight.w700, height: 1.2),
              );
              final details = <Widget>[
                const SizedBox(height: 3),
                Text(
                  item.category?.name ?? l10n.foodNoCategory,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 13.5, color: g.inkSoft),
                ),
                const SizedBox(height: 8),
                if (compact) ...<Widget>[
                  quantity,
                  const SizedBox(height: 4),
                  location,
                ] else
                  Row(
                    children: <Widget>[
                      Expanded(child: quantity),
                      const SizedBox(width: 14),
                      Expanded(child: location),
                    ],
                  ),
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FoodExpiryBadge(expiryDate: item.expiryDate),
                ),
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
                    const SizedBox(height: 8),
                    name,
                    ...details,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  FoodItemAvatar(item: item, size: avatarSize),
                  const SizedBox(width: 14),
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
                                  end: 8,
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
    );
  }
}
