import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/food_controller.dart';
import '../data/food_stats_provider.dart';
import '../data/food_warnings_refresh_provider.dart';
import 'widgets/food_expiry_alert_row.dart';
import 'widgets/food_expiry_stats_chip.dart';
import 'widgets/food_recent_items_section.dart';
import 'widgets/food_stats_grid.dart';
import 'widgets/food_warning_banner.dart';

class FoodDashboardScreen extends ConsumerWidget {
  const FoodDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    final statsAsync = ref.watch(foodStatsProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // State guard 1: initial loading with no cached items
    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: LoadingView(
          message: l10n.foodDashboardLoading,
          semanticsLabel: l10n.foodDashboardLoading,
        ),
      );
    }

    // State guard 2: total failure with no cached items
    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.foodDashboardError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      );
    }

    // State guard 3: empty pantry
    if (state.status == FoodStatus.empty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.foodDashboardTitle),
            leading: IconButton(
            icon: const Icon(Icons.arrow_back),
        onPressed: () => context.go(AppRoutes.dashboard),
      ),),
        body: EmptyStateView(
          icon: Icons.set_meal_outlined,
          title: l10n.foodDashboardEmpty,
          subtitle: l10n.foodDashboardEmptyBody,
          action: FilledButton(
            onPressed: () => context.push(AppRoutes.pantryFoodNew),
            child: Text(l10n.foodDashboardEmptyCta),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          tooltip: l10n.addFoodItemTooltip,
          onPressed: () => context.push(AppRoutes.pantryFoodNew),
          child: const Icon(Icons.add),
        ),
      );
    }

    // Build expiry alert items: items with expiryDate, sorted ascending, max 5
    final expiryItems =
        state.items
            .where((i) => i.expiryDate != null)
            .toList()
          ..sort((a, b) => a.expiryDate!.compareTo(b.expiryDate!));
    final topExpiryItems = expiryItems.take(5).toList();

    // Collect all warnings from items
    final allWarnings = state.items.expand((i) => i.warnings).toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.addFoodItemTooltip,
        onPressed: () => context.push(AppRoutes.pantryFoodNew),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          semanticsLabel: l10n.foodDashboardRefreshing,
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
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.bgRaised,
                    title: Text(
                      l10n.foodDashboardTitle,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: colors.ink,
                      ),
                    ),
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.list),
                        tooltip: l10n.viewAllFoodItems,
                        onPressed: () => context.push(AppRoutes.pantryFood),
                      ),
                      PopupMenuButton<String>(
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'audit',
                            child: ListTile(
                              leading: Icon(Icons.history),
                              title: Text('Audit log'),
                              dense: true,
                            ),
                          ),
                          PopupMenuItem(
                            value: 'byLocation',
                            child: ListTile(
                              leading: Icon(Icons.place_outlined),
                              title: Text('By location'),
                              dense: true,
                            ),
                          ),
                        ],
                        onSelected: (v) {
                          if (v == 'audit') {
                            context.push(AppRoutes.pantryFoodAuditGlobal);
                          }
                          if (v == 'byLocation') {
                            context.push(AppRoutes.foodByLocation);
                          }
                        },
                      ),
                    ],
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      HoomiSpacing.lg,
                      horizontalPadding,
                      HoomiSpacing.xl,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Stats grid
                        FoodStatsGrid(statsAsync: statsAsync),
                        SizedBox(height: density.gap),
                        const FoodExpiryStatsChip(),
                        SizedBox(height: density.gap),

                        // Expiring soon section
                        SectionHeader(
                          label: l10n.foodExpiringSoon,
                          actionLabel: l10n.foodSeeAll,
                          onAction: () => context.push(AppRoutes.pantryFood),
                        ),
                        if (topExpiryItems.isNotEmpty) ...[
                          const SizedBox(height: HoomiSpacing.sm),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: topExpiryItems
                                  .map(
                                    (item) => Padding(
                                      padding: const EdgeInsets.only(
                                        right: HoomiSpacing.sm,
                                      ),
                                      child: FoodExpiryAlertRow(
                                        item: item,
                                        onTap: () => context.push(
                                          AppRoutes.pantryFoodDetail(item.id),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],
                        SizedBox(height: density.gap),

                        // Safety warnings (conditional)
                        if (allWarnings.isNotEmpty) ...[
                          FoodWarningBanner(
                            warnings: allWarnings,
                            onRefresh: () async {
                              ref.invalidate(foodWarningsRefreshProvider);
                              try {
                                await ref.read(foodWarningsRefreshProvider.future);
                                ref.invalidate(foodControllerProvider);
                              } catch (_) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Could not refresh warnings.'),
                                    ),
                                  );
                                }
                              }
                            },
                          ),
                          SizedBox(height: density.gap),
                        ],

                        // Recent items section
                        SectionHeader(
                          label: l10n.foodRecentItems,
                          actionLabel: l10n.foodSeeAll,
                          onAction: () => context.push(AppRoutes.pantryFood),
                        ),
                        FoodRecentItemsSection(
                          items: state.items,
                          onSeeAll: () => context.push(AppRoutes.pantryFood),
                          onOpenItem:
                              (id) => context.push(
                                AppRoutes.pantryFoodDetail(id),
                              ),
                        ),
                        const SizedBox(height: HoomiSpacing.xl2),
                      ]),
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
