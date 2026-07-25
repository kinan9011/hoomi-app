import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/quick_action_card.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import 'widgets/spend_breakdown_chart.dart';
import 'widgets/subscription_card.dart';
import 'widgets/subscription_tracker_stats_grid.dart';

class SubscriptionTrackerDashboardScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerDashboardScreen({super.key});

  @override
  ConsumerState<SubscriptionTrackerDashboardScreen> createState() =>
      _SubscriptionTrackerDashboardScreenState();
}

class _SubscriptionTrackerDashboardScreenState
    extends ConsumerState<SubscriptionTrackerDashboardScreen> {
  Future<void>? _refreshInFlight;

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
      _waitForProvider(
        ref.read(subscriptionTrackerStatsProvider.future),
      ),
      _waitForProvider(
        ref.read(subscriptionTrackerUpcomingProvider.future),
      ),
    ]);
  }

  Future<void> _waitForProvider<T>(Future<T> future) async {
    try {
      await future;
    } catch (_) {
      // The provider keeps the error state. The UI renders a safe, localized
      // error instead of allowing a refresh gesture to surface raw exceptions.
    }
  }

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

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
    final isCompletelyEmpty =
        stats != null &&
            upcoming != null &&
            stats.activeCount == 0 &&
            stats.cancelledCount == 0 &&
            upcoming.isEmpty;

    Widget buildUpcomingSection() {
      if (upcoming == null) {
        if (upcomingAsync.isLoading) {
          return _LoadingSection(message: l10n.subscriptionsLoading);
        }

        return _DashboardSectionCard(
          semanticsLabel: l10n.subscriptionsUpcomingSemantics,
          title: l10n.subscriptionsUpcomingRenewals,
          child: ErrorView(
            message: l10n.subscriptionsErrorRefresh,
            onRetry: _handleRefresh,
          ),
        );
      }

      final visibleCount = upcoming.length > 5 ? 5 : upcoming.length;

      return _DashboardSectionCard(
        semanticsLabel: l10n.subscriptionsUpcomingSemantics,
        title: l10n.subscriptionsUpcomingRenewals,
        trailing: upcoming.isNotEmpty
            ? TextButton.icon(
          onPressed: _openAllSubscriptions,
          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
          label: Text(l10n.subscriptionsViewAll),
        )
            : null,
        child: upcoming.isEmpty
            ? _CompactEmptyState(
          icon: Icons.event_available_rounded,
          title: l10n.subscriptionsNoUpcomingTitle,
          subtitle: l10n.subscriptionsNoUpcomingSubtitle,
        )
            : ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: visibleCount,
          separatorBuilder: (context, index) =>
              SizedBox(height: density.gap),
          itemBuilder: (context, index) {
            final subscription = upcoming[index];
            return SubscriptionCard(
              key: ValueKey(subscription.id),
              subscription: subscription,
              density: density,
              onTap: () => context.push(
                Routes.subscriptionTrackerDetail_(id: subscription.id),
              ),
            );
          },
        ),
      );
    }

    Widget buildResponsiveContentArea(_DashboardWindowSize windowSize) {
      final categorySection = stats != null && stats.byCategory.isNotEmpty
          ? _DashboardSectionCard(
        semanticsLabel: l10n.subscriptionsSpendChartSemantics,
        title: l10n.subscriptionsSpendByCategory,
        child: SpendBreakdownChart(breakdown: stats.byCategory),
      )
          : statsAsync.isLoading
          ? _LoadingSection(message: l10n.subscriptionsLoading)
          : null;
      final upcomingSection = buildUpcomingSection();

      if (!windowSize.isWide) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (categorySection != null) ...[
              categorySection,
              SizedBox(height: density.gap * 1.5),
            ],
            upcomingSection,
          ],
        );
      }

      if (categorySection == null) {
        return upcomingSection;
      }

      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 5, child: categorySection),
          SizedBox(width: density.gap * 1.5),
          Expanded(flex: 6, child: upcomingSection),
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, viewportConstraints) {
        final viewportWidth = viewportConstraints.maxWidth;
        final windowSize = _DashboardWindowSize.fromWidth(viewportWidth);
        final horizontalPadding = windowSize.horizontalPadding;
        final contentMaxWidth = windowSize.contentMaxWidth;

        // final actions = _buildAppBarActions(
        //   l10n: l10n,
        //   windowSize: windowSize,
        // );

        return Scaffold(
          backgroundColor: colorScheme.surface,
          floatingActionButton: FloatingActionButton.extended(
            heroTag: null,
            tooltip: l10n.subscriptionsAdd,
            onPressed: _openCreateSubscription,
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.subscriptionsAdd),
          ),
          body: RefreshIndicator.adaptive(
            onRefresh: _handleRefresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                // _OneUiDashboardAppBar(
                //   title: l10n.subscriptionsTitle,
                //   subtitle: l10n.subscriptionsDashboardSubtitle,
                //   expandedHeight: windowSize.appBarExpandedHeight,
                //   onBack: _navigateBack,
                //   actions: actions,
                // ),
                if (isInitialLoading)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: LoadingView(message: l10n.subscriptionsLoading),
                  )
                else if (hasCompleteFailure)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: _StateViewport(
                      horizontalPadding: horizontalPadding,
                      maxWidth: contentMaxWidth,
                      child: ErrorView(
                        message: l10n.subscriptionsErrorRefresh,
                        onRetry: _handleRefresh,
                      ),
                    ),
                  )
                else if (isCompletelyEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: _StateViewport(
                        horizontalPadding: horizontalPadding,
                        maxWidth: contentMaxWidth,
                        child: EmptyStateView(
                          icon: Icons.receipt_long_rounded,
                          title: l10n.subscriptionsEmptyTitle,
                          subtitle: l10n.subscriptionsEmptySubtitle,
                          action: FilledButton.icon(
                            onPressed: _openCreateSubscription,
                            icon: const Icon(Icons.add_rounded),
                            label: Text(l10n.subscriptionsAdd),
                          ),
                        ),
                      ),
                    )
                  else
                    SliverToBoxAdapter(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: contentMaxWidth),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                              horizontalPadding,
                              windowSize.topContentPadding,
                              horizontalPadding,
                              HoomiSpacing.xl2 * 3,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (hasPartialFailure) ...[
                                  _PartialErrorBanner(
                                    title: l10n.subscriptionsPartialErrorTitle,
                                    message: l10n.subscriptionsErrorRefresh,
                                    retryLabel: l10n.subscriptionsRefresh,
                                    onRetry: _handleRefresh,
                                  ),
                                  SizedBox(height: density.gap),
                                ],
                                if (stats != null) ...[
                                  Semantics(
                                    container: true,
                                    label: l10n.subscriptionsOverviewSemantics,
                                    child: SubscriptionTrackerStatsGrid(
                                      stats: stats,
                                      density: density,
                                    ),
                                  ),
                                  SizedBox(height: density.gap * 1.25),
                                ] else if (statsAsync.isLoading) ...[
                                  _LoadingSection(
                                    message: l10n.subscriptionsLoading,
                                  ),
                                  SizedBox(height: density.gap * 1.25),
                                ],
                                _SectionHeading(
                                  title: l10n.subscriptionsQuickActions,
                                ),
                                SizedBox(height: density.gap * 0.75),
                                _QuickActionsGrid(
                                  windowSize: windowSize,
                                  children: [
                                    QuickActionCard(
                                      icon: Icons.view_list_rounded,
                                      label: l10n.subscriptionsAll,
                                      color: colorScheme.primary,
                                      onTap: _openAllSubscriptions,
                                    ),
                                    QuickActionCard(
                                      icon: Icons.query_stats_rounded,
                                      label: l10n.subscriptionsExpenses,
                                      color: colorScheme.tertiary,
                                      onTap: _openExpenses,
                                    ),
                                    QuickActionCard(
                                      icon: Icons.savings_rounded,
                                      label: l10n.expensesBudgetTitle,
                                      color: colorScheme.secondary,
                                      onTap: _openBudgets,
                                    ),
                                    QuickActionCard(
                                      icon: Icons.file_upload_outlined,
                                      label: l10n.expensesImportTitle,
                                      color: colorScheme.primary,
                                      onTap: _openImport,
                                    ),
                                  ],
                                ),
                                if (stats != null &&
                                    stats.byCurrency.length > 1) ...[
                                  SizedBox(height: density.gap * 1.5),
                                  _SectionHeading(
                                    title:
                                    l10n.subscriptionsMonthlyTotalsByCurrency,
                                  ),
                                  SizedBox(height: density.gap * 0.75),
                                  _CurrencySummaryWrap(
                                    labels: stats.byCurrency
                                        .map(
                                          (currencyTotal) => _formatCurrencyTotal(
                                        context,
                                        currencyCode: currencyTotal.currency,
                                        amount: currencyTotal.monthlyTotal,
                                      ),
                                    )
                                        .toList(growable: false),
                                  ),
                                ],
                                SizedBox(height: density.gap * 1.5),
                                buildResponsiveContentArea(windowSize),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }

  // List<Widget> _buildAppBarActions({
  //   required AppLocalizations l10n,
  //   required _DashboardWindowSize windowSize,
  // }) {
  //   if (windowSize.isCompact) {
  //     return [
  //       IconButton(
  //         tooltip: l10n.subscriptionsAll,
  //         onPressed: _openAllSubscriptions,
  //         icon: const Icon(Icons.view_list_rounded),
  //       ),
  //       IconButton(
  //         tooltip: l10n.subscriptionsExpenses,
  //         onPressed: _openExpenses,
  //         icon: const Icon(Icons.query_stats_rounded),
  //       ),
  //       const SizedBox(width: HoomiSpacing.xs),
  //     ];
  //   }
  //
  //   return [
  //     IconButton(
  //       tooltip: l10n.subscriptionsRefresh,
  //       onPressed: _handleRefresh,
  //       icon: const Icon(Icons.refresh_rounded),
  //     ),
  //     IconButton(
  //       tooltip: l10n.subscriptionsAll,
  //       onPressed: _openAllSubscriptions,
  //       icon: const Icon(Icons.view_list_rounded),
  //     ),
  //     IconButton(
  //       tooltip: l10n.subscriptionsExpenses,
  //       onPressed: _openExpenses,
  //       icon: const Icon(Icons.query_stats_rounded),
  //     ),
  //     Padding(
  //       padding: const EdgeInsetsDirectional.only(
  //         start: HoomiSpacing.sm,
  //         end: HoomiSpacing.md,
  //       ),
  //       child: FilledButton.icon(
  //         onPressed: _openCreateSubscription,
  //         icon: const Icon(Icons.add_rounded),
  //         label: Text(l10n.subscriptionsAdd),
  //       ),
  //     ),
  //   ];
  // }

  String _formatCurrencyTotal(
      BuildContext context, {
        required String currencyCode,
        required num amount,
      }) {
    final locale = Localizations.localeOf(context).toLanguageTag();

    try {
      return NumberFormat.currency(
        locale: locale,
        name: currencyCode,
        symbol: currencyCode,
      ).format(amount);
    } catch (_) {
      final formattedAmount = NumberFormat.decimalPattern(locale).format(amount);
      return '$currencyCode $formattedAmount';
    }
  }

  // void _navigateBack() {
  //   context.go(Routes.dashboard_);
  // }

  void _openCreateSubscription() {
    context.push(Routes.subscriptionTrackerCreate_);
  }

  void _openAllSubscriptions() {
    context.push(Routes.subscriptionTrackerAll_);
  }

  void _openExpenses() {
    context.push(Routes.subscriptionTrackerExpenses_);
  }

  void _openBudgets() {
    context.push(Routes.subscriptionTrackerBudgets_);
  }

  void _openImport() {
    context.push(Routes.subscriptionTrackerImport_);
  }
}

// class _OneUiDashboardAppBar extends StatelessWidget {
//   const _OneUiDashboardAppBar({
//     required this.title,
//     required this.subtitle,
//     required this.expandedHeight,
//     required this.onBack,
//     required this.actions,
//   });
//
//   final String title;
//   final String subtitle;
//   final double expandedHeight;
//   final VoidCallback onBack;
//   final List<Widget> actions;
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final colorScheme = theme.colorScheme;
//
//     return SliverAppBar(
//       pinned: true,
//       stretch: true,
//       expandedHeight: expandedHeight,
//       toolbarHeight: 64,
//       backgroundColor: colorScheme.surface,
//       foregroundColor: colorScheme.onSurface,
//       surfaceTintColor: colorScheme.surfaceTint,
//       scrolledUnderElevation: 2,
//       leading: IconButton(
//         tooltip: MaterialLocalizations.of(context).backButtonTooltip,
//         onPressed: onBack,
//         icon: const BackButtonIcon(),
//       ),
//       actions: actions,
//       flexibleSpace: FlexibleSpaceBar(
//         stretchModes: const [StretchMode.fadeTitle],
//         titlePadding: const EdgeInsetsDirectional.fromSTEB(
//           24,
//           0,
//           24,
//           18,
//         ),
//         expandedTitleScale: 1.35,
//         title: Semantics(
//           header: true,
//           child: Text(
//             title,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: theme.textTheme.headlineSmall?.copyWith(
//               color: colorScheme.onSurface,
//               fontWeight: FontWeight.w700,
//               letterSpacing: -0.3,
//             ),
//           ),
//         ),
//         background: DecoratedBox(
//           decoration: BoxDecoration(color: colorScheme.surface),
//           child: SafeArea(
//             bottom: false,
//             child: Padding(
//               padding: const EdgeInsetsDirectional.fromSTEB(
//                 24,
//                 72,
//                 24,
//                 48,
//               ),
//               child: Align(
//                 alignment: AlignmentDirectional.bottomStart,
//                 child: Text(
//                   subtitle,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: theme.textTheme.bodyMedium?.copyWith(
//                     color: colorScheme.onSurfaceVariant,
//                     height: 1.35,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid({
    required this.windowSize,
    required this.children,
  });

  final _DashboardWindowSize windowSize;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: children.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: windowSize.quickActionColumns,
        mainAxisSpacing: HoomiSpacing.md,
        crossAxisSpacing: HoomiSpacing.md,
        childAspectRatio: windowSize.quickActionAspectRatio,
      ),
      itemBuilder: (context, index) => children[index],
    );
  }
}

class _DashboardSectionCard extends StatelessWidget {
  const _DashboardSectionCard({
    required this.title,
    required this.child,
    this.semanticsLabel,
    this.trailing,
  });

  final String title;
  final String? semanticsLabel;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      container: true,
      label: semanticsLabel,
      child: Material(
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SectionHeading(title: title, trailing: trailing),
              const SizedBox(height: HoomiSpacing.md),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: HoomiSpacing.sm),
          trailing!,
        ],
      ],
    );
  }
}

class _CurrencySummaryWrap extends StatelessWidget {
  const _CurrencySummaryWrap({required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      children: [
        for (final label in labels)
          Semantics(
            label: label,
            child: Chip(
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
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.sm,
                vertical: HoomiSpacing.xs,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
      ],
    );
  }
}

class _PartialErrorBanner extends StatelessWidget {
  const _PartialErrorBanner({
    required this.title,
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String title;
  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final messageContent = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.cloud_off_rounded,
          color: colorScheme.onErrorContainer,
        ),
        const SizedBox(width: HoomiSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onErrorContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final retryButton = TextButton(
      onPressed: onRetry,
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.onErrorContainer,
        minimumSize: const Size(48, 48),
      ),
      child: Text(retryLabel),
    );

    return Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        color: colorScheme.errorContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: colorScheme.error.withValues(alpha: 0.32),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 520) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    messageContent,
                    const SizedBox(height: HoomiSpacing.sm),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: retryButton,
                    ),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: messageContent),
                  const SizedBox(width: HoomiSpacing.sm),
                  retryButton,
                ],
              );
            },
          ),
        ),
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
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xl,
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
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingSection extends StatelessWidget {
  const _LoadingSection({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      container: true,
      liveRegion: true,
      label: message,
      child: Material(
        color: colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator.adaptive(),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StateViewport extends StatelessWidget {
  const _StateViewport({
    required this.horizontalPadding,
    required this.maxWidth,
    required this.child,
  });

  final double horizontalPadding;
  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: HoomiSpacing.xl,
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

enum _DashboardWindowSize {
  compact,
  medium,
  wide;

  static _DashboardWindowSize fromWidth(double width) {
    if (width >= 1024) {
      return _DashboardWindowSize.wide;
    }
    if (width >= 600) {
      return _DashboardWindowSize.medium;
    }
    return _DashboardWindowSize.compact;
  }

  bool get isCompact => this == _DashboardWindowSize.compact;

  bool get isWide => this == _DashboardWindowSize.wide;

  double get horizontalPadding => switch (this) {
    _DashboardWindowSize.compact => HoomiSpacing.md,
    _DashboardWindowSize.medium => HoomiSpacing.lg,
    _DashboardWindowSize.wide => HoomiSpacing.xl,
  };

  double get contentMaxWidth => switch (this) {
    _DashboardWindowSize.compact => 720,
    _DashboardWindowSize.medium => 960,
    _DashboardWindowSize.wide => 1240,
  };

  double get appBarExpandedHeight => switch (this) {
    _DashboardWindowSize.compact => 176,
    _DashboardWindowSize.medium => 164,
    _DashboardWindowSize.wide => 152,
  };

  double get topContentPadding => switch (this) {
    _DashboardWindowSize.compact => HoomiSpacing.lg,
    _DashboardWindowSize.medium => HoomiSpacing.xl,
    _DashboardWindowSize.wide => HoomiSpacing.xl,
  };

  int get quickActionColumns => switch (this) {
    _DashboardWindowSize.compact => 2,
    _DashboardWindowSize.medium => 4,
    _DashboardWindowSize.wide => 4,
  };

  double get quickActionAspectRatio => switch (this) {
    _DashboardWindowSize.compact => 1.35,
    _DashboardWindowSize.medium => 1.5,
    _DashboardWindowSize.wide => 2.0,
  };
}