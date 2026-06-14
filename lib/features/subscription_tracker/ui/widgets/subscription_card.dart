import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'category_badge.dart';

/// List card for SubscriptionListScreen and dashboard upcoming renewals.
///
/// Composes CategoryBadge + BillingCycleBadge, formats amount with
/// NumberFormat.currency(), and wraps the card in Semantics for accessibility.
class SubscriptionCard extends StatelessWidget {
  const SubscriptionCard({
    super.key,
    required this.subscription,
    required this.onTap,
    required this.density,
  });

  final TrackedSubscriptionOut subscription;
  final VoidCallback onTap;
  final HoomiDensity density;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;

    final isPaused = subscription.isPaused;
    final isCancelled = subscription.cancelledAt != null;

    final statusLabel =
        isCancelled ? 'cancelled' : (isPaused ? 'paused' : 'active');

    // Currency-formatted amount with fallback for invalid currency codes.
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

    // Next billing date string.
    final nextBillingStr =
        DateFormat('MMM d, y').format(subscription.nextBilling);

    final semanticsLabel =
        '${subscription.name}, $statusLabel, $formattedAmount per ${subscription.billingCycle}';

    return Opacity(
      opacity: (isPaused || isCancelled) ? 0.6 : 1.0,
      child: Semantics(
        label: semanticsLabel,
        button: true,
        child: InkWell(
          onTap: onTap,
          child: HoomiCard(
            padding: EdgeInsets.all(density.cardPad),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Left: name, provider, badges
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              subscription.name,
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.xs),
                          CategoryBadge(category: subscription.category),
                        ],
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      if (subscription.provider.isNotEmpty)
                        Text(
                          subscription.provider,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: colors.inkSoft,
                              ),
                        ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Row(
                        children: [
                          BillingCycleBadge(
                            billingCycle: subscription.billingCycle,
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(
                            'Next: $nextBillingStr',
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: colors.inkMuted,
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                // Right: amount + chevron
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      formattedAmount,
                      style: typo.valueFigure.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: colors.inkMuted,
                    ),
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
