import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// Bottom sheet with up to 7 quick-create options, gated by permission booleans.
class QuickCreateSheet extends StatelessWidget {
  const QuickCreateSheet({
    super.key,
    required this.canItems,
    required this.canLocations,
    required this.canTags,
    this.canPantryFood = false,
    this.canPantrySupplies = false,
    this.canShopping = false,
    this.canRecipes = false,
  });

  final bool canItems;
  final bool canLocations;
  final bool canTags;
  final bool canPantryFood;
  final bool canPantrySupplies;
  final bool canShopping;
  final bool canRecipes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: colors?.hairlineSoft ?? Theme.of(context).dividerColor,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.quickCreateTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Wrap(
              spacing: HoomiSpacing.md,
              runSpacing: HoomiSpacing.md,
              alignment: WrapAlignment.center,
              children: [
                if (canItems)
                  _QuickCell(
                    icon: Icons.inventory_2_outlined,
                    label: l10n.quickCreateItem,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.itemsNew_);
                    },
                  ),
                if (canLocations)
                  _QuickCell(
                    icon: Icons.location_on_outlined,
                    label: l10n.quickCreateLocation,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.go('${Routes.locations_}?create=1');
                    },
                  ),
                if (canTags)
                  _QuickCell(
                    icon: Icons.label_outlined,
                    label: l10n.quickCreateTag,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push('${Routes.tags_}?create=1');
                    },
                  ),
                if (canPantryFood)
                  _QuickCell(
                    icon: Icons.set_meal_outlined,
                    label: l10n.quickCreatePantryFood,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.pantryFoodNew_);
                    },
                  ),
                if (canPantrySupplies)
                  _QuickCell(
                    icon: Icons.local_drink_outlined,
                    label: l10n.quickCreatePantrySupplies,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.pantrySuppliesNew_);
                    },
                  ),
                if (canShopping)
                  _QuickCell(
                    icon: Icons.shopping_cart_outlined,
                    label: l10n.quickCreateShoppingList,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.shoppingNew_);
                    },
                  ),
                if (canRecipes)
                  _QuickCell(
                    icon: Icons.menu_book_outlined,
                    label: l10n.quickCreateRecipe,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.recipesNew_);
                    },
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
          ],
        ),
      ),
    );
  }
}

class _QuickCell extends StatelessWidget {
  const _QuickCell({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>();
    final accent = colors?.accent ?? Theme.of(context).colorScheme.primary;
    final accentSoft =
        colors?.accentSoft ?? Theme.of(context).colorScheme.primaryContainer;
    final ink = colors?.ink ?? Theme.of(context).colorScheme.onSurface;

    return SizedBox(
      width: 80,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: accentSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: accent, size: 24),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: ink,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
