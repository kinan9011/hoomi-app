import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart';
import 'dashboard_inline_error.dart';
import 'stat_card.dart';

class DashboardStatsGrid extends StatelessWidget {
  const DashboardStatsGrid({
    super.key,
    required this.statsSection,
    required this.maintenanceCount,
    required this.onRetry,
  });

  final DashboardSection statsSection;
  final int maintenanceCount;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final stats = statsSection.data;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.dashboardInventorySnapshot,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        if (statsSection.isFailure) ...[
          const SizedBox(height: HoomiSpacing.md),
          DashboardInlineError(
            message: l10n.dashboardStatsError,
            retryLabel: l10n.dashboardStatsRetry,
            onRetry: onRetry,
          ),
        ],
        if (stats != null) ...[
          const SizedBox(height: HoomiSpacing.md),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = switch (constraints.breakpoint) {
                LayoutBreakpoint.compact => 1,
                LayoutBreakpoint.medium => 2,
                LayoutBreakpoint.expanded => 3,
              };

              final cards = [
                StatCard(
                  icon: Icons.inventory_2_outlined,
                  label: l10n.dashboardTotalItems,
                  value: NumberFormat.decimalPattern(
                    locale,
                  ).format(stats.totalItems),
                ),
                StatCard(
                  icon: Icons.shield_outlined,
                  label: l10n.dashboardTotalValue,
                  value: NumberFormat.compactCurrency(
                    locale: locale,
                    symbol: '\$',
                    decimalDigits: 0,
                  ).format(stats.totalItemPrice),
                ),
                StatCard(
                  icon: Icons.place_outlined,
                  label: l10n.dashboardLocations,
                  value: NumberFormat.decimalPattern(
                    locale,
                  ).format(stats.totalLocations),
                ),
                StatCard(
                  icon: Icons.event_note_outlined,
                  label: l10n.dashboardMaintenanceDue,
                  value: NumberFormat.decimalPattern(
                    locale,
                  ).format(maintenanceCount),
                ),
              ];

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cards.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: HoomiSpacing.md,
                  mainAxisSpacing: HoomiSpacing.md,
                  mainAxisExtent: columns == 1 ? 136 : 152,
                ),
                itemBuilder: (context, index) => cards[index],
              );
            },
          ),
        ],
      ],
    );
  }
}
