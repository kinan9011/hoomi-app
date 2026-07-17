import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';

class ShoppingStoreCard extends StatelessWidget {
  const ShoppingStoreCard({super.key, required this.store, this.onTap});
  final StoreOut store;
  final VoidCallback? onTap;

  Color _parseHex(String hex) {
    final cleaned = hex.replaceAll('#', '');
    if (cleaned.length == 6 || cleaned.length == 8) {
      final val = int.tryParse(cleaned, radix: 16);
      if (val != null) {
        return Color(cleaned.length == 6 ? val + 0xFF000000 : val);
      }
    }
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final baseColor = _parseHex(store.color);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: baseColor.withValues(alpha: 0.08),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.md),
        side: BorderSide(color: baseColor.withValues(alpha: 0.2)),
      ),
      child: InkWell(
        onTap: onTap,
        hoverColor: baseColor.withValues(alpha: 0.15),
        highlightColor: baseColor.withValues(alpha: 0.2),
        splashColor: baseColor.withValues(alpha: 0.25),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: baseColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    Icons.storefront_outlined,
                    color: baseColor,
                    size: 24,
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
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colors.ink,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (store.address.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: colors.inkMuted,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              store.address,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.inkMuted,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                  border: Border.all(color: colors.hairlineSoft),
                ),
                child: Text(
                  l10n.shoppingStoreAislesCount(store.aisles.length),
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Icon(Icons.chevron_right, color: colors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }
}
