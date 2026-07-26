import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'food_list_enums.dart';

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
                children: <Widget>[
                  Expanded(
                    child: Text(
                      l10n.foodSortTitle,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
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
                padding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.sm,
                ),
                children: <Widget>[
                  for (final key in FoodSortKey.values)
                    RadioListTile<FoodSortKey>(
                      value: key,
                      groupValue: _selected,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _selected = value);
                        }
                      },
                      secondary: Icon(_iconFor(key)),
                      title: Text(_labelFor(l10n, key)),
                    ),
                ],
              ),
            ),
            Divider(height: 1, color: colorScheme.outlineVariant),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  SegmentedButton<bool>(
                    segments: <ButtonSegment<bool>>[
                      ButtonSegment<bool>(
                        value: true,
                        icon: const Icon(Icons.arrow_upward),
                        label: Text(l10n.foodSortAscending),
                      ),
                      ButtonSegment<bool>(
                        value: false,
                        icon: const Icon(Icons.arrow_downward),
                        label: Text(l10n.foodSortDescending),
                      ),
                    ],
                    selected: <bool>{_ascending},
                    showSelectedIcon: false,
                    onSelectionChanged: (selection) {
                      setState(() => _ascending = selection.first);
                    },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).pop(
                      (key: _selected, asc: _ascending),
                    ),
                    icon: const Icon(Icons.check),
                    label: Text(l10n.apply),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _labelFor(AppLocalizations l10n, FoodSortKey key) {
    return switch (key) {
      FoodSortKey.name => l10n.name,
      FoodSortKey.category => l10n.category,
      FoodSortKey.quantity => l10n.quantity,
      FoodSortKey.price => l10n.price,
      FoodSortKey.expiry => l10n.expiry,
      FoodSortKey.location => l10n.location,
    };
  }

  IconData _iconFor(FoodSortKey key) {
    return switch (key) {
      FoodSortKey.name => Icons.sort_by_alpha,
      FoodSortKey.category => Icons.category_outlined,
      FoodSortKey.quantity => Icons.inventory_2_outlined,
      FoodSortKey.price => Icons.payments_outlined,
      FoodSortKey.expiry => Icons.event_outlined,
      FoodSortKey.location => Icons.place_outlined,
    };
  }
}