import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

enum UncheckedChoice { checkAll, ignore, moveToNew }

class ShoppingUncheckedItemsSheet extends StatefulWidget {
  const ShoppingUncheckedItemsSheet({super.key, required this.uncheckedCount});

  final int uncheckedCount;

  @override
  State<ShoppingUncheckedItemsSheet> createState() =>
      _ShoppingUncheckedItemsSheetState();
}

class _ShoppingUncheckedItemsSheetState
    extends State<ShoppingUncheckedItemsSheet> {
  UncheckedChoice _choice = UncheckedChoice.checkAll;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${widget.uncheckedCount} items still unchecked',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
            RadioListTile<UncheckedChoice>(
              value: UncheckedChoice.checkAll,
              groupValue: _choice,
              onChanged: (v) => setState(() => _choice = v!),
              title: const Text('Check all'),
            ),
            RadioListTile<UncheckedChoice>(
              value: UncheckedChoice.ignore,
              groupValue: _choice,
              onChanged: (v) => setState(() => _choice = v!),
              title: const Text('Ignore'),
            ),
            RadioListTile<UncheckedChoice>(
              value: UncheckedChoice.moveToNew,
              groupValue: _choice,
              onChanged: (v) => setState(() => _choice = v!),
              title: const Text('Move to new list'),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(_choice),
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
