import 'package:flutter/material.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'category_badge.dart';
import 'subscription_list_enums.dart';

/// One-sentence screen-reader summary shared by the card, grid and table.
String subscriptionSemanticsLabel(
  BuildContext context,
  TrackedSubscriptionOut sub,
) {
  final l10n = AppLocalizations.of(context)!;
  final lifecycle = subscriptionLifecycle(sub);
  return [
    sub.name,
    if (sub.provider.isNotEmpty) sub.provider,
    formatSubscriptionMoney(context, sub.amount, sub.currency),
    subscriptionCycleLabel(l10n, sub.billingCycle),
    subscriptionCategoryLabel(l10n, sub.category),
    if (lifecycle != SubscriptionLifecycle.active)
      subscriptionLifecycleLabel(l10n, lifecycle),
    l10n.subscriptionNextBilling(
      formatSubscriptionDate(context, sub.nextBilling),
    ),
  ].join(', ');
}

/// Small pill for paused / cancelled subscriptions. Renders nothing for
/// active ones so the default state stays quiet.
class SubscriptionStatusPill extends StatelessWidget {
  const SubscriptionStatusPill({super.key, required this.subscription});

  final TrackedSubscriptionOut subscription;

  @override
  Widget build(BuildContext context) {
    final lifecycle = subscriptionLifecycle(subscription);
    if (lifecycle == SubscriptionLifecycle.active) {
      return const SizedBox.shrink();
    }
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final color = lifecycle == SubscriptionLifecycle.paused
        ? colors.warning
        : colors.danger;
    final icon = lifecycle == SubscriptionLifecycle.paused
        ? Icons.pause_circle_outline
        : Icons.cancel_outlined;

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              subscriptionLifecycleLabel(
                AppLocalizations.of(context)!,
                lifecycle,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: typo.labelStrong.copyWith(color: colors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// List card for the subscriptions list and the dashboard's upcoming renewals.
///
/// Name and amount share the top row on roomy layouts; on narrow widths or
/// large text the amount moves under the name so neither is squeezed. Badges
/// and the next billing date flow in a [Wrap].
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final typo = theme.extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;
    final sub = subscription;
    final inactive = subscriptionLifecycle(sub) != SubscriptionLifecycle.active;

    final amount = Text(
      formatSubscriptionMoney(context, sub.amount, sub.currency),
      maxLines: 1,
      softWrap: false,
      style: typo.valueFigure.copyWith(
        color: inactive ? colors.inkSoft : colors.ink,
      ),
    );

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          sub.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (sub.provider.isNotEmpty)
          Text(
            sub.provider,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          ),
      ],
    );

    final meta = Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        CategoryBadge(category: sub.category),
        BillingCycleBadge(billingCycle: sub.billingCycle),
        if (inactive) SubscriptionStatusPill(subscription: sub),
        Text(
          l10n.subscriptionNextBilling(
            formatSubscriptionDate(context, sub.nextBilling),
          ),
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.inkMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );

    return Semantics(
      button: true,
      label: subscriptionSemanticsLabel(context, sub),
      excludeSemantics: true,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.lg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(density.cardPad),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final stacked =
                    constraints.maxWidth < 280 ||
                    HoomiOneUi.isLargeText(context);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (stacked) ...[
                      titleBlock,
                      const SizedBox(height: HoomiSpacing.xs),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: amount,
                        ),
                      ),
                    ] else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: titleBlock),
                          const SizedBox(width: HoomiSpacing.md),
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: constraints.maxWidth * 0.45,
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerEnd,
                              child: amount,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: HoomiSpacing.sm),
                    meta,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
