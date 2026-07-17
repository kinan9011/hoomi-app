import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingStoreHeaderCard extends StatelessWidget {
  const ShoppingStoreHeaderCard({
    super.key,
    required this.store,
    this.aisleCount,
  });

  final StoreOut store;
  final int? aisleCount;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final count = aisleCount ?? store.aisles.length;
    final l10n = AppLocalizations.of(context)!;

    return Card(
      color: colors.surface,
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.hairline),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundColor: colors.surfaceAlt,
              child: Text(
                store.name.isNotEmpty ? store.name[0].toUpperCase() : '?',
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: colors.accentInk,
                ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: colors.ink,
                    ),
                  ),
                  if (count > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Row(
                        children: [
                          Icon(Icons.view_agenda_outlined, size: 14, color: colors.inkMuted),
                          const SizedBox(width: 4),
                          Text(
                            l10n.shoppingAislesCount(count),
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: colors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (store.address.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.location_on_outlined, size: 14, color: colors.inkMuted),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              store.address,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 13,
                                color: colors.inkMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

