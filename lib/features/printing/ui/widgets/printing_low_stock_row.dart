import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/printing_models.dart';
import '../../../../l10n/app_localizations.dart';

/// Display-only warning row for a spool with low remaining filament.
///
/// Parent is responsible for handling taps — this widget is display-only.
class PrintingLowStockRow extends StatelessWidget {
  const PrintingLowStockRow({super.key, required this.spool});

  final SpoolOut spool;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final filamentName =
        spool.filament?.name ?? l10n.printingSpoolUnknownFilament;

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
          Icon(Icons.warning_amber_outlined, color: colors.warning, size: 18),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            // Ink text on the tinted background: warning-on-warning text
            // failed contrast; the icon carries the warning color.
            child: Text(
              filamentName,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Text(
            l10n.printingLowStockAmount(
              spool.weightRemaining.toStringAsFixed(0),
            ),
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          ),
        ],
      ),
    );
  }
}
