import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'category_badge.dart';
import 'subscription_card.dart';
import 'subscription_list_enums.dart';

/// Fixed-height tile for the grid view. Use [extentFor] as the grid's
/// `mainAxisExtent` so the tile always fits its content at any text scale.
class SubscriptionGridCard extends StatelessWidget {
  const SubscriptionGridCard({
    super.key,
    required this.subscription,
    required this.onTap,
  });

  final TrackedSubscriptionOut subscription;
  final VoidCallback onTap;

  static const double _padding = HoomiSpacing.md;
  static const double _gap = HoomiSpacing.xs;

  static TextStyle? _nameStyle(ThemeData theme) =>
      theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600);

  static TextStyle? _metaStyle(ThemeData theme) => theme.textTheme.bodySmall;

  static TextStyle _amountStyle(ThemeData theme) => theme
      .extension<HoomiTypography>()!
      .valueFigure
      .copyWith(fontSize: 18, fontWeight: FontWeight.w600);

  /// Height that fits two name lines, provider, amount, date and badges at the
  /// current text scale.
  static double extentFor(BuildContext context) {
    final theme = Theme.of(context);
    final typo = theme.extension<HoomiTypography>()!;
    final scaler = MediaQuery.textScalerOf(context);
    double line(TextStyle? style) {
      final painter = TextPainter(
        text: TextSpan(text: 'Ag', style: style),
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final height = painter.height;
      painter.dispose();
      return height;
    }

    final meta = line(_metaStyle(theme));
    final badge = line(typo.labelStrong) + 4;
    return _padding * 2 +
        line(_nameStyle(theme)) * 2 +
        meta * 2 +
        line(_amountStyle(theme)) +
        badge +
        _gap * 4 +
        2;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final sub = subscription;
    final inactive = subscriptionLifecycle(sub) != SubscriptionLifecycle.active;

    return Semantics(
      button: true,
      label: subscriptionSemanticsLabel(context, sub),
      excludeSemantics: true,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(_padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  sub.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: _nameStyle(theme)?.copyWith(color: colors.ink),
                ),
                const SizedBox(height: _gap),
                Text(
                  sub.provider,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _metaStyle(theme)?.copyWith(color: colors.inkSoft),
                ),
                const Spacer(),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      formatSubscriptionMoney(
                        context,
                        sub.amount,
                        sub.currency,
                      ),
                      maxLines: 1,
                      softWrap: false,
                      style: _amountStyle(
                        theme,
                      ).copyWith(color: inactive ? colors.inkSoft : colors.ink),
                    ),
                  ),
                ),
                const SizedBox(height: _gap),
                Text(
                  formatSubscriptionDate(context, sub.nextBilling),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: _metaStyle(theme)?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(height: _gap),
                Row(
                  children: [
                    Flexible(child: CategoryBadge(category: sub.category)),
                    const SizedBox(width: HoomiSpacing.xs),
                    Flexible(
                      child: inactive
                          ? SubscriptionStatusPill(subscription: sub)
                          : BillingCycleBadge(billingCycle: sub.billingCycle),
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
