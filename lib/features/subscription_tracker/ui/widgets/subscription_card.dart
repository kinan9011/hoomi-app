import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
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
    final l10n = AppLocalizations.of(context)!;

    final isPaused = subscription.isPaused;
    final isCancelled = subscription.cancelledAt != null;

    final statusLabel = isCancelled
        ? l10n.subscriptionStatusCancelled
        : (isPaused ? l10n.subscriptionStatusPaused : l10n.subscriptionStatusActive);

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
    final nextBillingStr = DateFormat('MMM d, y').format(subscription.nextBilling);
    final nextBillingLabel = l10n.subscriptionNextBilling(nextBillingStr);

    final semanticsLabel =
        '${subscription.name}, $statusLabel, $formattedAmount per ${subscription.billingCycle}';

    return Opacity(
      opacity: (isPaused || isCancelled) ? 0.6 : 1.0,
      child: Semantics(
        label: semanticsLabel,
        button: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HoomiSpacing.lg),
          child: Container(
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
                              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                                color: colors.ink,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          CategoryBadge(category: subscription.category),
                        ],
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      if (subscription.provider.isNotEmpty)
                        Text(
                          subscription.provider,
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: colors.inkSoft,
                          ),
                        ),
                      const SizedBox(height: HoomiSpacing.sm),
                      Row(
                        children: [
                          BillingCycleBadge(
                            billingCycle: subscription.billingCycle,
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                          Text(
                            nextBillingLabel,
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              color: colors.inkMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                // Right: amount + chevron
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      formattedAmount,
                      style: typo.valueFigure.copyWith(
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Icon(Icons.chevron_right, size: 20, color: colors.inkMuted),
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
