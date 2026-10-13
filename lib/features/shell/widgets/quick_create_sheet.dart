import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/ui/widgets/utilities_meter_picker_sheet.dart';
import '../../utilities/ui/widgets/utilities_reading_form_sheet.dart';

/// Bottom sheet with quick-create options, gated by permission booleans and
/// (for optional modules) `usableModulesProvider` (via [QuickCreateFab]).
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
    this.canWardrobe = false,
    this.canExpenses = false,
    this.canSubscriptionTracker = false,
    this.canPrinting = false,
    this.canUtilities = false,
  });

  final bool canItems;
  final bool canLocations;
  final bool canTags;
  final bool canPantryFood;
  final bool canPantrySupplies;
  final bool canShopping;
  final bool canRecipes;
  final bool canWardrobe;
  final bool canExpenses;
  final bool canSubscriptionTracker;
  final bool canPrinting;
  final bool canUtilities;

  /// [context] must outlive this sheet (pass the navigator's): the meter
  /// picker resolves after this sheet is gone, and a sheet context then
  /// reported unmounted, so the reading form never opened.
  static Future<void> _quickCreateMeterReading(BuildContext context) async {
    final meterId = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const UtilitiesMeterPickerSheet(),
    );
    if (meterId == null || !context.mounted) return;
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: UtilitiesReadingFormSheet(meterId: meterId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>();

    return SafeArea(
      child: SingleChildScrollView(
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
            _QuickGrid(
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
                if (canWardrobe)
                  _QuickCell(
                    icon: Icons.checkroom_outlined,
                    label: l10n.quickCreateWardrobeItem,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.wardrobeItemNew_);
                    },
                  ),
                if (canExpenses)
                  _QuickCell(
                    icon: Icons.receipt_long_outlined,
                    label: l10n.quickCreateTransaction,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.expensesTransactionCreate_);
                    },
                  ),
                if (canSubscriptionTracker)
                  _QuickCell(
                    icon: Icons.subscriptions_outlined,
                    label: l10n.quickCreateSubscription,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.subscriptionTrackerCreate_);
                    },
                  ),
                if (canPrinting)
                  _QuickCell(
                    icon: Icons.print_outlined,
                    label: l10n.quickCreateSpool,
                    onTap: () {
                      Navigator.of(context).pop();
                      context.push(Routes.printingCreate_);
                    },
                  ),
                if (canUtilities)
                  _QuickCell(
                    icon: Icons.speed_outlined,
                    label: l10n.quickCreateMeterReading,
                    onTap: () {
                      final navigator = Navigator.of(context);
                      navigator.pop();
                      _quickCreateMeterReading(navigator.context);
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

/// Lays cells out in equal columns sized off the available width and text
/// scale, so labels get a whole line ("Neuer Zählerstand") instead of being
/// squeezed into 80dp and broken one letter per line.
class _QuickGrid extends StatelessWidget {
  const _QuickGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = HoomiSpacing.sm;
        final columns = ((constraints.maxWidth + gap) / (160 * scale + gap))
            .floor()
            .clamp(1, 3);
        final cellWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children)
              SizedBox(width: cellWidth, child: child),
          ],
        );
      },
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
    final hairline =
        colors?.hairlineSoft ?? Theme.of(context).colorScheme.outlineVariant;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Ink(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          decoration: BoxDecoration(
            border: Border.all(color: hairline),
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: accentSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: accent, size: 20),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: ink,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
