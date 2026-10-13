import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/explorer_results_controller.dart';
import '../data/explorers_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_statistics_amounts.dart';

/// Renders the `AmountsQueryRow[]` returned by `fetchExplorerResults`
/// (income / expense / net per dimension). Phase 109 — UI-12.
class ExpensesExplorerResultsScreen extends ConsumerWidget {
  const ExpensesExplorerResultsScreen({
    super.key,
    required this.explorerId,
    this.showAppBar = true,
  });

  final String explorerId;
  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(explorerResultsControllerProvider(explorerId));
    final explorerState = ref.watch(explorersListControllerProvider);
    final explorer = explorerState.explorers
        .where((e) => e.id == explorerId)
        .firstOrNull;
    final chartType = explorer?.decodedSettings.chartType;
    void rerun() =>
        ref.read(explorerResultsControllerProvider(explorerId).notifier).load();

    Widget body;
    switch (state.status) {
      case ExplorerResultsStatus.idle:
      case ExplorerResultsStatus.loading:
        body = const LoadingView();
      case ExplorerResultsStatus.error:
        body = ErrorView(
          message: l10n.expensesExplorerResultsLoadError,
          onRetry: rerun,
        );
      case ExplorerResultsStatus.loaded:
        final rows = state.result ?? const <AmountsQueryRow>[];
        if (rows.isNotEmpty) {
          body = RefreshIndicator(
            onRefresh: () => ref
                .read(explorerResultsControllerProvider(explorerId).notifier)
                .load(),
            child: _ResultsList(rows: rows),
          );
        } else if (chartType == ExplorerChartType.trend ||
            chartType == ExplorerChartType.heatmap) {
          // The backend has no flat dimension list for time-based charts.
          body = EmptyStateView(
            icon: Icons.timeline_outlined,
            iconColor: colors.inkMuted,
            title: l10n.expensesExplorerResultsEmpty,
            subtitle: l10n.expensesExplorerResultsTimeBased,
            action: FilledButton(
              onPressed: () => context.push(Routes.expensesStatistics_),
              child: Text(l10n.expensesExplorerOpenStatistics),
            ),
          );
        } else {
          body = EmptyStateView(
            icon: Icons.analytics_outlined,
            iconColor: colors.inkMuted,
            title: l10n.expensesExplorerResultsEmpty,
            subtitle: l10n.expensesExplorerResultsEmptyBody,
          );
        }
    }

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(
                explorer?.name ?? l10n.expensesExplorerResultsTitle,
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                IconButton(
                  tooltip: l10n.expensesExplorerResultsRerun,
                  icon: const Icon(Icons.refresh),
                  onPressed: state.status == ExplorerResultsStatus.loading
                      ? null
                      : rerun,
                ),
                if (explorer != null)
                  IconButton(
                    tooltip: l10n.expensesExplorerFormEditTitle,
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () => context.push(
                      Routes.expensesExplorerEdit_(explorerId: explorerId),
                    ),
                  ),
              ],
            )
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (chartType != null)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colors.accentSoft,
                      borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                    ),
                    child: Text(
                      _chartTypeLabel(l10n, chartType),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.accentInk,
                      ),
                    ),
                  ),
                ),
              ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }

  String _chartTypeLabel(AppLocalizations l10n, ExplorerChartType type) {
    switch (type) {
      case ExplorerChartType.category:
        return l10n.expensesExplorerChartTypeCategory;
      case ExplorerChartType.trend:
        return l10n.expensesExplorerChartTypeTrend;
      case ExplorerChartType.asset:
        return l10n.expensesExplorerChartTypeAsset;
      case ExplorerChartType.sankey:
        return l10n.expensesExplorerChartTypeSankey;
      case ExplorerChartType.heatmap:
        return l10n.expensesExplorerChartTypeHeatmap;
    }
  }
}

// ─── Results List ─────────────────────────────────────────────────────────────

/// Wire amounts are int64 cents; render in major units.
double _major(String cents) => (double.tryParse(cents) ?? 0) / 100;

class _ResultsList extends StatelessWidget {
  const _ResultsList({required this.rows});

  final List<AmountsQueryRow> rows;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final fmt = NumberFormat.decimalPatternDigits(
      locale: locale,
      decimalDigits: 2,
    );
    var income = 0.0;
    var expense = 0.0;
    var net = 0.0;
    for (final r in rows) {
      income += _major(r.totalIncome);
      expense += _major(r.totalExpense);
      net += _major(r.net);
    }
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              _SummaryChip(
                label: l10n.expensesExplorerResultsColumnIncome,
                value: fmt.format(income),
                color: colors.success,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              _SummaryChip(
                label: l10n.expensesExplorerResultsColumnExpense,
                value: fmt.format(expense),
                color: colors.danger,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              _SummaryChip(
                label: l10n.expensesExplorerResultsColumnNet,
                value: fmt.format(net),
                color: net < 0 ? colors.danger : colors.ink,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          child: ExpensesAmountsChart(rows: rows),
        ),
        for (final r in rows) _DimensionRow(row: r, fmt: fmt, colors: colors),
      ],
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.sm),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: colors.inkMuted,
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DimensionRow extends StatelessWidget {
  const _DimensionRow({
    required this.row,
    required this.fmt,
    required this.colors,
  });

  final AmountsQueryRow row;
  final NumberFormat fmt;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final net = _major(row.net);
    return ListTile(
      title: Text(
        row.dimensionName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontWeight: FontWeight.w600, color: colors.ink),
      ),
      subtitle: Text(
        '${l10n.expensesExplorerResultsColumnIncome} '
        '${fmt.format(_major(row.totalIncome))} · '
        '${l10n.expensesExplorerResultsColumnExpense} '
        '${fmt.format(_major(row.totalExpense))} · '
        '${l10n.expensesExplorerResultsColumnCount} ${row.transactionCount}',
        style: TextStyle(fontSize: 12, color: colors.inkMuted),
      ),
      trailing: Text(
        fmt.format(net),
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: net < 0 ? colors.danger : colors.success,
        ),
      ),
    );
  }
}
