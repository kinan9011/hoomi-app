import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/theme/hoomi_typography.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import 'widgets/spend_breakdown_chart.dart';
import 'widgets/subscription_card.dart';
import 'widgets/subscription_tracker_stats_grid.dart';

class SubscriptionTrackerDashboardScreen extends ConsumerWidget {
  const SubscriptionTrackerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    Future<void> handleRefresh() async {
      ref.invalidate(subscriptionTrackerStatsProvider);
      ref.invalidate(subscriptionTrackerUpcomingProvider);
      ref.invalidate(subscriptionTrackerListControllerProvider);
      // Wait for both futures to settle so the spinner dismisses on completion.
      await Future.wait([
        ref.read(subscriptionTrackerStatsProvider.future),
        ref.read(subscriptionTrackerUpcomingProvider.future),
      ]);
    }

    // Loading state
    if (statsAsync.isLoading || upcomingAsync.isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Subscriptions'),
          backgroundColor: colors.bgRaised,
        ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: handleRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: const SizedBox(
                height: 400,
                child: LoadingView(message: 'Loading subscriptions...'),
              ),
            ),
          ),
        ),
      );
    }

    // Error state
    if (statsAsync.hasError || upcomingAsync.hasError) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Subscriptions'),
          backgroundColor: colors.bgRaised,
        ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: handleRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height:
                    MediaQuery.of(context).size.height -
                    AppBar().preferredSize.height -
                    MediaQuery.of(context).padding.top,
                child: ErrorView(
                  message: 'Could not load subscriptions. Pull to refresh.',
                  onRetry: handleRefresh,
                ),
              ),
            ),
          ),
        ),
      );
    }

    final stats = statsAsync.requireValue;
    final upcoming = upcomingAsync.requireValue;

    // Empty state
    if (stats.activeCount == 0 &&
        stats.cancelledCount == 0 &&
        upcoming.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Subscriptions'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go(Routes.dashboard_),
          ),
          backgroundColor: colors.bgRaised,
        ),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: handleRefresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height:
                    MediaQuery.of(context).size.height -
                    AppBar().preferredSize.height -
                    MediaQuery.of(context).padding.top,
                child: Center(
                  child: EmptyStateView(
                    icon: Icons.receipt_long_outlined,
                    title: 'No subscriptions yet',
                    subtitle: 'Track your recurring payments in one place.',
                    action: FilledButton(
                      onPressed: () =>
                          context.push(Routes.subscriptionTrackerCreate_),
                      child: const Text('Add subscription'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Full data layout
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscriptions'),
        backgroundColor: colors.bgRaised,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(Routes.dashboard_),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_outlined),
            tooltip: 'All subscriptions',
            onPressed: () => context.push(Routes.subscriptionTrackerAll_),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart_outlined),
            tooltip: 'Expenses',
            onPressed: () => context.push(Routes.subscriptionTrackerExpenses_),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add subscription',
        onPressed: () => context.push(Routes.subscriptionTrackerCreate_),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: handleRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SubscriptionTrackerStatsGrid(stats: stats, density: density),

              // Multi-currency chips — only when more than one currency
              if (stats.byCurrency.length > 1) ...[
                SizedBox(height: density.gap),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  children: stats.byCurrency.map((c) {
                    String label;
                    try {
                      label = NumberFormat.currency(
                        symbol: c.currency,
                        decimalDigits: 2,
                      ).format(c.monthlyTotal);
                    } catch (_) {
                      label =
                          '${c.currency} ${c.monthlyTotal.toStringAsFixed(2)}';
                    }
                    return Chip(
                      label: Text(
                        label,
                        style: Theme.of(
                          context,
                        ).extension<HoomiTypography>()!.valueFigure,
                      ),
                      backgroundColor: colors.surfaceAlt,
                    );
                  }).toList(),
                ),
              ],

              // Spend breakdown chart
              if (stats.byCategory.isNotEmpty) ...[
                SizedBox(height: density.gap),
                const SectionHeader(label: 'Spend by Category'),
                const SizedBox(height: HoomiSpacing.sm),
                SpendBreakdownChart(breakdown: stats.byCategory),
              ],

              // Upcoming renewals
              if (upcoming.isNotEmpty) ...[
                SizedBox(height: density.gap),
                const SectionHeader(label: 'Upcoming Renewals'),
                const SizedBox(height: HoomiSpacing.sm),
                ...upcoming
                    .take(5)
                    .map(
                      (sub) => Padding(
                        padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                        child: SubscriptionCard(
                          subscription: sub,
                          density: density,
                          onTap: () => context.push(
                            Routes.subscriptionTrackerDetail_(id: sub.id),
                          ),
                        ),
                      ),
                    ),
              ],

              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
