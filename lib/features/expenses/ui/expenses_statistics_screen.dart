import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/format_preferences_controller.dart';
import '../data/statistics_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_statistics_amounts.dart';
import 'expenses_statistics_asset_trends_line.dart';
import 'expenses_statistics_categories_pie.dart';
import 'expenses_statistics_heatmap.dart';
import 'expenses_statistics_monthly_bar.dart';
import 'expenses_statistics_sankey.dart';

/// Statistics dashboard (Phase 108 — UI-11). Top filter (date range + type +
/// amounts groupBy) feeds all 6 chart cards.
class ExpensesStatisticsScreen extends ConsumerStatefulWidget {
  const ExpensesStatisticsScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  ConsumerState<ExpensesStatisticsScreen> createState() =>
      _ExpensesStatisticsScreenState();
}

class _ExpensesStatisticsScreenState
    extends ConsumerState<ExpensesStatisticsScreen> {
  late DateTime _from;
  late DateTime _to;
  TransactionType? _type;
  late AmountsGroupBy _groupBy;

  @override
  void initState() {
    super.initState();
    // The controller outlives this screen (non-autoDispose provider), so
    // mirror its groupBy instead of resetting the segmented button.
    _groupBy = ref.read(statisticsControllerProvider.notifier).amountsGroupBy;
    final now = DateTime.now();
    _to = DateTime(now.year, now.month, now.day, 23, 59, 59);
    _from = DateTime(now.year - 1, now.month, now.day);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reload());
  }

  StatsQuery get _currentQuery => StatsQuery(
    startTime: _from.millisecondsSinceEpoch.toString(),
    endTime: _to.millisecondsSinceEpoch.toString(),
    type: _type,
    granularity: StatsGranularity.monthly,
  );

  void _reload() {
    ref.read(statisticsControllerProvider.notifier).load(_currentQuery);
  }

  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      initialDateRange: DateTimeRange(start: _from, end: _to),
    );
    if (picked == null) return;
    if (!mounted) return;
    setState(() {
      _from = DateTime(picked.start.year, picked.start.month, picked.start.day);
      _to = DateTime(
        picked.end.year,
        picked.end.month,
        picked.end.day,
        23,
        59,
        59,
      );
    });
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(statisticsControllerProvider);
    final controller = ref.read(statisticsControllerProvider.notifier);
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat.yMMMd(locale);
    final accountNames =
        ref.watch(statisticsAccountNamesProvider).valueOrNull ?? const {};
    // Keep the previous charts on screen while a filter change reloads, so
    // the dashboard doesn't flash to a spinner on every tweak.
    final hasPreviousData =
        state.lastQuery != null &&
        (state.categories.isNotEmpty ||
            state.monthly.isNotEmpty ||
            state.assetTrends.isNotEmpty ||
            state.sankey.isNotEmpty ||
            state.heatmap.isNotEmpty ||
            state.amounts.isNotEmpty);
    final isReloading =
        state.status == StatisticsSectionStatus.loading && hasPreviousData;

    Widget body;
    switch (state.status) {
      case StatisticsSectionStatus.idle:
      case StatisticsSectionStatus.loading:
        if (!isReloading) {
          body = const LoadingView();
          break;
        }
        body = _dashboard(l10n, state, controller, accountNames);
        break;
      case StatisticsSectionStatus.error:
        body = ErrorView(
          message: l10n.expensesStatisticsLoadError,
          onRetry: _reload,
        );
        break;
      case StatisticsSectionStatus.loaded:
        body = _dashboard(l10n, state, controller, accountNames);
        break;
    }

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: widget.showAppBar
          ? AppBar(title: Text(l10n.expensesStatisticsTitle))
          : null,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: HoomiOneUiInteractionBlock(
                child: Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    FilterChip(
                      label: Text(
                        // En dash reads correctly in both LTR and RTL; an
                        // arrow would point the wrong way in Arabic.
                        '${dateFmt.format(_from)} – ${dateFmt.format(_to)}',
                        overflow: TextOverflow.ellipsis,
                      ),
                      avatar: const Icon(Icons.calendar_today, size: 16),
                      onSelected: (_) => _pickDateRange(),
                    ),
                    DropdownButton<TransactionType?>(
                      value: _type,
                      hint: Text(l10n.expensesStatisticsTypeAll),
                      onChanged: (next) {
                        setState(() => _type = next);
                        _reload();
                      },
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(l10n.expensesStatisticsTypeAll),
                        ),
                        DropdownMenuItem(
                          value: TransactionType.expense,
                          child: Text(l10n.expensesStatisticsTypeExpense),
                        ),
                        DropdownMenuItem(
                          value: TransactionType.income,
                          child: Text(l10n.expensesStatisticsTypeIncome),
                        ),
                        DropdownMenuItem(
                          value: TransactionType.transfer,
                          child: Text(l10n.expensesStatisticsTypeTransfer),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (isReloading) const LinearProgressIndicator(minHeight: 2),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }

  Widget _dashboard(
    AppLocalizations l10n,
    StatisticsState state,
    StatisticsController controller,
    Map<String, String> accountNames,
  ) {
    return RefreshIndicator(
      onRefresh: () async => _reload(),
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        children: [
          _SectionCard(
            title: l10n.expensesStatisticsCategoriesTitle,
            child: ExpensesCategoriesPieChart(rows: state.categories),
          ),
          _SectionCard(
            title: _monthlyTitle(l10n, ref),
            child: ExpensesMonthlyBarChart(rows: state.monthly),
          ),
          _SectionCard(
            title: l10n.expensesStatisticsAssetTrendsTitle,
            child: ExpensesAssetTrendsLineChart(
              rows: state.assetTrends,
              accountNames: accountNames,
            ),
          ),
          _SectionCard(
            title: l10n.expensesStatisticsSankeyTitle,
            child: ExpensesSankeyChart(rows: state.sankey),
          ),
          _SectionCard(
            title: l10n.expensesStatisticsHeatmapTitle,
            child: ExpensesHeatmapChart(rows: state.heatmap),
          ),
          _SectionCard(
            title: l10n.expensesStatisticsAmountsTitle,
            child: Column(
              children: [
                SegmentedButton<AmountsGroupBy>(
                  segments: [
                    ButtonSegment(
                      value: AmountsGroupBy.account,
                      label: Text(l10n.expensesStatisticsGroupByAccount),
                    ),
                    ButtonSegment(
                      value: AmountsGroupBy.category,
                      label: Text(l10n.expensesStatisticsGroupByCategory),
                    ),
                    ButtonSegment(
                      value: AmountsGroupBy.tag,
                      label: Text(l10n.expensesStatisticsGroupByTag),
                    ),
                  ],
                  selected: {_groupBy},
                  onSelectionChanged: (sel) {
                    setState(() => _groupBy = sel.first);
                    controller.setAmountsGroupBy(sel.first);
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                ExpensesAmountsChart(rows: state.amounts),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    );
  }

  /// Phase 21 (v2.3): append "(Fiscal)" when the user has set a non-default
  /// fiscalYearStart in format preferences. The server then returns yearly
  /// buckets aligned to the configured month instead of calendar months.
  String _monthlyTitle(AppLocalizations l10n, WidgetRef ref) {
    final fys =
        ref
            .watch(formatPreferencesControllerProvider)
            .preferences
            ?.fiscalYearStart ??
        0;
    if (fys > 1) {
      return '${l10n.expensesStatisticsMonthlyTitle} '
          '(${l10n.expensesFormatFiscalYearLabel})';
    }
    return l10n.expensesStatisticsMonthlyTitle;
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: HoomiOneUiResponsiveContent(
        child: HoomiOneUiFocusBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: HoomiOneUi.title(context)),
              const SizedBox(height: HoomiSpacing.md),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
