import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/subscription_tracker_models.dart';
import 'subscription_list_enums.dart';

/// KPI tiles for the Subscription Tracker dashboard: monthly and yearly
/// spend (in the primary currency), active subscriptions and renewals due in
/// the next 7 days (or the cancelled count when [upcomingCount] is unknown).
///
/// Column count follows the available width *and* text scale (4 → 2 → 1) so
/// labels are never squeezed into a letter-per-line column.
class SubscriptionTrackerStatsGrid extends ConsumerWidget {
  const SubscriptionTrackerStatsGrid({
    super.key,
    required this.stats,
    this.density,
    this.upcomingCount,
  });

  final SubscriptionTrackerStats stats;
  final HoomiDensity? density;
  final int? upcomingCount;

  /// Minimum tile width at 1x text.
  static const double minTileWidth = 136;

  /// Columns for [width] at [textScale]; never 3 (avoids a lone 4th tile).
  static int columnsFor(double width, double textScale, double gap) {
    final minWidth = minTileWidth * (1 + (textScale - 1).clamp(0.0, 2.0) * 0.7);
    final fit = ((width + gap) / (minWidth + gap)).floor().clamp(1, 4);
    return fit == 3 ? 2 : fit;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final effectiveDensity =
        density ?? ref.watch(appearanceNotifierProvider).density;

    final currency = stats.primaryCurrency;
    String money(double value) => currency == null
        ? formatSubscriptionNumber(context, value)
        : formatSubscriptionMoney(context, value, currency);
    final otherCurrencies = stats.byCurrency.length - 1;
    final currencyCaption = otherCurrencies > 0
        ? l10n.stListMoreCurrencies(otherCurrencies)
        : null;

    final tiles = <_StatTileData>[
      _StatTileData(
        label: l10n.subTrackerMonthlyTotal,
        value: money(stats.monthlyTotal),
        caption: currencyCaption,
        icon: Icons.payments_rounded,
        color: colors.accent,
      ),
      _StatTileData(
        label: l10n.subTrackerYearlyTotal,
        value: money(stats.yearlyTotal),
        caption: currencyCaption,
        icon: Icons.calendar_month_rounded,
        color: colors.info,
      ),
      _StatTileData(
        label: l10n.subTrackerActiveCount,
        value: '${stats.activeCount}',
        icon: Icons.check_circle_rounded,
        color: colors.success,
      ),
      if (upcomingCount != null)
        _StatTileData(
          label: l10n.stListRenewingSoon,
          value: '$upcomingCount',
          caption: l10n.subTrackerDue7d,
          icon: Icons.event_repeat_rounded,
          color: colors.warning,
        )
      else
        _StatTileData(
          label: l10n.subTrackerCancelledCount,
          value: '${stats.cancelledCount}',
          icon: Icons.cancel_rounded,
          color: colors.danger,
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = effectiveDensity.gap;
        final textScale = MediaQuery.textScalerOf(context).scale(10) / 10;
        final columns = columnsFor(constraints.maxWidth, textScale, gap);
        final rows = <Widget>[];
        for (var i = 0; i < tiles.length; i += columns) {
          final rowTiles = tiles.skip(i).take(columns).toList();
          if (rows.isNotEmpty) rows.add(SizedBox(height: gap));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var j = 0; j < columns; j++) ...[
                    if (j > 0) SizedBox(width: gap),
                    Expanded(
                      child: j < rowTiles.length
                          ? _StatTile(
                              data: rowTiles[j],
                              padding: effectiveDensity.cardPad,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}

class _StatTileData {
  const _StatTileData({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.caption,
  });

  final String label;
  final String value;
  final String? caption;
  final IconData icon;
  final Color color;
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.data, required this.padding});

  final _StatTileData data;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Semantics(
      container: true,
      label: [
        data.label,
        data.value,
        if (data.caption != null) data.caption!,
      ].join(', '),
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.lg),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      data.label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Icon(data.icon, size: 20, color: data.color),
                ],
              ),
              const Spacer(),
              const SizedBox(height: HoomiSpacing.sm),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    data.value,
                    maxLines: 1,
                    softWrap: false,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (data.caption != null)
                Text(
                  data.caption!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
