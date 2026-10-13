import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < items.length; index++) ...[
          MergeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    items[index].name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    '${l10n.shoppingAnalyticsPurchasesCount(items[index].purchaseCount)}'
                    '${l10n.shoppingAnalyticsSemanticSeparator}'
                    '${l10n.shoppingAnalyticsEveryDays(items[index].avgDaysBetween)}',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _PredictionLabel(predicted: items[index].predictedNext),
                ],
              ),
            ),
          ),
          if (index != items.length - 1)
            Divider(height: HoomiSpacing.md, color: colors.hairlineSoft),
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

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: DataTable(
            showCheckboxColumn: false,
            horizontalMargin: 0,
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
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
    final color = switch (daysUntil) {
      null => colors.inkMuted,
      < 0 => colors.danger,
      0 => colors.warning,
      _ => colors.info,
    };
    final visibleLabel = dateOnly == null
        ? label
        : l10n.shoppingAnalyticsPredictionWithDate(
            label,
            formatters.date(dateOnly),
          );

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Text(
        visibleLabel,
        style: textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
