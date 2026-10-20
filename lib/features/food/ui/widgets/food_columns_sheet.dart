import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'food_list_enums.dart';

/// Table-column choice, shown inside a [showGlassSheet] frame (title and
/// close come from the frame). Name is always shown.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    // Decorative icons cost room; drop them at large text so the labels
    // keep a full word per line.
    final showIcons = MediaQuery.textScalerOf(context).scale(1) < 1.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          l10n.foodColumnsDescription,
          style: hText(context, 14, color: g.inkSoft),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final column in FoodTableColumn.values)
              HChip(
                icon: column == FoodTableColumn.name
                    ? Icons.lock_outline_rounded
                    : (showIcons ? column.icon : null),
                label: column.label(l10n),
                selected: _selectedColumns.contains(column),
                // The name column is always shown.
                onTap: column == FoodTableColumn.name
                    ? null
                    : () => setState(() {
                        if (!_selectedColumns.remove(column)) {
                          _selectedColumns.add(column);
                        }
                      }),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          l10n.foodColumnsNameRequired,
          style: hText(context, 13, color: g.inkMuted),
        ),
        const SizedBox(height: 18),
        HButton(
          icon: Icons.check_rounded,
          label: l10n.apply,
          full: true,
          onPressed: () {
            widget.onApply(Set<FoodTableColumn>.unmodifiable(_selectedColumns));
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
