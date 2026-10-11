import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../utilities/data/utilities_repository.dart';
import '../../utilities/models/utilities_models.dart';
import '../../utilities/ui/widgets/utilities_meter_card.dart';

class WidgetMeterSummary extends ConsumerWidget {
  const WidgetMeterSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(_meterSummaryProvider);
    return async.when(
      loading: () => _DashboardCard(
        title: l10n.utilitiesWidgetSummaryTitle,
        child: const SizedBox(height: 120, child: LoadingView()),
      ),
      error: (error, _) => _DashboardCard(
        title: l10n.utilitiesWidgetSummaryTitle,
        child: ErrorView(
          message: l10n.utilitiesErrorState,
          onRetry: () => ref.invalidate(_meterSummaryProvider),
          retryLabel: l10n.retry,
        ),
      ),
      data: (rows) => _DashboardCard(
        title: l10n.utilitiesWidgetSummaryTitle,
        child: rows.isEmpty
            ? Text(l10n.utilitiesEmptyHeading)
            : Column(
                children: [
                  for (var i = 0; i < rows.length; i++) ...[
                    _MeterSummaryRow(row: rows[i]),
                    if (i != rows.length - 1) const Divider(height: 1),
                  ],
                ],
              ),
      ),
    );
  }
}

final _meterSummaryProvider =
    FutureProvider.autoDispose<List<_MeterSummaryRowData>>((ref) async {
      final repo = ref.watch(utilitiesRepositoryProvider);
      final meters = await repo.fetchMeters();
      final rows = await Future.wait(
        meters.map((meter) async {
          MeterStatsOut? stats;
          try {
            stats = await repo.fetchMeterStats(
              meter.id,
              query: const StatsQuery(granularity: StatsGranularity.month),
            );
          } catch (_) {}
          return _MeterSummaryRowData(meter: meter, stats: stats);
        }),
      );
      return rows;
    });

class _MeterSummaryRowData {
  const _MeterSummaryRowData({required this.meter, required this.stats});

  final MeterOut meter;
  final MeterStatsOut? stats;
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.bolt_outlined, color: colors.accent, size: 20),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _MeterSummaryRow extends StatelessWidget {
  const _MeterSummaryRow({required this.row});

  final _MeterSummaryRowData row;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final stats = row.stats;
    final locale = Localizations.localeOf(context).toString();
    final cost = stats == null
        ? l10n.utilitiesCardBalanceUnknown
        : NumberFormat.simpleCurrency(
            name: 'EUR',
            locale: locale,
          ).format(stats.costToDate.total);
    final balance = stats == null
        ? l10n.utilitiesCardBalanceUnknown
        : signedAmount(stats.balance);

    return InkWell(
      onTap: () => context.push(Routes.meterDetail_(id: row.meter.id)),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Row(
          children: [
            Icon(meterTypeIcon(row.meter.type), color: colors.accent, size: 22),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    row.meter.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    meterTypeLabel(l10n, row.meter.type),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Text(
              cost,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Text(
              balance,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            _BalanceBadge(stats: stats),
          ],
        ),
      ),
    );
  }
}

class _BalanceBadge extends StatelessWidget {
  const _BalanceBadge({required this.stats});

  final MeterStatsOut? stats;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final status = balanceStatusFor(stats);
    final color = balanceStatusColor(colors, status);
    final label = balanceStatusLabel(l10n, status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
