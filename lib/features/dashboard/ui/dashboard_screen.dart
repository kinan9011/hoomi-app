import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../settings/controllers/collection_controller.dart';
import '../data/dashboard_controller.dart';
import 'no_collections_screen.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/dashboard_stats_grid.dart';
import 'widgets/home_pulse_card.dart';
import 'widgets/maintenance_alerts_section.dart';
import 'widgets/recent_items_section.dart';
import '../../shell/widgets/quick_create_fab.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authControllerProvider);
    final state = ref.watch(dashboardControllerProvider);
    final controller = ref.read(dashboardControllerProvider.notifier);
    // SCR-03: NoCollections guard — watch before any conditional returns (Riverpod rule).
    final collectionState = ref.watch(collectionControllerProvider);
    final firstName = _firstName(authState.user?.name);

    // SCR-03: Show spinner while collection membership is being checked (D-09).
    if (collectionState.groupInfo is AsyncLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // SCR-03: When fetch fails (e.g. user has no group / 404), show NoCollectionsScreen (D-10).
    if (collectionState.groupInfo is AsyncError) {
      return const Scaffold(
        body: Center(child: NoCollectionsScreen()),
      );
    }

    if (state.isInitialLoading) {
      return Scaffold(
        body: LoadingView(
          message: l10n.dashboardLoading,
          semanticsLabel: l10n.dashboardLoading,
        ),
      );
    }

    if (state.hasTotalFailure) {
      return Scaffold(
        body: ErrorView(
          message: l10n.dashboardError,
          retryLabel: l10n.dashboardRetry,
          onRetry: controller.load,
        ),
      );
    }

    return Scaffold(
      floatingActionButton: const QuickCreateFab(),
      body: SafeArea(
        child: RefreshIndicator(
          semanticsLabel: l10n.dashboardRefreshing,
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final horizontalPadding = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  HoomiSpacing.lg,
                  horizontalPadding,
                  HoomiSpacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: breakpoint == LayoutBreakpoint.expanded
                          ? 1120
                          : double.infinity,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (state.isRefreshing) ...[
                          const LinearProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        DashboardHeader(
                          firstName: firstName,
                          onRefresh: controller.refresh,
                          isRefreshing: state.isRefreshing,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        HomePulseCard(
                          stats: state.stats.data,
                          maintenanceCount:
                              state.maintenanceAlerts.data?.length ?? 0,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        DashboardStatsGrid(
                          statsSection: state.stats,
                          maintenanceCount:
                              state.maintenanceAlerts.data?.length ?? 0,
                          onRetry: controller.reloadStats,
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        RecentItemsSection(
                          section: state.recentItems,
                          onRetry: controller.reloadRecentItems,
                          onOpenItem: (itemId) =>
                              context.go(AppRoutes.itemDetail(itemId)),
                        ),
                        const SizedBox(height: HoomiSpacing.lg),
                        MaintenanceAlertsSection(
                          section: state.maintenanceAlerts,
                          onRetry: controller.reloadMaintenanceAlerts,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

String? _firstName(String? name) {
  final trimmed = name?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return null;
  }

  return trimmed.split(RegExp(r'\s+')).first;
}
