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
    _selectedColumns = Set<SupplyTableColumn>.from(widget.initialColumns);
    _selectedColumns.add(SupplyTableColumn.name);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return SafeArea(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Padding(
          padding: EdgeInsetsDirectional.only(bottom: viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                  HoomiSpacing.sm,
                  HoomiSpacing.xs,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.foodColumnsTitle,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.commonClose,
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: HoomiSpacing.md,
                ),
                child: Text(
                  l10n.foodColumnsDescription,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: HoomiSpacing.sm,
                  ),
                  itemCount: SupplyTableColumn.values.length,
                  itemBuilder: (context, index) {
                    final column = SupplyTableColumn.values[index];
                    final selected = _selectedColumns.contains(column);
                    final isRequired = column == SupplyTableColumn.name;
                    return CheckboxListTile(
                      title: Text(_getColumnName(column, l10n)),
                      subtitle: isRequired
                          ? Text(l10n.foodColumnsNameRequired)
                          : null,
                      value: selected,
                      onChanged: isRequired
                          ? null
                          : (value) {
                              setState(() {
                                if (value == true) {
                                  _selectedColumns.add(column);
                                } else {
                                  _selectedColumns.remove(column);
                                }
                              });
                            },
                      controlAffinity: ListTileControlAffinity.leading,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: FilledButton(
                  onPressed: () {
                    widget.onApply(
                      Set<SupplyTableColumn>.unmodifiable(_selectedColumns),
                    );
                    Navigator.of(context).pop();
                  },
                  child: Text(l10n.foodFilterApply),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getColumnName(
    SupplyTableColumn column,
    AppLocalizations l10n,
  ) {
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
}
