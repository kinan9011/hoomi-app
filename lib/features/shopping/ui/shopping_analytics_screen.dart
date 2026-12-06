import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/filter_controls.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/shopping_analytics_controller.dart';
import 'widgets/shopping_analytics_common.dart';
import 'widgets/shopping_analytics_frequency.dart';
import 'widgets/shopping_analytics_seasonal.dart';
import 'widgets/shopping_analytics_spending.dart';

/// Displays shopping analytics driven by the three split providers
/// ([spendingProvider], [frequencyProvider], [seasonalProvider]).
///
/// Charts pattern: big title, a period toggle, then glass cards per section
/// (module-hue highlight, hair for the rest).
class ShoppingAnalyticsScreen extends ConsumerStatefulWidget {
  /// [showAppBar] is kept for the route factory; the glass top bar is always
  /// drawn (the shell leaves it to the screen).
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
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            if (isRefreshing)
              Tooltip(
                message: l10n.shoppingAnalyticsRefresh,
                child: const SizedBox.square(
                  dimension: 44,
                  child: Center(
                    child: SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
              )
            else
              HIconButton(
                icon: Icons.refresh_rounded,
                label: l10n.shoppingAnalyticsRefresh,
                onPressed: () => _reloadAll(seasonalMonth),
              ),
          ],
        ),
        onRefresh: () => _reloadAll(seasonalMonth),
        children: [
          BigTitle(
            title: l10n.shoppingAnalyticsTitle,
            subtitle: l10n.shoppingAnalyticsSubtitle,
            module: HoomiModule.shopping,
          ),
          _PeriodSelector(
            value: _period,
            onChanged: (next) => setState(() => _period = next),
          ),
          // One child so every section is built, not lazily on scroll.
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ShoppingAnalyticsSection(
                title: l10n.shoppingAnalyticsSpendingSection,
                value: spendingAsync,
                onRetry: () => ref.invalidate(spendingProvider(spendingArgs)),
                builder: (context, overview) => LayoutBuilder(
                  // Lay out by the room the content has, not the window (a
                  // desktop sidebar takes part of it).
                  builder: (context, box) => ShoppingAnalyticsSpendingLayout(
                    overview: overview,
                    months: _period.months,
                    windowClass: ShoppingAnalyticsWindowClass.fromWidth(
                      box.maxWidth,
                    ),
                  ),
                ),
              ),
              ShoppingAnalyticsSection(
                title: l10n.shoppingAnalyticsPurchaseFrequencyTitle,
                value: frequencyAsync,
                onRetry: () =>
                    ref.invalidate(frequencyProvider(_frequencyLimit)),
                builder: (context, result) => LayoutBuilder(
                  builder: (context, box) => ShoppingAnalyticsFrequencyCard(
                    result: result,
                    windowClass: ShoppingAnalyticsWindowClass.fromWidth(
                      box.maxWidth,
                    ),
                  ),
                ),
              ),
              ShoppingAnalyticsSection(
                title: l10n.shoppingAnalyticsSeasonalTitle,
                subtitle: l10n.shoppingAnalyticsSeasonalSubtitle(
                  formatters.monthName(seasonalMonth),
                ),
                value: seasonalAsync,
                onRetry: () => ref.invalidate(seasonalProvider(seasonalMonth)),
                builder: (context, result) =>
                    ShoppingAnalyticsSeasonalCard(result: result),
              ),
            ],
          ),
        ],
      ),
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
        // The HSeg look with 48 px segments (tap-target guideline).
        child: HoomiViewToggle<ShoppingSpendingPeriod>(
          options: [
            HoomiViewOption(
              value: ShoppingSpendingPeriod.week,
              label: l10n.shoppingAnalyticsPeriodWeek,
              icon: Icons.view_week_rounded,
            ),
            HoomiViewOption(
              value: ShoppingSpendingPeriod.month,
              label: l10n.shoppingAnalyticsPeriodMonth,
              icon: Icons.calendar_view_month_rounded,
            ),
            HoomiViewOption(
              value: ShoppingSpendingPeriod.year,
              label: l10n.shoppingAnalyticsPeriodYear,
              icon: Icons.calendar_today_rounded,
            ),
          ],
          selected: value,
          // Icons (with semantics labels) where three labels would not fit.
          showLabels:
              MediaQuery.sizeOf(context).width >= 380 &&
              MediaQuery.textScalerOf(context).scale(14) <= 14 * 1.3,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
