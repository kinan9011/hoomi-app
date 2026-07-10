import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/utilities_models.dart';

/// Returns the icon for a [MeterType].
IconData meterTypeIcon(MeterType type) => switch (type) {
  MeterType.electricity => Icons.bolt,
  MeterType.gas => Icons.local_fire_department,
  MeterType.water => Icons.water_drop,
  MeterType.heating => Icons.thermostat,
  MeterType.heat => Icons.heat_pump,
  MeterType.solar => Icons.solar_power,
  MeterType.other => Icons.devices_other,
};

/// Returns the semantic color for a [MeterType].
Color meterTypeColor(HoomiColors colors, MeterType type) => switch (type) {
  MeterType.electricity => colors.warning,
  MeterType.gas => colors.danger,
  MeterType.water => colors.info,
  MeterType.heating => colors.warning,
  MeterType.heat => colors.warning,
  MeterType.solar => colors.success,
  MeterType.other => colors.inkMuted,
};

/// Returns the localized label for a [MeterType].
String meterTypeLabel(AppLocalizations l10n, MeterType type) => switch (type) {
  MeterType.electricity => l10n.utilitiesTypeElectricity,
  MeterType.gas => l10n.utilitiesTypeGas,
  MeterType.water => l10n.utilitiesTypeWater,
  MeterType.heating => l10n.utilitiesTypeHeating,
  MeterType.heat => l10n.utilitiesTypeHeat,
  MeterType.solar => l10n.utilitiesTypeSolar,
  MeterType.other => l10n.utilitiesTypeOther,
};

/// Tappable card representing a single utility meter.
class UtilitiesMeterCard extends ConsumerWidget {
  const UtilitiesMeterCard({
    super.key,
    required this.meter,
    required this.onTap,
  });

  final MeterOut meter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    final typeIcon = meterTypeIcon(meter.type);
    final typeColor = meterTypeColor(colors, meter.type);
    final typeStr = meterTypeLabel(l10n, meter.type);

    return Semantics(
      label: l10n.utilitiesMeterCardSemantics(meter.name, typeStr, meter.unit),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(color: colors.hairlineSoft, width: 1),
          ),
          padding: EdgeInsets.all(density.cardPad),
          child: Row(
            children: [
              Semantics(
                label: l10n.utilitiesTypeIconSemantics(typeStr),
                excludeSemantics: true,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: typeColor.withValues(alpha: 0.12),
                  ),
                  child: Icon(typeIcon, size: 20, color: typeColor),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meter.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      meter.unit,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                    if (meter.notes.isNotEmpty) ...[
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        meter.notes,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
