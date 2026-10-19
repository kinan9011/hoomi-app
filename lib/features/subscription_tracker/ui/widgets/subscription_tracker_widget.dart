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
import 'subscription_list_enums.dart';

/// Home-dashboard card for the subscription tracker module.
///
/// Intended to be wrapped in [SubscriptionGuard] by the dashboard screen.
class SubscriptionTrackerWidget extends ConsumerWidget {
  const SubscriptionTrackerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final stats = statsAsync.asData?.value;
    void open() => context.go(Routes.subscriptionTrackerRoot_);

    final header = Row(
      children: [
        Icon(Icons.subscriptions_outlined, color: colors.accent, size: 20),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              l10n.subTrackerWidgetTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: l10n.subTrackerOpenTooltip,
          icon: const Icon(Icons.arrow_forward_rounded, size: 20),
          onPressed: open,
        ),
      ],
    );

    if (stats == null) {
      return HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            header,
            const SizedBox(height: HoomiSpacing.sm),
            if (statsAsync.hasError)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.subTrackerErrorList,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.subscriptionsRefresh,
                    icon: const Icon(Icons.refresh_rounded),
                    onPressed: () =>
                        ref.invalidate(subscriptionTrackerStatsProvider),
                  ),
                ],
              )
            else
              Semantics(
                label: l10n.subTrackerLoadingSubscriptions,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                  child: LinearProgressIndicator(),
                ),
              ),
          ],
        ),
      );
    }

    final upcoming = upcomingAsync.asData?.value;
    final nextPayment = upcoming != null && upcoming.isNotEmpty
        ? upcoming.first
        : stats.nextPayment;
    final currency = stats.primaryCurrency;
    String money(double value) => currency == null
        ? formatSubscriptionNumber(context, value)
        : formatSubscriptionMoney(context, value, currency);

    // Both totals are the primary currency's, so the trend holds even when
    // other currencies are in use.
    double? trendPercent;
    if (stats.lastMonthTotal > 0) {
      trendPercent =
          (stats.monthlyTotal - stats.lastMonthTotal) /
          stats.lastMonthTotal *
          100;
    }

    final muted = theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted);
    final nameStyle = theme.textTheme.bodyMedium?.copyWith(
      fontWeight: FontWeight.w500,
    );
    final nextBilling = nextPayment == null
        ? ''
        : DateFormat.MMMd(
            subscriptionIntlLocale(context),
          ).format(nextPayment.nextBilling);
    final stackNextPayment =
        MediaQuery.textScalerOf(context).scale(10) / 10 >= 1.5;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          header,
          const SizedBox(height: HoomiSpacing.xs),
          // Wrap so the amount, "/ month" and the trend chip flow onto new
          // lines instead of overflowing at large text.
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Scale a long amount down rather than breaking it mid-number.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  money(stats.monthlyTotal),
                  maxLines: 1,
                  softWrap: false,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(l10n.subTrackerPerMonthFull, style: muted),
              if (trendPercent != null && trendPercent.abs() >= 0.5)
                _TrendChip(percent: trendPercent, colors: colors),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            '${l10n.subTrackerAnnualProjection} ${money(stats.yearlyTotal)}',
            style: muted,
          ),
          if (stats.hasMultipleCurrencies)
            Text(
              l10n.stListMoreCurrencies(stats.byCurrency.length - 1),
              style: muted,
            ),
          if (nextPayment != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            const Divider(height: 1),
            const SizedBox(height: HoomiSpacing.sm),
            // Label, name and date share one line at normal text; at large
            // text they stack so none is squeezed or pushed off the card.
            if (stackNextPayment)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.subTrackerNextPaymentLabel, style: muted),
                  Text(
                    nextPayment.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: nameStyle,
                  ),
                  Text(nextBilling, style: muted),
                ],
              )
            else
              Row(
                children: [
                  Flexible(
                    child: Text(
                      l10n.subTrackerNextPaymentLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: muted,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Expanded(
                    flex: 3,
                    child: Text(
                      nextPayment.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: nameStyle,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Text(nextBilling, style: muted),
                ],
              ),
          ],
        ],
      ),
    );
  }
}

class _TrendChip extends StatelessWidget {
  const _TrendChip({required this.percent, required this.colors});

  final double percent;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final isUp = percent > 0;
    final tint = isUp ? colors.warning : colors.success;
    final formatted = NumberFormat.decimalPercentPattern(
      locale: subscriptionIntlLocale(context),
      decimalDigits: 0,
    ).format(percent / 100);
    final label = isUp ? '+$formatted' : formatted;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUp ? Icons.trending_up : Icons.trending_down,
            size: 14,
            color: tint,
          ),
          const SizedBox(width: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
