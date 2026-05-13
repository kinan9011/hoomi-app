import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

class TaxonomyPickerField extends StatelessWidget {
  const TaxonomyPickerField({
    super.key,
    required this.label,
    required this.selectedItems,
    required this.onOpenPicker,
    required this.onRemove,
    this.emptyLabel = 'No selection',
  });

  final String label;
  final List<TaxonomyPickerSelection> selectedItems;
  final VoidCallback onOpenPicker;
  final ValueChanged<String> onRemove;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: onOpenPicker,
              icon: const Icon(Icons.tune),
              label: const Text('Select'),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (selectedItems.isEmpty)
          Text(
            emptyLabel,
            style: Theme.of(context).textTheme.bodyMedium,
          )
        else
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final item in selectedItems)
                InputChip(
                  label: Text(item.label),
                  tooltip: item.isStale ? 'stale fallback ${item.id}' : item.id,
                  onDeleted: () => onRemove(item.id),
                ),
            ],
          ),
      ],
    );
  }
}

class TaxonomyPickerSelection {
  const TaxonomyPickerSelection({
    required this.id,
    required this.label,
    this.isStale = false,
  });

  final String id;
  final String label;
  final bool isStale;
}
