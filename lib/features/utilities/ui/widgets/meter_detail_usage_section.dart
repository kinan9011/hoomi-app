import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/utilities_models.dart';
import '../utilities_meter_detail_screen.dart';
import 'utilities_meter_card.dart';

class MeterDetailStatsSection extends ConsumerWidget {
  const MeterDetailStatsSection({super.key, required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(meterStatsProvider(meter.id));

    final body = statsAsync.when<Widget>(
      loading: () => const Padding(
        padding: EdgeInsets.all(HoomiSpacing.md),
        child: LoadingView(),
      ),
      error: (_, _) => ErrorView(
        message: l10n.utilitiesStatsLoadError,
        onRetry: () => ref.invalidate(meterStatsProvider(meter.id)),
        retryLabel: l10n.retry,
      ),
      data: (stats) {
        if (stats == null) {
          return EmptyStateView(
            icon: Icons.bar_chart_outlined,
            title: l10n.utilitiesStatsLoadError,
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
            value: utilitiesMoney(
              context,
              stats.costToDate.total,
              stats.currency,
            ),
            unit: '',
            color: colors.warning,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsPrepaidTile,
            value: utilitiesMoney(context, stats.prepaidToDate, stats.currency),
            unit: '',
            color: colors.info,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsBalanceTile,
            value: utilitiesMoney(context, stats.balance, stats.currency),
            unit: '',
            color: stats.balance >= 0 ? colors.success : colors.danger,
          ),
          MeterDetailStatTile(
            label: l10n.utilitiesStatsProjectionTile,
            value: utilitiesMoney(
              context,
              stats.projection.projectedSettlement,
              stats.currency,
            ),
            unit: '',
            color: colors.accent,
          ),
        ];
        // Wrap, not a fixed-extent grid: tiles grow with the text size.
        return LayoutBuilder(
          builder: (ctx, constraints) {
            const gap = HoomiSpacing.sm;
            final cols = (constraints.maxWidth / 180).floor().clamp(1, 5);
            final w = (constraints.maxWidth - gap * (cols - 1)) / cols;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [for (final t in tiles) SizedBox(width: w, child: t)],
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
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
        return GlassCard(
          flat: true,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                l10n.utilitiesPriorPeriodStripTitle,
                style: hText(
                  context,
                  13,
                  weight: FontWeight.w700,
                  color: colors.inkSoft,
                ),
              ),
              MeterDetailDeltaChip(
                label: l10n.utilitiesStatsDeltaConsumption,
                delta: consDelta,
                l10n: l10n,
              ),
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
    final text = delta == null
        ? '—'
        : (delta! > 0
              ? '+${delta!.toStringAsFixed(1)}%'
              : '${delta!.toStringAsFixed(1)}%');
    // Less use / cost is good (ok), more is danger, unknown stays neutral.
    final tone = switch (delta) {
      null => HTone.info,
      < 0 => HTone.ok,
      > 0 => HTone.danger,
      _ => HTone.info,
    };
    return HPill(label: '$label: $text', tone: tone);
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
          child: SizedBox(height: 60, child: LoadingView()),
        ),
        error: (_, _) => ErrorView(
          message: l10n.utilitiesStatsLoadError,
          onRetry: () => ref.invalidate(meterStatsProvider(meter.id)),
          retryLabel: l10n.retry,
        ),
        data: (stats) {
          if (stats == null) {
            return EmptyStateView(
              icon: Icons.bar_chart_outlined,
              title: l10n.utilitiesStatsLoadError,
            );
          }
          final anomalyText = l10n.utilitiesStatsAnomaliesBadge(
            stats.anomalies.length,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
