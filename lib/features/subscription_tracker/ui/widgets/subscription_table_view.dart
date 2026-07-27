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
        showCheckboxColumn: false,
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
          const DataColumn(label: SizedBox.shrink()),
        ],
        rows: [
          for (final sub in subscriptions)
            DataRow(
              onSelectChanged: (_) => onTap(sub.id),
              color: WidgetStateProperty.all(
                (sub.isPaused || sub.cancelledAt != null)
                    ? colors.bg.withValues(alpha: 0.5)
                    : null,
              ),
              cells: [
                for (final col in columns)
                  DataCell(_buildCellContent(context, col, sub, colors)),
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
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();

    switch (column) {
      case SubscriptionTableColumn.name:
        return Text(
          sub.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        );
      case SubscriptionTableColumn.category:
        return Text(_categoryLabel(sub.category, l10n));
      case SubscriptionTableColumn.amount:
        String formattedAmount;
        try {
          formattedAmount = NumberFormat.currency(
            locale: locale,
            name: sub.currency,
            symbol: sub.currency.toUpperCase(),
            decimalDigits: 2,
          ).format(sub.amount);
        } catch (_) {
          formattedAmount = '${sub.currency} ${sub.amount.toStringAsFixed(2)}';
        }
        return Text(formattedAmount);
      case SubscriptionTableColumn.nextBilling:
        return Text(DateFormat.yMMMd(locale).format(sub.nextBilling));
      case SubscriptionTableColumn.status:
        final status = sub.cancelledAt != null
            ? l10n.subTrackerStatusCancelled
            : (sub.isPaused
                  ? l10n.subTrackerStatusPaused
                  : l10n.subTrackerStatusActive);
        return Text(status);
    }
  }

  String _categoryLabel(String category, AppLocalizations l10n) {
    return switch (category) {
      'streaming' => l10n.subTrackerCategoryStreaming,
      'software' => l10n.subTrackerCategorySoftware,
      'utilities' => l10n.subTrackerCategoryUtilities,
      'insurance' => l10n.subTrackerCategoryInsurance,
      'fitness' => l10n.subTrackerCategoryFitness,
      _ => l10n.subTrackerCategoryOther,
    };
  }
}
