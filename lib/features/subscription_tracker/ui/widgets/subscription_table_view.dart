import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';
import 'subscription_list_enums.dart';

class SubscriptionTableView extends StatelessWidget {
  const SubscriptionTableView({
    super.key,
    required this.subscriptions,
    required this.visibleColumns,
    required this.onTap,
  });

  final List<TrackedSubscriptionOut> subscriptions;
  final Set<SubscriptionTableColumn> visibleColumns;
  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final typo = Theme.of(context).extension<HoomiTypography>()!;
    final l10n = AppLocalizations.of(context)!;

    final columns = SubscriptionTableColumn.values
        .where((c) => visibleColumns.contains(c))
        .toList();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(colors.surfaceAlt),
        dataRowColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.hovered) ? colors.bgRaised : null,
        ),
        columns: [
          for (final col in columns)
            DataColumn(
              label: Text(
                subscriptionColumnLabel(l10n, col),
                style: typo.labelStrong.copyWith(color: colors.inkSoft),
              ),
            ),
          const DataColumn(label: Text('')), // Actions / Arrow
        ],
        rows: [
          for (final sub in subscriptions)
            DataRow(
              color: WidgetStateProperty.all(
                (sub.isPaused || sub.cancelledAt != null)
                    ? colors.bg.withOpacity(0.5) // ignore: deprecated_member_use
                    : null,
              ),
              cells: [
                for (final col in columns)
                  DataCell(
                    _buildCellContent(context, col, sub, colors),
                    onTap: () => onTap(sub.id),
                  ),
                DataCell(
                  Icon(Icons.chevron_right, color: colors.inkMuted),
                  onTap: () => onTap(sub.id),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildCellContent(
    BuildContext context,
    SubscriptionTableColumn column,
    TrackedSubscriptionOut sub,
    HoomiColors colors,
  ) {
    switch (column) {
      case SubscriptionTableColumn.name:
        return Text(
          sub.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        );
      case SubscriptionTableColumn.category:
        return Text(sub.category.isNotEmpty ? sub.category : 'other');
      case SubscriptionTableColumn.amount:
        String formattedAmount;
        try {
          formattedAmount = NumberFormat.currency(
            symbol: sub.currency,
            decimalDigits: 2,
          ).format(sub.amount);
        } catch (_) {
          formattedAmount = '${sub.currency} ${sub.amount.toStringAsFixed(2)}';
        }
        return Text(formattedAmount);
      case SubscriptionTableColumn.nextBilling:
        return Text(DateFormat('MMM d, y').format(sub.nextBilling));
      case SubscriptionTableColumn.status:
        final status = sub.cancelledAt != null
            ? 'cancelled'
            : (sub.isPaused ? 'paused' : 'active');
        return Text(status);
    }
  }
}
