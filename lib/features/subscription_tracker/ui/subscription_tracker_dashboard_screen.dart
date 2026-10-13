import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import 'widgets/spend_breakdown_chart.dart';
import 'widgets/subscription_card.dart';
import 'widgets/subscription_list_enums.dart';
import 'widgets/subscription_tracker_stats_grid.dart';

/// Subscription tracker branch root.
///
/// The shell draws the AppBar with the menu button (manifest `show_drawer:
/// true`), so this screen deliberately has no AppBar of its own.
class SubscriptionTrackerDashboardScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerDashboardScreen({super.key});

  @override
  ConsumerState<SubscriptionTrackerDashboardScreen> createState() =>
      _SubscriptionTrackerDashboardScreenState();
}

class _SubscriptionTrackerDashboardScreenState
    extends ConsumerState<SubscriptionTrackerDashboardScreen> {
  Future<void>? _refreshInFlight;

  /// Upcoming renewals shown inline before "View all".
  static const int _upcomingPreviewCount = 5;

  Future<void> _handleRefresh() {
    return _refreshInFlight ??= _performRefresh().whenComplete(() {
      _refreshInFlight = null;
    });
  }

  Future<void> _performRefresh() async {
    ref.invalidate(subscriptionTrackerStatsProvider);
    ref.invalidate(subscriptionTrackerUpcomingProvider);
    ref.invalidate(subscriptionTrackerListControllerProvider);

    await Future.wait<void>([
      _settle(ref.read(subscriptionTrackerStatsProvider.future)),
      _settle(ref.read(subscriptionTrackerUpcomingProvider.future)),
    ]);
  }

  /// Errors stay in the provider state and render as a localized message.
  Future<void> _settle<T>(Future<T> future) async {
    try {
      await future;
    } catch (_) {}
  }

  void _openCreate() => context.push(Routes.subscriptionTrackerCreate_);
  void _openAll() => context.push(Routes.subscriptionTrackerAll_);
  void _openExpenses() => context.push(Routes.subscriptionTrackerExpenses_);
  void _openBudgets() => context.push(Routes.subscriptionTrackerBudgets_);
  void _openImport() => context.push(Routes.subscriptionTrackerImport_);

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    final stats = statsAsync.asData?.value;
    final upcoming = upcomingAsync.asData?.value;
    final isInitialLoading =
        stats == null &&
        upcoming == null &&
        (statsAsync.isLoading || upcomingAsync.isLoading);
    final hasCompleteFailure =
        stats == null &&
        upcoming == null &&
        (statsAsync.hasError || upcomingAsync.hasError) &&
        !isInitialLoading;
    final hasPartialFailure =
        (statsAsync.hasError && stats == null) ||
        (upcomingAsync.hasError && upcoming == null);
    final isFirstRun =
        stats != null &&
        upcoming != null &&
        stats.activeCount == 0 &&
        stats.cancelledCount == 0 &&
        upcoming.isEmpty;

    final width = MediaQuery.sizeOf(context).width;
    final largeText = HoomiOneUi.isLargeText(context);

    Widget buildUpcomingSection() {
      if (upcoming == null) {
        if (upcomingAsync.isLoading) return const _SkeletonBlock(height: 160);
        return _DashboardSectionCard(
          semanticsLabel: l10n.subscriptionsUpcomingSemantics,
          title: l10n.subscriptionsUpcomingRenewals,
          child: ErrorView(
            message: l10n.subscriptionsErrorRefresh,
            onRetry: _handleRefresh,
          ),
        );
      }

      final preview = upcoming.take(_upcomingPreviewCount).toList();
      return _DashboardSectionCard(
        semanticsLabel: l10n.subscriptionsUpcomingSemantics,
        title: l10n.subscriptionsUpcomingRenewals,
        subtitle: l10n.subTrackerDue7d,
        trailing: upcoming.isNotEmpty
            ? TextButton.icon(
                onPressed: _openAll,
                icon: const Icon(Icons.view_list_rounded, size: 18),
                label: Text(l10n.subscriptionsViewAll),
              )
            : null,
        child: upcoming.isEmpty
            ? _CompactEmptyState(
                icon: Icons.event_available_rounded,
                title: l10n.subscriptionsNoUpcomingTitle,
                subtitle: l10n.subscriptionsNoUpcomingSubtitle,
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final subscription in preview) ...[
                    if (subscription != preview.first)
                      SizedBox(height: density.gap),
                    SubscriptionCard(
                      key: ValueKey(subscription.id),
                      subscription: subscription,
                      density: density,
                      onTap: () => context.push(
                        Routes.subscriptionTrackerDetail_(id: subscription.id),
                      ),
                    ),
                  ],
                ],
              ),
      );
    }

    Widget buildContentArea(bool wide) {
      final Widget? categorySection;
      if (stats != null && stats.byCategory.isNotEmpty) {
        categorySection = _DashboardSectionCard(
          semanticsLabel: l10n.subscriptionsSpendChartSemantics,
          title: l10n.subscriptionsSpendByCategory,
          subtitle: l10n.subTrackerPerMonthFull,
          child: SpendBreakdownChart(breakdown: stats.byCategory),
        );
      } else if (statsAsync.isLoading) {
        categorySection = const _SkeletonBlock(height: 160);
      } else {
        categorySection = null;
      }
      final upcomingSection = buildUpcomingSection();

      if (!wide || categorySection == null) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            upcomingSection,
            if (categorySection != null) ...[
              SizedBox(height: density.gap * 1.5),
              categorySection,
            ],
          ],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 6, child: upcomingSection),
          SizedBox(width: density.gap * 1.5),
          Expanded(flex: 5, child: categorySection),
        ],
      );
    }

    final navItems = [
      _NavItem(Icons.view_list_rounded, l10n.subscriptionsAll, _openAll),
      _NavItem(
        Icons.query_stats_rounded,
        l10n.subscriptionsExpenses,
        _openExpenses,
      ),
      _NavItem(
        Icons.savings_rounded,
        l10n.subTrackerBudgetsTitle,
        _openBudgets,
      ),
      _NavItem(
        Icons.file_upload_outlined,
        l10n.subTrackerImportTitle,
        _openImport,
      ),
    ];

    final Widget body;
    if (isInitialLoading) {
      body = Semantics(
        label: l10n.subscriptionsLoading,
        liveRegion: true,
        child: const _DashboardSkeleton(),
      );
    } else if (hasCompleteFailure) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: ErrorView(
          message: l10n.subscriptionsErrorRefresh,
          retryLabel: l10n.subscriptionsRefresh,
          onRetry: _handleRefresh,
        ),
      );
    } else if (isFirstRun) {
      body = EmptyStateView(
        icon: Icons.receipt_long_rounded,
        title: l10n.subscriptionsEmptyTitle,
        subtitle: l10n.stListDashboardEmptyBody,
        action: Wrap(
          alignment: WrapAlignment.center,
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            FilledButton.icon(
              onPressed: _openCreate,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.subscriptionsAdd),
            ),
            OutlinedButton.icon(
              onPressed: _openImport,
              icon: const Icon(Icons.file_upload_outlined),
              label: Text(l10n.subTrackerImportTitle),
            ),
          ],
        ),
      );
    } else {
      body = LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900 && !largeText;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hasPartialFailure) ...[
                HoomiInlineErrorBanner(
                  message: l10n.subscriptionsErrorRefresh,
                  retryLabel: l10n.subscriptionsRefresh,
                  onRetry: _handleRefresh,
                ),
                SizedBox(height: density.gap),
              ],
              if (stats != null)
                Semantics(
                  container: true,
                  label: l10n.subscriptionsOverviewSemantics,
                  child: SubscriptionTrackerStatsGrid(
                    stats: stats,
                    density: density,
                    upcomingCount: upcoming?.length,
                  ),
                )
              else if (statsAsync.isLoading)
                const _SkeletonBlock(height: 120),
              if (stats != null && stats.hasMultipleCurrencies) ...[
                SizedBox(height: density.gap),
                _CurrencySummaryWrap(
                  title: l10n.subscriptionsMonthlyTotalsByCurrency,
                  labels: [
                    for (final total in stats.byCurrency)
                      formatSubscriptionMoney(
                        context,
                        total.monthlyTotal,
                        total.currency,
                      ),
                  ],
                ),
              ],
              SizedBox(height: density.gap * 1.5),
              _SectionHeading(title: l10n.subscriptionsQuickActions),
              SizedBox(height: density.gap * 0.75),
              _NavGrid(items: navItems, gap: HoomiSpacing.sm),
              SizedBox(height: density.gap * 1.5),
              buildContentArea(wide),
            ],
          );
        },
      );
    }

    final showExtendedFab = width >= 600 && !largeText;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      floatingActionButton: isFirstRun
          ? null
          : showExtendedFab
          ? FloatingActionButton.extended(
              heroTag: null,
              tooltip: l10n.subscriptionsAdd,
              onPressed: _openCreate,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.subscriptionsAdd),
            )
          : FloatingActionButton(
              heroTag: null,
              tooltip: l10n.subscriptionsAdd,
              onPressed: _openCreate,
              child: const Icon(Icons.add_rounded),
            ),
      body: HoomiFoldAwarePane(
        child: RefreshIndicator.adaptive(
          onRefresh: _handleRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: HoomiOneUiResponsiveContent(
                  // At large text the One UI viewing header alone fills a
                  // phone screen; the shell AppBar already shows the title,
                  // so keep just a short intro line there.
                  child: largeText
                      ? Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: HoomiSpacing.md,
                          ),
                          child: Text(
                            l10n.subscriptionsDashboardSubtitle,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        )
                      : HoomiOneUiViewingHeader(
                          title: l10n.subscriptionsTitle,
                          subtitle: l10n.subscriptionsDashboardSubtitle,
                        ),
                ),
              ),
              SliverToBoxAdapter(
                child: HoomiOneUiResponsiveContent(
                  // Bottom room so the FAB never covers the last section.
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.xl2 * 2),
                  child: body,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

/// Equal-height navigation tiles. The column count follows the width and the
/// text scale so labels get at least ~150dp (more at large text) and never
/// break letter by letter.
class _NavGrid extends StatelessWidget {
  const _NavGrid({required this.items, required this.gap});

  final List<_NavItem> items;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(10) / 10;
    final minTile = 150 * (1 + (textScale - 1).clamp(0.0, 2.0) * 0.8);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = ((constraints.maxWidth + gap) / (minTile + gap))
            .floor()
            .clamp(1, items.length);
        final rows = <Widget>[];
        for (var i = 0; i < items.length; i += columns) {
          final rowItems = items.skip(i).take(columns).toList();
          if (rows.isNotEmpty) rows.add(SizedBox(height: gap));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var j = 0; j < columns; j++) ...[
                    if (j > 0) SizedBox(width: gap),
                    Expanded(
                      child: j < rowItems.length
                          ? _NavTile(item: rowItems[j])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
        }
        return Column(children: rows);
      },
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({required this.item});

  final _NavItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: item.label,
      excludeSemantics: true,
      child: Material(
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: item.onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: HoomiOneUi.minimumTouchTarget + HoomiSpacing.sm,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.secondaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.sm),
                      child: Icon(
                        item.icon,
                        size: 20,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      item.label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardSectionCard extends StatelessWidget {
  const _DashboardSectionCard({
    required this.title,
    required this.child,
    this.subtitle,
    this.semanticsLabel,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final String? semanticsLabel;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: semanticsLabel,
      child: HoomiOneUiFocusBlock(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SectionHeading(
              title: title,
              subtitle: subtitle,
              trailing: trailing,
            ),
            const SizedBox(height: HoomiSpacing.md),
            child,
          ],
        ),
      ),
    );
  }
}

/// Title (+ optional subtitle) with an optional trailing action. The action
/// drops below the title on narrow widths / large text instead of squeezing
/// the title into a letter-per-line column.
class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.subtitle, this.trailing});

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
    if (trailing == null) return heading;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 400 || HoomiOneUi.isLargeText(context)) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [heading, trailing!],
          );
        }
        return Row(
          children: [
            Expanded(child: heading),
            const SizedBox(width: HoomiSpacing.sm),
            trailing!,
          ],
        );
      },
    );
  }
}

class _CurrencySummaryWrap extends StatelessWidget {
  const _CurrencySummaryWrap({required this.title, required this.labels});

  final String title;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      container: true,
      label: '$title: ${labels.join(', ')}',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final label in labels)
                Chip(
                  avatar: Icon(
                    Icons.payments_outlined,
                    size: 18,
                    color: colorScheme.primary,
                  ),
                  label: Text(label),
                  labelStyle: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                  backgroundColor: colorScheme.surfaceContainerHigh,
                  side: BorderSide(color: colorScheme.outlineVariant),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompactEmptyState extends StatelessWidget {
  const _CompactEmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.lg,
      ),
      child: Column(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Icon(
                icon,
                size: 30,
                color: colorScheme.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonBlock extends StatelessWidget {
  const _SkeletonBlock({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(HoomiOneUi.mediumGridRadius),
        ),
      ),
    );
  }
}

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: _SkeletonBlock(height: 96)),
            SizedBox(width: HoomiSpacing.sm),
            Expanded(child: _SkeletonBlock(height: 96)),
          ],
        ),
        SizedBox(height: HoomiSpacing.sm),
        Row(
          children: [
            Expanded(child: _SkeletonBlock(height: 96)),
            SizedBox(width: HoomiSpacing.sm),
            Expanded(child: _SkeletonBlock(height: 96)),
          ],
        ),
        SizedBox(height: HoomiSpacing.lg),
        _SkeletonBlock(height: 120),
        SizedBox(height: HoomiSpacing.lg),
        _SkeletonBlock(height: 200),
      ],
    );
  }
}
