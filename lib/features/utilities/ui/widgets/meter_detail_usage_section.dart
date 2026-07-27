import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/utilities_models.dart';
import '../utilities_meter_detail_screen.dart';

class MeterDetailStatsSection extends ConsumerWidget {
  const MeterDetailStatsSection({super.key, required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(meterStatsProvider(meter.id));

    final body = statsAsync.when<Widget>(
      loading: () => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      error: (_, _) => Center(
        child: Text(
          l10n.utilitiesStatsLoadError,
          style: TextStyle(fontSize: 13, color: colors.danger),
        ),
      ),
      data: (stats) {
        if (stats == null) {
          return Center(
            child: Text(
              l10n.utilitiesStatsLoadError,
              style: TextStyle(fontSize: 13, color: colors.inkMuted),
            ),
          );
        }
        final tiles = <Widget>[
          MeterDetailStatTile(
            label: l10n.utilitiesStatsConsumedTile,
            value: _format(stats.consumed),
            unit: meter.unit,
            color: colors.ink,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsMtdCostTile,
            value: stats.costToDate.total.toStringAsFixed(2),
            unit: '',
            color: colors.warning,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsPrepaidTile,
            value: stats.prepaidToDate.toStringAsFixed(2),
            unit: '',
            color: colors.info,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsBalanceTile,
            value: stats.balance.toStringAsFixed(2),
            unit: '',
            color: stats.balance >= 0 ? colors.success : colors.danger,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsProjectionTile,
            value: stats.projection.projectedSettlement.toStringAsFixed(2),
            unit: '',
            color: colors.accent,
          ),
        ];
        return LayoutBuilder(
          builder: (ctx, constraints) {
            final largeText = MediaQuery.textScalerOf(ctx).scale(1) >= 1.5;
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 180,
                mainAxisExtent: largeText ? 116 : 96,
                crossAxisSpacing: HoomiSpacing.sm,
                mainAxisSpacing: HoomiSpacing.sm,
              ),
              itemCount: tiles.length,
              itemBuilder: (context, index) => tiles[index],
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            );
          },
        );
      },
    );

    return MeterDetailSectionCard(
      title: l10n.utilitiesStatsSectionTitle,
      child: body,
    );
  }

  String _format(double v) {
    if (v.abs() >= 100) return v.toStringAsFixed(0);
    if (v.abs() >= 10) return v.toStringAsFixed(1);
    return v.toStringAsFixed(2);
  }
}

class MeterDetailStatTile extends StatelessWidget {
  const MeterDetailStatTile({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
  });

  final String label;
  final String value;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
                if (unit.isNotEmpty) ...[
                  const SizedBox(width: 2),
                  Text(
                    unit,
                    style: TextStyle(fontSize: 12, color: colors.inkMuted),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MeterDetailPriorPeriodStrip extends ConsumerWidget {
  const MeterDetailPriorPeriodStrip({super.key, required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(meterStatsProvider(meter.id));

    return statsAsync.maybeWhen(
      data: (stats) {
        final cmp = stats?.comparison;
        if (cmp == null) return const SizedBox.shrink();
        final consDelta = _pctDelta(stats!.consumed, cmp.consumed);
        final costDelta = _pctDelta(
          stats.costToDate.total,
          cmp.costToDate.total,
        );
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Row(
            children: [
              Text(
                l10n.utilitiesPriorPeriodStripTitle,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.inkSoft,
                ),
              ),
              const Spacer(),
              MeterDetailDeltaChip(
                label: l10n.utilitiesStatsDeltaConsumption,
                delta: consDelta,
                l10n: l10n,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              MeterDetailDeltaChip(
                label: l10n.utilitiesStatsDeltaCost,
                delta: costDelta,
                l10n: l10n,
              ),
            ],
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }

  double? _pctDelta(double current, double prior) {
    if (prior == 0) return null;
    return ((current - prior) / prior.abs()) * 100;
  }
}

class MeterDetailDeltaChip extends StatelessWidget {
  const MeterDetailDeltaChip({
    super.key,
    required this.label,
    required this.delta,
    required this.l10n,
  });

  final String label;
  final double? delta;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final color = switch (delta) {
      null => colors.inkMuted,
      < 0 => colors.success,
      > 0 => colors.danger,
      _ => colors.inkMuted,
    };
    final text = delta == null
        ? '—'
        : (delta! > 0
              ? '+${delta!.toStringAsFixed(1)}%'
              : '${delta!.toStringAsFixed(1)}%');
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        '$label: $text',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class MeterDetailUsageSection extends ConsumerWidget {
  const MeterDetailUsageSection({super.key, required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(meterStatsProvider(meter.id));

    return MeterDetailSectionCard(
      title: l10n.utilitiesUsageSectionTitle,
      trailing: TextButton(
        onPressed: () => context.push(Routes.meterStats_(id: meter.id)),
        child: Text(l10n.utilitiesStatsSectionTitle),
      ),
      child: statsAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(HoomiSpacing.md),
          child: SizedBox(
            height: 60,
            child: Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
        ),
        error: (_, _) => Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Text(
            l10n.utilitiesStatsLoadError,
            style: TextStyle(color: colors.danger, fontSize: 13),
          ),
        ),
        data: (stats) {
          if (stats == null) {
            return Text(
              l10n.utilitiesStatsLoadError,
              style: TextStyle(color: colors.inkMuted, fontSize: 13),
            );
          }
          final anomalyText = l10n.utilitiesStatsAnomaliesBadge(
            stats.anomalies.length,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (stats.timeSeries.isNotEmpty)
                MeterDetailUsageChart(series: stats.timeSeries, colors: colors),
              const SizedBox(height: HoomiSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: HoomiSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color:
                      (stats.anomalies.isEmpty
                              ? colors.success
                              : colors.warning)
                          .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Text(
                  anomalyText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: stats.anomalies.isEmpty
                        ? colors.success
                        : colors.warning,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class MeterDetailUsageChart extends StatelessWidget {
  const MeterDetailUsageChart({
    super.key,
    required this.series,
    required this.colors,
  });

  final List<TimeSeriesBucket> series;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    if (series.isEmpty) return const SizedBox.shrink();
    final maxV = series.fold<double>(
      0,
      (a, b) => b.consumption > a ? b.consumption : a,
    );
    if (maxV == 0) return const SizedBox.shrink();
    return SizedBox(
      height: 80,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: series
            .take(30)
            .map((bucket) {
              final h = (bucket.consumption / maxV).clamp(0.0, 1.0) * 80;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Container(
                    height: h == 0 ? 2 : h,
                    decoration: BoxDecoration(
                      color: colors.accent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}
