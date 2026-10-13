import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_weight_gauge.dart';

/// Tappable card displaying a spool's color swatch, filament name, and weight gauge.
///
/// Uses [SpoolOut.filament]?.colors.first for the color swatch.
/// Hex string is parsed defensively; falls back to [HoomiColors.info] on error.
class PrintingSpoolCard extends ConsumerWidget {
  const PrintingSpoolCard({
    super.key,
    required this.spool,
    required this.onTap,
    this.onLongPress,
    this.selectionMode = false,
    this.selected = false,
  });

  final SpoolOut spool;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  /// When true, the trailing chevron is replaced with a checkbox.
  /// Phase 91: drives the bulk-delete multi-select state on the
  /// printing dashboard.
  final bool selectionMode;

  /// Whether this card is currently selected. Ignored when
  /// [selectionMode] is false.
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    // WR-01: Robust hex color parsing — handles no-# prefix, 6 and 8 char forms.
    Color swatchColor = colors.info;
    final colorsList = spool.filament?.colors ?? const <String>[];
    final colorHex = colorsList.isNotEmpty ? colorsList.first : null;
    if (colorHex != null && colorHex.isNotEmpty) {
      final h = colorHex.trim().startsWith('#')
          ? colorHex.trim().substring(1)
          : colorHex.trim();
      if (h.length == 6 || h.length == 8) {
        try {
          swatchColor = Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
        } catch (e) {
          printLog('[PrintingSpoolCard] loading spool failed: $e');
        }
      }
    }

    final filamentName =
        spool.filament?.name ??
        AppLocalizations.of(context)!.printingSpoolUnknownFilament;

    return Semantics(
      label: AppLocalizations.of(context)!.printingSpoolCardSemanticsRemaining(
        filamentName,
        spool.weightRemaining.toStringAsFixed(0),
      ),
      child: HoomiCard(
        onTap: onTap,
        onLongPress: onLongPress,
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
                  if (spool.archived || spool.autoArchived) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _ArchiveChip(
                        isAuto: spool.autoArchived && !spool.archived,
                        autoLabel: AppLocalizations.of(
                          context,
                        )!.printingSpoolCardAutoArchived,
                        manualLabel: AppLocalizations.of(
                          context,
                        )!.printingSpoolCardUserArchived,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            if (selectionMode)
              Icon(
                selected ? Icons.check_box : Icons.check_box_outline_blank,
                color: selected ? colors.accent : colors.inkMuted,
              )
            else
              Icon(Icons.chevron_right, color: colors.inkMuted),
          ],
        ),
      ),
    );
  }
}

class _ArchiveChip extends StatelessWidget {
  const _ArchiveChip({
    required this.isAuto,
    required this.autoLabel,
    required this.manualLabel,
  });

  final bool isAuto;
  final String autoLabel;
  final String manualLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final label = isAuto ? autoLabel : manualLabel;
    final bg = isAuto
        ? colors.info.withValues(alpha: 0.08)
        : colors.error.withValues(alpha: 0.12);
    final fg = isAuto ? colors.info : colors.error;
    final icon = isAuto ? Icons.archive_outlined : Icons.archive;
    return Tooltip(
      message: isAuto
          ? AppLocalizations.of(context)!.printingSpoolCardAutoArchivedTooltip
          : AppLocalizations.of(context)!.printingSpoolCardUserArchivedTooltip,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          border: isAuto
              ? Border.all(color: fg.withValues(alpha: 0.4), width: 1)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: HoomiSpacing.xs),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
