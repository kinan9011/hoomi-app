import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/supplies_controller.dart';

class SuppliesSortSheet extends StatefulWidget {
  const SuppliesSortSheet({
    super.key,
    required this.currentKey,
    required this.currentAsc,
  });

  final SuppliesSortKey currentKey;
  final bool currentAsc;

  @override
  State<SuppliesSortSheet> createState() => _SuppliesSortSheetState();
}

class _SuppliesSortSheetState extends State<SuppliesSortSheet> {
  late SuppliesSortKey _selected;
  late bool _asc;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentKey;
    _asc = widget.currentAsc;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.sort,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final key in SuppliesSortKey.values)
              RadioListTile<SuppliesSortKey>(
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
                    child: Text(l10n.foodConsumeCancel),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(
                      context,
                      (key: _selected, asc: _asc),
                    ),
                    child: Text(l10n.foodFilterApply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _labelFor(SuppliesSortKey k) {
    switch (k) {
      case SuppliesSortKey.name:
        return 'Name';
      case SuppliesSortKey.quantity:
        return 'Quantity';
      case SuppliesSortKey.category:
        return 'Category';
      case SuppliesSortKey.location:
        return 'Location';
      case SuppliesSortKey.expiry:
        return 'Expiry';
      case SuppliesSortKey.price:
        return 'Price';
    }
  }
}