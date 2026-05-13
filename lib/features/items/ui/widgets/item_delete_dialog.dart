import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

class ItemDeleteDialog extends StatelessWidget {
  const ItemDeleteDialog({
    super.key,
    required this.itemName,
    required this.onConfirm,
  });

  final String itemName;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.deleteItemTitle(itemName)),
      content: Text(l10n.deleteItemBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop();
            onConfirm();
          },
          child: Text(l10n.deleteItemAction),
        ),
      ],
    );
  }
}
