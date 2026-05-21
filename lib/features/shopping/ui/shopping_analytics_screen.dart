import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../settings/data/appearance_notifier.dart';
import '../data/shopping_analytics_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_frequency_table.dart';
import 'widgets/shopping_seasonal_grid.dart';
import 'widgets/shopping_spending_chart.dart';

/// Displays shopping analytics: spending chart, frequency table, seasonal suggestions.
class ShoppingAnalyticsScreen extends ConsumerWidget {
  const ShoppingAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAnalytics = ref.watch(shoppingAnalyticsControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Analytics')),
      body: asyncAnalytics.when(
        loading: () => const LoadingView(message: 'Loading analytics...'),
        error: (e, st) => ErrorView(
          message: 'Could not load analytics. Try again.',
          retryLabel: 'Retry',
          onRetry: () => ref.invalidate(shoppingAnalyticsControllerProvider),
        ),
        data: (analytics) => _analyticsBody(context, ref, analytics, density),
      ),
    );
  }

  Widget _analyticsBody(
    BuildContext context,
    WidgetRef ref,
    ShoppingAnalyticsOut analytics,
    HoomiDensity density,
  ) {
    final hasSpending =
        analytics.spending != null && analytics.spending!.byMonth.isNotEmpty;
    final hasFrequency = analytics.frequency != null &&
        analytics.frequency!.mostPurchased.isNotEmpty;
    final hasSeasonal = analytics.seasonal != null &&
        analytics.seasonal!.suggestions.isNotEmpty;

    if (!hasSpending && !hasFrequency && !hasSeasonal) {
      return const Center(
        child: EmptyStateView(
          icon: Icons.bar_chart_outlined,
          title: 'No spending data yet',
          subtitle:
              'Complete shopping lists to see your spending analytics here.',
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async =>
          ref.invalidate(shoppingAnalyticsControllerProvider),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(label: 'Spending'),
            if (analytics.spending != null)
              ShoppingSpendingChart(spending: analytics.spending!)
            else
              ShoppingSpendingChart(
                spending: const ShoppingSpendingAnalytics(
                  totalSpent: 0,
                  byCategory: [],
                  byMonth: [],
                ),
              ),
            SizedBox(height: density.gap),
            const SectionHeader(label: 'Purchase Frequency'),
            if (analytics.frequency != null)
              ShoppingFrequencyTable(frequency: analytics.frequency!)
            else
              ShoppingFrequencyTable(
                frequency: const ShoppingFrequencyAnalytics(
                  mostPurchased: [],
                  avgReorderIntervalDays: null,
                ),
              ),
            SizedBox(height: density.gap),
            const SectionHeader(label: 'Seasonal Suggestions'),
            if (analytics.seasonal != null)
              ShoppingSeasonalGrid(seasonal: analytics.seasonal!)
            else
              ShoppingSeasonalGrid(
                seasonal: const ShoppingSeasonalSuggestions(
                  suggestions: [],
                  currentSeason: '',
                ),
              ),
            const SizedBox(height: HoomiSpacing.xl2),
          ],
        ),
      ),
    );
  }
}
