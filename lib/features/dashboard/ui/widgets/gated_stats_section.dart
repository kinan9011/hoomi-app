import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/env.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../payments/data/subscription_status_notifier.dart';
import '../../../payments/models/subscription_models.dart';
import 'stat_card.dart';

/// Locked upsell tiles for the premium analytics. They carry no data (value
/// is always "—"); tapping one opens billing.
///
/// Hidden while payments are off, and for anyone who already has premium —
/// a placeholder tile is noise to a user who can't upgrade further.
class GatedStatsSection extends ConsumerWidget {
  const GatedStatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!Env.paymentsEnabled) return const SizedBox.shrink();
    final hasPremium = ref.watch(
      subscriptionStatusNotifierProvider.select(
        (s) => s.valueOrNull?.tier.hasAccess(SubscriptionTier.premium) ?? false,
      ),
    );
    if (hasPremium) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    void openBilling() => context.push(Routes.billingRoot_);

    final tiles = <(IconData, String)>[
      (Icons.pie_chart_outline, l10n.analyticsCategoryValueTitle),
      (Icons.location_on_outlined, l10n.analyticsLocationValueTitle),
      (Icons.build_circle_outlined, l10n.dashboardMaintenanceCostsLabel),
      (Icons.star_outline, l10n.dashboardTopValueAssets),
      (Icons.verified_outlined, l10n.dashboardWarrantyPulse),
      (Icons.calendar_today_outlined, l10n.dashboardUpcomingMaintenanceLabel),
      (Icons.swap_horiz_outlined, l10n.analyticsLentItemsTitle),
    ];

    return StatCardGrid(
      children: [
        for (final (icon, label) in tiles)
          StatCard(
            icon: icon,
            label: label,
            value: '—',
            isLocked: true,
            onTap: openBilling,
          ),
      ],
    );
  }
}
