import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/adaptive_shell.dart' show openModuleRoute;
import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../auth/auth_controller.dart';
import '../../payments/models/subscription_models.dart';
import '../../payments/ui/widgets/subscription_guard.dart';
import '../../printing/ui/widgets/printing_spools_widget.dart';
import '../../settings/controllers/collection_controller.dart';
import '../../shopping/data/shopping_list_preview_provider.dart';
import '../../shopping/data/shopping_lists_controller.dart';
import '../../shell/widgets/quick_create_fab.dart';
import '../../subscription_tracker/data/subscription_tracker_stats_provider.dart';
import '../../subscription_tracker/ui/widgets/subscription_tracker_widget.dart';
import '../../wardrobe/data/wardrobe_dashboard_summary_provider.dart';
import '../../wardrobe/ui/widgets/wardrobe_dashboard_card.dart';
import '../data/dashboard_controller.dart';
import '../data/dashboard_expenses_provider.dart'
    show expensesDashboardRawProvider;
import '../data/dashboard_layout_controller.dart';
import '../data/dashboard_staleness_provider.dart';
import '../data/dashboard_upcoming_provider.dart';
import '../data/dashboard_food_providers.dart';
import '../pantry_registry.dart';
import '../registry.dart';
import '../utilities/utilities_dashboard_data.dart';
import 'cached_staleness_pill.dart';
import 'no_collections_screen.dart';
import 'widgets/budget_progress_widget.dart';
import 'widgets/customize_dashboard_sheet.dart';
import 'widgets/dashboard_stats_grid.dart';
import 'widgets/discover_modules_card.dart';
import 'widgets/expenses_dashboard_section.dart';
import 'widgets/gated_stats_section.dart';
import 'widgets/home_pulse_card.dart';
import 'widgets/low_balance_alert_widget.dart';
import 'widgets/maintenance_alerts_section.dart';
import 'widgets/recent_items_section.dart';
import 'widgets/recent_transactions_widget.dart';
import 'widgets/upcoming_strip.dart';

/// Home tab. The shell draws the AppBar (manifest `show_drawer: true`), so
/// this screen never builds one — loading and error states included.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final groupInfo = ref.watch(
      collectionControllerProvider.select((s) => s.groupInfo),
    );
    // Only the whole-screen states are decided here; the sections watch
    // the full dashboard state themselves.
    final isInitialLoading = ref.watch(
      dashboardControllerProvider.select((s) => s.isInitialLoading),
    );
    final hasTotalFailure = ref.watch(
      dashboardControllerProvider.select((s) => s.hasTotalFailure),
    );

    if (groupInfo.isLoading && !groupInfo.hasValue) {
      return const Scaffold(body: LoadingView());
    }

    if (groupInfo.hasError && !groupInfo.hasValue) {
      // 404 = genuinely no group; anything else (offline, 401, 5xx) is a
      // failed load, so don't tell the user they have no home.
      return Scaffold(
        body: SafeArea(
          child: NoCollectionsScreen(
            loadFailed: groupInfo.error is! NotFoundException,
            onRetry: () =>
                ref.read(collectionControllerProvider.notifier).load(),
          ),
        ),
      );
    }

    if (isInitialLoading) {
      return Scaffold(
        body: SafeArea(
          child: LoadingView(
            message: l10n.dashboardLoading,
            semanticsLabel: l10n.dashboardLoading,
          ),
        ),
      );
    }

    if (hasTotalFailure) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.dashboardError,
            retryLabel: l10n.dashboardRetry,
            onRetry: ref.read(dashboardControllerProvider.notifier).load,
          ),
        ),
      );
    }

    return Scaffold(
      floatingActionButton: const QuickCreateFab(),
      body: SafeArea(
        child: RefreshIndicator(
          semanticsLabel: l10n.dashboardRefreshing,
          onRefresh: () => _refreshAll(ref),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final available = constraints.maxWidth;
              final contentWidth = math.min(
                kDashboardMaxContentWidth,
                available - 2 * HoomiOneUi.minimumSideMargin,
              );
              final columns = dashboardColumnCount(
                windowWidth: MediaQuery.sizeOf(context).width,
                contentWidth: contentWidth,
                textScale: MediaQuery.textScalerOf(context).scale(14) / 14,
              );
              final slivers = <Widget>[
                // Offline: discloses how old the cached numbers are.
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
                const SliverToBoxAdapter(child: _GreetingHeader()),
                SliverPadding(
                  // Clears the FAB so the last card stays tappable.
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.xl3 + 24),
                  sliver: SliverToBoxAdapter(
                    child: _DashboardSections(columns: columns),
                  ),
                ),
              ];

              if (columns == 1) {
                return HoomiOneUiResponsiveContent(
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: slivers,
                  ),
                );
              }
              // Wide: the side margins live inside the scroll view, so a
              // drag (or pull-to-refresh) on them still scrolls the page.
              final side = math.max(
                HoomiOneUi.minimumSideMargin,
                (available - kDashboardMaxContentWidth) / 2,
              );
              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: side),
                    sliver: SliverMainAxisGroup(slivers: slivers),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /// Pull-to-refresh reloads every section, not just the core stats: the
  /// dashboard-owned FutureProviders are invalidated (their widgets show
  /// their own loading state) while the indicator waits on the core load.
  static Future<void> _refreshAll(WidgetRef ref) {
    ref
      ..invalidate(dashboardUpcomingProvider)
      ..invalidate(expensesDashboardRawProvider)
      ..invalidate(dashboardLastFetchedAtProvider)
      ..invalidate(wardrobeDashboardSummaryProvider)
      ..invalidate(subscriptionTrackerStatsProvider)
      ..invalidate(dashboardRecentFoodProvider)
      ..invalidate(dashboardExpiringFoodProvider)
      ..invalidate(dashboardFoodWarningsProvider)
      ..invalidate(dashboardMeterRowsProvider)
      ..invalidate(shoppingListPreviewProvider);
    unawaited(ref.read(shoppingListsControllerProvider.notifier).refresh());
    return ref.read(dashboardControllerProvider.notifier).refresh();
  }
}

class _GreetingHeader extends ConsumerWidget {
  const _GreetingHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final firstName = ref.watch(
      authControllerProvider.select((s) => dashboardFirstName(s.user?.name)),
    );
    return HoomiOneUiViewingHeader(
      title: dashboardGreeting(l10n, firstName, DateTime.now()),
      subtitle: l10n.dashboardHomeInventory,
      action: IconButton(
        icon: const Icon(Icons.tune),
        tooltip: l10n.dashboardCustomizeTooltip,
        onPressed: () => CustomizeDashboardSheet.show(context),
      ),
    );
  }
}

/// Time-of-day greeting: morning 05–11, afternoon 12–17, evening otherwise.
@visibleForTesting
String dashboardGreeting(
  AppLocalizations l10n,
  String? firstName,
  DateTime now,
) {
  final hour = now.hour;
  final named = firstName != null && firstName.isNotEmpty;
  if (hour >= 5 && hour < 12) {
    return named
        ? l10n.dashboardGreetingWithUser(firstName)
        : l10n.dashboardGreetingWithoutUser;
  }
  if (hour >= 12 && hour < 18) {
    return named
        ? l10n.dashboardGreetingAfternoonWithUser(firstName)
        : l10n.dashboardGreetingAfternoon;
  }
  return named
      ? l10n.dashboardGreetingEveningWithUser(firstName)
      : l10n.dashboardGreetingEvening;
}

@visibleForTesting
String? dashboardFirstName(String? name) {
  final trimmed = name?.trim();
  if (trimmed == null || trimmed.isEmpty) return null;
  return trimmed.split(RegExp(r'\s+')).first;
}

/// Window width from which the dashboard may split into two columns.
/// (Below it — phones, landscape phones, small tablets — it stays a single
/// column.)
const double kDashboardTwoColumnMinWidth = 840;

/// Window width from which a third column is considered.
const double kDashboardThreeColumnMinWidth = 1400;

/// Widest the dashboard content gets; wider windows centre it.
const double kDashboardMaxContentWidth = HoomiOneUi.defaultMaxContentWidth;

/// Narrowest a column may get (at 100% text) in the 2- and 3-column layouts.
const double _kTwoColumnMinColumnWidth = 300;
const double _kThreeColumnMinColumnWidth = 360;

/// How many section columns the dashboard uses.
///
/// The window width gates the multi-column layouts; the content width (the
/// window minus the shell's rail/sidebar and the side margins) then has to
/// fit every column at its minimum width, scaled up a little for large text.
@visibleForTesting
int dashboardColumnCount({
  required double windowWidth,
  required double contentWidth,
  double textScale = 1.0,
}) {
  if (windowWidth < kDashboardTwoColumnMinWidth) return 1;
  final scale = textScale.clamp(1.0, 1.5);
  bool fits(int n, double minColumn) =>
      contentWidth >=
      n * minColumn * scale + (n - 1) * HoomiOneUi.sectionSpacing;
  if (windowWidth >= kDashboardThreeColumnMinWidth &&
      fits(3, _kThreeColumnMinColumnWidth)) {
    return 3;
  }
  return fits(2, _kTwoColumnMinColumnWidth) ? 2 : 1;
}

/// Masonry assignment: each item, in reading order, goes to the column
/// with the least estimated height so far (ties → the start-most column).
/// Every column keeps the items' relative order, and equal weights reduce
/// to plain alternation.
@visibleForTesting
List<List<T>> distributeDashboardColumns<T>(
  List<T> items,
  int columns,
  double Function(T item) weightOf,
) {
  final out = [for (var i = 0; i < columns; i++) <T>[]];
  final heights = List<double>.filled(columns, 0);
  for (final item in items) {
    var target = 0;
    for (var c = 1; c < columns; c++) {
      if (heights[c] < heights[target]) target = c;
    }
    out[target].add(item);
    heights[target] += weightOf(item);
  }
  return out;
}

/// Rough relative height of a section in a column — enough to keep the
/// masonry columns roughly even without measuring them.
double _sectionWeight(DashboardSectionId id) => switch (id) {
  DashboardSectionId.expenses => 4,
  DashboardSectionId.inventory => 2, // recent items list
  DashboardSectionId.pantry => 2,
  DashboardSectionId.utilities => 2,
  DashboardSectionId.wardrobe => 2,
  DashboardSectionId.printing => 1.5,
  DashboardSectionId.subscriptions => 1.5,
  DashboardSectionId.maintenance => 1.5,
  DashboardSectionId.upcoming => 1,
};

/// One piece of the dashboard in the multi-column layout.
class _Block {
  const _Block(this.key, this.child, {this.fullWidth = false, this.weight = 1});

  final Key key;
  final Widget child;

  /// Spans every column (greeting-level content: upcoming, hero + stats).
  final bool fullWidth;
  final double weight;
}

/// The user-ordered, user-filtered module sections.
///
/// [columns] == 1 stacks every section. With more, full-width blocks
/// (upcoming, the hero card + stats grid) span the page and each run of
/// other sections between them is split into masonry columns, keeping the
/// user's order.
class _DashboardSections extends ConsumerWidget {
  const _DashboardSections({this.columns = 1});

  final int columns;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(dashboardControllerProvider);
    final controller = ref.read(dashboardControllerProvider.notifier);
    final layout = ref.watch(dashboardLayoutControllerProvider);
    final enabledModules = ref.watch(permittedModulesProvider);
    final gap = ref.watch(
      appearanceNotifierProvider.select((s) => s.density.gap),
    );
    final currency =
        ref.watch(
          collectionControllerProvider.select(
            (s) => s.groupInfo.valueOrNull?.currency,
          ),
        ) ??
        'USD';

    bool enabled(HoomiModule m) => enabledModules.contains(m.id);
    void open(String route) => openModuleRoute(context, route);
    // Reports isn't always on; the hero card then falls back to the item
    // list rather than a route the disabled-module guard would bounce.
    final valueRoute = enabled(HoomiModule.reports)
        ? Routes.reports_
        : Routes.items_;
    void reloadExpenses() => ref.invalidate(expensesDashboardRawProvider);

    /// Header + premium-gated body, labelled like the section.
    Widget gatedSection(DashboardSectionId id, Widget child) {
      final label = id.label(l10n);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(label: label),
          SubscriptionGuard(
            requiredTier: SubscriptionTier.premium,
            featureName: label,
            child: child,
          ),
        ],
      );
    }

    // The inventory section's top half — hero card and KPI grids — reads
    // as page-level summary, so it spans the full width when split.
    Widget inventorySummary() => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomePulseCard(
          stats: state.stats.data,
          isLoading: !state.stats.hasData && !state.stats.isFailure,
          currency: currency,
          onTap: () => open(valueRoute),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        SectionHeader(label: l10n.dashboardInventorySnapshot),
        DashboardStatsGrid(
          statsSection: state.stats,
          maintenanceSection: state.maintenanceAlerts,
          showMaintenance: enabled(HoomiModule.maintenance),
          onRetry: controller.reloadStats,
          onItemsTap: () => open(Routes.items_),
          onLocationsTap: () => open(Routes.locations_),
          onTagsTap: () => open(Routes.tags_),
          onMaintenanceTap: () => open(Routes.maintenance_),
        ),
        SizedBox(height: gap),
        const GatedStatsSection(),
      ],
    );

    Widget recentItems() => RecentItemsSection(
      section: state.recentItems,
      onRetry: controller.reloadRecentItems,
      onOpenItem: (itemId) => context.push(Routes.itemsDetail_(id: itemId)),
      onSeeAll: () => open(Routes.items_),
      onAddItem: () => context.push(Routes.itemsNew_),
    );

    Widget sectionFor(DashboardSectionId id) => switch (id) {
      DashboardSectionId.upcoming => const UpcomingStrip(),
      DashboardSectionId.inventory => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          inventorySummary(),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
          recentItems(),
        ],
      ),
      DashboardSectionId.expenses => gatedSection(
        id,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const LowBalanceAlertWidget(),
            ExpensesDashboardSection(
              onSeeAll: () => open(Routes.expensesRoot_),
              onRetry: reloadExpenses,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            BudgetProgressWidget(
              onManage: () => context.push(Routes.expensesBudgets_),
              onRetry: reloadExpenses,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            RecentTransactionsWidget(
              onSeeAll: () => context.push(Routes.expensesTransactionsList_),
              onRetry: reloadExpenses,
            ),
          ],
        ),
      ),
      DashboardSectionId.wardrobe => gatedSection(
        id,
        const WardrobeDashboardCard(),
      ),
      DashboardSectionId.pantry => gatedSection(
        id,
        _RegisteredWidgets(pantryDashboardWidgets),
      ),
      DashboardSectionId.printing => gatedSection(
        id,
        const PrintingSpoolsWidget(),
      ),
      DashboardSectionId.subscriptions => gatedSection(
        id,
        const SubscriptionTrackerWidget(),
      ),
      DashboardSectionId.utilities => gatedSection(
        id,
        _RegisteredWidgets(utilitiesDashboardWidgets),
      ),
      DashboardSectionId.maintenance => MaintenanceAlertsSection(
        section: state.maintenanceAlerts,
        onRetry: controller.reloadMaintenanceAlerts,
      ),
    };

    final visibleSections = [
      for (final id in layout.order)
        if (!layout.hidden.contains(id) && id.isEnabledFor(enabledModules)) id,
    ];
    // `upcoming` renders nothing when it has nothing to say, so it alone
    // doesn't count as content.
    final allHidden = visibleSections.every(
      (id) => id == DashboardSectionId.upcoming,
    );

    final List<Widget> body;
    if (columns <= 1) {
      body = [
        for (final id in visibleSections) ...[
          KeyedSubtree(key: ValueKey(id), child: sectionFor(id)),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
        ],
      ];
    } else {
      final blocks = <_Block>[
        for (final id in visibleSections)
          if (id == DashboardSectionId.upcoming)
            _Block(ValueKey(id), sectionFor(id), fullWidth: true)
          else if (id == DashboardSectionId.inventory) ...[
            _Block(
              const ValueKey(kDashboardInventorySummaryKey),
              inventorySummary(),
              fullWidth: true,
            ),
            _Block(ValueKey(id), recentItems(), weight: _sectionWeight(id)),
          ] else
            _Block(ValueKey(id), sectionFor(id), weight: _sectionWeight(id)),
      ];
      body = [];
      final run = <_Block>[];
      void flushRun() {
        if (run.isEmpty) return;
        body
          ..add(
            _MasonryColumns(
              // A run shorter than the column count doesn't leave a
              // permanently empty column beside it.
              columns: math.min(columns, run.length),
              blocks: List.of(run),
            ),
          )
          ..add(const SizedBox(height: HoomiOneUi.sectionSpacing));
        run.clear();
      }

      for (final block in blocks) {
        if (!block.fullWidth) {
          run.add(block);
          continue;
        }
        flushRun();
        body
          ..add(KeyedSubtree(key: block.key, child: block.child))
          ..add(const SizedBox(height: HoomiOneUi.sectionSpacing));
      }
      flushRun();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.isRefreshing) ...[
          const LinearProgressIndicator(),
          const SizedBox(height: HoomiOneUi.internalPadding),
        ],
        ...body,
        if (allHidden) ...[
          EmptyStateView(
            icon: Icons.dashboard_customize_outlined,
            title: l10n.dashboardAllHiddenTitle,
            subtitle: l10n.dashboardAllHiddenBody,
            action: FilledButton.icon(
              onPressed: () => CustomizeDashboardSheet.show(context),
              icon: const Icon(Icons.tune),
              label: Text(l10n.dashboardCustomizeTitle),
            ),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),
        ],
        const DiscoverModulesCard(),
      ],
    );
  }
}

/// Key of the full-width hero + stats block in the multi-column layout.
@visibleForTesting
const String kDashboardInventorySummaryKey = 'dashboard-inventory-summary';

/// Independent columns (no shared row heights), filled by
/// [distributeDashboardColumns]. A [Row], so RTL mirrors it.
class _MasonryColumns extends StatelessWidget {
  const _MasonryColumns({required this.columns, required this.blocks});

  final int columns;
  final List<_Block> blocks;

  @override
  Widget build(BuildContext context) {
    final split = distributeDashboardColumns(blocks, columns, (b) => b.weight);
    return Row(
      key: const ValueKey('dashboard-masonry'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var c = 0; c < split.length; c++) ...[
          if (c > 0) const SizedBox(width: HoomiOneUi.sectionSpacing),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < split[c].length; i++) ...[
                  if (i > 0) const SizedBox(height: HoomiOneUi.sectionSpacing),
                  KeyedSubtree(key: split[c][i].key, child: split[c][i].child),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Registry-driven widgets of one module group (pantry, utilities), limited
/// to the modules the user has enabled.
class _RegisteredWidgets extends ConsumerWidget {
  const _RegisteredWidgets(this.registrations);

  final List<DashboardWidgetRegistration> registrations;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(permittedModulesProvider);
    final visible = registrations
        .where((w) => enabled.contains(w.module.id))
        .toList(growable: false);
    if (visible.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < visible.length; i++) ...[
          if (i > 0) const SizedBox(height: HoomiSpacing.md),
          visible[i].builder(),
        ],
      ],
    );
  }
}
