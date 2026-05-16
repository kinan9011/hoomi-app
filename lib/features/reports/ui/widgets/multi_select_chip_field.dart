import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';

/// A reusable multi-select widget that shows selected items as dismissible
/// [FilterChip]s and provides a trailing ActionChip to open a dialog for
/// selecting additional items.
class MultiSelectChipField extends StatelessWidget {
  const MultiSelectChipField({
    super.key,
    required this.items,
    required this.selectedIds,
    required this.onToggle,
    required this.onAddTap,
    required this.addLabel,
  });

  /// All available items (id + display name).
  final List<({String id, String name})> items;

  /// IDs of currently-selected items.
  final List<String> selectedIds;

  /// Called with the item ID when a chip is added or removed.
  final void Function(String id) onToggle;

  /// Called when the trailing "+ Add" ActionChip is tapped.
  /// Typically opens a dialog; the default [showAddDialog] can be used.
  final VoidCallback onAddTap;

  /// Label for the trailing ActionChip (e.g. "+ Add").
  final String addLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedItems =
        items.where((item) => selectedIds.contains(item.id)).toList();

    return Wrap(
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.xs,
      children: [
        for (final item in selectedItems)
          FilterChip(
            label: Text(item.name),
            selected: true,
            onSelected: (_) => onToggle(item.id),
            onDeleted: () => onToggle(item.id),
            selectedColor: theme.colorScheme.primaryContainer,
            checkmarkColor: theme.colorScheme.primary,
            side: BorderSide(color: theme.colorScheme.primary),
          ),
        ActionChip(
          label: Text(addLabel),
          onPressed: onAddTap,
        ),
      ],
    );
  }

  /// Helper to show a standard selection dialog.
  ///
  /// Call this from [onAddTap] to display the available (non-selected) items
  /// as a tappable list. Selecting an item calls [onToggle] and closes the
  /// dialog.
  static Future<void> showAddDialog({
    required BuildContext context,
    required List<({String id, String name})> items,
    required List<String> selectedIds,
    required void Function(String id) onToggle,
    String title = 'Select items',
  }) async {
    final available =
        items.where((item) => !selectedIds.contains(item.id)).toList();

    if (available.isEmpty) return;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: available.length,
            itemBuilder: (_, index) {
              final item = available[index];
              return ListTile(
                title: Text(item.name),
                onTap: () {
                  onToggle(item.id);
                  Navigator.of(dialogCtx).pop();
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
