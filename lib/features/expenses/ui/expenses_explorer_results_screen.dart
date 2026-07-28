import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/explorer_results_controller.dart';
import '../data/explorers_list_controller.dart';
import '../models/expenses_models.dart';

/// Renders the AmountsQueryRow[] returned by `fetchExplorerResults` as a
/// compact DataTable. Phase 109 — UI-12 (results viewer).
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

    Widget body;
    switch (state.status) {
      case ExplorerResultsStatus.idle:
      case ExplorerResultsStatus.loading:
        body = const LoadingView();
      case ExplorerResultsStatus.error:
        body = ErrorView(
          message: l10n.expensesExplorerResultsLoadError,
          onRetry: () => ref
              .read(explorerResultsControllerProvider(explorerId).notifier)
              .load(),
        );
      case ExplorerResultsStatus.loaded:
        if (state.rows.isEmpty) {
          body = const _ResultsEmptyState();
        } else {
          body = _ResultsTable(rows: state.rows);
        }
    }

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
              title: Text(explorer?.name ?? l10n.expensesExplorerResultsTitle),
              actions: [
                IconButton(
                  tooltip: l10n.expensesExplorerResultsRerun,
                  icon: const Icon(Icons.refresh),
                  onPressed: () => ref
                      .read(explorerResultsControllerProvider(explorerId).notifier)
                      .load(),
                ),
              ],
            )
          : null,
      body: SafeArea(top: !showAppBar,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (explorer != null)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.sm,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accentSoft,
                        borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                      ),
                      child: Text(
                        _chartTypeLabel(
                          l10n,
                          explorer.decodedSettings.chartType,
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colors.accentInk,
                        ),
                      ),
                    ),
                  ],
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

// ─── Empty State ──────────────────────────────────────────────────────────────

class _ResultsEmptyState extends StatelessWidget {
  const _ResultsEmptyState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.analytics_outlined, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesExplorerResultsEmpty,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesExplorerResultsEmptyBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Table ────────────────────────────────────────────────────────────────────

class _ResultsTable extends StatelessWidget {
  const _ResultsTable({required this.rows});

  final List<AmountsQueryRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final fmt = NumberFormat.decimalPattern();

    // ponytail: DataTable scrolls horizontally if needed; no external deps.
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(colors.surfaceAlt),
          columns: [
            DataColumn(
              label: Text(l10n.expensesExplorerResultsColumnDimension),
            ),
            DataColumn(
              label: Text(l10n.expensesExplorerResultsColumnIncome),
              numeric: true,
            ),
            DataColumn(
              label: Text(l10n.expensesExplorerResultsColumnExpense),
              numeric: true,
            ),
            DataColumn(
              label: Text(l10n.expensesExplorerResultsColumnNet),
              numeric: true,
            ),
            DataColumn(
              label: Text(l10n.expensesExplorerResultsColumnCount),
              numeric: true,
            ),
          ],
          rows: rows
              .map(
                (r) => DataRow(
                  cells: [
                    DataCell(Text(r.dimensionName)),
                    DataCell(Text(fmt.format(r.displayIncome))),
                    DataCell(Text(fmt.format(r.displayExpense))),
                    DataCell(Text(fmt.format(r.displayNet))),
                    DataCell(Text(r.transactionCount.toString())),
                  ],
                ),
              )
              .toList(growable: false),
        ),
      ),
    );
  }
}
