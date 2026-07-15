import 'package:flutter/material.dart';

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
  late bool _asc;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentKey;
    _asc = widget.currentAsc;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Sort by',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final key in FoodSortKey.values)
              RadioListTile<FoodSortKey>(
                value: key,
                groupValue: _selected,
                onChanged: (v) => setState(() => _selected = v!),
                title: Text(_labelFor(key)),
              ),
            const Divider(),
            SwitchListTile(
              title: const Text('Ascending'),
              value: _asc,
              onChanged: (v) => setState(() => _asc = v),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(
                      context,
                      (key: _selected, asc: _asc),
                    ),
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _labelFor(FoodSortKey k) {
    switch (k) {
      case FoodSortKey.name:
        return 'Name';
      case FoodSortKey.category:
        return 'Category';
      case FoodSortKey.quantity:
        return 'Quantity';
      case FoodSortKey.price:
        return 'Price';
      case FoodSortKey.expiry:
        return 'Expiry';
      case FoodSortKey.location:
        return 'Location';
    }
  }
}