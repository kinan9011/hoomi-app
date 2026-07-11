import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../models/printing_models.dart';

/// Tappable card displaying a filament's color swatch, name, type badge, and manufacturer.
///
/// Hex string is parsed defensively; falls back to [HoomiColors.info] on error.
class PrintingFilamentCard extends ConsumerWidget {
  const PrintingFilamentCard({
    super.key,
    required this.filament,
    required this.onTap,
  });

  final FilamentOut filament;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    // WR-01: Robust hex color parsing — handles no-# prefix, 6 and 8 char forms.
    Color swatchColor = colors.info;
    final firstColor = filament.colors.isNotEmpty ? filament.colors.first : '';
    if (firstColor.isNotEmpty) {
      final h = firstColor.trim().startsWith('#')
          ? firstColor.trim().substring(1)
          : firstColor.trim();
      if (h.length == 6 || h.length == 8) {
        try {
          swatchColor = Color(
              int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (e) {
          printLog('[PrintingFilamentCard] loading filament failed: $e');
        }
      }
    }

    final manufacturerName = filament.manufacturer?.name ?? '';
    final hasManufacturer = manufacturerName.isNotEmpty;

    return Semantics(
      label: '${filament.name}, ${filament.type}',
      child: HoomiCard(
        onTap: onTap,
        padding: EdgeInsets.all(density.cardPad),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: swatchColor,
              ),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    filament.name,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Row(
                    children: [
                      _typeBadge(filament.type, colors),
                      if (hasManufacturer) ...[
                        const SizedBox(width: HoomiSpacing.sm),
                        Expanded(
                          child: Text(
                            manufacturerName,
                            style: TextStyle(
                              fontSize: 13,
                              color: colors.inkMuted,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            Icon(Icons.chevron_right, color: colors.inkMuted),
          ],
        ),
      ),
    );
  }
}

Widget _typeBadge(String type, HoomiColors colors) {
  final isResin = type.toLowerCase() == 'resin';
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: HoomiSpacing.sm,
      vertical: HoomiSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: isResin
          ? colors.info.withValues(alpha: 0.12)
          : colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    child: Text(
      isResin ? 'Resin' : 'Filament',
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: isResin ? colors.info : colors.inkSoft,
      ),
    ),
  );
}
