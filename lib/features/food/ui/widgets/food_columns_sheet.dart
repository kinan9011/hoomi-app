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
    _selectedColumns = <FoodTableColumn>{
      FoodTableColumn.name,
      ...widget.initialColumns,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.xs,
                HoomiSpacing.sm,
                HoomiSpacing.sm,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.foodColumnsTitle,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.foodColumnsDescription,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.cancel,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: colorScheme.outlineVariant),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                children: <Widget>[
                  for (final column in FoodTableColumn.values)
                    CheckboxListTile(
                      secondary: Icon(_iconFor(column)),
                      title: Text(_labelFor(l10n, column)),
                      subtitle: column == FoodTableColumn.name
                          ? Text(l10n.foodColumnsNameRequired)
                          : null,
                      value: _selectedColumns.contains(column),
                      onChanged: column == FoodTableColumn.name
                          ? null
                          : (selected) {
                              setState(() {
                                if (selected == true) {
                                  _selectedColumns.add(column);
                                } else {
                                  _selectedColumns.remove(column);
                                }
                              });
                            },
                    ),
                ],
              ),
            ),
            Divider(height: 1, color: colorScheme.outlineVariant),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: FilledButton.icon(
                onPressed: () {
                  widget.onApply(
                    Set<FoodTableColumn>.unmodifiable(_selectedColumns),
                  );
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.check),
                label: Text(l10n.apply),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _labelFor(AppLocalizations l10n, FoodTableColumn column) {
    return switch (column) {
      FoodTableColumn.name => l10n.name,
      FoodTableColumn.category => l10n.category,
      FoodTableColumn.quantity => l10n.quantity,
      FoodTableColumn.price => l10n.price,
      FoodTableColumn.expiry => l10n.expiry,
      FoodTableColumn.location => l10n.location,
    };
  }

  IconData _iconFor(FoodTableColumn column) {
    return switch (column) {
      FoodTableColumn.name => Icons.label_outline,
      FoodTableColumn.category => Icons.category_outlined,
      FoodTableColumn.quantity => Icons.inventory_2_outlined,
      FoodTableColumn.price => Icons.payments_outlined,
      FoodTableColumn.expiry => Icons.event_outlined,
      FoodTableColumn.location => Icons.place_outlined,
    };
  }
}
