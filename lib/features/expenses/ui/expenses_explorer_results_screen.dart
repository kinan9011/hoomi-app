import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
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

    Widget? body;
    List<AmountsQueryRow>? results;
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
          body = null;
          results = rows;
        } else if (chartType == ExplorerChartType.trend ||
            chartType == ExplorerChartType.heatmap) {
          // The backend has no flat dimension list for time-based charts.
          body = EmptyStateView(
            icon: Icons.timeline_outlined,
            iconColor: colors.inkMuted,
            title: l10n.expensesExplorerResultsEmpty,
            subtitle: l10n.expensesExplorerResultsTimeBased,
            action: HButton(
              icon: Icons.insights_rounded,
              label: l10n.expensesExplorerOpenStatistics,
              onPressed: () => context.push(Routes.expensesStatistics_),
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

    final top = showAppBar
        ? shellTopBar(
            context,
            title: explorer?.name ?? l10n.expensesExplorerResultsTitle,
            actions: [
              HIconButton(
                icon: Icons.refresh_rounded,
                label: l10n.expensesExplorerResultsRerun,
                onPressed: state.status == ExplorerResultsStatus.loading
                    ? null
                    : rerun,
              ),
              if (explorer != null)
                HIconButton(
                  icon: Icons.edit_rounded,
                  label: l10n.expensesExplorerFormEditTitle,
                  onPressed: () => context.push(
                    Routes.expensesExplorerEdit_(explorerId: explorerId),
                  ),
                ),
            ],
          )
        : null;
    final typePill = chartType == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: HPill(
                icon: Icons.insights_rounded,
                label: _chartTypeLabel(l10n, chartType),
              ),
            ),
          );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: results != null
          ? GlassScreen(
              top: top,
              onRefresh: () => ref
                  .read(explorerResultsControllerProvider(explorerId).notifier)
                  .load(),
              children: [
                ?typePill,
                _ResultsList(rows: results),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ?top,
                if (typePill != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
                    child: typePill,
                  ),
                Expanded(child: body!),
              ],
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

/// Net amount with the design's sign (`eur(n, sign)`): U+2212 minus for a
/// negative value, `+` for a positive one.
String _signed(NumberFormat fmt, double value) {
  if (value < 0) return '\u2212${fmt.format(-value)}';
  if (value > 0) return '+${fmt.format(value)}';
  return fmt.format(value);
}

class _ResultsList extends StatelessWidget {
  const _ResultsList({required this.rows});

  final List<AmountsQueryRow> rows;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            _SummaryTile(
              label: l10n.expensesExplorerResultsColumnIncome,
              value: fmt.format(income),
              color: g.ok.fg,
            ),
            const SizedBox(width: 10),
            _SummaryTile(
              label: l10n.expensesExplorerResultsColumnExpense,
              value: fmt.format(expense),
              color: g.danger.fg,
            ),
            const SizedBox(width: 10),
            _SummaryTile(
              label: l10n.expensesExplorerResultsColumnNet,
              value: _signed(fmt, net),
              color: net < 0 ? g.danger.fg : g.ink,
            ),
          ],
        ),
        const SizedBox(height: 16),
        GlassCard(child: ExpensesAmountsChart(rows: rows)),
        const SizedBox(height: 16),
        GlassList(
          children: [for (final r in rows) _DimensionRow(row: r, fmt: fmt)],
        ),
      ],
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Expanded(
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(
                context,
                12,
                weight: FontWeight.w700,
                color: g.inkMuted,
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                style: hText(
                  context,
                  18,
                  weight: FontWeight.w800,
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
  const _DimensionRow({required this.row, required this.fmt});

  final AmountsQueryRow row;
  final NumberFormat fmt;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final net = _major(row.net);
    return HRow(
      title: Text(row.dimensionName, maxLines: 1),
      subtitle: Text(
        '${l10n.expensesExplorerResultsColumnIncome} '
        '${fmt.format(_major(row.totalIncome))} · '
        '${l10n.expensesExplorerResultsColumnExpense} '
        '${fmt.format(_major(row.totalExpense))} · '
        '${l10n.expensesExplorerResultsColumnCount} ${row.transactionCount}',
      ),
      trailing: Text(
        _signed(fmt, net),
        style: hText(
          context,
          16,
          weight: FontWeight.w800,
          color: net < 0 ? g.danger.fg : g.ok.fg,
        ),
      ),
    );
  }
}
