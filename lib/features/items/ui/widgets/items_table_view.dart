import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemsTableView extends StatelessWidget {
  const ItemsTableView({
    super.key,
    required this.items,
    required this.sort,
    required this.onSort,
    required this.onRowTap,
  });

  final List<ItemSummary> items;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSort;
  final ValueChanged<String> onRowTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final int? sortColumnIndex;
    final bool sortAscending;

    switch (sort) {
      case ItemsSort.name:
        sortColumnIndex = 0;
        sortAscending = true;
      case ItemsSort.valueHigh:
        sortColumnIndex = 3;
        sortAscending = false;
      case ItemsSort.valueLow:
        sortColumnIndex = 3;
        sortAscending = true;
      default:
        sortColumnIndex = null;
        sortAscending = true;
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ClampingScrollPhysics(),
      child: DataTable(
        sortColumnIndex: sortColumnIndex,
        sortAscending: sortAscending,
        columns: [
          DataColumn(
            label: Text(l10n.itemsTableColName),
            // Name sort is ascending-only; no nameDesc in ItemsSort.
            // Disable sort arrow when already active to avoid misleading toggle.
            onSort: sort == ItemsSort.name ? null : (col, asc) => onSort(ItemsSort.name),
          ),
          DataColumn(
            label: Text(l10n.itemsTableColCategory),
          ),
          DataColumn(
            label: Text(l10n.itemsTableColLocation),
          ),
          DataColumn(
            label: Text(l10n.itemsTableColValue),
            numeric: true,
            onSort: (col, asc) => onSort(
              sort == ItemsSort.valueHigh
                  ? ItemsSort.valueLow
                  : ItemsSort.valueHigh,
            ),
          ),
          DataColumn(
            label: Text(l10n.itemsTableColCondition),
          ),
        ],
        rows: items.map((item) {
          final num? valueNum = item.insuranceValue ?? item.purchasePrice;
          final String valueText =
              valueNum != null ? valueNum.toStringAsFixed(2) : '—';

          return DataRow(
            onSelectChanged: (_) => onRowTap(item.id),
            cells: [
              DataCell(
                Text(
                  item.name,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              DataCell(Text(item.itemType ?? '—')),
              DataCell(Text(item.location?.name ?? '—')),
              DataCell(Text(valueText)),
              DataCell(Text(item.condition ?? '—')),
            ],
          );
        }).toList(),
      ),
    );
  }
}
