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
import '../data/food_overview_data.dart';
import '../data/food_expiry_stats_provider.dart';
import '../data/food_stats_provider.dart';
import '../data/food_warnings_refresh_provider.dart';
import '../models/food_models.dart';
import 'widgets/food_expiry_alert_row.dart';
import 'widgets/food_expiry_stats_chip.dart';
import 'widgets/food_item_visuals.dart';
import 'widgets/food_recent_items_section.dart';
import 'widgets/food_stats_grid.dart';
import 'widgets/food_warning_banner.dart';

/// Pantry module root (manifest `pantryRoot`, `show_drawer: true`): the
/// shell draws the AppBar with the menu button, so no AppBar here.
///
/// An overview only — stats, what expires next, warnings, recent items.
/// Browsing/filtering lives on [FoodItemsListScreen] ("See all").
///
/// Reads [foodOverviewProvider], not `foodControllerProvider`: that one
/// carries the food list's search/filters and pagination, so using it here
/// made the dashboard show "pantry empty" or a filtered subset.
class FoodDashboardScreen extends ConsumerStatefulWidget {
  const FoodDashboardScreen({super.key});

  @override
  ConsumerState<FoodDashboardScreen> createState() =>
      _FoodDashboardScreenState();
}

class _FoodDashboardScreenState extends ConsumerState<FoodDashboardScreen> {
  static const double _maxContentWidth = 1440;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final itemsAsync = ref.watch(foodOverviewProvider);

    if (!itemsAsync.hasValue) {
      return Scaffold(
        body: SafeArea(
          top: false,
          child: itemsAsync.hasError
              ? ErrorView(
                  message: l10n.foodDashboardError,
                  retryLabel: l10n.retry,
                  onRetry: _refresh,
                )
              : LoadingView(
                  message: l10n.foodDashboardLoading,
                  semanticsLabel: l10n.foodDashboardLoading,
                ),
        ),
      );
    }

    final overview = itemsAsync.requireValue;
    if (overview.isEmpty) {
      return Scaffold(body: _FirstRunState(onRefresh: _refresh));
    }

    final density = ref.watch(appearanceNotifierProvider).density;
    final gap = SizedBox(height: density.gap);
    final expiring = overview.expiring;
    final warnings = overview.warnings;

    return LayoutBuilder(
      builder: (context, constraints) {
        final breakpoint = constraints.breakpoint;
        final isCompact = breakpoint == LayoutBreakpoint.compact;
        final isExpanded = breakpoint == LayoutBreakpoint.expanded;
        final horizontalPadding = switch (breakpoint) {
          LayoutBreakpoint.compact => HoomiSpacing.md,
          LayoutBreakpoint.medium => HoomiSpacing.lg,
          LayoutBreakpoint.expanded => HoomiSpacing.xl,
        };

        final expirySection = _ExpirySection(items: expiring);
        final recentSection = _DashboardSection(
          child: FoodRecentItemsSection(
            items: overview.recent,
            onSeeAll: _openAllFood,
            onOpenItem: _openFoodItem,
          ),
        );

        return Scaffold(
          floatingActionButton: isCompact
              ? FloatingActionButton(
                  heroTag: null,
                  tooltip: l10n.addFoodItemTooltip,
                  onPressed: _openNewFoodItem,
                  child: const Icon(Icons.add),
                )
              : null,
          body: SafeArea(
            top: false,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: RefreshIndicator(
                  semanticsLabel: l10n.foodDashboardRefreshing,
                  onRefresh: _refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      HoomiSpacing.md,
                      horizontalPadding,
                      // Clear the FAB.
                      HoomiSpacing.xl2 * 2,
                    ),
                    children: [
                      if (itemsAsync.hasError) ...[
                        _CachedDataErrorBanner(
                          message: l10n.foodDashboardError,
                          retryLabel: l10n.retry,
                          onRetry: _refresh,
                        ),
                        gap,
                      ],
                      _DashboardHero(
                        compact: isCompact,
                        onAdd: _openNewFoodItem,
                        onRefresh: _refresh,
                      ),
                      gap,
                      _ResponsiveOverview(breakpoint: breakpoint),
                      gap,
                      const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: FoodExpiryStatsChip(),
                      ),
                      if (warnings.isNotEmpty) ...[
                        gap,
                        FoodWarningBanner(
                          warnings: warnings,
                          onRefresh: _refreshWarnings,
                        ),
                      ],
                      gap,
                      if (isExpanded)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: expirySection),
                            SizedBox(width: density.gap),
                            Expanded(child: recentSection),
                          ],
                        )
                      else ...[
                        expirySection,
                        gap,
                        recentSection,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _refresh() async {
    ref
      ..invalidate(foodStatsProvider)
      ..invalidate(foodExpiryStatsProvider);
    try {
      ref.invalidate(foodOverviewProvider);
      await ref.read(foodOverviewProvider.future);
    } catch (_) {
      // The provider's error state renders the localized error UI.
    }
  }

  void _openNewFoodItem() => context.push(Routes.pantryFoodNew_);

  void _openAllFood() => context.push(Routes.pantryFood_);

  void _openFoodItem(String id) =>
      context.push(Routes.pantryFoodDetail_(id: id));

  Future<void> _refreshWarnings() async {
    final l10n = AppLocalizations.of(context)!;
    ref.invalidate(foodWarningsRefreshProvider);
    try {
      await ref.read(foodWarningsRefreshProvider.future);
      await _refresh();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.foodWarningsRefreshError)));
    }
  }
}

/// Empty pantry: explain the module and offer the two ways to start.
class _FirstRunState extends StatelessWidget {
  const _FirstRunState({required this.onRefresh});

  final RefreshCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: EmptyStateView(
                icon: Icons.set_meal_outlined,
                title: l10n.foodDashboardEmpty,
                subtitle: l10n.foodDashboardEmptyBody,
                action: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    FilledButton.icon(
                      onPressed: () => context.push(Routes.pantryFoodNew_),
                      icon: const Icon(Icons.add),
                      label: Text(
                        l10n.foodDashboardEmptyCta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => context.push(Routes.foodBarcodeScan_),
                      icon: const Icon(Icons.qr_code_scanner),
                      label: Text(
                        l10n.scanBarcode,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardHero extends StatelessWidget {
  const _DashboardHero({
    required this.compact,
    required this.onAdd,
    required this.onRefresh,
  });

  final bool compact;
  final VoidCallback onAdd;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: compact ? HoomiSpacing.sm : HoomiSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FoodHeading(
                  l10n.foodDashboardTitle,
                  style:
                      (compact
                              ? theme.textTheme.headlineLarge
                              : theme.textTheme.displaySmall)
                          ?.copyWith(
                            color: theme.colorScheme.onSurface,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                          ),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.foodDashboardSubtitle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: HoomiSpacing.lg),
            IconButton.filledTonal(
              tooltip: l10n.foodRefreshTooltip,
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            // Flexible: the label ellipsizes instead of overflowing the row
            // (600w ar@2x overflowed by ~18px before).
            Flexible(
              child: FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: Text(
                  l10n.addFoodItemTooltip,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ResponsiveOverview extends ConsumerWidget {
  const _ResponsiveOverview({required this.breakpoint});

  final LayoutBreakpoint breakpoint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = FoodStatsGrid(statsAsync: ref.watch(foodStatsProvider));
    final quickActions = _DashboardSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(label: l10n.quickActionsTitle),
          _QuickActionsGrid(breakpoint: breakpoint),
        ],
      ),
    );

    if (breakpoint != LayoutBreakpoint.expanded) {
      return Column(
        children: [
          quickActions,
          const SizedBox(height: HoomiSpacing.md),
          stats,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: quickActions),
        const SizedBox(width: HoomiSpacing.lg),
        Expanded(flex: 2, child: stats),
      ],
    );
  }
}

class _ExpirySection extends StatelessWidget {
  const _ExpirySection({required this.items});

  final List<FoodItemOut> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return _DashboardSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            label: l10n.foodExpiringSoon,
            actionLabel: l10n.foodSeeAll,
            onAction: () => context.push(Routes.pantryFood_),
          ),
          if (items.isEmpty)
            _InlineEmptyState(
              icon: Icons.event_available_outlined,
              message: l10n.foodNoExpiryItems,
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                // Two columns only when each row keeps >= 300dp.
                final columns = constraints.maxWidth >= 616 ? 2 : 1;
                final itemWidth =
                    (constraints.maxWidth - HoomiSpacing.md * (columns - 1)) /
                    columns;
                return Wrap(
                  spacing: HoomiSpacing.md,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    for (final item in items)
                      SizedBox(
                        width: itemWidth,
                        child: FoodExpiryAlertRow(
                          item: item,
                          onTap: () => context.push(
                            Routes.pantryFoodDetail_(id: item.id),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid({required this.breakpoint});

  final LayoutBreakpoint breakpoint;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final actions = <(IconData, String, Color, String)>[
      (
        Icons.qr_code_scanner,
        l10n.scan,
        colors.primary,
        Routes.foodBarcodeScan_,
      ),
      (Icons.food_bank_outlined, l10n.allFood, colors.info, Routes.pantryFood_),
      (
        Icons.category_outlined,
        l10n.categories,
        colors.success,
        Routes.pantryFoodCategories_,
      ),
      (
        Icons.place_outlined,
        l10n.locations,
        colors.warning,
        Routes.pantryLocations_,
      ),
      (
        Icons.history,
        l10n.auditLog,
        colors.inkSoft,
        Routes.pantryFoodAuditGlobal_,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // Columns from the real width (and text scale), so labels never get
        // squeezed into a sliver at 320dp / 2x text.
        final textScale = MediaQuery.textScalerOf(context).scale(1);
        final minTileWidth = 132 * (textScale > 1 ? textScale * 0.75 : 1);
        final maxColumns = breakpoint == LayoutBreakpoint.expanded ? 5 : 3;
        final columnCount = (constraints.maxWidth / minTileWidth).floor().clamp(
          1,
          maxColumns,
        );
        final itemWidth =
            (constraints.maxWidth - HoomiSpacing.md * (columnCount - 1)) /
            columnCount;

        return Wrap(
          spacing: HoomiSpacing.md,
          runSpacing: HoomiSpacing.md,
          children: [
            for (final (icon, label, color, route) in actions)
              SizedBox(
                width: itemWidth,
                child: QuickActionCard(
                  icon: icon,
                  label: label,
                  color: color,
                  onTap: () => context.push(route),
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
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: child,
      ),
    );
  }
}

class _InlineEmptyState extends StatelessWidget {
  const _InlineEmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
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
    final onContainer = theme.colorScheme.onErrorContainer;

    return Material(
      color: theme.colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.xs,
          HoomiSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_off_outlined, color: onContainer),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(color: onContainer),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(foregroundColor: onContainer),
              child: Text(retryLabel),
            ),
          ],
        ),
      ),
    );
  }
}
