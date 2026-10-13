import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

/// Store accent color; [fallback] when the store has none (the backend
/// default is an empty string).
Color shoppingStoreColor(StoreOut store, Color fallback) =>
    store.color.trim().isEmpty ? fallback : hexStringToColor(store.color);

class ShoppingStoreCard extends StatelessWidget {
  const ShoppingStoreCard({super.key, required this.store, this.onTap});

  final StoreOut store;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final baseColor = shoppingStoreColor(store, colors.accent);

    return Semantics(
      button: onTap != null,
      label: l10n.shoppingStoreCardSemantics(store.name, store.aisles.length),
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
                    child: Icon(Icons.storefront_outlined, color: baseColor),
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
                        // Below the name, not trailing: a trailing label
                        // squeezed the name to nothing at large text scales.
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.shoppingStoreAislesCount(store.aisles.length),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.inkMuted,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (onTap != null) ...[
                    const SizedBox(width: HoomiSpacing.xs),
                    Icon(shoppingForwardIcon(context), color: colors.inkMuted),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
