import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_analytics_common.dart';

/// Repeat purchases with their average interval and predicted next purchase.
/// A table on expanded windows, a stacked list below that.
class ShoppingAnalyticsFrequencyCard extends StatelessWidget {
  const ShoppingAnalyticsFrequencyCard({
    super.key,
    required this.result,
    required this.windowClass,
  });

  final FrequencyResult result;
  final ShoppingAnalyticsWindowClass windowClass;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ShoppingAnalyticsCard(
      child: result.items.isEmpty
          ? ShoppingAnalyticsEmptyState(
              icon: Icons.repeat,
              message: l10n.shoppingAnalyticsNoFrequency,
            )
          : windowClass == ShoppingAnalyticsWindowClass.expanded
          ? _FrequencyTable(items: result.items)
          : _FrequencyList(items: result.items),
    );
  }
}

class _FrequencyList extends StatelessWidget {
  const _FrequencyList({required this.items});

  final List<FrequencyItem> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < items.length; index++) ...[
          MergeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    items[index].name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 15.5, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${l10n.shoppingAnalyticsPurchasesCount(items[index].purchaseCount)}'
                    '${l10n.shoppingAnalyticsSemanticSeparator}'
                    '${l10n.shoppingAnalyticsEveryDays(items[index].avgDaysBetween)}',
                    style: hText(context, 13.5, color: g.inkSoft),
                  ),
                  const SizedBox(height: 8),
                  _PredictionLabel(predicted: items[index].predictedNext),
                ],
              ),
            ),
          ),
          if (index != items.length - 1) Divider(height: 12, color: g.hair),
        ],
      ],
    );
  }
}

class _FrequencyTable extends StatelessWidget {
  const _FrequencyTable({required this.items});

  final List<FrequencyItem> items;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatters = ShoppingAnalyticsFormatters.of(context);
    final g = context.glass;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: DataTable(
            showCheckboxColumn: false,
            horizontalMargin: 0,
            dividerThickness: 1,
            headingTextStyle: hText(
              context,
              13,
              weight: FontWeight.w700,
              color: g.inkMuted,
            ),
            dataTextStyle: hText(context, 14.5, weight: FontWeight.w600),
            columns: [
              DataColumn(
                label: Text(l10n.shoppingAnalyticsFrequencyItemColumn),
              ),
              DataColumn(
                label: Text(l10n.shoppingAnalyticsFrequencyCountColumn),
                numeric: true,
              ),
              DataColumn(
                label: Text(l10n.shoppingAnalyticsFrequencyAverageDaysColumn),
                numeric: true,
              ),
              DataColumn(
                label: Text(l10n.shoppingAnalyticsFrequencyPredictionColumn),
              ),
            ],
            rows: [
              for (final item in items)
                DataRow(
                  cells: [
                    DataCell(
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 280),
                        child: Text(
                          item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    DataCell(Text(formatters.integer(item.purchaseCount))),
                    DataCell(Text(formatters.integer(item.avgDaysBetween))),
                    DataCell(_PredictionLabel(predicted: item.predictedNext)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PredictionLabel extends StatelessWidget {
  const _PredictionLabel({required this.predicted});

  final DateTime? predicted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final formatters = ShoppingAnalyticsFormatters.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final local = predicted?.toLocal();
    final dateOnly = local == null
        ? null
        : DateTime(local.year, local.month, local.day);
    // Calendar days, not 24h spans, so DST shifts never skew the count.
    final daysUntil = dateOnly == null
        ? null
        : (dateOnly.difference(today).inHours / 24).round();

    final label = switch (daysUntil) {
      null => l10n.shoppingAnalyticsPredictionUnknown,
      < 0 => l10n.shoppingAnalyticsPredictionOverdue,
      0 => l10n.shoppingAnalyticsPredictionToday,
      final days => l10n.shoppingAnalyticsPredictionInDays(days),
    };
    final tone = switch (daysUntil) {
      null => HTone.info,
      < 0 => HTone.danger,
      0 => HTone.warn,
      _ => HTone.info,
    };
    final visibleLabel = dateOnly == null
        ? label
        : l10n.shoppingAnalyticsPredictionWithDate(
            label,
            formatters.date(dateOnly),
          );

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: HPill(label: visibleLabel, tone: tone),
    );
  }
}
