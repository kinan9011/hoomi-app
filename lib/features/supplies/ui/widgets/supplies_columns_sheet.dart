import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'supplies_list_enums.dart';

class SuppliesColumnsSheet extends StatefulWidget {
  const SuppliesColumnsSheet({
    super.key,
    required this.initialColumns,
    required this.onApply,
  });

  final Set<SupplyTableColumn> initialColumns;
  final ValueChanged<Set<SupplyTableColumn>> onApply;

  @override
  State<SuppliesColumnsSheet> createState() => _SuppliesColumnsSheetState();
}

class _SuppliesColumnsSheetState extends State<SuppliesColumnsSheet> {
  late Set<SupplyTableColumn> _selectedColumns;

  @override
  void initState() {
    super.initState();
    _selectedColumns = Set.from(widget.initialColumns);
  }

  String _getColumnName(SupplyTableColumn column) {
    final l10n = AppLocalizations.of(context)!;
    switch (column) {
      case SupplyTableColumn.name:
        return l10n.name;
      case SupplyTableColumn.category:
        return l10n.category;
      case SupplyTableColumn.quantity:
        return l10n.quantity;
      case SupplyTableColumn.location:
        return l10n.location;
      case SupplyTableColumn.price:
        return l10n.price;
      case SupplyTableColumn.expiry:
        return l10n.expiry;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md,
                0,
              ),
              child: Row(
                children: [
                  Text(
                    'Select Columns',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: SupplyTableColumn.values.map((col) {
                  return CheckboxListTile(
                    title: Text(_getColumnName(col)),
                    value: _selectedColumns.contains(col),
                    onChanged: (selected) {
                      setState(() {
                        if (selected == true) {
                          _selectedColumns.add(col);
                        } else if (_selectedColumns.length > 1) {
                          _selectedColumns.remove(col);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: FilledButton(
                onPressed: () {
                  widget.onApply(_selectedColumns);
                  Navigator.of(context).pop();
                },
                child: Text(
                  AppLocalizations.of(context)!.foodFilterApply,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}