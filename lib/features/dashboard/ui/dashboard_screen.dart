import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../auth/auth_controller.dart';
import '../../settings/controllers/collection_controller.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/dashboard_controller.dart';
import '../data/dashboard_staleness_provider.dart';
import 'cached_staleness_pill.dart';
import 'no_collections_screen.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/dashboard_stats_grid.dart';
import 'widgets/gated_stats_section.dart';
import 'widgets/home_pulse_card.dart';
import 'widgets/maintenance_alerts_section.dart';
import 'widgets/recent_items_section.dart';
import '../../payments/models/subscription_models.dart';
import '../../payments/ui/widgets/subscription_guard.dart';
import '../../shell/widgets/quick_create_fab.dart';
import '../../printing/ui/widgets/printing_spools_widget.dart';
import '../../subscription_tracker/ui/widgets/subscription_tracker_widget.dart';
import '../pantry_registry.dart';
import '../registry.dart';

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
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final firstName = _firstName(authState.user?.name);
    final enabledModules = ref.watch(enabledModulesProvider);

    // SCR-03: Show spinner while collection membership is being checked (D-09).
    if (collectionState.groupInfo is AsyncLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // SCR-03: When fetch fails (e.g. user has no group / 404), show NoCollectionsScreen (D-10).
    if (collectionState.groupInfo is AsyncError) {
      return const Scaffold(
        body: SafeArea(child: Center(child: NoCollectionsScreen())),
      );
    }

    if (state.isInitialLoading) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.dashboardLoading,
            semanticsLabel: l10n.dashboardLoading,
          ),
        ),
      );
    }

    if (state.hasTotalFailure) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.dashboardError,
            retryLabel: l10n.dashboardRetry,
            onRetry: controller.load,
          ),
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

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: CachedStalenessPill(
                      lastFetchedAtProvider: dashboardLastFetchedAtProvider,
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      HoomiSpacing.lg,
                      horizontalPadding,
                      HoomiSpacing.xl,
                    ),
                    sliver: Builder(
                      builder: (context) {
                        final inventoryOn = enabledModules.contains(
                          HoomiModule.inventory.id,
                        );
                        final pantryOn =
                            enabledModules.contains(HoomiModule.food.id) ||
                            enabledModules.contains(HoomiModule.supplies.id) ||
                            enabledModules.contains(HoomiModule.shopping.id) ||
                            enabledModules.contains(HoomiModule.recipes.id);
                        final printingOn = enabledModules.contains(
                          HoomiModule.printing.id,
                        );
                        final subsOn = enabledModules.contains(
                          HoomiModule.subscriptionTracker.id,
                        );
                        final utilitiesOn = enabledModules.contains(
                          HoomiModule.utilities.id,
                        );
                        final maintenanceOn = enabledModules.contains(
                          HoomiModule.maintenance.id,
                        );

                        final sections = <Widget>[
                          if (state.isRefreshing) ...[
                            const LinearProgressIndicator(),
                            const SizedBox(height: HoomiSpacing.md),
                          ],
                          DashboardHeader(firstName: firstName),
                          const SizedBox(height: HoomiSpacing.lg),
                          if (inventoryOn) ...[
                            HomePulseCard(
                              stats: state.stats.data,
                              maintenanceCount:
                                  state.maintenanceAlerts.data?.length ?? 0,
                              currency:
                                  collectionState
                                      .groupInfo
                                      .valueOrNull
                                      ?.currency ??
                                  'USD',
                            ),
                            const SizedBox(height: HoomiSpacing.lg),
                            const SectionHeader(label: 'Inventory Snapshot'),
                            const SizedBox(height: HoomiSpacing.sm),
                            DashboardStatsGrid(
                              statsSection: state.stats,
                              maintenanceCount:
                                  state.maintenanceAlerts.data?.length ?? 0,
                              onRetry: controller.reloadStats,
                              currency:
                                  collectionState
                                      .groupInfo
                                      .valueOrNull
                                      ?.currency ??
                                  'USD',
                            ),
                            SizedBox(height: density.gap),
                            const GatedStatsSection(),
                            const SizedBox(height: HoomiSpacing.lg),
                            RecentItemsSection(
                              section: state.recentItems,
                              onRetry: controller.reloadRecentItems,
                              onOpenItem: (itemId) =>
                                  context.go(Routes.itemsDetail_(id: itemId)),
                              onSeeAll: () => context.go(Routes.items_),
                            ),
                            const SizedBox(height: HoomiSpacing.lg),
                          ],
                          if (pantryOn) ...[
                            const SectionHeader(label: 'Pantry Snapshot'),
                            const SizedBox(height: HoomiSpacing.sm),
                            const SubscriptionGuard(
                              requiredTier: SubscriptionTier.premium,
                              featureName: 'Pantry',
                              child: _PantryDashboardWidgets(),
                            ),
                            const SizedBox(height: HoomiSpacing.lg),
                          ],
                          if (printingOn) ...[
                            const SectionHeader(label: '3D Printing'),
                            const SizedBox(height: HoomiSpacing.sm),
                            const SubscriptionGuard(
                              requiredTier: SubscriptionTier.premium,
                              featureName: 'Printing',
                              child: PrintingSpoolsWidget(),
                            ),
                            const SizedBox(height: HoomiSpacing.lg),
                          ],
                          if (subsOn) ...[
                            SectionHeader(label: l10n.subTrackerModule),
                            const SizedBox(height: HoomiSpacing.sm),
                            const SubscriptionGuard(
                              requiredTier: SubscriptionTier.premium,
                              featureName: 'Subscriptions',
                              child: SubscriptionTrackerWidget(),
                            ),
                            const SizedBox(height: HoomiSpacing.lg),
                          ],
                          if (utilitiesOn) ...[
                            SectionHeader(
                              label: l10n.utilitiesWidgetSectionHeader,
                            ),
                            const SizedBox(height: HoomiSpacing.sm),
                            const SubscriptionGuard(
                              requiredTier: SubscriptionTier.premium,
                              featureName: 'Utilities',
                              child: _UtilitiesDashboardWidgets(),
                            ),
                            const SizedBox(height: HoomiSpacing.lg),
                          ],
                          if (maintenanceOn)
                            MaintenanceAlertsSection(
                              section: state.maintenanceAlerts,
                              onRetry: controller.reloadMaintenanceAlerts,
                            ),
                        ];
                        return SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => sections[index],
                            childCount: sections.length,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _UtilitiesDashboardWidgets extends ConsumerWidget {
  const _UtilitiesDashboardWidgets();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(enabledModulesProvider);
    final visible = utilitiesDashboardWidgets
        .where((w) => enabled.contains(w.module.id))
        .toList(growable: false);
    if (visible.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < visible.length; i++) ...[
          visible[i].builder(),
          if (i != visible.length - 1) const SizedBox(height: HoomiSpacing.md),
        ],
      ],
    );
  }
}

class _PantryDashboardWidgets extends ConsumerWidget {
  const _PantryDashboardWidgets();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(enabledModulesProvider);
    final visible = pantryDashboardWidgets
        .where((w) => enabled.contains(w.module.id))
        .toList(growable: false);
    if (visible.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < visible.length; i++) ...[
          visible[i].builder(),
          if (i != visible.length - 1) const SizedBox(height: HoomiSpacing.md),
        ],
      ],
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
