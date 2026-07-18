import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                Icon(icon, size: 18, color: iconColor),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  color: colors.ink,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: effectiveDensity.gap,
      crossAxisSpacing: effectiveDensity.gap,
      childAspectRatio: 1.5,
      children: [
        statCard(
          label: l10n.subTrackerMonthlyTotal,
          value: formattedMonthly,
          icon: Icons.payments_outlined,
          iconColor: colors.accent,
        ),
        statCard(
          label: l10n.subTrackerYearlyTotal,
          value: formattedYearly,
          icon: Icons.calendar_month_outlined,
          iconColor: colors.accentSoft,
        ),
        statCard(
          label: l10n.subTrackerActiveCount,
          value: stats.activeCount.toString(),
          icon: Icons.check_circle_outline,
          iconColor: colors.success,
        ),
        statCard(
          label: l10n.subTrackerCancelledCount,
          value: stats.cancelledCount.toString(),
          icon: Icons.cancel_outlined,
          iconColor: colors.danger,
        ),
      ],
    );
  }
}
