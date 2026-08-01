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
import '../models/transaction_list_out.dart';

/// Renders the transactions returned by `fetchExplorerResults` (a
/// `TransactionListOut` — paginated rows + summary totals). Phase 109 — UI-12.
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
        final result = state.result;
        if (result == null || result.transactions.isEmpty) {
          body = const _ResultsEmptyState();
        } else {
          body = _ResultsList(result: result);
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

// ─── Results List ─────────────────────────────────────────────────────────────

class _ResultsList extends StatelessWidget {
  const _ResultsList({required this.result});

  final TransactionListOut result;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SummaryStrip(result: result),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            itemCount: result.transactions.length,
            separatorBuilder: (_, _) =>
                const SizedBox(height: HoomiSpacing.xs),
            itemBuilder: (context, i) =>
                _TransactionRow(tx: result.transactions[i], colors: colors),
          ),
        ),
      ],
    );
  }
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({required this.result});

  final TransactionListOut result;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final fmt = NumberFormat.decimalPattern();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          _SummaryChip(
            label: 'In',
            value: fmt.format(double.tryParse(result.totalIncome) ?? 0),
            color: colors.success,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          _SummaryChip(
            label: 'Out',
            value: fmt.format(double.tryParse(result.totalExpense) ?? 0),
            color: colors.danger,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          _SummaryChip(
            label: 'Net',
            value: fmt.format(double.tryParse(result.totalNet) ?? 0),
            color: colors.ink,
          ),
        ],
      ),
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
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: colors.inkMuted,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.tx, required this.colors});

  final TransactionOut tx;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.decimalPattern();
    final isExpense = tx.type == TransactionType.expense;
    final amountColor = isExpense ? colors.danger : colors.success;
    final dateFmt = DateFormat.yMMMd(Localizations.localeOf(context).toString());
    final date = tx.date;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.merchant.isNotEmpty ? tx.merchant : tx.comment,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
                if (date != null)
                  Text(
                    dateFmt.format(date),
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.inkMuted,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            fmt.format(double.tryParse(tx.amount) ?? 0),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}
