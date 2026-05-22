import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../settings/data/appearance_notifier.dart';
import '../../models/subscription_tracker_models.dart';

/// 2x2 KPI stat card grid for the Subscription Tracker dashboard.
///
/// Shows monthly total, yearly total, active count, and cancelled count
/// from [stats]. Accepts an optional [density] override; if null, reads
/// the current app density via [appearanceNotifierProvider].
class SubscriptionTrackerStatsGrid extends ConsumerWidget {
  const SubscriptionTrackerStatsGrid({
    super.key,
    required this.stats,
    this.density,
  });

  final SubscriptionTrackerStats stats;

  /// Optional density override. If null, read from [appearanceNotifierProvider].
  final HoomiDensity? density;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final effectiveDensity = density ?? ref.watch(appearanceNotifierProvider).density;

    final currencyFmt = NumberFormat.currency(symbol: '', decimalDigits: 2);
    final formattedMonthly = currencyFmt.format(stats.monthlyTotal);
    final formattedYearly = currencyFmt.format(stats.yearlyTotal);

    Widget statCard({required String label, required Widget valueWidget}) {
      return HoomiCard(
        child: Padding(
          padding: EdgeInsets.all(effectiveDensity.cardPad),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              valueWidget,
            ],
          ),
        ),
      );
    }

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: effectiveDensity.gap,
      crossAxisSpacing: effectiveDensity.gap,
      childAspectRatio: 1.4,
      children: [
        statCard(
          label: l10n.subTrackerMonthlyTotal,
          valueWidget: Text(
            formattedMonthly,
            style: typo.valueFigure.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        statCard(
          label: l10n.subTrackerYearlyTotal,
          valueWidget: Text(
            formattedYearly,
            style: typo.valueFigure.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        statCard(
          label: l10n.subTrackerActiveCount,
          valueWidget: Text(
            stats.activeCount.toString(),
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        statCard(
          label: l10n.subTrackerCancelledCount,
          valueWidget: Text(
            stats.cancelledCount.toString(),
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
      ],
    );
  }
}
