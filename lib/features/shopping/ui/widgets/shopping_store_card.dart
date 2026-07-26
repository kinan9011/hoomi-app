import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

class ShoppingStoreCard extends StatelessWidget {
  const ShoppingStoreCard({super.key, required this.store, this.onTap});

  final StoreOut store;
  final VoidCallback? onTap;

  Color _parseHex(String hex, Color fallback) {
    final cleaned = hex.replaceAll('#', '');
    if (cleaned.length == 6 || cleaned.length == 8) {
      final value = int.tryParse(cleaned, radix: 16);
      if (value != null) {
        return Color(cleaned.length == 6 ? value + 0xFF000000 : value);
      }
    }
    return fallback;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final baseColor = _parseHex(store.color, theme.colorScheme.primary);

    return Semantics(
      button: onTap != null,
      label: l10n.shoppingStoreCardSemantics(
        store.name,
        store.aisles.length,
      ),
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: baseColor.withValues(alpha: 0.08),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: baseColor.withValues(alpha: 0.22)),
        ),
        child: InkWell(
          onTap: onTap,
          hoverColor: baseColor.withValues(alpha: 0.14),
          focusColor: baseColor.withValues(alpha: 0.18),
          child: ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: baseColor.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.storefront_outlined,
                      color: baseColor,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          store.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.ink,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (store.address.isNotEmpty) ...[
                          const SizedBox(height: HoomiSpacing.xs),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 16,
                                color: colors.inkMuted,
                              ),
                              const SizedBox(width: HoomiSpacing.xs),
                              Expanded(
                                child: Text(
                                  store.address,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colors.inkMuted,
                                  ),
                                  maxLines: 2,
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
                  Text(
                    l10n.shoppingStoreAislesCount(store.aisles.length),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.inkMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Icon(shoppingForwardIcon(context), color: colors.inkMuted),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}