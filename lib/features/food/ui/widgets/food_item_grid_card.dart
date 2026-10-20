import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';
import 'food_item_visuals.dart';

/// Pantry grid tile on a glass card: thumb and menu on top, then name,
/// category, quantity, location and the expiry pill.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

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
          padding: const EdgeInsets.all(14),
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
                    icon: Icons.more_horiz_rounded,
                    onMarkConsumed: onMarkConsumed,
                    onDelete: onDelete,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(
                  context,
                  16,
                  weight: FontWeight.w800,
                  height: 1.18,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                item.category?.name ?? l10n.foodNoCategory,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 13.5, color: g.inkSoft),
              ),
              const Spacer(),
              FoodMetaLine(
                icon: Icons.inventory_2_outlined,
                label: foodQuantityLabel(context, item),
              ),
              const SizedBox(height: 4),
              FoodMetaLine(
                icon: Icons.place_outlined,
                label: item.location?.name ?? l10n.foodDetailNoLocation,
              ),
              const SizedBox(height: 10),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FoodExpiryBadge(expiryDate: item.expiryDate),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
