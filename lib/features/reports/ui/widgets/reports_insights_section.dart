import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart' show ItemSummary;
import '../../../settings/controllers/collection_controller.dart';
import '../../../dashboard/data/analytics_controller.dart';
import '../../../dashboard/models/analytics_models.dart';
import '../../../dashboard/ui/widgets/analytics_bar_card.dart';
import '../../../dashboard/ui/widgets/analytics_donut_card.dart';
import '../../../dashboard/ui/widgets/analytics_lent_card.dart';
import '../../../dashboard/ui/widgets/analytics_line_card.dart';
import '../../../dashboard/ui/widgets/analytics_list_card.dart';
import '../../../dashboard/ui/widgets/analytics_section_shell.dart';
import 'reports_summary_cards.dart';

/// The Reports "Summary" tab (`hoomi-screens3.jsx:203`): what the household
/// owns is worth by room, this month's budgets, warranties ending soon, then
/// the item-value analytics moved here from the dashboard (Wave 3). Each card
/// loads and retries on its own.
class ReportsInsightsSection extends ConsumerWidget {
  const ReportsInsightsSection({super.key, this.showSpending = false});

  /// Adds "Spending this month" — only when Expenses is usable.
  final bool showSpending;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(analyticsControllerProvider);
    final controller = ref.read(analyticsControllerProvider.notifier);
    // Item values carry no currency of their own: show the household's.
    final currency = ref.watch(
      collectionControllerProvider.select(
        (s) => s.groupInfo.valueOrNull?.currency.trim().toUpperCase(),
      ),
    );
    final currencyCode = currency == null || currency.isEmpty ? null : currency;
    // Decided here, not inside the card, so an empty card never takes a grid
    // slot (an extra gap, or a later pop-in shifting the second column).
    final spending =
        showSpending &&
        reportsSpendingVisible(ref.watch(reportsBudgetsProvider));

    return ReportsCardGrid(
      children: [
        ReportsWorthCard(currencyCode: currencyCode),
        if (spending) const ReportsSpendingCard(),
        const ReportsWarrantiesCard(),
        AnalyticsSectionShell<ValueOverTime>(
          title: l10n.analyticsTotalValueOverTimeTitle,
          section: state.valueOverTime,
          onRetry: controller.reloadValueOverTime,
          emptyMessage: l10n.analyticsValueOverTimeEmpty,
          headerExtra: _PeriodChips(
            period: state.period,
            onChanged: controller.setPeriod,
          ),
          builder: (data) =>
              AnalyticsLineCard(data: data, currencyCode: currencyCode),
        ),
        AnalyticsSectionShell<List<TagStat>>(
          title: l10n.analyticsCategoryValueTitle,
          section: state.tagStats,
          onRetry: controller.reloadTagStats,
          emptyMessage: l10n.analyticsCategoryEmpty,
          builder: (data) => AnalyticsDonutCard(
            currencyCode: currencyCode,
            title: l10n.analyticsCategoryValueTitle,
            stats: [for (final t in data) (name: t.name, total: t.total)],
          ),
        ),
        AnalyticsSectionShell<List<ItemSummary>>(
          title: l10n.analyticsTopItemsTitle,
          section: state.mostExpensive,
          onRetry: controller.reloadMostExpensive,
          emptyMessage: l10n.analyticsTopItemsEmpty,
          builder: (data) =>
              AnalyticsListCard(items: data, currencyCode: currencyCode),
        ),
        AnalyticsLentCard(
          section: state.activeLending,
          title: l10n.analyticsLentItemsTitle,
          onRetry: controller.reloadActiveLending,
        ),
        AnalyticsSectionShell<List<MaintenanceCostByPeriod>>(
          title: l10n.analyticsMaintenanceCostsTitle,
          section: state.maintenanceCosts,
          onRetry: controller.reloadMaintenanceCosts,
          emptyMessage: l10n.analyticsMaintenanceCostsEmpty,
          builder: (data) =>
              AnalyticsBarCard(costs: data, currencyCode: currencyCode),
        ),
      ],
    );
  }
}

/// Cards in one column, or two when there is room (design
/// `gridTemplateColumns: desk ? '1fr 1fr' : '1fr'`). Two columns fill
/// alternately so each keeps its own height.
class ReportsCardGrid extends StatelessWidget {
  const ReportsCardGrid({super.key, required this.children});

  final List<Widget> children;

  static const double twoColumnWidth = 640;
  static const double _gap = 12;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < twoColumnWidth) return _column(children);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _column([
                for (var i = 0; i < children.length; i += 2) children[i],
              ]),
            ),
            const SizedBox(width: _gap),
            Expanded(
              child: _column([
                for (var i = 1; i < children.length; i += 2) children[i],
              ]),
            ),
          ],
        );
      },
    );
  }

  static Widget _column(List<Widget> cards) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < cards.length; i++) ...[
        if (i > 0) const SizedBox(height: _gap),
        cards[i],
      ],
    ],
  );
}

class _PeriodChips extends StatelessWidget {
  const _PeriodChips({required this.period, required this.onChanged});

  final AnalyticsPeriod period;
  final ValueChanged<AnalyticsPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final labels = {
      AnalyticsPeriod.oneMonth: l10n.analyticsPeriod1M,
      AnalyticsPeriod.threeMonths: l10n.analyticsPeriod3M,
      AnalyticsPeriod.sixMonths: l10n.analyticsPeriod6M,
      AnalyticsPeriod.oneYear: l10n.analyticsPeriod1Y,
      AnalyticsPeriod.all: l10n.analyticsPeriodAll,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final entry in labels.entries)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.xs),
                child: ChoiceChip(
                  label: Text(entry.value),
                  selected: period == entry.key,
                  onSelected: (_) => onChanged(entry.key),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
