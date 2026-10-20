import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/format_preferences_controller.dart';
import '../data/statistics_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_statistics_amounts.dart';
import 'expenses_statistics_asset_trends_line.dart';
import 'expenses_statistics_categories_pie.dart';
import 'expenses_statistics_heatmap.dart';
import 'expenses_statistics_monthly_bar.dart';
import 'expenses_statistics_sankey.dart';

/// Statistics dashboard (Phase 108 — UI-11; glass Charts pattern, Wave 9).
/// The sticky filter card (date range + type) feeds all 6 chart cards; the
/// amounts card has its own group-by.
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

    final types = <(TransactionType?, String)>[
      (null, l10n.expensesStatisticsTypeAll),
      (TransactionType.expense, l10n.expensesStatisticsTypeExpense),
      (TransactionType.income, l10n.expensesStatisticsTypeIncome),
      (TransactionType.transfer, l10n.expensesStatisticsTypeTransfer),
    ];

    // Charts pattern; the shell draws the back bar (manifest
    // show_back_button), so the filter card heads the page and stays put.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          if (widget.showAppBar)
            shellTopBar(context, title: l10n.expensesStatisticsTitle),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
            child: GlassCard(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  HChip(
                    icon: Icons.calendar_today_rounded,
                    // En dash reads correctly in both LTR and RTL; an
                    // arrow would point the wrong way in Arabic.
                    label: '${dateFmt.format(_from)} – ${dateFmt.format(_to)}',
                    selected: true,
                    onTap: _pickDateRange,
                  ),
                  for (final (type, label) in types)
                    HChip(
                      label: label,
                      selected: _type == type,
                      onTap: () {
                        if (_type == type) return;
                        setState(() => _type = type);
                        _reload();
                      },
                    ),
                ],
              ),
            ),
          ),
          if (isReloading) const LinearProgressIndicator(minHeight: 2),
          Expanded(child: body),
        ],
      ),
    );
  }

  Widget _dashboard(
    AppLocalizations l10n,
    StatisticsState state,
    StatisticsController controller,
    Map<String, String> accountNames,
  ) {
    return GlassScreen(
      onRefresh: () async => _reload(),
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HSeg<AmountsGroupBy>(
                options: [
                  HSegOption(
                    value: AmountsGroupBy.account,
                    label: l10n.expensesStatisticsGroupByAccount,
                  ),
                  HSegOption(
                    value: AmountsGroupBy.category,
                    label: l10n.expensesStatisticsGroupByCategory,
                  ),
                  HSegOption(
                    value: AmountsGroupBy.tag,
                    label: l10n.expensesStatisticsGroupByTag,
                  ),
                ],
                value: _groupBy,
                onChanged: (next) {
                  setState(() => _groupBy = next);
                  controller.setAmountsGroupBy(next);
                },
              ),
              const SizedBox(height: 14),
              ExpensesAmountsChart(rows: state.amounts),
            ],
          ),
        ),
      ],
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

/// `SecTitle` over a glass card holding one chart.
class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: title),
        GlassCard(child: child),
      ],
    );
  }
}
