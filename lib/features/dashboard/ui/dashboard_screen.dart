import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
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
import '../data/dashboard_expenses_provider.dart'
    show expensesDashboardRawProvider;
import '../data/dashboard_layout_controller.dart';
import '../data/dashboard_staleness_provider.dart';
import 'cached_staleness_pill.dart';
import 'no_collections_screen.dart';
import 'widgets/customize_dashboard_sheet.dart';
import 'widgets/dashboard_stats_grid.dart';
import 'widgets/discover_modules_card.dart';
import 'widgets/budget_progress_widget.dart';
import 'widgets/expenses_dashboard_section.dart';
import 'widgets/gated_stats_section.dart';
import 'widgets/home_pulse_card.dart';
import 'widgets/low_balance_alert_widget.dart';
import 'widgets/maintenance_alerts_section.dart';
import 'widgets/recent_items_section.dart';
import 'widgets/recent_transactions_widget.dart';
import 'widgets/upcoming_strip.dart';
import '../../payments/models/subscription_models.dart';
import '../../payments/ui/widgets/subscription_guard.dart';
import '../../shell/widgets/quick_create_fab.dart';
import '../../printing/ui/widgets/printing_spools_widget.dart';
import '../../subscription_tracker/ui/widgets/subscription_tracker_widget.dart';
import '../../wardrobe/ui/widgets/wardrobe_dashboard_card.dart';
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
      return const Scaffold(body: LoadingView());
    }

    // When fetch fails (e.g. user has no group / 404), show NoCollectionsScreen
    if (collectionState.groupInfo is AsyncError) {
      // 404 = genuinely no group; anything else (offline, 401, 5xx) is
      // retryable, so don't strand the user on "no home".
      final err = (collectionState.groupInfo as AsyncError).error;
      final isNoGroup = err is NotFoundException;
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: NoCollectionsScreen(
              onRetry: isNoGroup
                  ? null
                  : () =>
                        ref.read(collectionControllerProvider.notifier).load(),
            ),
          ),
        ),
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
                    action: IconButton(
                      icon: const Icon(Icons.tune),
                      tooltip: l10n.dashboardCustomizeTooltip,
                      onPressed: () => CustomizeDashboardSheet.show(context),
                    ),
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
                        final currency =
                            collectionState.groupInfo.valueOrNull?.currency ??
                            'USD';
                        final layout = ref.watch(
                          dashboardLayoutControllerProvider,
                        );

                        Widget guarded(String featureName, Widget child) =>
                            SubscriptionGuard(
                              requiredTier: SubscriptionTier.premium,
                              featureName: featureName,
                              child: child,
                            );

                        final builders =
                            <DashboardSectionId, Widget Function()>{
                              DashboardSectionId.upcoming: () =>
                                  const UpcomingStrip(),
                              DashboardSectionId.inventory: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  HomePulseCard(
                                    stats: state.stats.data,
                                    maintenanceCount:
                                        state.maintenanceAlerts.data?.length ??
                                        0,
                                    currency: currency,
                                    onTap: () => context.push(
                                      enabledModules.contains(
                                            HoomiModule.reports.id,
                                          )
                                          ? Routes.reports_
                                          : Routes.items_,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: HoomiOneUi.sectionSpacing,
                                  ),
                                  SectionHeader(
                                    label: l10n.dashboardInventorySnapshot,
                                  ),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  DashboardStatsGrid(
                                    statsSection: state.stats,
                                    maintenanceCount:
                                        state.maintenanceAlerts.data?.length ??
                                        0,
                                    onRetry: controller.reloadStats,
                                    currency: currency,
                                    onItemsTap: () => context.go(Routes.items_),
                                    onValueTap: () => context.push(
                                      enabledModules.contains(
                                            HoomiModule.reports.id,
                                          )
                                          ? Routes.reports_
                                          : Routes.items_,
                                    ),
                                    onLocationsTap: () =>
                                        context.go(Routes.locations_),
                                    onMaintenanceTap: () =>
                                        context.go(Routes.maintenance_),
                                  ),
                                  SizedBox(height: density.gap),
                                  const GatedStatsSection(),
                                  const SizedBox(
                                    height: HoomiOneUi.sectionSpacing,
                                  ),
                                  RecentItemsSection(
                                    section: state.recentItems,
                                    onRetry: controller.reloadRecentItems,
                                    onOpenItem: (itemId) => context.go(
                                      Routes.itemsDetail_(id: itemId),
                                    ),
                                    onSeeAll: () => context.go(Routes.items_),
                                  ),
                                ],
                              ),
                              DashboardSectionId.expenses: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SectionHeader(
                                    label: HoomiModule.expenses.label(l10n),
                                  ),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  guarded(
                                    'Expenses',
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        const LowBalanceAlertWidget(),
                                        ExpensesDashboardSection(
                                          onSeeAll: () => context.push(
                                            Routes.expensesRoot_,
                                          ),
                                          onRetry: () => ref.invalidate(
                                            expensesDashboardRawProvider,
                                          ),
                                        ),
                                        const SizedBox(height: HoomiSpacing.sm),
                                        BudgetProgressWidget(
                                          onManage: () => context.push(
                                            Routes.expensesBudgets_,
                                          ),
                                          onRetry: () => ref.invalidate(
                                            expensesDashboardRawProvider,
                                          ),
                                        ),
                                        const SizedBox(height: HoomiSpacing.sm),
                                        RecentTransactionsWidget(
                                          onSeeAll: () => context.push(
                                            Routes.expensesTransactionsList_,
                                          ),
                                          onRetry: () => ref.invalidate(
                                            expensesDashboardRawProvider,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              DashboardSectionId.wardrobe: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SectionHeader(
                                    label: HoomiModule.wardrobe.label(l10n),
                                  ),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  guarded(
                                    'Wardrobe',
                                    const WardrobeDashboardCard(),
                                  ),
                                ],
                              ),
                              DashboardSectionId.pantry: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SectionHeader(
                                    label: l10n.dashboardPantrySnapshot,
                                  ),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  guarded(
                                    'Pantry',
                                    const _PantryDashboardWidgets(),
                                  ),
                                ],
                              ),
                              DashboardSectionId.printing: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SectionHeader(
                                    label: l10n.dashboard3dPrinting,
                                  ),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  guarded(
                                    'Printing',
                                    const PrintingSpoolsWidget(),
                                  ),
                                ],
                              ),
                              DashboardSectionId.subscriptions: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SectionHeader(label: l10n.subTrackerModule),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  guarded(
                                    'Subscriptions',
                                    const SubscriptionTrackerWidget(),
                                  ),
                                ],
                              ),
                              DashboardSectionId.utilities: () => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SectionHeader(
                                    label: l10n.utilitiesWidgetSectionHeader,
                                  ),
                                  const SizedBox(height: HoomiSpacing.sm),
                                  guarded(
                                    'Utilities',
                                    const _UtilitiesDashboardWidgets(),
                                  ),
                                ],
                              ),
                              DashboardSectionId.maintenance: () =>
                                  MaintenanceAlertsSection(
                                    section: state.maintenanceAlerts,
                                    onRetry: controller.reloadMaintenanceAlerts,
                                  ),
                            };

                        final visibleSections = layout.order.where(
                          (id) =>
                              !layout.hidden.contains(id) &&
                              id.isEnabledFor(enabledModules),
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
                            for (final id in visibleSections) ...[
                              builders[id]!(),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                            ],
                            const DiscoverModulesCard(),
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
