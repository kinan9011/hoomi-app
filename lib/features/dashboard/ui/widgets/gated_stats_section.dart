import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import 'stat_card.dart';

/// Renders the 7 subscription-gated stat cards, each with a locked overlay.
/// Cards always receive value: '—' — no premium data is passed to this widget.
class GatedStatsSection extends ConsumerWidget {
  const GatedStatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Placeholder-only upsell cards; nothing to show while the app is free.
    if (!Env.paymentsEnabled) return const SizedBox.shrink();
    final unlocked = Env.devUnlockAll;
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Value by Category, Value by Location
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.pie_chart_outline,
                label: l10n.analyticsCategoryValueTitle,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.location_on_outlined,
                label: l10n.analyticsLocationValueTitle,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        // Row 2: Maintenance Costs, Top Value Assets
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.build_circle_outlined,
                label: l10n.dashboardMaintenanceCostsLabel,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.star_outline,
                label: l10n.dashboardTopValueAssets,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        // Row 3: Warranty Pulse, Upcoming Maintenance
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.verified_outlined,
                label: l10n.dashboardWarrantyPulse,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.calendar_today_outlined,
                label: l10n.dashboardUpcomingMaintenanceLabel,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        // Row 4: Lent Items (half-width, invisible filler on right)
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.swap_horiz_outlined,
                label: l10n.analyticsLentItemsTitle,
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ],
    );
  }
}
