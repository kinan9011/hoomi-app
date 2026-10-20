import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/printing_models.dart';
import 'printing_number_input.dart';

/// Tappable glass card displaying a filament's color swatch, name, type
/// badge, and manufacturer.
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
    final g = context.glass;
    final density = ref.watch(appearanceNotifierProvider).density;

    final manufacturerName = filament.manufacturer?.name ?? '';
    final hasManufacturer = manufacturerName.isNotEmpty;
    final specPills = filamentSpecBadges(context, filament);

    return Semantics(
      label: '${filament.name}, ${filamentTypeLabel(context, filament.type)}',
      child: GlassCard(
        onTap: onTap,
        padding: EdgeInsetsDirectional.fromSTEB(
          density.cardPad,
          density.cardPad,
          trailing == null ? density.cardPad : 4,
          density.cardPad,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FilamentColorSwatch(
              colors: filament.colors,
              infoColor: g.info.fg,
              borderColor: g.hair,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    filament.name,
                    style: hText(context, 16, weight: FontWeight.w700),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Wrap, not Row: with long translations or large text the
                  // badges + manufacturer overflowed the card.
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilamentTypeBadge(type: filament.type),
                      if (filament.material.isNotEmpty)
                        FilamentMaterialBadge(filament.material),
                      if (hasManufacturer)
                        Text(
                          manufacturerName,
                          style: hText(context, 14, color: g.inkMuted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                  if (specPills.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(spacing: 6, runSpacing: 6, children: specPills),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 4),
            trailing ?? Icon(Icons.chevron_right_rounded, color: g.inkMuted),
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
    final g = context.glass;
    final isResin = type.toLowerCase() == 'resin';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: isResin ? g.info.bg : g.field,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        filamentTypeLabel(context, type),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: hText(
          context,
          12,
          weight: FontWeight.w700,
          color: isResin ? g.info.fg : g.inkSoft,
        ),
      ),
    );
  }
}

/// Uppercase material pill (e.g. "PLA") in the printing module's tone.
class FilamentMaterialBadge extends StatelessWidget {
  const FilamentMaterialBadge(this.material, {super.key});

  final String material;

  @override
  Widget build(BuildContext context) {
    final t = context.glass.modTone(HoomiModule.printing.hue);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        material.toUpperCase(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: hText(context, 12, weight: FontWeight.w800, color: t.fg),
      ),
    );
  }
}

/// Diameter / wavelength / print-temp pills, locale-formatted.
List<Widget> filamentSpecBadges(BuildContext context, FilamentOut filament) {
  final g = context.glass;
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
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: g.hair),
          color: g.field,
        ),
        child: Text(
          text,
          textDirection: TextDirection.ltr,
          style: hText(context, 12, weight: FontWeight.w600, color: g.inkSoft),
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
