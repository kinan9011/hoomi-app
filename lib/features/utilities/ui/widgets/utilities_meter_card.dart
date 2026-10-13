import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/utilities_models.dart';
import 'meter_icon_utils.dart';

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
Color meterTypeColor(HoomiColors colors, MeterType type) =>
    meterTypeDefaultColor(colors, type);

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

enum MeterBalanceStatus { ok, warning, shortfall, unknown }

MeterBalanceStatus balanceStatusFor(MeterStatsOut? stats) {
  if (stats == null) return MeterBalanceStatus.unknown;
  if (stats.balance < 0) return MeterBalanceStatus.shortfall;
  if (stats.balance == 0) return MeterBalanceStatus.warning;
  return MeterBalanceStatus.ok;
}

Color balanceStatusColor(HoomiColors colors, MeterBalanceStatus status) {
  return switch (status) {
    MeterBalanceStatus.ok => colors.success,
    MeterBalanceStatus.warning => colors.warning,
    MeterBalanceStatus.shortfall => colors.danger,
    MeterBalanceStatus.unknown => colors.inkMuted,
  };
}

String balanceStatusLabel(AppLocalizations l10n, MeterBalanceStatus status) {
  return switch (status) {
    MeterBalanceStatus.ok => l10n.utilitiesCardBalanceOk,
    MeterBalanceStatus.warning => l10n.utilitiesCardBalanceWarning,
    MeterBalanceStatus.shortfall => l10n.utilitiesCardBalanceShortfall,
    MeterBalanceStatus.unknown => l10n.utilitiesCardBalanceUnknown,
  };
}

/// Formats a meter money value in the user's locale. [currency] is the ISO
/// code from the stats response (D9); without it a plain 2-decimal number is
/// shown. [signed] prefixes positive values with `+`.
String utilitiesMoney(
  BuildContext context,
  double value,
  String? currency, {
  bool signed = false,
}) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final code = currency?.trim().toUpperCase() ?? '';
  final fmt = code.isEmpty
      ? NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2)
      : NumberFormat.simpleCurrency(locale: locale, name: code);
  final formatted = fmt.format(signed ? value.abs() : value);
  if (!signed || value == 0) return formatted;
  return value > 0 ? '+$formatted' : '-$formatted';
}

/// Tappable card representing a single utility meter.
class UtilitiesMeterCard extends ConsumerWidget {
  const UtilitiesMeterCard({
    super.key,
    required this.meter,
    required this.onTap,
    this.stats,
    this.statsLoading = false,
  });

  final MeterOut meter;
  final VoidCallback onTap;
  final MeterStatsOut? stats;
  final bool statsLoading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    final typeStr = meterTypeLabel(l10n, meter.type);

    final status = balanceStatusFor(stats);
    final statusColor = balanceStatusColor(colors, status);
    final statusLabel = balanceStatusLabel(l10n, status);

    // Resolve icon and color
    final iconData = MeterIconData.parse(meter.icon);
    final isCustomIcon = iconData.iconKey.isNotEmpty;
    final displayIcon = isCustomIcon
        ? buildMeterIconWidget(
            iconData.iconKey,
            size: 20,
            color: iconData.getColor() ?? meterTypeColor(colors, meter.type),
          )
        : Icon(
            meterTypeIcon(meter.type),
            size: 20,
            color: meterTypeColor(colors, meter.type),
          );
    final displayColor =
        iconData.getColor() ?? meterTypeColor(colors, meter.type);

    return Semantics(
      label: l10n.utilitiesMeterCardSemantics(meter.name, typeStr, meter.unit),
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          side: BorderSide(color: colors.hairlineSoft, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(density.cardPad),
            child: Row(
              children: [
                Semantics(
                  label: l10n.utilitiesTypeIconSemantics(typeStr),
                  excludeSemantics: true,
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: displayColor.withValues(alpha: 0.12),
                    ),
                    child: displayIcon,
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
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              typeStr,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: colors.inkSoft,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (statsLoading)
                            Text(
                              l10n.utilitiesCardLoadingStats,
                              style: TextStyle(
                                fontSize: 12,
                                color: colors.inkMuted,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            )
                          else if (stats != null)
                            Text(
                              l10n.utilitiesCardConsumed(
                                _formatConsumed(stats!.consumed),
                                meter.unit,
                              ),
                              style: TextStyle(
                                fontSize: 12,
                                color: colors.inkMuted,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: statusColor,
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.xs),
                          Expanded(
                            child: Text(
                              stats == null
                                  ? statusLabel
                                  : l10n.utilitiesCardBalance(
                                      utilitiesMoney(
                                        context,
                                        stats!.balance,
                                        stats!.currency,
                                        signed: true,
                                      ),
                                    ),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: colors.ink,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: HoomiSpacing.xs,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusXs,
                              ),
                            ),
                            child: Text(
                              statusLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (stats != null) ...[
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.utilitiesCardCostToDate(
                            utilitiesMoney(
                              context,
                              stats!.costToDate.total,
                              stats!.currency,
                            ),
                          ),
                          style: TextStyle(
                            fontSize: 11,
                            color: colors.inkMuted,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatConsumed(double value) {
    if (value.abs() >= 100) return value.toStringAsFixed(0);
    if (value.abs() >= 10) return value.toStringAsFixed(1);
    return value.toStringAsFixed(2);
  }
}
