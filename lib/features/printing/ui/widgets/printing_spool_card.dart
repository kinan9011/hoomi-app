import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../models/printing_models.dart';
import 'printing_weight_gauge.dart';

/// Tappable card displaying a spool's color swatch, filament name, and weight gauge.
///
/// Uses [SpoolOut.filament]?.colorHex for the color swatch.
/// Hex string is parsed defensively; falls back to [HoomiColors.info] on error.
class PrintingSpoolCard extends ConsumerWidget {
  const PrintingSpoolCard({
    super.key,
    required this.spool,
    required this.onTap,
  });

  final SpoolOut spool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    // WR-01: Robust hex color parsing — handles no-# prefix, 6 and 8 char forms.
    Color swatchColor = colors.info;
    final colorHex = spool.filament?.colorHex;
    if (colorHex != null && colorHex.isNotEmpty) {
      final h = colorHex.trim().startsWith('#')
          ? colorHex.trim().substring(1)
          : colorHex.trim();
      if (h.length == 6 || h.length == 8) {
        try {
          swatchColor = Color(
              int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (e) {
          printLog('[PrintingSpoolCard] loading spool failed: $e');
        }
      }
    }

    final filamentName = spool.filament?.name ?? 'Unknown filament';

    return Semantics(
      label: '$filamentName, ${spool.weightRemaining.toStringAsFixed(0)}g remaining',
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
                    filamentName,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  PrintingWeightGauge(
                    remaining: spool.weightRemaining,
                    initial: spool.weightTotal,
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
