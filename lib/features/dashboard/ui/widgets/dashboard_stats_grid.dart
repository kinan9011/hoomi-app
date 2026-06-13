import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/appearance_notifier.dart';
import '../../data/dashboard_controller.dart';
import 'dashboard_inline_error.dart';
import 'stat_card.dart';

class DashboardStatsGrid extends ConsumerWidget {
  const DashboardStatsGrid({
    super.key,
    required this.statsSection,
    required this.maintenanceCount,
    required this.onRetry,
    required this.currency,
  });

  final DashboardSection statsSection;
  final int maintenanceCount;
  final VoidCallback onRetry;
  final String currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final density = ref.watch(appearanceNotifierProvider).density;
    final stats = statsSection.data;
    final isLoading = statsSection.isLoading && !statsSection.hasData;

    String? totalItems = isLoading
        ? null
        : NumberFormat.decimalPattern(locale).format(stats?.totalItems ?? 0);
    String? totalValue = isLoading
        ? null
        : NumberFormat.compactCurrency(
            locale: locale,
            name: currency,
            decimalDigits: 0,
          ).format(stats?.totalItemPrice ?? 0);
    String? totalLocations = isLoading
        ? null
        : NumberFormat.decimalPattern(locale).format(stats?.totalLocations ?? 0);
    String? maintenanceDue = isLoading
        ? null
        : NumberFormat.decimalPattern(locale).format(maintenanceCount);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (statsSection.isFailure) ...[
          DashboardInlineError(
            message: l10n.dashboardStatsError,
            retryLabel: l10n.dashboardStatsRetry,
            onRetry: onRetry,
          ),
          SizedBox(height: density.gap),
        ],
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.inventory_2_outlined,
                label: l10n.dashboardTotalItems,
                value: totalItems,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.shield_outlined,
                label: l10n.dashboardTotalValue,
                value: totalValue,
              ),
            ),
          ],
        ),
        SizedBox(height: density.gap),
        Row(
          children: [
            Expanded(
              child: StatCard(
                icon: Icons.place_outlined,
                label: l10n.dashboardLocations,
                value: totalLocations,
              ),
            ),
            SizedBox(width: density.gap),
            Expanded(
              child: StatCard(
                icon: Icons.event_note_outlined,
                label: l10n.dashboardMaintenanceDue,
                value: maintenanceDue,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
