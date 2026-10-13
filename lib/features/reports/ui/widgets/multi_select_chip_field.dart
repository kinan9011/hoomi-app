import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

/// Filter picker: selected items as removable chips plus an "Add" chip that
/// opens a checkbox dialog. With nothing selected it shows [emptyLabel]
/// (e.g. "All locations") so it's clear the filter is off.
class MultiSelectChipField extends StatelessWidget {
  const MultiSelectChipField({
    super.key,
    required this.label,
    required this.items,
    required this.selectedIds,
    required this.onChanged,
    required this.addLabel,
    required this.emptyLabel,
    this.noItemsLabel,
  });

  /// Field label, also the dialog title.
  final String label;

  /// All available items (id + display name).
  final List<({String id, String name})> items;

  /// IDs of currently-selected items.
  final List<String> selectedIds;

  /// Called with the full new selection.
  final ValueChanged<List<String>> onChanged;

  final String addLabel;
  final String emptyLabel;

  /// Shown instead of the Add chip when there is nothing to choose from.
  final String? noItemsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selected = items.where((i) => selectedIds.contains(i.id)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (selected.isEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.xs),
                child: Text(
                  items.isEmpty && noItemsLabel != null
                      ? noItemsLabel!
                      : emptyLabel,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            for (final item in selected)
              InputChip(
                label: Text(item.name, overflow: TextOverflow.ellipsis),
                onDeleted: () => onChanged([
                  for (final id in selectedIds)
                    if (id != item.id) id,
                ]),
              ),
            if (items.isNotEmpty)
              ActionChip(
                avatar: const Icon(Icons.add, size: 18),
                label: Text(addLabel),
                onPressed: () => _pick(context),
              ),
          ],
        ),
      ],
    );
  }

  Future<void> _pick(BuildContext context) async {
    final result = await showDialog<List<String>>(
      context: context,
      builder: (_) => _PickerDialog(
        title: label,
        items: items,
        initial: selectedIds.toSet(),
      ),
    );
    if (result != null) onChanged(result);
  }
}

class _PickerDialog extends StatefulWidget {
  const _PickerDialog({
    required this.title,
    required this.items,
    required this.initial,
  });

  final String title;
  final List<({String id, String name})> items;
  final Set<String> initial;

  @override
  State<_PickerDialog> createState() => _PickerDialogState();
}

class _PickerDialogState extends State<_PickerDialog> {
  late final Set<String> _selected = {...widget.initial};

  @override
  Widget build(BuildContext context) {
    final material = MaterialLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.title),
      contentPadding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      content: SizedBox(
        width: 400,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: widget.items.length,
          itemBuilder: (_, index) {
            final item = widget.items[index];
            return CheckboxListTile(
              value: _selected.contains(item.id),
              title: Text(item.name),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (checked) => setState(() {
                checked == true
                    ? _selected.add(item.id)
                    : _selected.remove(item.id);
              }),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(material.cancelButtonLabel),
        ),
        FilledButton(
          // Keep the original order of the item list.
          onPressed: () => Navigator.of(context).pop([
            for (final item in widget.items)
              if (_selected.contains(item.id)) item.id,
          ]),
          child: Text(material.okButtonLabel),
        ),
      ],
    );
  }
}
