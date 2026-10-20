import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_store_card.dart' show shoppingStoreColor;

/// Hero of the store detail: a glass card washed in the store colour with the
/// storefront thumb, name, aisle count, address and notes.
class ShoppingStoreHeaderCard extends StatelessWidget {
  const ShoppingStoreHeaderCard({
    super.key,
    required this.store,
    this.aisleCount,
    this.showTitle = true,
  });

  final StoreOut store;
  final int? aisleCount;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final count = aisleCount ?? store.aisles.length;
    final hue = HoomiColors.hueOf(
      shoppingStoreColor(store, HoomiColors.oklch(0.66, 0.16, 25)),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: GlassCard(
        tintHue: hue,
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HThumb(icon: Icons.storefront_rounded, hue: hue, size: 64),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showTitle) ...[
                    Semantics(
                      header: true,
                      child: Text(
                        store.name,
                        style: hText(
                          context,
                          24,
                          weight: FontWeight.w800,
                          height: 1.15,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  HPill(
                    label: l10n.shoppingAislesCount(count),
                    icon: Icons.view_agenda_outlined,
                  ),
                  if (store.address.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(top: 1),
                          child: Icon(
                            Icons.location_on_outlined,
                            size: 18,
                            color: g.inkMuted,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            store.address,
                            style: hText(context, 14.5, color: g.inkSoft),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (store.description.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      store.description,
                      style: hText(context, 15, color: g.inkSoft),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
