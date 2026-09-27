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
    this.onItemsTap,
    this.onValueTap,
    this.onLocationsTap,
    this.onMaintenanceTap,
  });

  final DashboardSection statsSection;
  final int maintenanceCount;
  final VoidCallback onRetry;
  final String currency;

  /// Row taps — all unfiltered (the items list route parses no query
  /// params yet), so these open the module root rather than a filtered view.
  final VoidCallback? onItemsTap;
  final VoidCallback? onValueTap;
  final VoidCallback? onLocationsTap;
  final VoidCallback? onMaintenanceTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final density = ref.watch(appearanceNotifierProvider).density;
    final stats = statsSection.data;

    final isLoading = statsSection.isLoading && !statsSection.hasData;

    // PERFORMANCE: Instantiate formatters once per build to avoid jank.
    final decimalFormat = NumberFormat.decimalPattern(locale);
    final currencyFormat = NumberFormat.compactCurrency(
      locale: locale,
      name: currency,
      decimalDigits: 0,
    );

    // CLEAN CODE: Evaluate strings efficiently
    final totalItemsStr = isLoading
        ? null
        : decimalFormat.format(stats?.totalItems ?? 0);

    final totalValueStr = isLoading
        ? null
        : currencyFormat.format(stats?.totalItemPrice ?? 0);

    final totalLocationsStr = isLoading
        ? null
        : decimalFormat.format(stats?.totalLocations ?? 0);

    // Note: If maintenanceCount loads independently, reconsider tying its loading state to statsSection
    final maintenanceDueStr = isLoading
        ? null
        : decimalFormat.format(maintenanceCount);

    // PREPARE WIDGETS: Centralize the cards for cleaner layout logic
    final List<Widget> cards = [
      StatCard(
        icon: Icons.inventory_2_outlined,
        label: l10n.dashboardTotalItems,
        value: totalItemsStr,
        onTap: onItemsTap,
      ),
      StatCard(
        icon: Icons.shield_outlined,
        label: l10n.dashboardTotalValue,
        value: totalValueStr,
        onTap: onValueTap,
      ),
      StatCard(
        icon: Icons.place_outlined,
        label: l10n.dashboardLocations,
        value: totalLocationsStr,
        onTap: onLocationsTap,
      ),
      StatCard(
        icon: Icons.event_note_outlined,
        label: l10n.dashboardMaintenanceDue,
        value: maintenanceDueStr,
        onTap: onMaintenanceTap,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Error State
        if (statsSection.isFailure) ...[
          DashboardInlineError(
            message: l10n.dashboardStatsError,
            retryLabel: l10n.dashboardStatsRetry,
            onRetry: onRetry,
          ),
          SizedBox(height: density.gap),
        ],

        // RESPONSIVE LAYOUT: Adapts to mobile (2x2) or tablet/web (1x4)
        LayoutBuilder(
          builder: (context, constraints) {
            final isWideScreen = constraints.maxWidth > 600;

            // Tablet / Wide Screen Layout (1 row of 4)
            if (isWideScreen) {
              return Row(
                children: [
                  for (int i = 0; i < cards.length; i++) ...[
                    Expanded(child: cards[i]),
                    if (i < cards.length - 1) SizedBox(width: density.gap),
                  ],
                ],
              );
            }

            // Mobile Layout (2 rows of 2)
            return Column(
              children: [
                Row(
                  children: [
                    Expanded(child: cards[0]),
                    SizedBox(width: density.gap),
                    Expanded(child: cards[1]),
                  ],
                ),
                SizedBox(height: density.gap),
                Row(
                  children: [
                    Expanded(child: cards[2]),
                    SizedBox(width: density.gap),
                    Expanded(child: cards[3]),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
