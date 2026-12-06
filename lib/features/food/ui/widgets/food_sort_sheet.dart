import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'food_list_enums.dart';

/// Sort choice of the food list, shown inside a [showGlassSheet] frame
/// (title + close come from the frame). Pops `(key, asc)` on Apply.
class FoodSortSheet extends StatefulWidget {
  const FoodSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final FoodSortKey currentKey;
  final bool currentAsc;

  @override
  State<FoodSortSheet> createState() => _FoodSortSheetState();
}

class _FoodSortSheetState extends State<FoodSortSheet> {
  late FoodSortKey _selected;
  late bool _ascending;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentKey;
    _ascending = widget.currentAsc;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Decorative icons cost room; drop them at large text so the labels
    // keep a full word per line.
    final showIcons = MediaQuery.textScalerOf(context).scale(1) < 1.5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final key in FoodSortKey.values)
              HChip(
                icon: showIcons ? key.icon : null,
                label: key.label(l10n),
                selected: _selected == key,
                onTap: () => setState(() => _selected = key),
              ),
          ],
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            HChip(
              icon: Icons.arrow_upward_rounded,
              label: l10n.foodSortAscending,
              selected: _ascending,
              onTap: () => setState(() => _ascending = true),
            ),
            HChip(
              icon: Icons.arrow_downward_rounded,
              label: l10n.foodSortDescending,
              selected: !_ascending,
              onTap: () => setState(() => _ascending = false),
            ),
          ],
        ),
        const SizedBox(height: 18),
        HButton(
          icon: Icons.check_rounded,
          label: l10n.apply,
          full: true,
          onPressed: () =>
              Navigator.of(context).pop((key: _selected, asc: _ascending)),
        ),
      ],
    );
  }
}
