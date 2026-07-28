import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../auth/auth_controller.dart';
import '../../settings/controllers/collection_controller.dart';
import '../data/dashboard_controller.dart';
import '../data/dashboard_staleness_provider.dart';
import 'cached_staleness_pill.dart';
import 'no_collections_screen.dart';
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
  const DashboardScreen({
    super.key,
    // final bool showAppBar;
    // this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final authState = ref.watch(authControllerProvider);
    final state = ref.watch(dashboardControllerProvider);
    final controller = ref.read(dashboardControllerProvider.notifier);

    // Watch before any conditional returns (Riverpod rule)
    final collectionState = ref.watch(collectionControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final enabledModules = ref.watch(enabledModulesProvider);
    final firstName = _firstName(authState.user?.name);

    final greeting = firstName != null && firstName.trim().isNotEmpty
        ? l10n.dashboardGreetingWithUser(firstName)
        : l10n.dashboardGreetingWithoutUser;

    // Show spinner while collection membership is being checked
    if (collectionState.groupInfo is AsyncLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // When fetch fails (e.g. user has no group / 404), show NoCollectionsScreen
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
      // appBar: showAppBar ? _buildAppBar(context, ref) : null,
      floatingActionButton: const QuickCreateFab(),
      body: SafeArea(
        child: RefreshIndicator(
          semanticsLabel: l10n.dashboardRefreshing,
          onRefresh: controller.refresh,
          child: HoomiOneUiResponsiveContent(
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // 1. Online/Offline Cache Staleness Notification Pill
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: HoomiOneUi.internalPadding,
                    ),
                    child: CachedStalenessPill(
                      lastFetchedAtProvider: dashboardLastFetchedAtProvider,
                    ),
                  ),
                ),

                // 2. Generous Header (Viewing Area) conforming to One UI principles
                // When optional app bar support is enabled, hide this page header so the
                // title and navigation action remain single-source.
                SliverToBoxAdapter(
                  child: HoomiOneUiViewingHeader(
                    title: greeting,
                    subtitle: l10n.dashboardHomeInventory,
                  ),
                ),

                // 3. Main Dashboard Sections Column (Interaction Area)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      bottom: HoomiOneUi.largeSectionSpacing,
                    ),
                    child: Builder(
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

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (state.isRefreshing) ...[
                              const LinearProgressIndicator(),
                              const SizedBox(
                                height: HoomiOneUi.internalPadding,
                              ),
                            ],

                            // Inventory Snapshots Section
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
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                              SectionHeader(
                                label: l10n.dashboardInventorySnapshot,
                              ),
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
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                              RecentItemsSection(
                                section: state.recentItems,
                                onRetry: controller.reloadRecentItems,
                                onOpenItem: (itemId) =>
                                    context.go(Routes.itemsDetail_(id: itemId)),
                                onSeeAll: () => context.go(Routes.items_),
                              ),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                            ],

                            // Pantry Section
                            if (pantryOn) ...[
                              SectionHeader(
                                label: l10n.dashboardPantrySnapshot,
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                              const SubscriptionGuard(
                                requiredTier: SubscriptionTier.premium,
                                featureName: 'Pantry',
                                child: _PantryDashboardWidgets(),
                              ),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                            ],

                            // 3D Printing Section
                            if (printingOn) ...[
                              SectionHeader(label: l10n.dashboard3dPrinting),
                              const SizedBox(height: HoomiSpacing.sm),
                              const SubscriptionGuard(
                                requiredTier: SubscriptionTier.premium,
                                featureName: 'Printing',
                                child: PrintingSpoolsWidget(),
                              ),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                            ],

                            // Subscription Tracker Section
                            if (subsOn) ...[
                              SectionHeader(label: l10n.subTrackerModule),
                              const SizedBox(height: HoomiSpacing.sm),
                              const SubscriptionGuard(
                                requiredTier: SubscriptionTier.premium,
                                featureName: 'Subscriptions',
                                child: SubscriptionTrackerWidget(),
                              ),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                            ],

                            // Utilities Meter Section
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
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                            ],

                            // Maintenance Alerts Section
                            if (maintenanceOn)
                              MaintenanceAlertsSection(
                                section: state.maintenanceAlerts,
                                onRetry: controller.reloadMaintenanceAlerts,
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Commented out optional app bar builder helper method
  /*
  PreferredSizeWidget _buildAppBar(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      title: Text(l10n.dashboardTitle),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          tooltip: l10n.dashboardRefresh,
          onPressed: () => ref.read(dashboardControllerProvider.notifier).refresh(),
        ),
      ],
    );
  }
  */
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
