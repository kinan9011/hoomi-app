import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import 'qr_label_sheet.dart';

class QrLabelButton extends StatelessWidget {
  const QrLabelButton({
    super.key,
    required this.itemId,
    required this.itemName,
  });

  final String itemId;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return FilledButton.icon(
      onPressed: () {
        final child = QrLabelSheet(itemId: itemId, itemName: itemName);
        if (MediaQuery.sizeOf(context).width >= 900) {
          showDialog<void>(
            context: context,
            builder: (context) => Dialog(child: child),
          );
          return;
        }

        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          useSafeArea: true,
          builder: (context) => child,
        );
      },
      icon: const Icon(Icons.qr_code),
      label: Text(l10n.generateQrLabel),
    );
  }
}
