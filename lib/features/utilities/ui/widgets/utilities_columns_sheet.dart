import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'utilities_list_enums.dart';

/// Visible table columns, shown inside a [showGlassSheet] frame (title +
/// close come from the frame). At least one column stays selected.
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

  void _toggle(UtilitiesTableColumn col) {
    setState(() {
      if (!_selectedColumns.contains(col)) {
        _selectedColumns.add(col);
      } else if (_selectedColumns.length > 1) {
        // Prevent unselecting all columns.
        _selectedColumns.remove(col);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final col in UtilitiesTableColumn.values)
              HChip(
                label: _getColumnName(col, l10n),
                icon: _selectedColumns.contains(col)
                    ? Icons.check_rounded
                    : null,
                selected: _selectedColumns.contains(col),
                onTap: () => _toggle(col),
              ),
          ],
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          icon: Icons.check_rounded,
          label: l10n.utilitiesStatsCustomApply,
          onPressed: () {
            widget.onApply(_selectedColumns);
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
