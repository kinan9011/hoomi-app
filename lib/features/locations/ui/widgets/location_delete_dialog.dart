import 'package:flutter/material.dart';

class LocationDeleteDialog extends StatelessWidget {
  const LocationDeleteDialog({
    super.key,
    required this.locationName,
    required this.childCount,
    required this.itemCount,
    this.onConfirm,
  });

  final String locationName;
  final int childCount;
  final int itemCount;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Delete Location'),
      content: Text(
        'Delete $locationName? This affects $childCount child locations and $itemCount inventory items.',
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
          child: const Text('Delete Location'),
        ),
      ],
    );
  }
}
