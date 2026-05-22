import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/printing_models.dart';

/// Display-only warning row for a spool with low remaining filament.
///
/// Parent is responsible for handling taps — this widget is display-only.
class PrintingLowStockRow extends StatelessWidget {
  const PrintingLowStockRow({super.key, required this.spool});

  final SpoolOut spool;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final filamentName = spool.filament?.name ?? 'Unknown filament';

    return Container(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_outlined,
            color: colors.warning,
            size: 18,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              filamentName,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: colors.warning,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '${spool.weightRemaining.toStringAsFixed(0)}g low',
            style: TextStyle(
              fontSize: 13,
              color: colors.warning,
            ),
          ),
        ],
      ),
    );
  }
}
