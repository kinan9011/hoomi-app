import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import 'quick_create_sheet.dart';

/// Permission-gated FAB for quick creation of items, locations, tags, pantry
/// entries, shopping lists, and recipes. Hidden entirely when the user has no
/// create permissions.
class QuickCreateFab extends ConsumerWidget {
  const QuickCreateFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();

    final flags = _resolvePermissions(user);

    if (!_anyTrue(flags)) return const SizedBox.shrink();

    return FloatingActionButton(
      heroTag: null,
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
      builder: (_) => QuickCreateSheet(
        canItems: flags.canItems,
        canLocations: flags.canLocations,
        canTags: flags.canTags,
        canPantryFood: flags.canPantryFood,
        canPantrySupplies: flags.canPantrySupplies,
        canShopping: flags.canShopping,
        canRecipes: flags.canRecipes,
      ),
    );
  }

  /// Opens the quick-create sheet programmatically (e.g. from keyboard shortcut).
  static void show(BuildContext context, WidgetRef ref) {
    final user = ref.read(authControllerProvider).user;
    if (user == null) return;

    final flags = _resolvePermissions(user);
    if (!_anyTrue(flags)) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => QuickCreateSheet(
        canItems: flags.canItems,
        canLocations: flags.canLocations,
        canTags: flags.canTags,
        canPantryFood: flags.canPantryFood,
        canPantrySupplies: flags.canPantrySupplies,
        canShopping: flags.canShopping,
        canRecipes: flags.canRecipes,
      ),
    );
  }

  static _CreateFlags _resolvePermissions(AuthUser user) {
    return _CreateFlags(
      canItems: user.can('items:write'),
      canLocations: user.can('locations:write'),
      canTags: user.can('tags:write'),
      // No granular permission strings exist for pantry/supplies/shopping/recipes
      // write yet — backend enforces on the create endpoints themselves.
      // Ponytail: show affordances unconditionally; tighten when permission
      // strings land.
      canPantryFood: true,
      canPantrySupplies: true,
      canShopping: true,
      canRecipes: true,
    );
  }

  static bool _anyTrue(_CreateFlags f) =>
      f.canItems ||
      f.canLocations ||
      f.canTags ||
      f.canPantryFood ||
      f.canPantrySupplies ||
      f.canShopping ||
      f.canRecipes;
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
  });

  final bool canItems;
  final bool canLocations;
  final bool canTags;
  final bool canPantryFood;
  final bool canPantrySupplies;
  final bool canShopping;
  final bool canRecipes;
}
