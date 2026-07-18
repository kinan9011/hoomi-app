import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'utilities_list_enums.dart';

class UtilitiesColumnsSheet extends StatefulWidget {
  const UtilitiesColumnsSheet({
    super.key,
    required this.initialColumns,
    required this.onApply,
  });

  final Set<UtilitiesTableColumn> initialColumns;
  final ValueChanged<Set<UtilitiesTableColumn>> onApply;

  @override
  State<UtilitiesColumnsSheet> createState() => _UtilitiesColumnsSheetState();
}

class _UtilitiesColumnsSheetState extends State<UtilitiesColumnsSheet> {
  late Set<UtilitiesTableColumn> _selectedColumns;

  @override
  void initState() {
    super.initState();
    _selectedColumns = Set.from(widget.initialColumns);
  }

  String _getColumnName(UtilitiesTableColumn column, AppLocalizations l10n) {
    switch (column) {
      case UtilitiesTableColumn.name:
        return l10n.name;
      case UtilitiesTableColumn.category:
        return l10n.category;
      case UtilitiesTableColumn.consumed:
        return l10n.utilitiesTableConsumed;
      case UtilitiesTableColumn.cost:
        return l10n.utilitiesTableCost;
      case UtilitiesTableColumn.balance:
        return l10n.utilitiesTableBalance;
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
                    l10n.columns,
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
                children: UtilitiesTableColumn.values.map((col) {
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
                child: Text(l10n.utilitiesStatsCustomApply),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
