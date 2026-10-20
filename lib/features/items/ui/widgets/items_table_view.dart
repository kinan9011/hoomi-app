import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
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

  /// A controlled table without selection callbacks (no edit/delete
  /// rights) shows no checkboxes.
  bool get _selectable =>
      !_controlled ||
      widget.onToggleSelection != null ||
      widget.onSelectAll != null;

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
    final value = item.purchasePrice;
    if (value == null) return '—';
    final locale = Localizations.localeOf(context).toLanguageTag();
    return NumberFormat.simpleCurrency(locale: locale).format(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (widget.items.isEmpty) {
      final g = context.glass;
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.inbox_outlined, size: 56, color: g.inkMuted),
              const SizedBox(height: 16),
              Text(
                l10n.itemsNoResultsTitle,
                textAlign: TextAlign.center,
                style: hText(context, 17, weight: FontWeight.w800),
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
    final g = context.glass;
    return Column(
      children: widget.items.map((item) {
        final isSelected = _selectedItems.contains(item.id);
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(g.radius),
              border: isSelected
                  ? Border.all(color: g.accent, width: 1.5)
                  : null,
            ),
            child: GlassCard(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 14, 6),
              onTap: () => widget.onRowTap(item.id),
              child: Row(
                children: [
                  if (_selectable)
                    Checkbox(
                      value: isSelected,
                      semanticLabel: item.name,
                      activeColor: g.accent,
                      onChanged: (val) => _onRowSelected(val, item.id),
                    )
                  else
                    const SizedBox(width: 10, height: 48),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: hText(context, 15.5, weight: FontWeight.w700),
                        ),
                        // Value moves under the name: as a trailing it took
                        // the name's width on 320dp at 2x text.
                        Text(
                          [
                            item.location?.name ?? '—',
                            _valueText(context, item),
                          ].join(' • '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: hText(context, 13.5, color: g.inkSoft),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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

    final g = context.glass;
    final headerStyle = hText(
      context,
      13.5,
      weight: FontWeight.w700,
      color: g.inkSoft,
    );

    return GlassCard(
      padding: EdgeInsets.zero,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        child: ConstrainedBox(
          // The parent's width, not the window's: the list pads its content,
          // so the window width always forced a sliver of horizontal scroll.
          constraints: BoxConstraints(minWidth: maxWidth),
          child: DataTable(
            sortColumnIndex: sortColumnIndex,
            sortAscending: sortAscending,
            showCheckboxColumn: _selectable,
            onSelectAll: _selectable ? _onSelectAll : null,
            headingRowColor: WidgetStatePropertyAll(g.field),
            dividerThickness: 1,
            dataTextStyle: hText(context, 14.5),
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
                onSelectChanged: _selectable
                    ? (val) => _onRowSelected(val, item.id)
                    : null,
                color: WidgetStateProperty.resolveWith<Color?>(
                  (states) => states.contains(WidgetState.selected)
                      ? g.accentSoft
                      : null,
                ),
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
      ),
    );
  }
}
