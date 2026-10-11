import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../models/subscription_tracker_models.dart';

/// KPI stat card grid for the Subscription Tracker dashboard.
///
/// Shows monthly total, yearly total, active count, and cancelled count.
/// The grid responds to the available width to show 2 or 4 columns.
class SubscriptionTrackerStatsGrid extends ConsumerWidget {
  const SubscriptionTrackerStatsGrid({
    super.key,
    required this.stats,
    this.density,
  });

  final SubscriptionTrackerStats stats;
  final HoomiDensity? density;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final effectiveDensity =
        density ?? ref.watch(appearanceNotifierProvider).density;

    final currencyFmt = NumberFormat.currency(symbol: '', decimalDigits: 2);
    final formattedMonthly = currencyFmt.format(stats.monthlyTotal);
    final formattedYearly = currencyFmt.format(stats.yearlyTotal);

    Widget statCard({
      required String label,
      required String value,
      required IconData icon,
      required Color iconColor,
    }) {
      return Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.lg),
          border: Border.all(color: colors.hairlineSoft, width: 1),
          boxShadow: [
            BoxShadow(
              color: colors.ink.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: EdgeInsets.all(effectiveDensity.cardPad),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: colors.inkMuted,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(icon, size: 20, color: iconColor),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            // Bound the FittedBox with Expanded so it receives a finite
            // height from the Column (a non-flex child in a Flex is given
            // an unbounded main-axis extent, which otherwise defeats
            // BoxFit.scaleDown at large text scales).
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Mobile-first responsive logic
        final isWide = constraints.maxWidth > 600;
        final crossAxisCount = isWide ? 4 : 2;
        final childAspectRatio = isWide ? 1.3 : 1.5;

        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: effectiveDensity.gap,
          crossAxisSpacing: effectiveDensity.gap,
          childAspectRatio: childAspectRatio,
          children: [
            statCard(
              label: l10n.subTrackerMonthlyTotal,
              value: formattedMonthly,
              icon: Icons.payments_rounded,
              iconColor: colors.accent,
            ),
            statCard(
              label: l10n.subTrackerYearlyTotal,
              value: formattedYearly,
              icon: Icons.calendar_month_rounded,
              iconColor: colors.accentSoft,
            ),
            statCard(
              label: l10n.subTrackerActiveCount,
              value: stats.activeCount.toString(),
              icon: Icons.check_circle_rounded,
              iconColor: colors.success,
            ),
            statCard(
              label: l10n.subTrackerCancelledCount,
              value: stats.cancelledCount.toString(),
              icon: Icons.cancel_rounded,
              iconColor: colors.danger,
            ),
          ],
        );
      },
    );
  }
}
