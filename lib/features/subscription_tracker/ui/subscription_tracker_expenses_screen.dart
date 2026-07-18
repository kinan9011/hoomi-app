import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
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
import '../models/subscription_tracker_models.dart';
import 'widgets/monthly_expense_chart.dart';

class SubscriptionTrackerExpensesScreen extends ConsumerWidget {
  const SubscriptionTrackerExpensesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesAsync = ref.watch(subscriptionTrackerMonthlyHistoryProvider);
    final listState = ref.watch(subscriptionTrackerListControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.subTrackerExpenses),
        backgroundColor: colors.bgRaised,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.file_download_outlined),
            tooltip: l10n.subTrackerExportTooltip,
            itemBuilder: (_) => [
              PopupMenuItem(
                enabled: false,
                child: Text(
                  l10n.subTrackerExportCsv,
                  style: TextStyle(color: colors.inkMuted),
                ),
              ),
              PopupMenuItem(
                enabled: false,
                child: Text(
                  l10n.subTrackerExportJson,
                  style: TextStyle(color: colors.inkMuted),
                ),
              ),
              PopupMenuItem(
                enabled: false,
                child: Text(
                  l10n.subTrackerExportPdf,
                  style: TextStyle(color: colors.inkMuted),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: expensesAsync.when(
          loading: () => LoadingView(message: l10n.subTrackerLoadingExpenses),
          error: (error, stack) => ErrorView(
            message: l10n.subTrackerErrorExpenses,
            onRetry: () =>
                ref.invalidate(subscriptionTrackerMonthlyHistoryProvider),
          ),
          data: (monthlyData) {
            final isEmpty =
                monthlyData.isEmpty || monthlyData.every((e) => e.total == 0);

            if (isEmpty) {
              return Center(
                child: EmptyStateView(
                  icon: Icons.bar_chart_outlined,
                  title: l10n.subTrackerEmptyExpensesTitle,
                  subtitle: l10n.subTrackerEmptyExpensesBody,
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async =>
                  ref.invalidate(subscriptionTrackerMonthlyHistoryProvider),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SectionHeader(label: l10n.subTrackerMonthlyExpensesHeader),
                    const SizedBox(height: HoomiSpacing.sm),
                    MonthlyExpenseChart(expenses: monthlyData, density: density),
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.subTrackerSubscriptionsHeader),
                    const SizedBox(height: HoomiSpacing.sm),
                    _ExpenseTable(
                      subscriptions: listState.allSubscriptions,
                      colors: colors,
                    ),
                    const SizedBox(height: HoomiSpacing.xl2),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─── Private widget ───────────────────────────────────────────────────────────

class _ExpenseTable extends StatelessWidget {
  const _ExpenseTable({required this.subscriptions, required this.colors});

  final List<TrackedSubscriptionOut> subscriptions;
  final HoomiColors colors;

  double _toMonthly(TrackedSubscriptionOut sub) {
    switch (sub.billingCycle.toLowerCase()) {
      case 'quarterly':
        return sub.amount / 3;
      case 'yearly':
      case 'annual':
        return sub.amount / 12;
      case 'weekly':
        return sub.amount * 52 / 12;
      default: // monthly
        return sub.amount;
    }
  }

  String _formatAmount(double value, String currency) =>
      '${currency.isNotEmpty ? '$currency ' : ''}${value.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final typography = theme.extension<HoomiTypography>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header row
        Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Name',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              ),
              Text(
                'Monthly',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Text(
                'Annual',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            ],
          ),
        ),
        Divider(color: colors.hairline),
        // Subscription rows
        for (final sub in subscriptions) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    sub.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      color: colors.inkSoft,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  _formatAmount(_toMonthly(sub), sub.currency),
                  style: typography.valueFigure.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Text(
                  _formatAmount(_toMonthly(sub) * 12, sub.currency),
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 13,
                    color: colors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          Divider(color: colors.hairlineSoft),
        ],
      ],
    );
  }
}
