import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(exchangeRatesListControllerProvider);
    final rates = state.rates;
    final pair = _historyPair(rates);
    final isLoading =
        state.status == ExchangeRatesListStatus.initial ||
        state.status == ExchangeRatesListStatus.loading;

    final Widget body;
    if (rates.isEmpty && isLoading) {
      body = const LoadingView();
    } else if (rates.isEmpty && state.status == ExchangeRatesListStatus.error) {
      body = ErrorView(
        message: l10n.expensesExchangeRateLoadError,
        onRetry: () =>
            ref.read(exchangeRatesListControllerProvider.notifier).load(),
      );
    } else if (rates.isEmpty) {
      body = RefreshIndicator(
        onRefresh: _onRefresh,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: EmptyStateView(
                  icon: Icons.swap_horiz,
                  title: l10n.expensesExchangeRatesEmpty,
                  subtitle: l10n.expensesExchangeRatesEmptyHint,
                  action: FilledButton.tonalIcon(
                    onPressed: _refreshing ? null : _onRefresh,
                    icon: const Icon(Icons.refresh),
                    label: Text(l10n.expensesExchangeRateRefreshCta),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      body = RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: HoomiSpacing.xl2 * 2),
          children: [
            if (isLoading || _refreshing)
              const LinearProgressIndicator(minHeight: 2),
            if (pair != null)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: _HistoryCard(
                  from: pair.from,
                  to: pair.to,
                  range: _historyRange,
                  onRangeChanged: (r) => setState(() => _historyRange = r),
                ),
              ),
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
      );
    }

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.expensesExchangeRatesTitle),
              actions: [
                IconButton(
                  tooltip: l10n.expensesExchangeRateRefreshCta,
                  icon: Icon(Icons.refresh, color: colors.accent),
                  onPressed: _refreshing ? null : _onRefresh,
                ),
              ],
            )
          : null,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'expensesSetCustomRateFab',
        tooltip: l10n.expensesExchangeRateSetCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: _setCustom,
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesExchangeRateSetCta),
      ),
      body: SafeArea(top: !widget.showAppBar, child: body),
    );
  }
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final fmt = NumberFormat('#,##0.0000', locale);
    final sourceLabel = rate.isCustom
        ? l10n.expensesExchangeRateSourceCustom
        : rate.sourceName;
    final updated = rate.fetchedAtMs > 0
        ? ' · ${DateFormat.yMMMd(locale).format(rate.fetchedAt)}'
        : '';

    return ListTile(
      selected: selected,
      selectedTileColor: colors.accent.withValues(alpha: 0.08),
      contentPadding: const EdgeInsetsDirectional.only(
        start: HoomiSpacing.md,
        end: HoomiSpacing.xs,
      ),
      onTap: onHistory,
      title: Text(
        '${rate.fromCurrency} → ${rate.toCurrency}',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: colors.ink,
        ),
      ),
      subtitle: Text(
        '${fmt.format(rate.displayRate)} · $sourceLabel$updated',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 14, color: colors.inkMuted),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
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
    final ranges = <(ExchangeRateHistoryRange, String)>[
      (ExchangeRateHistoryRange.h24, l10n.expensesExchangeRateRangeChip24H),
      (ExchangeRateHistoryRange.d7, l10n.expensesExchangeRateRangeChip7D),
      (ExchangeRateHistoryRange.d30, l10n.expensesExchangeRateRangeChip30D),
      (ExchangeRateHistoryRange.d90, l10n.expensesExchangeRateRangeChip90D),
      (ExchangeRateHistoryRange.y1, l10n.expensesExchangeRateRangeChip1Y),
    ];

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${l10n.expensesExchangeRateHistoryTitle} · $from → $to',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final (value, label) in ranges)
                ChoiceChip(
                  label: Text(label),
                  selected: range == value,
                  onSelected: (_) => onRangeChanged(value),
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
                    .read(exchangeRateHistoryControllerProvider(query).notifier)
                    .load(),
              ),
              ExchangeRateHistoryStatus.loaded =>
                ExpensesExchangeRateHistoryChart(history: state.history),
            },
          ),
        ],
      ),
    );
  }
}
