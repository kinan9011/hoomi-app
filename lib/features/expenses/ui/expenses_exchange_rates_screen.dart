import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/exchange_rate_history_controller.dart';
import '../data/exchange_rates_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_exchange_rate_history_chart.dart';
import 'expenses_exchange_rate_set_dialog.dart';

/// List, refresh, and per-pair history of exchange rates. Phase 105 — UI-08.
class ExpensesExchangeRatesScreen extends ConsumerStatefulWidget {
  const ExpensesExchangeRatesScreen({super.key});

  @override
  ConsumerState<ExpensesExchangeRatesScreen> createState() =>
      _ExpensesExchangeRatesScreenState();
}

class _ExpensesExchangeRatesScreenState
    extends ConsumerState<ExpensesExchangeRatesScreen> {
  /// Pair currently shown in the bottom history card.
  String _historyFrom = 'EUR';
  String _historyTo = 'USD';
  ExchangeRateHistoryRange _historyRange = ExchangeRateHistoryRange.d7;

  Future<void> _onRefresh() async {
    try {
      final results = await ref
          .read(exchangeRatesListControllerProvider.notifier)
          .refresh();
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      final ok = results.where((r) => r.error == null).length;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.expensesExchangeRateRefreshSuccess(ok, ok == 1 ? '' : 's'),
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateRefreshError)),
      );
    }
  }

  Future<void> _onSetCustom(ExchangeRateOut existing) async {
    final result = await showExpensesExchangeRateSetDialog(
      context,
      initialFrom: existing.fromCurrency,
      initialTo: existing.toCurrency,
    );
    if (result == null) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    try {
      await ref
          .read(exchangeRatesListControllerProvider.notifier)
          .setCustom(existing.fromCurrency, existing.toCurrency, result);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateSetSaved)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateSetSaveError)),
      );
    }
  }

  void _showHistory(ExchangeRateOut rate) {
    setState(() {
      _historyFrom = rate.fromCurrency;
      _historyTo = rate.toCurrency;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(exchangeRatesListControllerProvider);

    Widget body;
    switch (state.status) {
      case ExchangeRatesListStatus.initial:
      case ExchangeRatesListStatus.loading:
        body = const LoadingView();
      case ExchangeRatesListStatus.error:
        body = ErrorView(
          message: l10n.expensesExchangeRateLoadError,
          onRetry: () =>
              ref.read(exchangeRatesListControllerProvider.notifier).load(),
        );
      case ExchangeRatesListStatus.loaded:
        if (state.rates.isEmpty) {
          body = const _ExchangeRatesEmptyState();
        } else {
          body = Column(
            children: [
              Expanded(
                child: _RatesList(
                  rates: state.rates,
                  onSet: _onSetCustom,
                  onHistory: _showHistory,
                ),
              ),
              _HistoryCard(
                from: _historyFrom,
                to: _historyTo,
                range: _historyRange,
                onRangeChanged: (r) => setState(() => _historyRange = r),
              ),
            ],
          );
        }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesExchangeRatesTitle),
        actions: [
          IconButton(
            tooltip: l10n.expensesExchangeRateRefreshCta,
            icon: Icon(Icons.refresh, color: colors.accent),
            onPressed: _onRefresh,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesExchangeRateSetCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () async {
          final result = await showExpensesExchangeRateSetDialog(context);
          if (result == null) return;
          if (!mounted) return;
          try {
            await ref
                .read(exchangeRatesListControllerProvider.notifier)
                .setCustom(_historyFrom, _historyTo, result);
          } catch (_) {
            /* surfaced via error state */
          }
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _ExchangeRatesEmptyState extends ConsumerWidget {
  const _ExchangeRatesEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.swap_horiz, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesExchangeRatesEmpty,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesExchangeRatesEmptyBody,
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

// ─── Rates List ───────────────────────────────────────────────────────────────

class _RatesList extends ConsumerWidget {
  const _RatesList({
    required this.rates,
    required this.onSet,
    required this.onHistory,
  });

  final List<ExchangeRateOut> rates;
  final Future<void> Function(ExchangeRateOut) onSet;
  final void Function(ExchangeRateOut) onHistory;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      itemCount: rates.length,
      separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
      itemBuilder: (context, i) {
        final r = rates[i];
        return _RateRow(
          rate: r,
          onSet: () => onSet(r),
          onHistory: () => onHistory(r),
        );
      },
    );
  }
}

// ─── Rate Row ─────────────────────────────────────────────────────────────────

class _RateRow extends ConsumerWidget {
  const _RateRow({
    required this.rate,
    required this.onSet,
    required this.onHistory,
  });

  final ExchangeRateOut rate;
  final VoidCallback onSet;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final fmt = NumberFormat('#,##0.0000', locale);
    final sourceLabel = rate.isCustom
        ? l10n.expensesExchangeRateSourceCustom
        : rate.sourceName;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onHistory,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${rate.fromCurrency} → ${rate.toCurrency}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      '${fmt.format(rate.displayRate)} · $sourceLabel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.expensesExchangeRateSetCta,
            icon: Icon(Icons.edit_outlined, color: colors.accent, size: 22),
            onPressed: onSet,
          ),
          IconButton(
            tooltip: l10n.expensesExchangeRateHistoryCta,
            icon: Icon(Icons.show_chart, color: colors.accent, size: 22),
            onPressed: onHistory,
          ),
        ],
      ),
    );
  }
}

// ─── History Card ────────────────────────────────────────────────────────────

class _HistoryCard extends ConsumerWidget {
  const _HistoryCard({
    required this.from,
    required this.to,
    required this.range,
    required this.onRangeChanged,
  });

  final String from;
  final String to;
  final ExchangeRateHistoryRange range;
  final ValueChanged<ExchangeRateHistoryRange> onRangeChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final query = ExchangeRateHistoryQuery(
      fromCurrency: from,
      toCurrency: to,
      range: range,
    );
    final state = ref.watch(exchangeRateHistoryControllerProvider(query));

    return Card(
      margin: const EdgeInsets.all(HoomiSpacing.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${l10n.expensesExchangeRateHistoryTitle} · $from → $to',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                  ),
                ),
                _RangeChip(
                  label: l10n.expensesExchangeRateRangeChip24H,
                  selected: range == ExchangeRateHistoryRange.h24,
                  onTap: () => onRangeChanged(ExchangeRateHistoryRange.h24),
                ),
                _RangeChip(
                  label: l10n.expensesExchangeRateRangeChip7D,
                  selected: range == ExchangeRateHistoryRange.d7,
                  onTap: () => onRangeChanged(ExchangeRateHistoryRange.d7),
                ),
                _RangeChip(
                  label: l10n.expensesExchangeRateRangeChip30D,
                  selected: range == ExchangeRateHistoryRange.d30,
                  onTap: () => onRangeChanged(ExchangeRateHistoryRange.d30),
                ),
                _RangeChip(
                  label: l10n.expensesExchangeRateRangeChip90D,
                  selected: range == ExchangeRateHistoryRange.d90,
                  onTap: () => onRangeChanged(ExchangeRateHistoryRange.d90),
                ),
                _RangeChip(
                  label: l10n.expensesExchangeRateRangeChip1Y,
                  selected: range == ExchangeRateHistoryRange.y1,
                  onTap: () => onRangeChanged(ExchangeRateHistoryRange.y1),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            SizedBox(
              height: 220,
              child: switch (state.status) {
                ExchangeRateHistoryStatus.initial ||
                ExchangeRateHistoryStatus.loading => const LoadingView(),
                ExchangeRateHistoryStatus.error => ErrorView(
                  message: l10n.expensesExchangeRateLoadError,
                  onRetry: () => ref
                      .read(
                        exchangeRateHistoryControllerProvider(query).notifier,
                      )
                      .load(),
                ),
                ExchangeRateHistoryStatus.loaded =>
                  ExpensesExchangeRateHistoryChart(history: state.history),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _RangeChip extends StatelessWidget {
  const _RangeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(HoomiSpacing.sm),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: selected ? colors.accent : colors.surface,
            borderRadius: BorderRadius.circular(HoomiSpacing.sm),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: selected ? colors.accentInk : colors.ink,
            ),
          ),
        ),
      ),
    );
  }
}
