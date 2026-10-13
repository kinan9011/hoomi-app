import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
    this.selectedItemIds,
    this.onToggleSelection,
    this.onSelectAll,
  });

  final List<ItemSummary> items;
  final ItemsSort sort;
  final ValueChanged<ItemsSort> onSort;
  final ValueChanged<String> onRowTap;
  final ValueChanged<Set<String>>? onSelectionChanged;

  /// Controlled selection. When set, the checkboxes reflect this set and
  /// report through [onToggleSelection]/[onSelectAll] — so ticking rows
  /// drives the host's bulk-action bar. Otherwise selection is local.
  final Set<String>? selectedItemIds;
  final ValueChanged<String>? onToggleSelection;
  final ValueChanged<bool>? onSelectAll;

  @override
  State<ItemsTableView> createState() => _ItemsTableViewState();
}

class _ItemsTableViewState extends State<ItemsTableView> {
  final Set<String> _localSelection = {};

  bool get _controlled => widget.selectedItemIds != null;

  Set<String> get _selectedItems => widget.selectedItemIds ?? _localSelection;

  void _onSelectAll(bool? selected) {
    if (_controlled) {
      widget.onSelectAll?.call(selected == true);
      return;
    }
    setState(() {
      if (selected == true) {
        _localSelection.addAll(widget.items.map((e) => e.id));
      } else {
        _localSelection.clear();
      }
    });
    widget.onSelectionChanged?.call(_localSelection);
  }

  void _onRowSelected(bool? selected, String id) {
    if (_controlled) {
      widget.onToggleSelection?.call(id);
      return;
    }
    setState(() {
      if (selected == true) {
        _localSelection.add(id);
      } else {
        _localSelection.remove(id);
      }
    });
    widget.onSelectionChanged?.call(_localSelection);
  }

  String _valueText(BuildContext context, ItemSummary item) {
    final value = item.insuranceValue ?? item.purchasePrice;
    if (value == null) return '—';
    final locale = Localizations.localeOf(context).toLanguageTag();
    return NumberFormat.simpleCurrency(locale: locale).format(value);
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
                l10n.itemsNoResultsTitle,
                textAlign: TextAlign.center,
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
          return _buildDesktopView(l10n, constraints.maxWidth);
        }
      },
    );
  }

  Widget _buildMobileView(AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Column(
      children: widget.items.map((item) {
        final isSelected = _selectedItems.contains(item.id);

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6.0),
          elevation: isSelected ? 2 : 0,
          color: isSelected
              ? theme.colorScheme.primaryContainer.withValues(alpha: 0.3)
              : theme.colorScheme.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isSelected
                ? BorderSide(color: theme.colorScheme.primary, width: 1.5)
                : BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: ListTile(
            contentPadding: const EdgeInsetsDirectional.only(
              start: 4.0,
              end: 12.0,
            ),
            leading: Checkbox(
              value: isSelected,
              semanticLabel: item.name,
              onChanged: (val) => _onRowSelected(val, item.id),
            ),
            title: Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            // Value moves under the name: as a ListTile trailing it took the
            // title's width on 320dp at 2x text.
            subtitle: Text(
              [
                item.location?.name ?? '—',
                _valueText(context, item),
              ].join(' • '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => widget.onRowTap(item.id),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDesktopView(AppLocalizations l10n, double maxWidth) {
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

    final headerStyle = Theme.of(context).textTheme.titleSmall;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const ClampingScrollPhysics(),
      child: ConstrainedBox(
        // The parent's width, not the window's: the list pads its content,
        // so the window width always forced a sliver of horizontal scroll.
        constraints: BoxConstraints(minWidth: maxWidth),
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
              label: Text(l10n.itemsTableColName, style: headerStyle),
              onSort: widget.sort == ItemsSort.name
                  ? null
                  : (col, asc) => widget.onSort(ItemsSort.name),
            ),
            DataColumn(
              label: Text(l10n.itemsTableColCategory, style: headerStyle),
            ),
            DataColumn(
              label: Text(l10n.itemsTableColLocation, style: headerStyle),
            ),
            DataColumn(
              label: Text(l10n.itemsTableColValue, style: headerStyle),
              numeric: true,
              onSort: (col, asc) => widget.onSort(
                widget.sort == ItemsSort.valueHigh
                    ? ItemsSort.valueLow
                    : ItemsSort.valueHigh,
              ),
            ),
            DataColumn(
              label: Text(l10n.itemsTableColCondition, style: headerStyle),
            ),
          ],
          rows: widget.items.map((item) {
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
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 280),
                    child: Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  Text(item.itemType ?? '—'),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 200),
                    child: Text(
                      item.location?.name ?? '—',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  onTap: () => widget.onRowTap(item.id),
                ),
                DataCell(
                  Text(_valueText(context, item)),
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
