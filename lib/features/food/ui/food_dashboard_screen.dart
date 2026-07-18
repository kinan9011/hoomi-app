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
        body: SafeArea(
          child: LoadingView(
            message: l10n.foodDashboardLoading,
            semanticsLabel: l10n.foodDashboardLoading,
          ),
        ),
      );
    }

    // State guard 2: total failure with no cached items
    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: SafeArea(
          child: ErrorView(
            message: l10n.foodDashboardError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    // State guard 3: empty pantry
    if (state.status == FoodStatus.empty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.foodDashboardTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
        ),
        body: SafeArea(
          child: EmptyStateView(
            icon: Icons.set_meal_outlined,
            title: l10n.foodDashboardEmpty,
            subtitle: l10n.foodDashboardEmptyBody,
            action: FilledButton(
              onPressed: () => context.push(Routes.pantryFoodNew_),
              child: Text(l10n.foodDashboardEmptyCta),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          tooltip: l10n.addFoodItemTooltip,
          onPressed: () => context.push(Routes.pantryFoodNew_),
          icon: const Icon(Icons.add),
          label: Text(l10n.addFoodItemTooltip),
        ),
      );
    }

    // Build expiry alert items: items with expiryDate, sorted ascending, max 5
    final expiryItems = state.items.where((i) => i.expiryDate != null).toList()
      ..sort((a, b) => a.expiryDate!.compareTo(b.expiryDate!));
    final topExpiryItems = expiryItems.take(5).toList();

    // Collect all warnings from items
    final allWarnings = state.items.expand((i) => i.warnings).toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.addFoodItemTooltip,
        onPressed: () => context.push(Routes.pantryFoodNew_),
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

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          HoomiSpacing.md,
                          horizontalPadding,
                          HoomiSpacing.xl,
                        ),
                        sliver: SliverList(
                          delegate: SliverChildListDelegate([
                            // Quick Actions Grid
                            _buildQuickActions(context, colors),
                            const SizedBox(height: HoomiSpacing.xl),

                            // Stats grid
                            FoodStatsGrid(statsAsync: statsAsync),
                            SizedBox(height: density.gap),
                            const FoodExpiryStatsChip(),
                            SizedBox(height: density.gap),

                            // Expiring soon section
                            SectionHeader(
                              label: l10n.foodExpiringSoon,
                              actionLabel: l10n.foodSeeAll,
                              onAction: () => context.push(Routes.pantryFood_),
                            ),
                            if (topExpiryItems.isNotEmpty) ...[
                              const SizedBox(height: HoomiSpacing.sm),
                              _buildExpiryItems(
                                topExpiryItems,
                                breakpoint,
                                context,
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
                                    await ref.read(
                                      foodWarningsRefreshProvider.future,
                                    );
                                    ref.invalidate(foodControllerProvider);
                                  } catch (_) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Could not refresh warnings.',
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                },
                              ),
                              SizedBox(height: density.gap),
                            ],
                            FoodRecentItemsSection(
                              items: state.items,
                              onSeeAll: () => context.push(Routes.pantryFood_),
                              onOpenItem: (id) => context.push(
                                Routes.pantryFoodDetail_(id: id),
                              ),
                            ),
                            const SizedBox(
                              height: HoomiSpacing.xl2 * 3,
                            ), // Bottom padding for FAB
                          ]),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context, HoomiColors colors) {
    return Wrap(
      spacing: HoomiSpacing.md,
      runSpacing: HoomiSpacing.md,
      alignment: WrapAlignment.center,
      children: [
        _QuickActionCard(
          icon: Icons.qr_code_scanner,
          label: 'Scan',
          color: colors.primary,
          onTap: () => context.push(Routes.foodBarcodeScan_),
        ),
        _QuickActionCard(
          icon: Icons.category_outlined,
          label: 'Categories',
          color: colors.success,
          onTap: () => context.push(Routes.pantryFoodCategories_),
        ),
        _QuickActionCard(
          icon: Icons.place_outlined,
          label: 'Locations',
          color: colors.warning,
          onTap: () => context.push(Routes.locations_),
        ),
        _QuickActionCard(
          icon: Icons.history,
          label: 'Audit Log',
          color: colors.info,
          onTap: () => context.push(Routes.pantryFoodAuditGlobal_),
        ),
        _QuickActionCard(
          icon: Icons.food_bank_outlined,
          label: 'Food',
          color: colors.info,
          onTap: () => context.push(Routes.pantryFood_),
        ),
      ],
    );
  }

  Widget _buildExpiryItems(
    List<dynamic> items,
    LayoutBreakpoint breakpoint,
    BuildContext context,
  ) {
    if (breakpoint == LayoutBreakpoint.compact) {
      // Mobile: Horizontal Scroll
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: items
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.only(right: HoomiSpacing.sm),
                  child: FoodExpiryAlertRow(
                    item: item,
                    onTap: () =>
                        context.push(Routes.pantryFoodDetail_(id: item.id)),
                  ),
                ),
              )
              .toList(),
        ),
      );
    } else {
      // Desktop/Tablet: Grid or Wrap
      return Wrap(
        spacing: HoomiSpacing.md,
        runSpacing: HoomiSpacing.sm,
        children: items
            .map(
              (item) => SizedBox(
                width: 300,
                child: FoodExpiryAlertRow(
                  item: item,
                  onTap: () =>
                      context.push(Routes.pantryFoodDetail_(id: item.id)),
                ),
              ),
            )
            .toList(),
      );
    }
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 85,
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
