import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import 'quick_create_sheet.dart';

/// Permission- and module-gated FAB for quick creation across every module
/// that has one. Hidden entirely when the user has no create permissions.
class QuickCreateFab extends ConsumerWidget {
  const QuickCreateFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();

    final usable = ref.watch(usableModulesProvider);
    final flags = _resolvePermissions(user, usable);

    if (!_anyTrue(flags)) return const SizedBox.shrink();

    return FloatingActionButton(
      heroTag: null,
      tooltip: AppLocalizations.of(context)!.quickCreateTitle,
      onPressed: () => _showQuickCreate(context, flags),
      child: const Icon(Icons.add),
    );
  }

  void _showQuickCreate(BuildContext context, _CreateFlags flags) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => flags.toSheet(),
    );
  }

  /// Opens the quick-create sheet programmatically (e.g. from keyboard shortcut).
  static void show(BuildContext context, WidgetRef ref) {
    final user = ref.read(authControllerProvider).user;
    if (user == null) return;

    final usable = ref.read(usableModulesProvider);
    final flags = _resolvePermissions(user, usable);
    if (!_anyTrue(flags)) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => flags.toSheet(),
    );
  }

  static _CreateFlags _resolvePermissions(AuthUser user, Set<String> usable) {
    return _CreateFlags(
      canItems: user.can('items:write'),
      canLocations: user.can('locations:write'),
      canTags: user.can('tags:write'),
      // No granular permission strings exist for pantry/supplies/shopping/recipes
      // write yet — backend enforces on the create endpoints themselves.
      // Ponytail: show affordances unconditionally (module-gated only);
      // tighten when permission strings land.
      canPantryFood: usable.contains(HoomiModule.food.id),
      canPantrySupplies: usable.contains(HoomiModule.supplies.id),
      canShopping: usable.contains(HoomiModule.shopping.id),
      canRecipes: usable.contains(HoomiModule.recipes.id),
      canWardrobe: usable.contains(HoomiModule.wardrobe.id),
      canExpenses: usable.contains(HoomiModule.expenses.id),
      canSubscriptionTracker: usable.contains(
        HoomiModule.subscriptionTracker.id,
      ),
      canPrinting: usable.contains(HoomiModule.printing.id),
      canUtilities: usable.contains(HoomiModule.utilities.id),
    );
  }

  static bool _anyTrue(_CreateFlags f) =>
      f.canItems ||
      f.canLocations ||
      f.canTags ||
      f.canPantryFood ||
      f.canPantrySupplies ||
      f.canShopping ||
      f.canRecipes ||
      f.canWardrobe ||
      f.canExpenses ||
      f.canSubscriptionTracker ||
      f.canPrinting ||
      f.canUtilities;
}

class _CreateFlags {
  const _CreateFlags({
    required this.canItems,
    required this.canLocations,
    required this.canTags,
    required this.canPantryFood,
    required this.canPantrySupplies,
    required this.canShopping,
    required this.canRecipes,
    required this.canWardrobe,
    required this.canExpenses,
    required this.canSubscriptionTracker,
    required this.canPrinting,
    required this.canUtilities,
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

  QuickCreateSheet toSheet() => QuickCreateSheet(
    canItems: canItems,
    canLocations: canLocations,
    canTags: canTags,
    canPantryFood: canPantryFood,
    canPantrySupplies: canPantrySupplies,
    canShopping: canShopping,
    canRecipes: canRecipes,
    canWardrobe: canWardrobe,
    canExpenses: canExpenses,
    canSubscriptionTracker: canSubscriptionTracker,
    canPrinting: canPrinting,
    canUtilities: canUtilities,
  );
}
