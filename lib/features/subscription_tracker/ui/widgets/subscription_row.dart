import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/utils/subscription_http_url.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'subscription_card.dart';
import 'subscription_list_enums.dart';

/// Glyph for a subscription's thumb, by built-in category.
IconData subscriptionCategoryIcon(String category) {
  return switch (category.toLowerCase()) {
    'streaming' => Icons.movie_rounded,
    'software' => Icons.apps_rounded,
    'utilities' => Icons.bolt_rounded,
    'insurance' => Icons.shield_rounded,
    'fitness' => Icons.fitness_center_rounded,
    _ => HoomiModule.subscriptionTracker.glyph,
  };
}

/// Thumb for a subscription: its [icon] URL when set and valid, else (or when
/// the image fails to load) the category glyph.
// ponytail: plain Image.network, not HoomiNetworkImage: that one appends the
// access_token, which must not go to third-party icon hosts.
class SubscriptionThumb extends StatelessWidget {
  const SubscriptionThumb({
    super.key,
    required this.icon,
    required this.category,
    required this.size,
  });

  final String? icon;
  final String category;
  final double size;

  @override
  Widget build(BuildContext context) {
    final glyph = HThumb(
      icon: subscriptionCategoryIcon(category),
      hue: HoomiModule.subscriptionTracker.hue,
      size: size,
    );
    final url = icon?.trim() ?? '';
    if (url.isEmpty || !SubscriptionHttpUrl.isValid(url)) return glyph;
    final g = context.glass;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(
          math.min(size * 0.3, g.radius * 0.7),
        ),
        child: Image.network(
          url,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => glyph,
        ),
      ),
    );
  }
}

/// Short cycle suffix under a price ("a month", "a year", "Every 10 days").
String subscriptionPerCycleText(
  AppLocalizations l10n,
  String cycle,
  int? customDays,
) {
  return switch (cycle.toLowerCase()) {
    'weekly' => l10n.subsPerWeek,
    'monthly' => l10n.subsPerMonth,
    'quarterly' => l10n.subsPerQuarter,
    'yearly' => l10n.subsPerYear,
    'custom' when customDays != null && customDays > 0 => l10n.stFormEveryDays(
      customDays,
    ),
    _ => subscriptionCycleLabel(l10n, cycle),
  };
}

/// Calendar days from today to [date] (negative when past). Both calendar
/// dates are compared as UTC midnights, so a DST change in between (a 23 or
/// 25 hour day) or a UTC [date] against a local today never shifts by one.
int subscriptionDaysUntil(DateTime date, {DateTime? now}) {
  final today = now ?? DateTime.now();
  return DateTime.utc(
    date.year,
    date.month,
    date.day,
  ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
}

/// Glass list row for a subscription (`SubscriptionsScreen` row,
/// `hoomi-screens3.jsx:126`): category thumb, name, "Next: date" (a warn
/// pill when [soon]), trailing price + cycle. On narrow phones or with large
/// text the price moves under the name so neither is squeezed.
class SubscriptionRow extends StatelessWidget {
  const SubscriptionRow({
    super.key,
    required this.subscription,
    required this.onTap,
    this.soon = false,
    this.divider = false,
  });

  final TrackedSubscriptionOut subscription;
  final VoidCallback onTap;
  final bool soon;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final sub = subscription;
    final lifecycle = subscriptionLifecycle(sub);
    final date = formatSubscriptionDate(context, sub.nextBilling);
    final price = Text(
      formatSubscriptionMoney(context, sub.amount, sub.currency),
      maxLines: 1,
      softWrap: false,
      style: hText(
        context,
        16,
        weight: FontWeight.w800,
        color: lifecycle == SubscriptionLifecycle.active ? g.ink : g.inkSoft,
      ),
    );
    final cycle = Text(
      subscriptionPerCycleText(l10n, sub.billingCycle, sub.customDays),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: hText(context, 12.5, color: g.inkSoft),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked =
            constraints.maxWidth < 360 ||
            MediaQuery.textScalerOf(context).scale(1) > 1.3;
        final meta = Wrap(
          spacing: 6,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (soon)
              HPill(tone: HTone.warn, icon: Icons.event_rounded, label: date)
            else
              Text(l10n.subscriptionNextBilling(date)),
            if (lifecycle == SubscriptionLifecycle.paused)
              HPill(
                tone: HTone.warn,
                icon: Icons.pause_circle_outline_rounded,
                label: l10n.subTrackerStatusPaused,
              ),
            if (stacked)
              Wrap(
                spacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [price, cycle],
              ),
          ],
        );
        return Semantics(
          button: true,
          label: subscriptionSemanticsLabel(context, sub),
          onTap: onTap,
          excludeSemantics: true,
          child: HRow(
            divider: divider,
            onTap: onTap,
            leading: SubscriptionThumb(
              icon: sub.icon,
              category: sub.category,
              size: 44,
            ),
            title: Text(sub.name),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: meta,
            ),
            trailing: stacked
                ? null
                : ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth * 0.4,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerEnd,
                          child: price,
                        ),
                        cycle,
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}
