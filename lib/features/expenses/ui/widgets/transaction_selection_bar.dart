import 'package:flutter/material.dart';

class TransactionSelectionBar extends StatelessWidget {
  const TransactionSelectionBar({
    super.key,
    required this.selectedCount,
    required this.onClear,
    required this.onDelete,
  });

  final int selectedCount;
  final VoidCallback onClear;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedCount > 0;
    return Material(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Text('$selectedCount selected'),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.close),
              tooltip: 'Clear',
              onPressed: onClear,
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Delete',
              onPressed: hasSelection ? onDelete : null,
            ),
          ],
        ),
      ),
    );
  }
}