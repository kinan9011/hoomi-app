import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/utilities_models.dart';
import 'meter_detail_data.dart';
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

/// Design meter hue (`hoomi-screens3.jsx:148-151`): electricity 88, water
/// 220, gas 30; every other type uses the Utilities module hue.
double meterHue(MeterType type) => switch (type) {
  MeterType.electricity => 88,
  MeterType.water => 220,
  MeterType.gas => 30,
  _ => HoomiModule.utilities.hue,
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

HTone _balanceTone(MeterBalanceStatus status) => switch (status) {
  MeterBalanceStatus.ok => HTone.ok,
  MeterBalanceStatus.warning => HTone.warn,
  MeterBalanceStatus.shortfall => HTone.danger,
  MeterBalanceStatus.unknown => HTone.info,
};

/// Formats a meter money value in the user's locale. [currency] is the ISO
/// code from the stats response (D9); without it a plain 2-decimal number is
/// shown. [signed] prefixes positive values with `+` and negative ones
/// with `−` (U+2212, design `eur(n, sign)`).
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
  return value > 0 ? '+$formatted' : '\u2212$formatted';
}

/// Consumption figure with 0–2 decimals by magnitude ("125", "12.5", "1.25").
String formatMeterValue(double value) {
  if (value.abs() >= 100) return value.toStringAsFixed(0);
  if (value.abs() >= 10) return value.toStringAsFixed(1);
  return value.toStringAsFixed(2);
}

/// "About €42 so far", or null when the period has no cost (no contract).
String? meterCostSoFar(BuildContext context, MeterStatsOut? stats) {
  if (stats == null || stats.costToDate.total == 0) return null;
  return AppLocalizations.of(context)!.utilitiesGlassCostSoFar(
    utilitiesMoney(context, stats.costToDate.total, stats.currency),
  );
}

/// Usage change vs the server's prior-period comparison (`compare=
/// prior_period`, only filled when the meter has a contract): text plus ok
/// (less) / warn (more) tone. Null without a comparable prior period.
({String text, HTone tone, IconData icon})? meterChange(
  BuildContext context,
  MeterStatsOut? stats,
) {
  final prior = stats?.comparison;
  if (stats == null || prior == null || prior.consumed <= 0) return null;
  final l10n = AppLocalizations.of(context)!;
  final pct = ((stats.consumed - prior.consumed) / prior.consumed * 100)
      .round();
  // A one-month window is named by its month ("than September").
  final monthly =
      prior.periodEnd.difference(prior.periodStart).inDays <= 31 &&
      prior.periodEnd.isAfter(prior.periodStart);
  final period = monthly
      ? DateFormat.MMMM(l10n.localeName).format(prior.periodStart)
      : l10n.utilitiesGlassPreviousPeriod;
  if (pct == 0) {
    return (
      text: l10n.utilitiesGlassChangeSame(period),
      tone: HTone.ok,
      icon: Icons.trending_flat_rounded,
    );
  }
  return pct < 0
      ? (
          text: l10n.utilitiesGlassChangeLess(-pct, period),
          tone: HTone.ok,
          icon: Icons.trending_down_rounded,
        )
      : (
          text: l10n.utilitiesGlassChangeMore(pct, period),
          tone: HTone.warn,
          icon: Icons.trending_up_rounded,
        );
}

/// The last (up to) six monthly buckets of [stats] as `MiniBars` input.
({List<double> values, List<String> labels}) meterRecentMonths(
  BuildContext context,
  MeterStatsOut? stats,
) {
  final series = stats?.timeSeries ?? const <TimeSeriesBucket>[];
  final recent = series.length > 6 ? series.sublist(series.length - 6) : series;
  final fmt = DateFormat.MMM(AppLocalizations.of(context)!.localeName);
  return (
    values: [for (final b in recent) b.consumption],
    labels: [for (final b in recent) fmt.format(b.at.toLocal())],
  );
}

/// Meter thumbnail: [HThumb] in the meter hue, or the user's custom icon /
/// colour override from the meter form.
class MeterThumb extends StatelessWidget {
  const MeterThumb({super.key, required this.meter, this.size = 44});

  final MeterOut meter;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final data = MeterIconData.parse(meter.icon);
    final custom = data.getColor();
    final Widget thumb;
    if (custom == null && data.iconKey.isEmpty) {
      thumb = HThumb(
        icon: meterTypeIcon(meter.type),
        hue: meterHue(meter.type),
        size: size,
      );
    } else {
      final g = context.glass;
      final tone = g.modTone(meterHue(meter.type));
      final fg = custom ?? tone.fg;
      thumb = Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: custom?.withValues(alpha: 0.16) ?? tone.bg,
          borderRadius: BorderRadius.circular(size * 0.3),
        ),
        child: data.iconKey.isEmpty
            ? Icon(meterTypeIcon(meter.type), size: size * 0.48, color: fg)
            : buildMeterIconWidget(data.iconKey, size: size * 0.48, color: fg),
      );
    }
    return Semantics(
      label: l10n.utilitiesTypeIconSemantics(meterTypeLabel(l10n, meter.type)),
      excludeSemantics: true,
      child: thumb,
    );
  }
}

/// Compact meter row (list view and narrow table view): thumb, name, type
/// and consumption, balance with its status pill, cost to date, chevron.
class UtilitiesMeterCard extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final typeStr = meterTypeLabel(l10n, meter.type);
    final status = balanceStatusFor(stats);
    final statusLabel = balanceStatusLabel(l10n, status);
    final s = stats;
    final sub = statsLoading
        ? l10n.utilitiesCardLoadingStats
        : s == null
        ? typeStr
        : '$typeStr · ${l10n.utilitiesCardConsumed(formatMeterValue(s.consumed), meter.unit)}';

    return Semantics(
      label: l10n.utilitiesMeterCardSemantics(meter.name, typeStr, meter.unit),
      child: GlassCard(
        onTap: onTap,
        padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 12),
        child: Row(
          children: [
            MeterThumb(meter: meter),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meter.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 16, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sub,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 14, color: g.inkSoft),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        s == null
                            ? statusLabel
                            : l10n.utilitiesCardBalance(
                                utilitiesMoney(
                                  context,
                                  s.balance,
                                  s.currency,
                                  signed: true,
                                ),
                              ),
                        style: hText(context, 13.5, weight: FontWeight.w600),
                      ),
                      HPill(label: statusLabel, tone: _balanceTone(status)),
                    ],
                  ),
                  if (s != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.utilitiesCardCostToDate(
                        utilitiesMoney(context, s.costToDate.total, s.currency),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 13, color: g.inkMuted),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.chevron_right, color: g.inkMuted, size: 22),
          ],
        ),
      ),
    );
  }
}

/// Dashboard meter card (`UtilitiesScreen`, `hoomi-screens3.jsx:162-183`):
/// thumb, name, "+ Reading", usage this period, "About €x so far · N% less
/// than September" and the recent months as [MiniBars].
///
/// The figures come from [stats] (the dashboard controller); the change and
/// the bars from [meterStatsProvider] (monthly buckets + prior period),
/// which meter detail reuses.
class UtilitiesMeterTile extends ConsumerWidget {
  const UtilitiesMeterTile({
    super.key,
    required this.meter,
    required this.onTap,
    required this.onAddReading,
    this.stats,
    this.statsLoading = false,
  });

  final MeterOut meter;
  final VoidCallback onTap;
  final VoidCallback onAddReading;
  final MeterStatsOut? stats;
  final bool statsLoading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final monthly = ref.watch(meterStatsProvider(meter.id)).valueOrNull;
    final s = stats ?? monthly;
    final change = meterChange(context, monthly);
    final cost = meterCostSoFar(context, s);
    final bars = meterRecentMonths(context, monthly);
    final typeStr = meterTypeLabel(l10n, meter.type);

    return Semantics(
      label: l10n.utilitiesMeterCardSemantics(meter.name, typeStr, meter.unit),
      child: GlassCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                MeterThumb(meter: meter),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    meter.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: HButton.tonal(
                    icon: Icons.add_rounded,
                    label: l10n.utilitiesGlassReading,
                    tooltip: l10n.utilitiesGlassAddReadingFor(meter.name),
                    onPressed: onAddReading,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (statsLoading && s == null)
              Text(
                l10n.utilitiesCardLoadingStats,
                style: hText(context, 14.5, color: g.inkMuted),
              )
            else
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  '${formatMeterValue(s?.consumed ?? 0)} ${meter.unit}',
                  maxLines: 1,
                  style: hText(
                    context,
                    28,
                    weight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            if (cost != null || change != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text.rich(
                  TextSpan(
                    children: [
                      if (cost != null) TextSpan(text: cost),
                      if (cost != null && change != null)
                        const TextSpan(text: ' · '),
                      if (change != null)
                        TextSpan(
                          text: change.text,
                          style: TextStyle(
                            color: g.tone(change.tone).fg,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                  style: hText(context, 14.5, color: g.inkSoft),
                ),
              ),
            if (bars.values.isNotEmpty) ...[
              const SizedBox(height: 14),
              Semantics(
                label: l10n.utilitiesGlassRecentMonths,
                child: MiniBars(
                  values: bars.values,
                  labels: bars.labels,
                  hue: meterHue(meter.type),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
