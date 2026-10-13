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

/// Insurance/BOM/label reports are on-demand exports; this section is the
/// "how is my stuff doing" view — item-value analytics that used to live on
/// the dashboard (Wave 3: wired into Reports, since that's where insights
/// about owned items belong, not the home hub).
class ReportsInsightsSection extends ConsumerWidget {
  const ReportsInsightsSection({super.key});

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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        const SizedBox(height: HoomiSpacing.md),
        AnalyticsLentCard(
          section: state.activeLending,
          title: l10n.analyticsLentItemsTitle,
          onRetry: controller.reloadActiveLending,
        ),
        const SizedBox(height: HoomiSpacing.md),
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
        const SizedBox(height: HoomiSpacing.md),
        AnalyticsSectionShell<List<LocationStat>>(
          title: l10n.analyticsLocationValueTitle,
          section: state.locationStats,
          onRetry: controller.reloadLocationStats,
          emptyMessage: l10n.analyticsLocationEmpty,
          builder: (data) => AnalyticsDonutCard(
            currencyCode: currencyCode,
            title: l10n.analyticsLocationValueTitle,
            stats: [for (final t in data) (name: t.name, total: t.total)],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        AnalyticsSectionShell<List<ItemSummary>>(
          title: l10n.analyticsTopItemsTitle,
          section: state.mostExpensive,
          onRetry: controller.reloadMostExpensive,
          emptyMessage: l10n.analyticsTopItemsEmpty,
          builder: (data) =>
              AnalyticsListCard(items: data, currencyCode: currencyCode),
        ),
        const SizedBox(height: HoomiSpacing.md),
        AnalyticsSectionShell<List<ItemSummary>>(
          title: l10n.analyticsWarrantyExpiringTitle,
          subtitle: l10n.analyticsWarrantyExpiringSubtitle,
          section: state.warrantyExpiring,
          onRetry: controller.reloadWarrantyExpiring,
          emptyMessage: l10n.analyticsWarrantyExpiringEmpty,
          builder: (data) => AnalyticsListCard(
            currencyCode: currencyCode,
            items: data,
            showRank: false,
            warrantyMode: true,
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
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
                padding: const EdgeInsets.only(right: HoomiSpacing.xs),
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
