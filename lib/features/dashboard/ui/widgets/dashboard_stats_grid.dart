import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/dashboard_controller.dart';
import '../../models/dashboard_models.dart';
import 'dashboard_inline_error.dart';
import 'stat_card.dart';

/// Shown in place of a number the dashboard could not load — never a fake
/// "0" that reads as real data.
const String kDashboardMissingValue = '—';

class DashboardStatsGrid extends ConsumerWidget {
  const DashboardStatsGrid({
    super.key,
    required this.statsSection,
    required this.maintenanceSection,
    required this.onRetry,
    this.showMaintenance = true,
    this.onItemsTap,
    this.onLocationsTap,
    this.onTagsTap,
    this.onMaintenanceTap,
  });

  final DashboardSection<GroupStatistics> statsSection;
  final DashboardSection<List<MaintenanceAlert>> maintenanceSection;
  final VoidCallback onRetry;

  /// False when the maintenance module is off: its tile would count alerts
  /// the user can't open.
  final bool showMaintenance;

  /// Row taps — all unfiltered (the items list route parses no query
  /// params yet), so these open the module root rather than a filtered view.
  ///
  /// There is deliberately no value tile: the hero card above the grid
  /// already shows the household's total value.
  final VoidCallback? onItemsTap;
  final VoidCallback? onLocationsTap;
  final VoidCallback? onTagsTap;
  final VoidCallback? onMaintenanceTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final gap = ref.watch(
      appearanceNotifierProvider.select((s) => s.density.gap),
    );
    final stats = statsSection.data;
    final statsLoading = !statsSection.hasData && !statsSection.isFailure;
    final alerts = maintenanceSection.data;
    final alertsLoading =
        !maintenanceSection.hasData && !maintenanceSection.isFailure;

    final decimal = NumberFormat.decimalPattern(locale);

    // null → skeleton while loading; "—" when the load failed.
    String? statValue(num? Function(GroupStatistics s) pick, NumberFormat f) {
      if (stats != null) return f.format(pick(stats) ?? 0);
      return statsLoading ? null : kDashboardMissingValue;
    }

    final maintenanceValue = alerts != null
        ? decimal.format(alerts.length)
        : alertsLoading
        ? null
        : kDashboardMissingValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (statsSection.isFailure) ...[
          DashboardInlineError(
            message: l10n.dashboardStatsError,
            retryLabel: l10n.dashboardStatsRetry,
            onRetry: onRetry,
          ),
          SizedBox(height: gap),
        ],
        StatCardGrid(
          children: [
            StatCard(
              icon: Icons.inventory_2_outlined,
              label: l10n.dashboardTotalItems,
              value: statValue((s) => s.totalItems, decimal),
              onTap: onItemsTap,
            ),
            StatCard(
              icon: Icons.place_outlined,
              label: l10n.dashboardLocations,
              value: statValue((s) => s.totalLocations, decimal),
              onTap: onLocationsTap,
            ),
            StatCard(
              icon: Icons.sell_outlined,
              label: l10n.dashboardTagsStat,
              value: statValue((s) => s.totalTags, decimal),
              onTap: onTagsTap,
            ),
            if (showMaintenance)
              StatCard(
                icon: Icons.event_note_outlined,
                label: l10n.dashboardMaintenanceDue,
                value: maintenanceValue,
                onTap: onMaintenanceTap,
              ),
          ],
        ),
      ],
    );
  }
}
