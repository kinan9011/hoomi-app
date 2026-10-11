import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'category_badge.dart';

class SubscriptionGridCard extends StatelessWidget {
  const SubscriptionGridCard({
    super.key,
    required this.subscription,
    required this.onTap,
  });

  final TrackedSubscriptionOut subscription;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;

    final isPaused = subscription.isPaused;
    final isCancelled = subscription.cancelledAt != null;

    final statusLabel = isCancelled
        ? 'cancelled'
        : (isPaused ? 'paused' : 'active');

    String formattedAmount;
    try {
      formattedAmount = NumberFormat.currency(
        symbol: subscription.currency,
        decimalDigits: 2,
      ).format(subscription.amount);
    } catch (_) {
      formattedAmount =
          '${subscription.currency} ${subscription.amount.toStringAsFixed(2)}';
    }

    final nextBillingStr = DateFormat(
      'MMM d, y',
    ).format(subscription.nextBilling);

    final semanticsLabel =
        '${subscription.name}, $statusLabel, $formattedAmount per ${subscription.billingCycle}';

    return Opacity(
      opacity: (isPaused || isCancelled) ? 0.6 : 1.0,
      child: Semantics(
        label: semanticsLabel,
        button: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          child: HoomiCard(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        subscription.name,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(fontSize: 16),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    CategoryBadge(category: subscription.category),
                  ],
                ),
                if (subscription.provider.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    subscription.provider,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: colors.inkSoft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const Spacer(),
                Text(
                  formattedAmount,
                  style: typo.valueFigure.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        nextBillingStr,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    BillingCycleBadge(billingCycle: subscription.billingCycle),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
