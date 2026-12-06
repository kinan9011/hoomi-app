import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class TaxonomyPickerField extends StatelessWidget {
  const TaxonomyPickerField({
    super.key,
    required this.label,
    required this.selectedItems,
    required this.onOpenPicker,
    required this.onRemove,
    this.emptyLabel,
  });

  final String label;
  final List<TaxonomyPickerSelection> selectedItems;
  final VoidCallback onOpenPicker;
  final ValueChanged<String> onRemove;
  final String? emptyLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wrap (not Row) so the button drops below the label instead of
        // squeezing it to a letter per line at narrow widths / large text.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.xs,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleSmall),
            FilledButton.tonalIcon(
              onPressed: onOpenPicker,
              icon: const Icon(Icons.tune),
              label: Text(l10n.taxonomyPickerSelect),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (selectedItems.isEmpty)
          Text(
            emptyLabel ?? l10n.taxonomyPickerNone,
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
