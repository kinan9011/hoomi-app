import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import 'supplies_list_enums.dart';
import '../../../../core/widgets/one_ui.dart';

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
    if (_selectedColumns.isEmpty) {
      _selectedColumns.add(SupplyTableColumn.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return SafeArea(
      child: AnimatedPadding(
        duration: HoomiOneUi.motionDuration(
          context,
          const Duration(milliseconds: 180),
        ),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiOneUi.minimumSideMargin,
              8,
              HoomiOneUi.minimumSideMargin,
              HoomiOneUi.sectionSpacing,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.columns,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontFamily: 'Roboto',
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: SupplyTableColumn.values.length,
                    itemBuilder: (context, index) {
                      final column = SupplyTableColumn.values[index];
                      final selected = _selectedColumns.contains(column);
                      final lastSelected =
                          selected && _selectedColumns.length == 1;
                      return CheckboxListTile(
                        value: selected,
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          _columnName(column, l10n),
                          style: HoomiOneUi.body(context),
                        ),
                        onChanged: lastSelected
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
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.commonCancel),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        widget.onApply(
                          Set<SupplyTableColumn>.from(_selectedColumns),
                        );
                        Navigator.of(context).pop();
                      },
                      child: Text(l10n.foodFilterApply),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _columnName(SupplyTableColumn column, AppLocalizations l10n) {
    return switch (column) {
      SupplyTableColumn.name => l10n.name,
      SupplyTableColumn.category => l10n.category,
      SupplyTableColumn.quantity => l10n.quantity,
      SupplyTableColumn.location => l10n.location,
      SupplyTableColumn.price => l10n.price,
      SupplyTableColumn.expiry => l10n.expiry,
    };
  }
}
