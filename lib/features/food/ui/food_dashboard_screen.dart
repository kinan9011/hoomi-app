import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/quick_action_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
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

  static const double _maxContentWidth = 1440;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    final statsAsync = ref.watch(foodStatsProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // void handleBack() {
    //   if (context.canPop()) {
    //     context.pop();
    //     return;
    //   }
    //   context.go(Routes.dashboard_);
    // }

    // final appBar = AppBar(
    //   title: Text(l10n.foodDashboardTitle),
    //   leading: IconButton(
    //     tooltip: MaterialLocalizations.of(context).backButtonTooltip,
    //     onPressed: handleBack,
    //     icon: const Icon(Icons.arrow_back),
    //   ),
    //   actions: [
    //     IconButton(
    //       tooltip: l10n.foodDashboardRefreshing,
    //       onPressed: state.status == FoodStatus.loading
    //           ? null
    //           : () => controller.refresh(),
    //       icon: const Icon(Icons.refresh),
    //     ),
    //     const SizedBox(width: HoomiSpacing.xs),
    //   ],
    // );

    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(
        // appBar: appBar,
        body: SafeArea(
          child: LoadingView(
            message: l10n.foodDashboardLoading,
            semanticsLabel: l10n.foodDashboardLoading,
          ),
        ),
      );
    }

    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        // appBar: appBar,
        body: SafeArea(
          child: ErrorView(
            message: l10n.foodDashboardError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      );
    }

    if (state.status == FoodStatus.empty) {
      return Scaffold(
        // appBar: appBar,
        body: SafeArea(
          child: EmptyStateView(
            icon: Icons.set_meal_outlined,
            title: l10n.foodDashboardEmpty,
            subtitle: l10n.foodDashboardEmptyBody,
            action: FilledButton.icon(
              onPressed: () => context.push(Routes.pantryFoodNew_),
              icon: const Icon(Icons.add),
              label: Text(l10n.foodDashboardEmptyCta),
            ),
          ),
        ),
      );
    }

    final expiryItems = state.items.where((item) => item.expiryDate != null).toList()
      ..sort((a, b) => a.expiryDate!.compareTo(b.expiryDate!));
    final topExpiryItems = expiryItems.take(5).toList(growable: false);
    final allWarnings = state.items
        .expand((item) => item.warnings)
        .toSet()
        .toList(growable: false);

    Future<void> refreshWarnings() async {
      ref.invalidate(foodWarningsRefreshProvider);

      try {
        await ref.read(foodWarningsRefreshProvider.future);
        await controller.refresh();
      } catch (_) {
        if (!context.mounted) return;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(l10n.foodWarningsRefreshError)),
          );
      }
    }

    return LayoutBuilder(
      builder: (context, rootConstraints) {
        final rootBreakpoint = rootConstraints.breakpoint;
        final addButton = rootBreakpoint == LayoutBreakpoint.compact
            ? FloatingActionButton(
          heroTag: null,
          tooltip: l10n.addFoodItemTooltip,
          onPressed: () => context.push(Routes.pantryFoodNew_),
          child: const Icon(Icons.add),
        )
            : FloatingActionButton.extended(
          heroTag: null,
          tooltip: l10n.addFoodItemTooltip,
          onPressed: () => context.push(Routes.pantryFoodNew_),
          icon: const Icon(Icons.add),
          label: Text(l10n.addFoodItemTooltip),
        );

        return Scaffold(
          // appBar: appBar,
          floatingActionButton: addButton,
          body: SafeArea(
            child: RefreshIndicator(
              semanticsLabel: l10n.foodDashboardRefreshing,
              onRefresh: controller.refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverLayoutBuilder(
                    builder: (context, constraints) {
                      final breakpoint = constraints.crossAxisExtent <= 0
                          ? rootBreakpoint
                          : BoxConstraints(
                        maxWidth: constraints.crossAxisExtent,
                      ).breakpoint;
                      final horizontalPadding = switch (breakpoint) {
                        LayoutBreakpoint.compact => HoomiSpacing.md,
                        LayoutBreakpoint.medium => HoomiSpacing.lg,
                        LayoutBreakpoint.expanded => HoomiSpacing.xl,
                      };

                      return SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          HoomiSpacing.md,
                          horizontalPadding,
                          HoomiSpacing.xl2 * 2,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(
                                maxWidth: _maxContentWidth,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (state.status == FoodStatus.failure) ...[
                                    _CachedDataErrorBanner(
                                      message: l10n.foodDashboardError,
                                      retryLabel: l10n.retry,
                                      onRetry: controller.retry,
                                    ),
                                    SizedBox(height: density.gap),
                                  ],
                                  _DashboardSection(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                      children: [
                                        Text(
                                          l10n.quickActionsTitle,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: HoomiSpacing.md),
                                        _QuickActionsGrid(
                                          breakpoint: breakpoint,
                                          colors: colors,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: density.gap),
                                  Semantics(
                                    container: true,
                                    child: FoodStatsGrid(
                                      statsAsync: statsAsync,
                                    ),
                                  ),
                                  SizedBox(height: density.gap),
                                  const FoodExpiryStatsChip(),
                                  SizedBox(height: density.gap),
                                  _DashboardSection(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                      children: [
                                        SectionHeader(
                                          label: l10n.foodExpiringSoon,
                                          actionLabel: l10n.foodSeeAll,
                                          onAction: () => context.push(
                                            Routes.pantryFood_,
                                          ),
                                        ),
                                        const SizedBox(height: HoomiSpacing.md),
                                        if (topExpiryItems.isEmpty)
                                          _InlineEmptyState(
                                            icon: Icons.event_available_outlined,
                                            message: l10n.foodNoExpiryItems,
                                          )
                                        else if (
                                        breakpoint ==
                                            LayoutBreakpoint.compact)
                                          SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              children: [
                                                for (var index = 0;
                                                index <
                                                    topExpiryItems.length;
                                                index++) ...[
                                                  if (index > 0)
                                                    const SizedBox(
                                                      width: HoomiSpacing.sm,
                                                    ),
                                                  SizedBox(
                                                    width: 288,
                                                    child: FoodExpiryAlertRow(
                                                      item:
                                                      topExpiryItems[index],
                                                      onTap: () => context.push(
                                                        Routes
                                                            .pantryFoodDetail_(
                                                          id: topExpiryItems[
                                                          index]
                                                              .id,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          )
                                        else
                                          LayoutBuilder(
                                            builder: (context, constraints) {
                                              final columns = breakpoint ==
                                                  LayoutBreakpoint.expanded
                                                  ? 3
                                                  : 2;
                                              final totalSpacing =
                                                  HoomiSpacing.md *
                                                      (columns - 1);
                                              final itemWidth =
                                                  (constraints.maxWidth -
                                                      totalSpacing) /
                                                      columns;

                                              return Wrap(
                                                spacing: HoomiSpacing.md,
                                                runSpacing: HoomiSpacing.md,
                                                children: [
                                                  for (final item
                                                  in topExpiryItems)
                                                    SizedBox(
                                                      width: itemWidth,
                                                      child:
                                                      FoodExpiryAlertRow(
                                                        item: item,
                                                        onTap: () =>
                                                            context.push(
                                                              Routes
                                                                  .pantryFoodDetail_(
                                                                id: item.id,
                                                              ),
                                                            ),
                                                      ),
                                                    ),
                                                ],
                                              );
                                            },
                                          ),
                                      ],
                                    ),
                                  ),
                                  if (allWarnings.isNotEmpty) ...[
                                    SizedBox(height: density.gap),
                                    FoodWarningBanner(
                                      warnings: allWarnings,
                                      onRefresh: refreshWarnings,
                                    ),
                                  ],
                                  SizedBox(height: density.gap),
                                  FoodRecentItemsSection(
                                    items: state.items,
                                    onSeeAll: () =>
                                        context.push(Routes.pantryFood_),
                                    onOpenItem: (id) => context.push(
                                      Routes.pantryFoodDetail_(id: id),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid({
    required this.breakpoint,
    required this.colors,
  });

  final LayoutBreakpoint breakpoint;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final actions = [
      _DashboardAction(
        icon: Icons.qr_code_scanner,
        label: l10n.scan,
        color: colors.primary,
        onTap: () => context.push(Routes.foodBarcodeScan_),
      ),
      _DashboardAction(
        icon: Icons.category_outlined,
        label: l10n.categories,
        color: colors.success,
        onTap: () => context.push(Routes.pantryFoodCategories_),
      ),
      _DashboardAction(
        icon: Icons.place_outlined,
        label: l10n.locations,
        color: colors.warning,
        onTap: () => context.push(Routes.locations_),
      ),
      _DashboardAction(
        icon: Icons.history,
        label: l10n.auditLog,
        color: colors.info,
        onTap: () => context.push(Routes.pantryFoodAuditGlobal_),
      ),
      _DashboardAction(
        icon: Icons.food_bank_outlined,
        label: l10n.allFood,
        color: colors.info,
        onTap: () => context.push(Routes.pantryFood_),
      ),
    ];

    final columnCount = switch (breakpoint) {
      LayoutBreakpoint.compact => 2,
      LayoutBreakpoint.medium => 3,
      LayoutBreakpoint.expanded => 5,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalSpacing = HoomiSpacing.md * (columnCount - 1);
        final itemWidth = (constraints.maxWidth - totalSpacing) / columnCount;

        return Wrap(
          spacing: HoomiSpacing.md,
          runSpacing: HoomiSpacing.md,
          children: [
            for (final action in actions)
              SizedBox(
                width: itemWidth,
                child: QuickActionCard(
                  icon: action.icon,
                  label: action.label,
                  color: action.color,
                  onTap: action.onTap,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _DashboardSection extends StatelessWidget {
  const _DashboardSection({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: child,
      ),
    );
  }
}

class _InlineEmptyState extends StatelessWidget {
  const _InlineEmptyState({
    required this.icon,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      container: true,
      label: message,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Row(
            children: [
              Icon(icon, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CachedDataErrorBanner extends StatelessWidget {
  const _CachedDataErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(
              Icons.cloud_off_outlined,
              color: theme.colorScheme.onErrorContainer,
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onErrorContainer,
                ),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(retryLabel),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardAction {
  const _DashboardAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
}