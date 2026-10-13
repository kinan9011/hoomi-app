import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'category_badge.dart';
import 'subscription_card.dart';
import 'subscription_list_enums.dart';

/// Data table that scrolls horizontally instead of squeezing its columns.
///
/// Every column has a minimum width (scaled with the text size) so headers
/// and cells never wrap letter by letter on phones; the name column is capped
/// and wraps to two lines.
class SubscriptionTableView extends StatefulWidget {
  const SubscriptionTableView({
    super.key,
    required this.subscriptions,
    required this.visibleColumns,
    required this.onTap,
  });

  final List<TrackedSubscriptionOut> subscriptions;
  final Set<SubscriptionTableColumn> visibleColumns;
  final ValueChanged<String> onTap;

  /// Minimum logical width of [column] at 1x text.
  static double minColumnWidth(SubscriptionTableColumn column) {
    return switch (column) {
      SubscriptionTableColumn.name => 160,
      SubscriptionTableColumn.category => 104,
      SubscriptionTableColumn.amount => 104,
      SubscriptionTableColumn.nextBilling => 112,
      SubscriptionTableColumn.status => 96,
    };
  }

  @override
  State<SubscriptionTableView> createState() => _SubscriptionTableViewState();
}

class _SubscriptionTableViewState extends State<SubscriptionTableView> {
  final ScrollController _horizontal = ScrollController();

  @override
  void dispose() {
    _horizontal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final typo = theme.extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;
    // Grow minimum widths with the text, but not linearly (2x text → 1.6x).
    final scale = MediaQuery.textScalerOf(context).scale(10) / 10;
    final widthFactor = 1 + (scale - 1).clamp(0.0, 1.5) * 0.6;
    double minWidth(SubscriptionTableColumn c) =>
        SubscriptionTableView.minColumnWidth(c) * widthFactor;

    final columns = SubscriptionTableColumn.values
        .where(widget.visibleColumns.contains)
        .toList(growable: false);

    Widget cell(SubscriptionTableColumn column, Widget child) {
      final min = minWidth(column);
      return ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: min,
          maxWidth: column == SubscriptionTableColumn.name
              ? min * 1.6
              : min * 2,
        ),
        child: child,
      );
    }

    return Scrollbar(
      controller: _horizontal,
      child: SingleChildScrollView(
        controller: _horizontal,
        primary: false,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.sm),
        child: DataTable(
          showCheckboxColumn: false,
          columnSpacing: HoomiSpacing.md,
          horizontalMargin: HoomiSpacing.md,
          dataRowMinHeight: 48,
          // Let rows grow with large text / two-line names instead of
          // clipping at the 48dp default.
          dataRowMaxHeight: double.infinity,
          headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
          headingTextStyle: typo.labelStrong.copyWith(color: colors.inkSoft),
          dataRowColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.hovered) ? colors.bgRaised : null,
          ),
          columns: [
            for (final col in columns)
              DataColumn(
                numeric: col == SubscriptionTableColumn.amount,
                label: cell(
                  col,
                  Text(
                    subscriptionColumnLabel(l10n, col),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: col == SubscriptionTableColumn.amount
                        ? TextAlign.end
                        : TextAlign.start,
                  ),
                ),
              ),
          ],
          rows: [
            for (final sub in widget.subscriptions)
              DataRow(
                onSelectChanged: (_) => widget.onTap(sub.id),
                cells: [
                  for (final col in columns)
                    DataCell(
                      Semantics(
                        // The first cell carries the whole-row summary so a
                        // screen reader announces one meaningful row.
                        label: col == columns.first
                            ? subscriptionSemanticsLabel(context, sub)
                            : null,
                        excludeSemantics: col == columns.first,
                        child: cell(
                          col,
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: HoomiSpacing.sm,
                            ),
                            child: _buildCellContent(context, col, sub, colors),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCellContent(
    BuildContext context,
    SubscriptionTableColumn column,
    TrackedSubscriptionOut sub,
    HoomiColors colors,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    switch (column) {
      case SubscriptionTableColumn.name:
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sub.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            Text(
              subscriptionCycleLabel(l10n, sub.billingCycle),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
          ],
        );
      case SubscriptionTableColumn.category:
        return Align(
          alignment: AlignmentDirectional.centerStart,
          child: CategoryBadge(category: sub.category),
        );
      case SubscriptionTableColumn.amount:
        return Text(
          formatSubscriptionMoney(context, sub.amount, sub.currency),
          maxLines: 1,
          softWrap: false,
          textAlign: TextAlign.end,
          style: textTheme.bodyMedium?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        );
      case SubscriptionTableColumn.nextBilling:
        return Text(
          formatSubscriptionDate(context, sub.nextBilling),
          maxLines: 1,
          softWrap: false,
        );
      case SubscriptionTableColumn.status:
        final lifecycle = subscriptionLifecycle(sub);
        return lifecycle == SubscriptionLifecycle.active
            ? Text(
                subscriptionLifecycleLabel(l10n, lifecycle),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              )
            : Align(
                alignment: AlignmentDirectional.centerStart,
                child: SubscriptionStatusPill(subscription: sub),
              );
    }
  }
}
