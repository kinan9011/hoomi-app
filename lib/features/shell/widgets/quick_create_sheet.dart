import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// Bottom sheet with up to 3 quick-create options, gated by permission booleans.
class QuickCreateSheet extends StatelessWidget {
  const QuickCreateSheet({
    super.key,
    required this.canItems,
    required this.canLocations,
    required this.canTags,
  });

  final bool canItems;
  final bool canLocations;
  final bool canTags;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: HoomiSpacing.sm),
          Container(
            width: 32,
            height: 4,
            decoration: BoxDecoration(
              color: colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.quickCreateTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (canItems)
            ListTile(
              leading: Icon(
                Icons.inventory_2_outlined,
                color: colorScheme.primary,
              ),
              title: Text(l10n.quickCreateItem),
              onTap: () {
                Navigator.of(context).pop();
                context.go(AppRoutes.itemsNew);
              },
            ),
          if (canLocations)
            ListTile(
              leading: Icon(
                Icons.location_on_outlined,
                color: colorScheme.primary,
              ),
              title: Text(l10n.quickCreateLocation),
              onTap: () {
                Navigator.of(context).pop();
                context.go(AppRoutes.locations);
              },
            ),
          if (canTags)
            ListTile(
              leading: Icon(
                Icons.label_outlined,
                color: colorScheme.primary,
              ),
              title: Text(l10n.quickCreateTag),
              onTap: () {
                Navigator.of(context).pop();
                context.go(AppRoutes.locations);
              },
            ),
          const SizedBox(height: HoomiSpacing.sm),
        ],
      ),
    );
  }
}
