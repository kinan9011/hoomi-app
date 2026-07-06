import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/appearance_notifier.dart';
import 'stat_card.dart';

/// Renders the 7 subscription-gated stat cards, each with a locked overlay.
/// Cards always receive value: '—' — no premium data is passed to this widget.
class GatedStatsSection extends ConsumerWidget {
  const GatedStatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unlocked = Env.devUnlockAll;
    final density = ref.watch(appearanceNotifierProvider).density;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1: Value by Category, Value by Location
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.pie_chart_outline,
                label: 'Value by Category',
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.location_on_outlined,
                label: 'Value by Location',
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
                label: 'Maintenance Costs',
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.star_outline,
                label: 'Top Value Assets',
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
                label: 'Warranty Pulse',
                value: '—',
                isLocked: !unlocked,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.calendar_today_outlined,
                label: 'Upcoming Maintenance',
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
                label: 'Lent Items',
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
