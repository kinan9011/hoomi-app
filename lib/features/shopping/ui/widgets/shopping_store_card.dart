import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

/// Store accent color; [fallback] when the store has none (the backend
/// default is an empty string).
Color shoppingStoreColor(StoreOut store, Color fallback) =>
    store.color.trim().isEmpty ? fallback : hexStringToColor(store.color);

/// Store tile (List pattern): a glass card washed in the store colour with a
/// tinted storefront thumb, name, address and aisle count.
class ShoppingStoreCard extends StatelessWidget {
  const ShoppingStoreCard({super.key, required this.store, this.onTap});

  final StoreOut store;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final hue = HoomiColors.hueOf(
      shoppingStoreColor(store, HoomiColors.oklch(0.66, 0.16, 25)),
    );

    return Semantics(
      button: onTap != null,
      label: l10n.shoppingStoreCardSemantics(store.name, store.aisles.length),
      child: GlassCard(
        tintHue: hue,
        onTap: onTap,
        padding: const EdgeInsets.all(14),
        child: ExcludeSemantics(
          child: Row(
            children: [
              HThumb(icon: Icons.storefront_rounded, hue: hue, size: 50),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      store.name,
                      style: hText(context, 16, weight: FontWeight.w800),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (store.address.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsetsDirectional.only(top: 1),
                            child: Icon(
                              Icons.location_on_outlined,
                              size: 16,
                              color: g.inkMuted,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              store.address,
                              style: hText(context, 14, color: g.inkSoft),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    // Below the name, not trailing: a trailing label
                    // squeezed the name to nothing at large text scales.
                    const SizedBox(height: 6),
                    HPill(
                      label: l10n.shoppingStoreAislesCount(store.aisles.length),
                      icon: Icons.view_agenda_outlined,
                    ),
                  ],
                ),
              ),
              if (onTap != null) ...[
                const SizedBox(width: 6),
                Icon(shoppingForwardIcon(context), color: g.inkMuted),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
