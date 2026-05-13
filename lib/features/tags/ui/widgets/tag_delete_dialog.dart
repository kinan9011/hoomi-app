import 'package:flutter/material.dart';

class TagDeleteDialog extends StatelessWidget {
  const TagDeleteDialog({
    super.key,
    required this.tagName,
    this.itemCount,
    this.onConfirm,
  });

  final String tagName;
  final int? itemCount;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Tag'),
      content: Text(
        'Delete $tagName? It is used by ${itemCount ?? 0} inventory items.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            onConfirm?.call();
            Navigator.of(context).pop();
          },
          child: const Text('Delete Tag'),
        ),
      ],
    );
  }
}
