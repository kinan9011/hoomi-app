import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/exchange_rate_history_controller.dart';
import '../data/exchange_rates_list_controller.dart';
import '../models/expenses_models.dart';
import 'expenses_exchange_rate_history_chart.dart';
import 'expenses_exchange_rate_set_dialog.dart';

/// List, refresh, and per-pair history of exchange rates. Phase 105 — UI-08.
///
/// The `/expenses/exchange-rates` route gets its AppBar from the shell
/// (`show_back_button: true`) and the settings hub embeds it as a tab, so
/// [showAppBar] stays false in both places.
class ExpensesExchangeRatesScreen extends ConsumerStatefulWidget {
  const ExpensesExchangeRatesScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  ConsumerState<ExpensesExchangeRatesScreen> createState() =>
      _ExpensesExchangeRatesScreenState();
}

class _ExpensesExchangeRatesScreenState
    extends ConsumerState<ExpensesExchangeRatesScreen> {
  final _scrollController = ScrollController();

  /// Pair chosen for the history card; null → first rate in the list.
  ({String from, String to})? _selectedPair;
  ExchangeRateHistoryRange _historyRange = ExchangeRateHistoryRange.d7;
  bool _refreshing = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  ({String from, String to})? _historyPair(List<ExchangeRateOut> rates) {
    final selected = _selectedPair;
    if (selected != null) return selected;
    if (rates.isEmpty) return null;
    return (from: rates.first.fromCurrency, to: rates.first.toCurrency);
  }

  Future<void> _onRefresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    try {
      final results = await ref
          .read(exchangeRatesListControllerProvider.notifier)
          .refresh();
      if (!mounted) return;
      // Re-fetch history for the selected pair so the chart reflects the
      // latest snapshot.
      final pair = _historyPair(
        ref.read(exchangeRatesListControllerProvider).rates,
      );
      if (pair != null) {
        await ref
            .read(
              exchangeRateHistoryControllerProvider(
                ExchangeRateHistoryQuery(
                  fromCurrency: pair.from,
                  toCurrency: pair.to,
                  range: _historyRange,
                ),
              ).notifier,
            )
            .load();
      }
      final ok = results.where((r) => r.error == null).length;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            ok == 0 && results.isNotEmpty
                ? l10n.expensesExchangeRateRefreshError
                : l10n.expensesExchangeRateRefreshedSources(ok),
          ),
        ),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateRefreshError)),
      );
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  Future<void> _setCustom({ExchangeRateOut? existing}) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    final pair = _historyPair(
      ref.read(exchangeRatesListControllerProvider).rates,
    );
    final result = await showExpensesExchangeRateSetDialog(
      context,
      initialFrom: existing?.fromCurrency ?? pair?.from ?? '',
      initialTo: existing?.toCurrency ?? pair?.to ?? '',
      initialRate: existing?.displayRate,
    );
    if (result == null || !mounted) return;
    try {
      await ref
          .read(exchangeRatesListControllerProvider.notifier)
          .setCustom(result.from, result.to, result.request);
      if (!mounted) return;
      setState(() => _selectedPair = (from: result.from, to: result.to));
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateSetSaved)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesExchangeRateSetSaveError)),
      );
    }
  }

  void _showHistory(ExchangeRateOut rate) {
    setState(() {
      _selectedPair = (from: rate.fromCurrency, to: rate.toCurrency);
    });
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      _scrollController.animateTo(
        0,
        duration: HoomiOneUi.motionDuration(
          context,
          const Duration(milliseconds: 250),
        ),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(exchangeRatesListControllerProvider);
    final rates = state.rates;
    final pair = _historyPair(rates);
    final isLoading =
        state.status == ExchangeRatesListStatus.initial ||
        state.status == ExchangeRatesListStatus.loading;
    final top = widget.showAppBar
        ? shellTopBar(
            context,
            title: l10n.expensesExchangeRatesTitle,
            actions: [
              HIconButton(
                icon: Icons.refresh_rounded,
                label: l10n.expensesExchangeRateRefreshCta,
                onPressed: _refreshing ? null : _onRefresh,
              ),
            ],
          )
        : null;

    final Widget body;
    if (rates.isEmpty && isLoading) {
      body = _withTop(top, const LoadingView());
    } else if (rates.isEmpty && state.status == ExchangeRatesListStatus.error) {
      body = _withTop(
        top,
        ErrorView(
          message: l10n.expensesExchangeRateLoadError,
          onRetry: () =>
              ref.read(exchangeRatesListControllerProvider.notifier).load(),
        ),
      );
    } else if (rates.isEmpty) {
      // Scrollable so pull-to-refresh also works on the empty state.
      body = GlassScreen(
        top: top,
        onRefresh: _onRefresh,
        children: [
          EmptyStateView(
            icon: Icons.swap_horiz,
            title: l10n.expensesExchangeRatesEmpty,
            subtitle: l10n.expensesExchangeRatesEmptyHint,
            action: HButton.tonal(
              icon: Icons.refresh_rounded,
              label: l10n.expensesExchangeRateRefreshCta,
              loading: _refreshing,
              onPressed: _refreshing ? null : _onRefresh,
            ),
          ),
        ],
      );
    } else {
      body = GlassScreen(
        top: top,
        controller: _scrollController,
        onRefresh: _onRefresh,
        children: [
          if (isLoading || _refreshing)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          if (pair != null)
            _HistoryCard(
              from: pair.from,
              to: pair.to,
              range: _historyRange,
              onRangeChanged: (r) => setState(() => _historyRange = r),
            ),
          SecTitle(title: l10n.expensesExchangeRatesTitle),
          GlassList(
            children: [
              for (final r in rates)
                _RateRow(
                  rate: r,
                  selected:
                      pair != null &&
                      r.fromCurrency == pair.from &&
                      r.toCurrency == pair.to,
                  onSet: () => _setCustom(existing: r),
                  onHistory: () => _showHistory(r),
                ),
            ],
          ),
          // Keeps the last row's buttons clear of the FAB (with the
          // screen's own 40 → the 120 the list roots use).
          const SizedBox(height: 80),
        ],
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: HFab(
        label: l10n.expensesExchangeRateSetCta,
        onPressed: _setCustom,
      ),
      body: body,
    );
  }

  static Widget _withTop(PreferredSizeWidget? top, Widget child) => top == null
      ? child
      : Column(
          children: [
            top,
            Expanded(child: child),
          ],
        );
}

// ─── Rate Row ─────────────────────────────────────────────────────────────────

class _RateRow extends StatelessWidget {
  const _RateRow({
    required this.rate,
    required this.selected,
    required this.onSet,
    required this.onHistory,
  });

  final ExchangeRateOut rate;
  final bool selected;
  final VoidCallback onSet;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final fmt = NumberFormat('#,##0.0000', locale);
    final sourceLabel = rate.isCustom
        ? l10n.expensesExchangeRateSourceCustom
        : rate.sourceName;
    final updated = rate.fetchedAtMs > 0
        ? ' · ${DateFormat.yMMMd(locale).format(rate.fetchedAt)}'
        : '';

    return Semantics(
      selected: selected,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? g.accentSoft : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: HRow(
          onTap: onHistory,
          leading: HThumb(
            icon: rate.isCustom
                ? Icons.edit_note_rounded
                : Icons.currency_exchange_rounded,
            hue: HoomiModule.expenses.hue,
            size: 44,
          ),
          title: Text(rateTitle(context, rate.fromCurrency, rate.toCurrency)),
          subtitle: Text(
            '${fmt.format(rate.displayRate)} · $sourceLabel$updated',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              HIconButton(
                icon: Icons.edit_rounded,
                label: l10n.expensesExchangeRateSetCta,
                onPressed: onSet,
              ),
              const SizedBox(width: 4),
              HIconButton(
                icon: Icons.show_chart_rounded,
                label: l10n.expensesExchangeRateHistoryCta,
                onPressed: onHistory,
              ),
            ],
          ),
        ),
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
    final query = ExchangeRateHistoryQuery(
      fromCurrency: from,
      toCurrency: to,
      range: range,
    );
    final state = ref.watch(exchangeRateHistoryControllerProvider(query));
    final ranges = <(ExchangeRateHistoryRange, String)>[
      (ExchangeRateHistoryRange.h24, l10n.expensesExchangeRateRangeChip24H),
      (ExchangeRateHistoryRange.d7, l10n.expensesExchangeRateRangeChip7D),
      (ExchangeRateHistoryRange.d30, l10n.expensesExchangeRateRangeChip30D),
      (ExchangeRateHistoryRange.d90, l10n.expensesExchangeRateRangeChip90D),
      (ExchangeRateHistoryRange.y1, l10n.expensesExchangeRateRangeChip1Y),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(
          title:
              '${l10n.expensesExchangeRateHistoryTitle} · '
              '${rateTitle(context, from, to)}',
        ),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (value, label) in ranges)
                    HChip(
                      label: label,
                      selected: range == value,
                      onTap: () => onRangeChanged(value),
                    ),
                ],
              ),
              const SizedBox(height: 12),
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
      ],
    );
  }
}

/// "EUR → USD" in the reading direction. In RTL the arrow points left and
/// right-to-left marks keep the base currency on the reading side (the Latin
/// codes alone would lay the pair out left to right).
String rateTitle(BuildContext context, String from, String to) =>
    Directionality.of(context) == TextDirection.rtl
    ? '$from\u200F ← \u200F$to'
    : '$from → $to';
