import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemsTableView extends StatefulWidget {
  const ItemsTableView({
    super.key,
    required this.items,
    required this.sort,
    required this.onSort,
    required this.onRowTap,
    this.onSelectionChanged,
  });

  final List<ItemSummary> items;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSort;
  final ValueChanged<String> onRowTap;
  final ValueChanged<Set<String>>? onSelectionChanged;

  @override
  State<ItemsTableView> createState() => _ItemsTableViewState();
}

class _ItemsTableViewState extends State<ItemsTableView> {
  final Set<String> _selectedItems = {};

  void _onSelectAll(bool? selected) {
    setState(() {
      if (selected == true) {
        _selectedItems.addAll(widget.items.map((e) => e.id));
      } else {
        _selectedItems.clear();
      }
    });
    if (widget.onSelectionChanged != null) {
      widget.onSelectionChanged!(_selectedItems);
    }
  }

  void _onRowSelected(bool? selected, String id) {
    setState(() {
      if (selected == true) {
        _selectedItems.add(id);
      } else {
        _selectedItems.remove(id);
      }
    });
    if (widget.onSelectionChanged != null) {
      widget.onSelectionChanged!(_selectedItems);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (widget.items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.inbox_outlined,
                size: 64,
                color: Theme.of(context).disabledColor.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              Text(
                'No items found',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).disabledColor,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return _buildMobileView(l10n);
        } else {
          return _buildDesktopView(l10n);
        }
      },
    );
  }

  Widget _buildMobileView(AppLocalizations l10n) {
    return Column(
      children: widget.items.map((item) {
        final num? valueNum = item.insuranceValue ?? item.purchasePrice;
        final String valueText = valueNum != null
            ? '\$${valueNum.toStringAsFixed(2)}'
            : '—';

        final isSelected = _selectedItems.contains(item.id);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          elevation: isSelected ? 2 : 0,
          color: isSelected
              ? Theme.of(
                  context,
                ).colorScheme.primaryContainer.withValues(alpha: 0.3)
              : Theme.of(context).colorScheme.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isSelected
                ? BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                    width: 1.5,
                  )
                : BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 4.0,
            ),
            leading: Checkbox(
              value: isSelected,
              onChanged: (val) => _onRowSelected(val, item.id),
            ),
            title: Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${item.itemType ?? '—'} • ${item.location?.name ?? '—'}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Text(
              valueText,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            onTap: () => widget.onRowTap(item.id),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDesktopView(AppLocalizations l10n) {
    final int? sortColumnIndex;
    final bool sortAscending;

    switch (widget.sort) {
      case ItemsSort.name:
        sortColumnIndex = 0;
        sortAscending = true;
        break;
      case ItemsSort.valueHigh:
        sortColumnIndex = 3;
        sortAscending = false;
        break;
      case ItemsSort.valueLow:
        sortColumnIndex = 3;
        sortAscending = true;
        break;
      default:
        sortColumnIndex = null;
        sortAscending = true;
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ClampingScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: MediaQuery.of(context).size.width,
        ),
        child: DataTable(
          sortColumnIndex: sortColumnIndex,
          sortAscending: sortAscending,
          onSelectAll: _onSelectAll,
          headingRowColor: WidgetStateProperty.resolveWith(
            (states) => Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          ),
          columns: [
            DataColumn(
              label: Text(
                l10n.itemsTableColName,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onSort: widget.sort == ItemsSort.name
                  ? null
                  : (col, asc) => widget.onSort(ItemsSort.name),
            ),
            DataColumn(
              label: Text(
                l10n.itemsTableColCategory,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            DataColumn(
              label: Text(
                l10n.itemsTableColLocation,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            DataColumn(
              label: Text(
                l10n.itemsTableColValue,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              numeric: true,
              onSort: (col, asc) => widget.onSort(
                widget.sort == ItemsSort.valueHigh
                    ? ItemsSort.valueLow
                    : ItemsSort.valueHigh,
              ),
            ),
            DataColumn(
              label: Text(
                l10n.itemsTableColCondition,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
          rows: widget.items.map((item) {
            final num? valueNum = item.insuranceValue ?? item.purchasePrice;
            final String valueText = valueNum != null
                ? '\$${valueNum.toStringAsFixed(2)}'
                : '—';
            final isSelected = _selectedItems.contains(item.id);

            return DataRow(
              selected: isSelected,
              onSelectChanged: (val) {
                _onRowSelected(val, item.id);
              },
              color: WidgetStateProperty.resolveWith<Color?>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.selected)) {
                  return Theme.of(
                    context,
                  ).colorScheme.primaryContainer.withValues(alpha: 0.3);
                }
                return null;
              }),
              cells: [
                DataCell(
                  Text(item.name, overflow: TextOverflow.ellipsis),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  Text(item.itemType ?? '—'),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  Text(item.location?.name ?? '—'),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  Text(valueText),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  Text(item.condition ?? '—'),
                  onTap: () => widget.onRowTap(item.id),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
