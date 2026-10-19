import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/theme/hoomi_typography.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/export_helper.dart';
import '../data/subscription_tracker_repository.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../data/subscription_tracker_sync.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/category_badge.dart';
import 'widgets/monthly_expense_chart.dart';
import 'widgets/subscription_filter_sheet.dart';
import 'widgets/subscription_list_enums.dart';

/// Breakdown filter for this screen only. It used to write into the list
/// controller, which silently filtered the "All subscriptions" screen too.
class _ExpensesFilter {
  const _ExpensesFilter({this.category, this.active, this.pausedOnly = false});

  final String? category;
  final bool? active;
  final bool pausedOnly;

  bool get isActive => category != null || active != null || pausedOnly;

  bool matches(TrackedSubscriptionOut s) {
    if (category != null &&
        s.category.toLowerCase() != category!.toLowerCase()) {
      return false;
    }
    if (active != null && (s.cancelledAt == null) != active) return false;
    if (pausedOnly && !s.isPaused) return false;
    return true;
  }
}

final _expensesMonthsProvider = StateProvider.autoDispose<int>((_) => 12);

final _expensesFilterProvider = StateProvider.autoDispose<_ExpensesFilter>(
  (_) => const _ExpensesFilter(),
);

/// Every subscription, independent of the list screen's filters.
final _expensesSubscriptionsProvider =
    FutureProvider.autoDispose<List<TrackedSubscriptionOut>>((ref) {
      watchSubscriptionTrackerChanges(ref);
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchAllSubscriptions();
    });

/// Monthly equivalent of one subscription. The server's `monthlyAmount`
/// already handles custom cycles; fall back to a local conversion.
double _monthlyOf(TrackedSubscriptionOut sub) {
  if (sub.monthlyAmount > 0) return sub.monthlyAmount;
  return switch (sub.billingCycle.toLowerCase()) {
    'weekly' => sub.amount * 52 / 12,
    'quarterly' => sub.amount / 3,
    'yearly' => sub.amount / 12,
    'custom' when (sub.customDays ?? 0) > 0 =>
      sub.amount * 365 / 12 / sub.customDays!,
    _ => sub.amount,
  };
}

class SubscriptionTrackerExpensesScreen extends ConsumerWidget {
  const SubscriptionTrackerExpensesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final months = ref.watch(_expensesMonthsProvider);
    final filter = ref.watch(_expensesFilterProvider);
    final historyQuery = SubscriptionHistoryQuery(
      months: months,
      category: filter.category,
      active: filter.active,
      pausedOnly: filter.pausedOnly,
    );
    final historyAsync = ref.watch(
      subscriptionTrackerMonthlyHistoryProvider(historyQuery),
    );
    final subsAsync = ref.watch(_expensesSubscriptionsProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: Text(
          l10n.subTrackerExpenses,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: filter.isActive,
              child: const Icon(Icons.tune),
            ),
            tooltip: l10n.subTrackerFilterTooltip,
            onPressed: () => _openFilter(context, ref, filter, subsAsync),
          ),
          PopupMenuButton<SubscriptionExportFormat>(
            icon: const Icon(Icons.file_download_outlined),
            tooltip: l10n.subTrackerExportTooltip,
            onSelected: (format) => _export(context, ref, format, filter),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: SubscriptionExportFormat.csv,
                child: Text(l10n.subTrackerExportCsv),
              ),
              PopupMenuItem(
                value: SubscriptionExportFormat.json,
                child: Text(l10n.subTrackerExportJson),
              ),
            ],
          ),
        ],
      ),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: historyAsync.when(
            loading: () => LoadingView(message: l10n.subTrackerLoadingExpenses),
            error: (error, stack) => ErrorView(
              message: l10n.subTrackerErrorExpenses,
              retryLabel: l10n.retry,
              onRetry: () => ref.invalidate(
                subscriptionTrackerMonthlyHistoryProvider(historyQuery),
              ),
            ),
            data: (monthlyData) {
              final subs = subsAsync.valueOrNull;
              final noHistory =
                  monthlyData.isEmpty || monthlyData.every((e) => e.total == 0);
              if (noHistory && subs != null && subs.isEmpty) {
                return Center(
                  child: SingleChildScrollView(
                    child: EmptyStateView(
                      icon: Icons.bar_chart_outlined,
                      title: l10n.subTrackerEmptyExpensesTitle,
                      subtitle: l10n.subTrackerEmptyExpensesBody,
                    ),
                  ),
                );
              }
              final statsCurrencies =
                  ref
                      .watch(subscriptionTrackerStatsProvider)
                      .valueOrNull
                      ?.byCurrency ??
                  const <CurrencyTotal>[];
              final chartCurrency = statsCurrencies.isEmpty
                  ? null
                  : statsCurrencies.first.currency;

              return RefreshIndicator(
                onRefresh: () async {
                  ref
                      .read(subscriptionTrackerDataRevisionProvider.notifier)
                      .bump();
                  try {
                    await ref.read(_expensesSubscriptionsProvider.future);
                  } catch (_) {
                    // Error states render their own retry.
                  }
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    HoomiOneUiResponsiveContent(
                      maxWidth: HoomiOneUi.detailMaxContentWidth,
                      padding: const EdgeInsets.symmetric(
                        vertical: HoomiSpacing.md,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _SummaryCards(),
                          const SizedBox(height: HoomiSpacing.lg),
                          SectionHeader(label: l10n.subTrackerMonthlyHistory),
                          const SizedBox(height: HoomiSpacing.sm),
                          _PeriodChips(current: months),
                          const SizedBox(height: HoomiSpacing.md),
                          // Charted in the primary currency: the monthly
                          // `total` adds currencies together.
                          if (chartCurrency != null &&
                              statsCurrencies.length > 1)
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: HoomiSpacing.sm,
                              ),
                              child: Text(
                                l10n.subTrackerHistoryCurrencyNote(
                                  chartCurrency,
                                ),
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          MonthlyExpenseChart(
                            expenses: [
                              for (final m in monthlyData)
                                chartCurrency == null || m.byCurrency.isEmpty
                                    ? m
                                    : m.copyWith(
                                        total: m.totalIn(chartCurrency),
                                      ),
                            ],
                            density: ref
                                .watch(appearanceNotifierProvider)
                                .density,
                            currency: chartCurrency,
                          ),
                          const SizedBox(height: HoomiSpacing.lg),
                          SectionHeader(
                            label: l10n.subTrackerSubscriptionsHeader,
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                          subsAsync.when(
                            data: (all) => _SubscriptionList(
                              subscriptions: all.where(filter.matches).toList()
                                ..sort(
                                  (a, b) =>
                                      _monthlyOf(b).compareTo(_monthlyOf(a)),
                                ),
                            ),
                            loading: () => const Padding(
                              padding: EdgeInsets.all(HoomiSpacing.lg),
                              child: Center(child: CircularProgressIndicator()),
                            ),
                            error: (_, _) => HoomiInlineErrorBanner(
                              message: l10n.subTrackerErrorList,
                              retryLabel: l10n.retry,
                              onRetry: () => ref.invalidate(
                                _expensesSubscriptionsProvider,
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.xl2),
                        ],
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

  void _openFilter(
    BuildContext context,
    WidgetRef ref,
    _ExpensesFilter filter,
    AsyncValue<List<TrackedSubscriptionOut>> subsAsync,
  ) {
    final extra = {
      for (final s in subsAsync.valueOrNull ?? const <TrackedSubscriptionOut>[])
        if (!kSubscriptionDefaultCategories.contains(
              s.category.toLowerCase(),
            ) &&
            s.category.trim().isNotEmpty)
          s.category,
    }.toList()..sort();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => SubscriptionFilterSheet(
        initialCategory: filter.category,
        initialActive: filter.active,
        initialPausedOnly: filter.pausedOnly,
        extraCategories: extra,
        // History takes the filters but not a date range (only `months`).
        showDateRange: false,
        onApply: ({category, active, pausedOnly, from, to}) {
          ref.read(_expensesFilterProvider.notifier).state = _ExpensesFilter(
            category: category,
            active: active,
            pausedOnly: pausedOnly ?? false,
          );
        },
      ),
    );
  }

  Future<void> _export(
    BuildContext context,
    WidgetRef ref,
    SubscriptionExportFormat format,
    _ExpensesFilter filter,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    try {
      final resp = await ref
          .read(subscriptionTrackerRepositoryProvider)
          .exportSubscriptions(
            SubscriptionExportRequest(
              format: format,
              category: filter.category,
              // Backend statuses: active | cancelled | paused.
              status: filter.pausedOnly
                  ? 'paused'
                  : switch (filter.active) {
                      true => 'active',
                      false => 'cancelled',
                      null => null,
                    },
            ),
          );
      await exportAndSaveFile(resp);
    } catch (_) {
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.stFormExportError)));
    }
  }
}

// ─── Private widgets ─────────────────────────────────────────────────────────

class _PeriodChips extends ConsumerWidget {
  const _PeriodChips({required this.current});

  final int current;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final options = {
      6: l10n.subTrackerPeriod6m,
      12: l10n.subTrackerPeriod1y,
      24: l10n.subTrackerPeriod2y,
    };
    // Wrap: chips drop to a new line instead of scrolling off-screen.
    return Wrap(
      spacing: HoomiSpacing.xs,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final e in options.entries)
          ChoiceChip(
            label: Text(e.value),
            selected: current == e.key,
            onSelected: (_) =>
                ref.read(_expensesMonthsProvider.notifier).state = e.key,
          ),
      ],
    );
  }
}

class _SummaryCards extends ConsumerWidget {
  const _SummaryCards();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final l10n = AppLocalizations.of(context)!;

    return statsAsync.when(
      data: (stats) {
        // Amounts in different currencies are never added together: one
        // currency -> its total, several -> one line per currency.
        final primary = stats.primaryCurrency;
        final perCurrency = stats.byCurrency
            .where((c) => c.monthlyTotal > 0)
            .toList();
        String lines(double factor) {
          if (!stats.hasMultipleCurrencies || perCurrency.isEmpty) {
            final value = stats.monthlyTotal * factor;
            return primary == null || primary.isEmpty
                ? formatSubscriptionNumber(context, value)
                : formatSubscriptionMoney(context, value, primary);
          }
          return perCurrency
              .map(
                (c) => formatSubscriptionMoney(
                  context,
                  c.monthlyTotal * factor,
                  c.currency,
                ),
              )
              .join('\n');
        }

        final monthly = _StatCard(
          title: l10n.subTrackerMonthlyTotal,
          value: lines(1),
        );
        final yearly = _StatCard(
          title: l10n.subTrackerYearlyTotal,
          value: lines(12),
        );
        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 520 || HoomiOneUi.isLargeText(context)) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  monthly,
                  const SizedBox(height: HoomiSpacing.md),
                  yearly,
                ],
              );
            }
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: monthly),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(child: yearly),
                ],
              ),
            );
          },
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (e, st) => HoomiInlineErrorBanner(
        message: l10n.analyticsSectionError,
        retryLabel: l10n.commonRetry,
        onRetry: () => ref.invalidate(subscriptionTrackerStatsProvider),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typography = Theme.of(context).extension<HoomiTypography>()!;
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          border: Border.all(color: colors.hairlineSoft),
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
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              value,
              style: typography.valueFigure.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: colors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionList extends StatelessWidget {
  const _SubscriptionList({required this.subscriptions});

  final List<TrackedSubscriptionOut> subscriptions;

  @override
  Widget build(BuildContext context) {
    if (subscriptions.isEmpty) {
      return EmptyStateView(
        icon: Icons.subscriptions_outlined,
        title: AppLocalizations.of(context)!.subTrackerNoSubscriptions,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final sub in subscriptions) _SubscriptionExpenseCard(sub: sub),
      ],
    );
  }
}

class _SubscriptionExpenseCard extends StatelessWidget {
  const _SubscriptionExpenseCard({required this.sub});

  final TrackedSubscriptionOut sub;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final typography = theme.extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;
    final monthly = _monthlyOf(sub);

    final name = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          sub.name,
          style: theme.textTheme.titleSmall?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (sub.provider.isNotEmpty)
          Text(
            sub.provider,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
      ],
    );
    final amounts = Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${formatSubscriptionMoney(context, monthly, sub.currency)} ${l10n.subTrackerPerMonth}',
          style: typography.valueFigure.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: colors.ink,
          ),
        ),
        Text(
          '${formatSubscriptionMoney(context, monthly * 12, sub.currency)} / ${l10n.subTrackerCycleYearly}',
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
        ),
      ],
    );
    final avatar = ExcludeSemantics(
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: subscriptionCategoryColor(
            sub.category,
            colors,
          ).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        alignment: Alignment.center,
        child: Text(
          sub.name.isNotEmpty ? sub.name.characters.first.toUpperCase() : '?',
          style: theme.textTheme.titleMedium?.copyWith(
            color: subscriptionCategoryColor(sub.category, colors),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );

    return MergeSemantics(
      child: Container(
        margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Name and amounts side by side squeezed the name to a sliver at
            // 320dp / large text; stack the amounts under it instead.
            if (constraints.maxWidth < 360 || HoomiOneUi.isLargeText(context)) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      avatar,
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(child: name),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: amounts,
                  ),
                ],
              );
            }
            return Row(
              children: [
                avatar,
                const SizedBox(width: HoomiSpacing.md),
                Expanded(child: name),
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(child: amounts),
              ],
            );
          },
        ),
      ),
    );
  }
}
