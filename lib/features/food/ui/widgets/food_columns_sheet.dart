import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'food_list_enums.dart';

class FoodColumnsSheet extends StatefulWidget {
  const FoodColumnsSheet({
    super.key,
    required this.initialColumns,
    required this.onApply,
  });

  final Set<FoodTableColumn> initialColumns;
  final ValueChanged<Set<FoodTableColumn>> onApply;

  @override
  State<FoodColumnsSheet> createState() => _FoodColumnsSheetState();
}

class _FoodColumnsSheetState extends State<FoodColumnsSheet> {
  late Set<FoodTableColumn> _selectedColumns;

  @override
  void initState() {
    super.initState();
    _selectedColumns = Set.from(widget.initialColumns);
  }

  String _getColumnName(FoodTableColumn column) {
    switch (column) {
      case FoodTableColumn.name:
        return 'Name';
      case FoodTableColumn.category:
        return 'Category';
      case FoodTableColumn.quantity:
        return 'Quantity';
      case FoodTableColumn.price:
        return 'Price';
      case FoodTableColumn.expiry:
        return 'Expiry Date';
      case FoodTableColumn.location:
        return 'Location';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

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
                    'Select Columns', // Fallback, no localization string defined yet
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
                children: FoodTableColumn.values.map((col) {
                  return CheckboxListTile(
                    title: Text(_getColumnName(col)),
                    value: _selectedColumns.contains(col),
                    onChanged: (selected) {
                      setState(() {
                        if (selected == true) {
                          _selectedColumns.add(col);
                        } else {
                          // Prevent unselecting all columns
                          if (_selectedColumns.length > 1) {
                            _selectedColumns.remove(col);
                          }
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
                child: const Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
