import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../auth/auth_controller.dart';
import 'quick_create_sheet.dart';

/// Permission-gated FAB for quick creation of items, locations, or tags.
/// Hidden entirely when the user has no create permissions.
class QuickCreateFab extends ConsumerWidget {
  const QuickCreateFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();

    final canItems = user.can('items:write');
    final canLocations = user.can('locations:write');
    final canTags = user.can('tags:write');

    if (!canItems && !canLocations && !canTags) {
      return const SizedBox.shrink();
    }

    return FloatingActionButton(
      onPressed: () => _showQuickCreate(
        context,
        canItems: canItems,
        canLocations: canLocations,
        canTags: canTags,
      ),
      child: const Icon(Icons.add),
    );
  }

  void _showQuickCreate(
    BuildContext context, {
    required bool canItems,
    required bool canLocations,
    required bool canTags,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => QuickCreateSheet(
        canItems: canItems,
        canLocations: canLocations,
        canTags: canTags,
      ),
    );
  }

  /// Opens the quick-create sheet programmatically (e.g. from keyboard shortcut).
  static void show(BuildContext context, WidgetRef ref) {
    final user = ref.read(authControllerProvider).user;
    if (user == null) return;

    final canItems = user.can('items:write');
    final canLocations = user.can('locations:write');
    final canTags = user.can('tags:write');

    if (!canItems && !canLocations && !canTags) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => QuickCreateSheet(
        canItems: canItems,
        canLocations: canLocations,
        canTags: canTags,
      ),
    );
  }
}
