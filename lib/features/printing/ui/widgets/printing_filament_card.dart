import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';
import 'printing_number_input.dart';

/// Tappable card displaying a filament's color swatch, name, type badge, and manufacturer.
class PrintingFilamentCard extends ConsumerWidget {
  const PrintingFilamentCard({
    super.key,
    required this.filament,
    required this.onTap,
    this.trailing,
  });

  final FilamentOut filament;
  final VoidCallback onTap;

  /// Replaces the default chevron (e.g. with an actions menu).
  final Widget? trailing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    final manufacturerName = filament.manufacturer?.name ?? '';
    final hasManufacturer = manufacturerName.isNotEmpty;
    final specPills = filamentSpecBadges(context, filament, colors);

    return Semantics(
      label: '${filament.name}, ${filamentTypeLabel(context, filament.type)}',
      child: HoomiCard(
        onTap: onTap,
        padding: EdgeInsetsDirectional.fromSTEB(
          density.cardPad,
          density.cardPad,
          trailing == null ? density.cardPad : HoomiSpacing.xs,
          density.cardPad,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FilamentColorSwatch(
              colors: filament.colors,
              infoColor: colors.info,
              borderColor: colors.hairline,
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    filament.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  // Wrap, not Row: with long translations or large text the
                  // badges + manufacturer overflowed the card.
                  Wrap(
                    spacing: HoomiSpacing.sm,
                    runSpacing: HoomiSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilamentTypeBadge(type: filament.type),
                      if (filament.material.isNotEmpty)
                        FilamentMaterialBadge(filament.material),
                      if (hasManufacturer)
                        Text(
                          manufacturerName,
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.inkMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                  if (specPills.isNotEmpty) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: specPills,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.xs),
            trailing ?? Icon(Icons.chevron_right, color: colors.inkMuted),
          ],
        ),
      ),
    );
  }
}

String filamentTypeLabel(BuildContext context, String type) {
  final l10n = AppLocalizations.of(context)!;
  return type.toLowerCase() == 'resin'
      ? l10n.printingFilamentTypeResin
      : l10n.printingFilamentTypeFilament;
}

/// Small "Filament" / "Resin" pill.
class FilamentTypeBadge extends StatelessWidget {
  const FilamentTypeBadge({super.key, required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
        filamentTypeLabel(context, type),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isResin ? colors.info : colors.inkSoft,
        ),
      ),
    );
  }
}

/// Uppercase material pill (e.g. "PLA").
class FilamentMaterialBadge extends StatelessWidget {
  const FilamentMaterialBadge(this.material, {super.key});

  final String material;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.accentSoft.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        material.toUpperCase(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: colors.accentDeep,
        ),
      ),
    );
  }
}

/// Diameter / wavelength / print-temp pills, locale-formatted.
List<Widget> filamentSpecBadges(
  BuildContext context,
  FilamentOut filament,
  HoomiColors colors,
) {
  final texts = <String>[
    if (filament.diameter != null)
      '${printingNum(context, filament.diameter!)} mm',
    if (filament.wavelength != null) '${filament.wavelength} nm',
    if ((filament.printTempMin ?? 0) > 0 && (filament.printTempMax ?? 0) > 0)
      '${filament.printTempMin}–${filament.printTempMax} °C',
  ];
  return [
    for (final text in texts)
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: colors.hairlineSoft, width: 1),
          color: colors.surfaceAlt,
        ),
        child: Text(
          text,
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: colors.inkSoft,
          ),
        ),
      ),
  ];
}

class FilamentColorSwatch extends StatelessWidget {
  const FilamentColorSwatch({
    super.key,
    required this.colors,
    required this.infoColor,
    required this.borderColor,
    this.size = 40.0,
  });

  final List<String> colors;
  final Color infoColor;
  final Color borderColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (colors.isEmpty) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: infoColor),
        child: Icon(
          Icons.palette_outlined,
          size: size * 0.5,
          color: Colors.white,
        ),
      );
    }

    final parsedColors = <Color>[];
    for (final rawColor in colors) {
      final clean = rawColor.trim().startsWith('#')
          ? rawColor.trim().substring(1)
          : rawColor.trim();
      if (clean.length == 6 || clean.length == 8) {
        try {
          parsedColors.add(
            Color(int.parse(clean.length == 6 ? 'FF$clean' : clean, radix: 16)),
          );
        } catch (_) {}
      }
    }

    if (parsedColors.isEmpty) {
      parsedColors.add(infoColor);
    }

    if (parsedColors.length == 1) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: parsedColors.first,
          border: Border.all(color: borderColor, width: 1.5),
        ),
      );
    }

    // Sweep gradient for multi-color filaments
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 1.5),
        gradient: SweepGradient(colors: parsedColors),
      ),
    );
  }
}
