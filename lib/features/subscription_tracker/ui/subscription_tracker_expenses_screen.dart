import 'package:flutter/material.dart';
import '../../../core/widgets/inline_error_banner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/theme/hoomi_typography.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../data/subscription_tracker_repository.dart';
import '../data/export_helper.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/monthly_expense_chart.dart';
import 'widgets/subscription_filter_sheet.dart';

final _expensesQueryProvider =
    StateProvider.autoDispose<SubscriptionHistoryQuery>(
      (ref) => const SubscriptionHistoryQuery(months: 12),
    );

class SubscriptionTrackerExpensesScreen extends ConsumerWidget {
  const SubscriptionTrackerExpensesScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(_expensesQueryProvider);
    final expensesAsync = ref.watch(
      subscriptionTrackerMonthlyHistoryProvider(query),
    );
    final listState = ref.watch(subscriptionTrackerListControllerProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: Text(l10n.subTrackerExpenses),
        backgroundColor: colors.bgRaised,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            icon: Icon(Icons.tune, color: colors.ink),
            tooltip: l10n.subTrackerFilterTooltip,
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) => SubscriptionFilterSheet(
                  initialCategory: query.category,
                  initialActive: listState.activeFilter,
                  initialPausedOnly: listState.pausedOnly,
                  initialFrom: query.from,
                  initialTo: query.to,
                  showDateRange: true,
                  onApply: ({category, active, pausedOnly, from, to}) {
                    ref
                        .read(_expensesQueryProvider.notifier)
                        .update(
                          (q) => SubscriptionHistoryQuery(
                            months: q.months,
                            category: category,
                            active: active,
                            from: from,
                            to: to,
                          ),
                        );
                    ref
                        .read(
                          subscriptionTrackerListControllerProvider.notifier,
                        )
                        .applyFilters(
                          category: category,
                          active: active,
                          pausedOnly: pausedOnly ?? false,
                        );
                  },
                ),
              );
            },
          ),
          PopupMenuButton<SubscriptionExportFormat>(
            icon: Icon(Icons.file_download_outlined, color: colors.ink),
            tooltip: l10n.subTrackerExportTooltip,
            color: colors.surface,
            onSelected: (format) => _export(context, ref, format),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: SubscriptionExportFormat.csv,
                child: Text(
                  l10n.subTrackerExportCsv,
                  style: TextStyle(color: colors.ink),
                ),
              ),
              PopupMenuItem(
                value: SubscriptionExportFormat.json,
                child: Text(
                  l10n.subTrackerExportJson,
                  style: TextStyle(color: colors.ink),
                ),
              ),
            ],
          ),
        ],
      ),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: expensesAsync.when(
            loading: () => LoadingView(message: l10n.subTrackerLoadingExpenses),
            error: (error, stack) => ErrorView(
              message: l10n.subTrackerErrorExpenses,
              onRetry: () => ref.invalidate(
                subscriptionTrackerMonthlyHistoryProvider(query),
              ),
            ),
            data: (monthlyData) {
              final isEmpty =
                  monthlyData.isEmpty || monthlyData.every((e) => e.total == 0);

              if (isEmpty && listState.allSubscriptions.isEmpty) {
                return Center(
                  child: EmptyStateView(
                    icon: Icons.bar_chart_outlined,
                    title: l10n.subTrackerEmptyExpensesTitle,
                    subtitle: l10n.subTrackerEmptyExpensesBody,
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(
                    subscriptionTrackerMonthlyHistoryProvider(query),
                  );
                  ref.invalidate(subscriptionTrackerStatsProvider);
                  try {
                    await Future.wait<void>([
                      ref
                          .read(
                            subscriptionTrackerMonthlyHistoryProvider(
                              query,
                            ).future,
                          )
                          .then<void>((_) {}),
                      ref
                          .read(subscriptionTrackerStatsProvider.future)
                          .then<void>((_) {}),
                    ]);
                  } catch (_) {
                    // Provider error states render the localized retry UI.
                  }
                },
                color: colors.accent,
                backgroundColor: colors.surface,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: HoomiOneUiResponsiveContent(
                        maxWidth: HoomiOneUi.detailMaxContentWidth,
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.md,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _SummaryCards(),
                            SizedBox(height: density.gap),
                            SectionHeader(label: l10n.subTrackerMonthlyHistory),
                            const SizedBox(height: HoomiSpacing.sm),
                            _PeriodTabs(currentMonths: query.months),
                            const SizedBox(height: HoomiSpacing.md),
                            MonthlyExpenseChart(
                              expenses: monthlyData,
                              density: density,
                            ),
                            SizedBox(height: density.gap),
                            SectionHeader(
                              label: l10n.subTrackerSubscriptionsHeader,
                            ),
                            const SizedBox(height: HoomiSpacing.sm),
                            _SubscriptionList(
                              subscriptions: listState.allSubscriptions,
                              colors: colors,
                            ),
                            const SizedBox(height: HoomiSpacing.xl2),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _export(
    BuildContext context,
    WidgetRef ref,
    SubscriptionExportFormat format,
  ) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    try {
      final repo = ref.read(subscriptionTrackerRepositoryProvider);
      final listState = ref.read(subscriptionTrackerListControllerProvider);

      final req = SubscriptionExportRequest(
        format: format,
        category: listState.categoryFilter,
        status: listState.activeFilter == null
            ? null
            : (listState.activeFilter! ? 'active' : 'inactive'),
      );
      final resp = await repo.exportSubscriptions(req);
      await exportAndSaveFile(resp);
    } catch (e) {
      scaffoldMessenger.showSnackBar(
        SnackBar(content: Text(l10n.subTrackerSaveError)),
      );
    }
  }
}

// ─── Private widgets ─────────────────────────────────────────────────────────

class _PeriodTabs extends ConsumerWidget {
  const _PeriodTabs({required this.currentMonths});

  final int currentMonths;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _PeriodChip(
            label: l10n.subTrackerPeriod6m,
            isSelected: currentMonths == 6,
            onSelected: () => ref
                .read(_expensesQueryProvider.notifier)
                .update(
                  (q) => SubscriptionHistoryQuery(
                    months: 6,
                    category: q.category,
                    active: q.active,
                    from: q.from,
                    to: q.to,
                  ),
                ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          _PeriodChip(
            label: l10n.subTrackerPeriod1y,
            isSelected: currentMonths == 12,
            onSelected: () => ref
                .read(_expensesQueryProvider.notifier)
                .update(
                  (q) => SubscriptionHistoryQuery(
                    months: 12,
                    category: q.category,
                    active: q.active,
                    from: q.from,
                    to: q.to,
                  ),
                ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          _PeriodChip(
            label: l10n.subTrackerPeriod2y,
            isSelected: currentMonths == 24,
            onSelected: () => ref
                .read(_expensesQueryProvider.notifier)
                .update(
                  (q) => SubscriptionHistoryQuery(
                    months: 24,
                    category: q.category,
                    active: q.active,
                    from: q.from,
                    to: q.to,
                  ),
                ),
          ),
        ],
      ),
    );
  }
}

class _PeriodChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const _PeriodChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
    );
  }
}

class _SummaryCards extends ConsumerWidget {
  const _SummaryCards();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final typography = Theme.of(context).extension<HoomiTypography>()!;

    return statsAsync.when(
      data: (stats) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final monthly = _StatCard(
              title: l10n.subTrackerMonthlyTotal,
              amount: stats.monthlyTotal,
              colors: colors,
              typography: typography,
            );
            final yearly = _StatCard(
              title: l10n.subTrackerYearlyTotal,
              amount: stats.yearlyTotal,
              colors: colors,
              typography: typography,
            );
            if (constraints.maxWidth < 520 || HoomiOneUi.isLargeText(context)) {
              return Column(
                children: [
                  monthly,
                  const SizedBox(height: HoomiSpacing.md),
                  yearly,
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: monthly),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: yearly),
              ],
            );
          },
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (e, st) => HoomiInlineErrorBanner(
        message: AppLocalizations.of(context)!.analyticsSectionError,
        retryLabel: AppLocalizations.of(context)!.commonRetry,
        onRetry: () => ref.invalidate(subscriptionTrackerStatsProvider),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.amount,
    required this.colors,
    required this.typography,
  });

  final String title;
  final double amount;
  final HoomiColors colors;
  final HoomiTypography typography;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final amountText = NumberFormat.decimalPattern(locale).format(amount);

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairlineSoft),
        boxShadow: [
          BoxShadow(
            color: colors.ink.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                size: 16,
                color: colors.accent,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            amountText,
            style: typography.valueFigure.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: colors.ink,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _SubscriptionList extends StatelessWidget {
  const _SubscriptionList({required this.subscriptions, required this.colors});

  final List<TrackedSubscriptionOut> subscriptions;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    if (subscriptions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.xl),
          child: Text(
            AppLocalizations.of(context)!.subTrackerNoSubscriptions,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: subscriptions
          .map(
            (sub) =>
                _SubscriptionExpenseCard(subscription: sub, colors: colors),
          )
          .toList(),
    );
  }
}

class _SubscriptionExpenseCard extends StatelessWidget {
  const _SubscriptionExpenseCard({
    required this.subscription,
    required this.colors,
  });

  final TrackedSubscriptionOut subscription;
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

  String _formatAmount(BuildContext context, double value, String currency) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return NumberFormat.currency(
      locale: locale,
      name: currency,
      symbol: currency.toUpperCase(),
    ).format(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final typography = theme.extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;

    final monthly = _toMonthly(subscription);
    final yearly = monthly * 12;

    return Container(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairlineSoft),
        boxShadow: [
          BoxShadow(
            color: colors.ink.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            alignment: Alignment.center,
            child: Text(
              subscription.name.isNotEmpty
                  ? subscription.name[0].toUpperCase()
                  : '?',
              style: theme.textTheme.titleMedium?.copyWith(
                color: colors.accentDeep,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subscription.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 15,
                    color: colors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subscription.provider.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subscription.provider,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatAmount(context, monthly, subscription.currency),
                style: typography.valueFigure.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: colors.ink,
                ),
              ),
              Text(
                l10n.subTrackerCycleMonthly,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: colors.inkMuted,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _formatAmount(context, yearly, subscription.currency),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: colors.inkSoft,
                ),
              ),
              Text(
                l10n.subTrackerCycleYearly,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: colors.inkMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
