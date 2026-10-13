import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_list_enums.dart';

class PrintingColumnsSheet extends StatefulWidget {
  const PrintingColumnsSheet({
    super.key,
    required this.initialColumns,
    required this.onApply,
  });

  final Set<PrintingTableColumn> initialColumns;
  final ValueChanged<Set<PrintingTableColumn>> onApply;

  @override
  State<PrintingColumnsSheet> createState() => _PrintingColumnsSheetState();
}

class _PrintingColumnsSheetState extends State<PrintingColumnsSheet> {
  late Set<PrintingTableColumn> _selectedColumns;

  @override
  void initState() {
    super.initState();
    _selectedColumns = Set.from(widget.initialColumns);
  }

  String _getColumnName(PrintingTableColumn column, AppLocalizations l10n) {
    switch (column) {
      case PrintingTableColumn.name:
        return l10n.printingFilamentName;
      case PrintingTableColumn.material:
        return l10n.printingFilamentMaterial;
      case PrintingTableColumn.weight:
        return l10n.printingInventoryStatWeight;
      case PrintingTableColumn.notes:
        return l10n.printingSpoolNotes;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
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
                  Expanded(
                    child: Text(
                      l10n.columns,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: PrintingTableColumn.values.map((col) {
                  return CheckboxListTile(
                    title: Text(_getColumnName(col, l10n)),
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
                child: Text(l10n.save),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
