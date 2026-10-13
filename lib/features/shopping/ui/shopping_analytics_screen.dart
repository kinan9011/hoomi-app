import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_analytics_controller.dart';
import 'widgets/shopping_analytics_common.dart';
import 'widgets/shopping_analytics_frequency.dart';
import 'widgets/shopping_analytics_seasonal.dart';
import 'widgets/shopping_analytics_spending.dart';

/// Displays shopping analytics driven by the three split providers
/// ([spendingProvider], [frequencyProvider], [seasonalProvider]).
class ShoppingAnalyticsScreen extends ConsumerStatefulWidget {
  const ShoppingAnalyticsScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  ConsumerState<ShoppingAnalyticsScreen> createState() =>
      _ShoppingAnalyticsScreenState();
}

class _ShoppingAnalyticsScreenState
    extends ConsumerState<ShoppingAnalyticsScreen> {
  static const _frequencyLimit = 20;

  ShoppingSpendingPeriod _period = ShoppingSpendingPeriod.month;
  bool _refreshingAll = false;

  ({String? period, int? months}) get _spendingArgs =>
      (period: _period.apiValue, months: _period.months);

  Future<void> _reloadAll(int seasonalMonth) async {
    if (_refreshingAll) return;
    setState(() => _refreshingAll = true);
    try {
      await Future.wait<void>([
        _awaitIgnoringFailure(
          ref.refresh(spendingProvider(_spendingArgs).future),
        ),
        _awaitIgnoringFailure(
          ref.refresh(frequencyProvider(_frequencyLimit).future),
        ),
        _awaitIgnoringFailure(
          ref.refresh(seasonalProvider(seasonalMonth).future),
        ),
      ]);
    } finally {
      if (mounted) setState(() => _refreshingAll = false);
    }
  }

  Future<void> _awaitIgnoringFailure(Future<Object?> request) async {
    try {
      await request;
    } catch (_) {
      // The provider keeps the error state and the relevant section renders it.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatters = ShoppingAnalyticsFormatters.of(context);
    final spendingArgs = _spendingArgs;
    final seasonalMonth = DateTime.now().month;
    final spendingAsync = ref.watch(spendingProvider(spendingArgs));
    final frequencyAsync = ref.watch(frequencyProvider(_frequencyLimit));
    final seasonalAsync = ref.watch(seasonalProvider(seasonalMonth));
    final isRefreshing =
        _refreshingAll ||
        spendingAsync.isLoading ||
        frequencyAsync.isLoading ||
        seasonalAsync.isLoading;

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              leading: shellLeading(context),
              actions: [
                IconButton(
                  tooltip: l10n.shoppingAnalyticsRefresh,
                  onPressed: isRefreshing
                      ? null
                      : () => _reloadAll(seasonalMonth),
                  icon: isRefreshing
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh),
                ),
              ],
            )
          : null,
      body: HoomiFoldAwarePane(
        child: SafeArea(
          top: !widget.showAppBar,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final windowClass = ShoppingAnalyticsWindowClass.fromWidth(
                constraints.maxWidth,
              );
              final horizontalPadding = switch (windowClass) {
                ShoppingAnalyticsWindowClass.compact =>
                  HoomiOneUi.minimumSideMargin,
                ShoppingAnalyticsWindowClass.medium => HoomiSpacing.lg,
                ShoppingAnalyticsWindowClass.expanded => HoomiSpacing.xl2,
              };

              return RefreshIndicator(
                onRefresh: () => _reloadAll(seasonalMonth),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        horizontalPadding,
                        HoomiSpacing.lg,
                        horizontalPadding,
                        HoomiSpacing.xl2,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1240),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _AnalyticsHeader(
                                  compact:
                                      windowClass ==
                                      ShoppingAnalyticsWindowClass.compact,
                                ),
                                const SizedBox(height: HoomiSpacing.lg),
                                _PeriodSelector(
                                  value: _period,
                                  onChanged: (next) =>
                                      setState(() => _period = next),
                                ),
                                const SizedBox(height: HoomiSpacing.xl),
                                ShoppingAnalyticsSection(
                                  title: l10n.shoppingAnalyticsSpendingSection,
                                  value: spendingAsync,
                                  onRetry: () => ref.invalidate(
                                    spendingProvider(spendingArgs),
                                  ),
                                  builder: (context, overview) =>
                                      ShoppingAnalyticsSpendingLayout(
                                        overview: overview,
                                        months: _period.months,
                                        windowClass: windowClass,
                                      ),
                                ),
                                const SizedBox(height: HoomiSpacing.xl2),
                                ShoppingAnalyticsSection(
                                  title: l10n
                                      .shoppingAnalyticsPurchaseFrequencyTitle,
                                  value: frequencyAsync,
                                  onRetry: () => ref.invalidate(
                                    frequencyProvider(_frequencyLimit),
                                  ),
                                  builder: (context, result) =>
                                      ShoppingAnalyticsFrequencyCard(
                                        result: result,
                                        windowClass: windowClass,
                                      ),
                                ),
                                const SizedBox(height: HoomiSpacing.xl2),
                                ShoppingAnalyticsSection(
                                  title: l10n.shoppingAnalyticsSeasonalTitle,
                                  subtitle: l10n
                                      .shoppingAnalyticsSeasonalSubtitle(
                                        formatters.monthName(seasonalMonth),
                                      ),
                                  value: seasonalAsync,
                                  onRetry: () => ref.invalidate(
                                    seasonalProvider(seasonalMonth),
                                  ),
                                  builder: (context, result) =>
                                      ShoppingAnalyticsSeasonalCard(
                                        result: result,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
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
}

class _AnalyticsHeader extends StatelessWidget {
  const _AnalyticsHeader({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.shoppingAnalyticsTitle,
            style: (compact ? textTheme.headlineMedium : textTheme.displaySmall)
                ?.copyWith(color: colors.ink, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            l10n.shoppingAnalyticsSubtitle,
            style: textTheme.bodyLarge?.copyWith(color: colors.inkMuted),
          ),
        ),
      ],
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  const _PeriodSelector({required this.value, required this.onChanged});

  final ShoppingSpendingPeriod value;
  final ValueChanged<ShoppingSpendingPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Semantics(
        container: true,
        label: l10n.shoppingAnalyticsPeriodLabel,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: SegmentedButton<ShoppingSpendingPeriod>(
            segments: [
              ButtonSegment(
                value: ShoppingSpendingPeriod.week,
                label: Text(l10n.shoppingAnalyticsPeriodWeek),
              ),
              ButtonSegment(
                value: ShoppingSpendingPeriod.month,
                label: Text(l10n.shoppingAnalyticsPeriodMonth),
              ),
              ButtonSegment(
                value: ShoppingSpendingPeriod.year,
                label: Text(l10n.shoppingAnalyticsPeriodYear),
              ),
            ],
            selected: {value},
            showSelectedIcon: false,
            expandedInsets: EdgeInsets.zero,
            onSelectionChanged: (selection) {
              if (selection.isNotEmpty) onChanged(selection.first);
            },
          ),
        ),
      ),
    );
  }
}
