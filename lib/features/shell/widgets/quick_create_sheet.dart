import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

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
                color: colors.hairlineSoft,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.quickCreateTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                if (canItems)
                  Expanded(
                    child: _QuickCell(
                      icon: Icons.inventory_2_outlined,
                      label: l10n.quickCreateItem,
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(AppRoutes.itemsNew);
                      },
                    ),
                  ),
                if (canLocations)
                  Expanded(
                    child: _QuickCell(
                      icon: Icons.location_on_outlined,
                      label: l10n.quickCreateLocation,
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(AppRoutes.locations);
                      },
                    ),
                  ),
                if (canTags)
                  Expanded(
                    child: _QuickCell(
                      icon: Icons.label_outlined,
                      label: l10n.quickCreateTag,
                      onTap: () {
                        Navigator.of(context).pop();
                        context.go(AppRoutes.locations);
                      },
                    ),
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
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return InkWell(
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
                color: colors.accentSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: colors.accent, size: 24),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
