import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_weight_gauge.dart';

/// The spool's filament colour (first material colour), or [fallback].
///
/// WR-01: robust hex parsing — handles no-# prefix, 6 and 8 char forms.
Color printingSpoolColor(SpoolOut spool, Color fallback) {
  final colorsList = spool.filament?.colors ?? const <String>[];
  final colorHex = colorsList.isNotEmpty ? colorsList.first.trim() : '';
  final h = colorHex.startsWith('#') ? colorHex.substring(1) : colorHex;
  if (h.length != 6 && h.length != 8) return fallback;
  try {
    return Color(int.parse(h.length == 6 ? 'FF$h' : h, radix: 16));
  } catch (e) {
    printLog('[PrintingSpoolCard] color parse failed: $e');
    return fallback;
  }
}

/// Remaining fraction (0–1) of a spool, 0 when the total is unknown.
double printingSpoolFraction(SpoolOut spool) => spool.weightTotal > 0
    ? (spool.weightRemaining / spool.weightTotal).clamp(0.0, 1.0)
    : 0.0;

/// Design threshold (`hoomi-screens3.jsx:295`): under 20 % is running low.
bool printingSpoolIsLow(SpoolOut spool) =>
    spool.weightTotal > 0 && printingSpoolFraction(spool) < 0.2;

/// Remaining ring (`HRing`, danger when low) around the filament-colour disc.
class PrintingSpoolRing extends StatelessWidget {
  const PrintingSpoolRing({
    super.key,
    required this.spool,
    this.size = 76,
    this.discSize = 58,
  });

  final SpoolOut spool;
  final double size;
  final double discSize;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          HRing(
            value: printingSpoolFraction(spool),
            size: size,
            color: printingSpoolIsLow(spool) ? g.danger.fg : g.accent,
            child: const SizedBox.shrink(),
          ),
          Container(
            width: discSize,
            height: discSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: printingSpoolColor(spool, g.accentSoft),
              border: Border.all(
                color: g.dark ? const Color(0xFF222222) : Colors.white,
                width: 3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Root spool card (`hoomi-screens3.jsx:294-303`): ring, name,
/// "{brand} · {g} g left" and a running-low / percent pill.
class PrintingSpoolRingCard extends StatelessWidget {
  const PrintingSpoolRingCard({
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
  final bool selectionMode;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = spool.filament?.name ?? l10n.printingSpoolUnknownFilament;
    final grams = spool.weightRemaining.toStringAsFixed(0);
    final brand =
        spool.filament?.manufacturer?.name ?? spool.filament?.material ?? '';
    final low = printingSpoolIsLow(spool);
    final archived = spool.archived || spool.autoArchived;
    final pill = archived
        ? HPill(
            tone: HTone.info,
            icon: Icons.archive_outlined,
            label: spool.autoArchived && !spool.archived
                ? l10n.printingSpoolCardAutoArchived
                : l10n.printingSpoolCardUserArchived,
          )
        : low
        ? HPill(
            tone: HTone.danger,
            icon: Icons.warning_rounded,
            label: l10n.printingHomeRunningLow,
          )
        : HPill(
            tone: HTone.ok,
            icon: Icons.check_circle_rounded,
            label: l10n.printingHomePercentLeft(
              (printingSpoolFraction(spool) * 100).round().toString(),
            ),
          );
    return Semantics(
      selected: selectionMode ? selected : null,
      label: l10n.printingSpoolCardSemanticsRemaining(name, grams),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        onTap: onTap,
        onLongPress: onLongPress,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PrintingSpoolRing(spool: spool),
                const Spacer(),
                if (selectionMode)
                  Icon(
                    selected
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: selected ? g.accent : g.inkMuted,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 15, weight: FontWeight.w800, color: g.ink),
            ),
            Text(
              brand.isEmpty
                  ? l10n.printingHomeGramsLeftNoBrand(grams)
                  : l10n.printingHomeGramsLeft(brand, grams),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 13, color: g.inkSoft),
            ),
            const SizedBox(height: 8),
            pill,
          ],
        ),
      ),
    );
  }
}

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

    final swatchColor = printingSpoolColor(spool, colors.info);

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
