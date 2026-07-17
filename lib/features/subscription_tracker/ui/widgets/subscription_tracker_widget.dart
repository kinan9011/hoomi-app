import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_tracker_stats_provider.dart';
import '../../models/subscription_tracker_models.dart';

/// Dashboard home card for the subscription tracker module.
///
/// Intended to be wrapped in [SubscriptionGuard] by the dashboard screen.
class SubscriptionTrackerWidget extends ConsumerWidget {
  const SubscriptionTrackerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);

    // Loading state
    if (statsAsync.isLoading) {
      return HoomiCard(
        child: const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    // Error state
    if (statsAsync.hasError) {
      return HoomiCard(
        child: Text(
          '—',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
      );
    }

    final stats = statsAsync.requireValue;
    final upcoming = upcomingAsync.valueOrNull;
    final nextPayment = upcoming != null && upcoming.isNotEmpty
        ? upcoming.first
        : stats.nextPayment;

    // Trend computation (lastMonthTotal exists on model)
    double? trendPercent;
    if (stats.lastMonthTotal > 0) {
      trendPercent =
          (stats.monthlyTotal - stats.lastMonthTotal) /
          stats.lastMonthTotal *
          100;
    }

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header row
          Row(
            children: [
              Icon(
                Icons.subscriptions_outlined,
                color: colors.accent,
                size: 20,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                l10n.subTrackerWidgetTitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Tooltip(
                message: l10n.subTrackerOpenTooltip,
                child: IconButton(
                  icon: const Icon(Icons.arrow_forward_ios, size: 16),
                  onPressed: () =>
                      context.push(Routes.subscriptionTrackerRoot_),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          // Monthly total + trend chip row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                _formatCurrency(stats.monthlyTotal, stats),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                l10n.subTrackerPerMonthFull,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
              if (trendPercent != null) ...[
                const SizedBox(width: HoomiSpacing.sm),
                _TrendChip(percent: trendPercent, colors: colors),
              ],
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          // Annual projection
          Row(
            children: [
              Text(
                l10n.subTrackerAnnualProjection,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                _formatCurrency(stats.yearlyTotal, stats),
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          // Next payment section
          if (nextPayment != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            const Divider(height: 1),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Text(
                  l10n.subTrackerNextPaymentLabel,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    nextPayment.name,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  DateFormat('MMM d').format(nextPayment.nextBilling),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _formatCurrency(double amount, SubscriptionTrackerStats stats) {
    // Use first byCurrency entry for currency code, fallback to USD
    final currencyCode = stats.byCurrency.isNotEmpty
        ? stats.byCurrency.first.currency.toUpperCase()
        : 'USD';
    try {
      final fmt = NumberFormat.simpleCurrency(name: currencyCode);
      return fmt.format(amount);
    } catch (_) {
      return '\$${amount.toStringAsFixed(2)}';
    }
  }
}

// ─── Trend chip ───────────────────────────────────────────────────────────────

class _TrendChip extends StatelessWidget {
  const _TrendChip({required this.percent, required this.colors});

  final double percent;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final isUp = percent > 0;
    final bgColor = isUp ? colors.warning : colors.info;
    final label = '${isUp ? '+' : ''}${percent.toStringAsFixed(0)}%';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUp ? Icons.trending_up : Icons.trending_down,
            size: 12,
            color: bgColor,
          ),
          const SizedBox(width: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: bgColor,
            ),
          ),
        ],
      ),
    );
  }
}
