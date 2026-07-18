import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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
import '../../../core/widgets/quick_action_card.dart';

class SubscriptionTrackerDashboardScreen extends ConsumerWidget {
  const SubscriptionTrackerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final typography = Theme.of(context).extension<HoomiTypography>()!;

    Future<void> handleRefresh() async {
      ref.invalidate(subscriptionTrackerStatsProvider);
      ref.invalidate(subscriptionTrackerUpcomingProvider);
      ref.invalidate(subscriptionTrackerListControllerProvider);
      await Future.wait([
        ref.read(subscriptionTrackerStatsProvider.future),
        ref.read(subscriptionTrackerUpcomingProvider.future),
      ]);
    }

    Widget buildAppBar({List<Widget>? actions}) {
      return SliverAppBar(
        title: Text(
          l10n.subscriptionsTitle,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.copyWith(color: colors.ink),
        ),
        backgroundColor: colors.surface,
        elevation: 0,
        pinned: true,
        scrolledUnderElevation: 1,
        shadowColor: colors.hairline,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.ink),
          onPressed: () => context.go(Routes.dashboard_),
        ),
        actions: actions,
      );
    }

    Widget buildScaffold({
      required Widget body,
      List<Widget>? actions,
      Widget? floatingActionButton,
    }) {
      return Scaffold(
        backgroundColor: colors.bg,
        floatingActionButton: floatingActionButton,
        body: SafeArea(
          child: RefreshIndicator(
            color: colors.accent,
            backgroundColor: colors.surface,
            onRefresh: handleRefresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // buildAppBar(actions: actions),
                body,
              ],
            ),
          ),
        ),
      );
    }

    if (statsAsync.isLoading || upcomingAsync.isLoading) {
      return buildScaffold(
        body: SliverFillRemaining(
          hasScrollBody: false,
          child: LoadingView(message: l10n.subscriptionsLoading),
        ),
      );
    }

    if (statsAsync.hasError || upcomingAsync.hasError) {
      return buildScaffold(
        body: SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            message: l10n.subscriptionsErrorRefresh,
            onRetry: handleRefresh,
          ),
        ),
      );
    }

    final stats = statsAsync.requireValue;
    final upcoming = upcomingAsync.requireValue;

    if (stats.activeCount == 0 &&
        stats.cancelledCount == 0 &&
        upcoming.isEmpty) {
      return buildScaffold(
        body: SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: EmptyStateView(
              icon: Icons.receipt_long_outlined,
              title: l10n.subscriptionsEmptyTitle,
              subtitle: l10n.subscriptionsEmptySubtitle,
              action: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentInk,
                ),
                onPressed: () =>
                    context.push(Routes.subscriptionTrackerCreate_),
                icon: const Icon(Icons.add),
                label: Text(l10n.subscriptionsAdd),
              ),
            ),
          ),
        ),
      );
    }

    return buildScaffold(
      actions: [
        IconButton(
          icon: Icon(Icons.list_outlined, color: colors.inkSoft),
          tooltip: l10n.subscriptionsAll,
          onPressed: () => context.push(Routes.subscriptionTrackerAll_),
        ),
        IconButton(
          icon: Icon(Icons.bar_chart_outlined, color: colors.inkSoft),
          tooltip: l10n.subscriptionsExpenses,
          onPressed: () => context.push(Routes.subscriptionTrackerExpenses_),
        ),
      ],
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        tooltip: l10n.subscriptionsAdd,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        elevation: 2,
        onPressed: () => context.push(Routes.subscriptionTrackerCreate_),
        child: const Icon(Icons.add),
      ),
      body: SliverToBoxAdapter(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SubscriptionTrackerStatsGrid(stats: stats, density: density),
                  SizedBox(height: density.gap),

                  // Responsive Quick Actions
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth > 600;
                      if (isWide) {
                        return Row(
                          children: [
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.list_outlined,
                                label: l10n.subscriptionsAll,
                                color: colors.primary,
                                onTap: () => context.push(
                                  Routes.subscriptionTrackerAll_,
                                ),
                              ),
                            ),
                            const SizedBox(width: HoomiSpacing.md),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.bar_chart_outlined,
                                label: l10n.subscriptionsExpenses,
                                color: colors.info,
                                onTap: () => context.push(
                                  Routes.subscriptionTrackerExpenses_,
                                ),
                              ),
                            ),
                            const SizedBox(width: HoomiSpacing.md),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.savings,
                                label: l10n.expensesBudgetTitle,
                                color: colors.success,
                                onTap: () => context.push(
                                  Routes.subscriptionTrackerBudgets_,
                                ),
                              ),
                            ),
                            const SizedBox(width: HoomiSpacing.md),
                            Expanded(
                              child: QuickActionCard(
                                icon: Icons.arrow_circle_up,
                                label: l10n.expensesImportTitle,
                                color: colors.success,
                                onTap: () => context.push(
                                  Routes.subscriptionTrackerImport_,
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      return GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: HoomiSpacing.md,
                        crossAxisSpacing: HoomiSpacing.md,
                        childAspectRatio: 2.5,
                        children: [
                          QuickActionCard(
                            icon: Icons.list_outlined,
                            label: l10n.subscriptionsAll,
                            color: colors.primary,
                            onTap: () =>
                                context.push(Routes.subscriptionTrackerAll_),
                          ),
                          QuickActionCard(
                            icon: Icons.bar_chart_outlined,
                            label: l10n.subscriptionsExpenses,
                            color: colors.info,
                            onTap: () => context.push(
                              Routes.subscriptionTrackerExpenses_,
                            ),
                          ),
                          QuickActionCard(
                            icon: Icons.savings,
                            label: l10n.expensesBudgetTitle,
                            color: colors.success,
                            onTap: () => context.push(
                              Routes.subscriptionTrackerBudgets_,
                            ),
                          ),
                          QuickActionCard(
                            icon: Icons.arrow_circle_up,
                            label: l10n.expensesImportTitle,
                            color: colors.success,
                            onTap: () =>
                                context.push(Routes.subscriptionTrackerImport_),
                          ),
                        ],
                      );
                    },
                  ),

                  if (stats.byCurrency.length > 1) ...[
                    SizedBox(height: density.gap),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.xs,
                      children: stats.byCurrency.map((c) {
                        String label;
                        try {
                          label = NumberFormat.currency(
                            symbol: c.currency,
                            decimalDigits: 2,
                          ).format(c.monthlyTotal);
                        } catch (_) {
                          label =
                              '\${c.currency} \${c.monthlyTotal.toStringAsFixed(2)}';
                        }
                        return Chip(
                          label: Text(
                            label,
                            style: typography.valueFigure.copyWith(
                              color: colors.ink,
                            ),
                          ),
                          backgroundColor: colors.surfaceAlt,
                          side: BorderSide(
                            color: colors.hairlineSoft,
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.md,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  if (stats.byCategory.isNotEmpty) ...[
                    SizedBox(height: density.gap * 1.5),
                    SectionHeader(label: l10n.subscriptionsSpendByCategory),
                    SizedBox(height: density.gap),
                    Container(
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(HoomiSpacing.lg),
                        border: Border.all(
                          color: colors.hairlineSoft,
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: colors.ink.withValues(alpha: 0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      child: SpendBreakdownChart(breakdown: stats.byCategory),
                    ),
                  ],

                  if (upcoming.isNotEmpty) ...[
                    SizedBox(height: density.gap * 1.5),
                    SectionHeader(label: l10n.subscriptionsUpcomingRenewals),
                    SizedBox(height: density.gap),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: upcoming.length > 5 ? 5 : upcoming.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: density.gap),
                      itemBuilder: (context, index) {
                        final sub = upcoming[index];
                        return SubscriptionCard(
                          subscription: sub,
                          density: density,
                          onTap: () => context.push(
                            Routes.subscriptionTrackerDetail_(id: sub.id),
                          ),
                        );
                      },
                    ),
                  ],

                  const SizedBox(
                    height: HoomiSpacing.xl2 * 3,
                  ), // Extra padding for FAB
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
