import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'qr_label_sheet.dart';

/// "Generate QR Label" — opens [showQrLabelSheet].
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

    return HButton(
      icon: Icons.qr_code_rounded,
      label: l10n.generateQrLabel,
      onPressed: () =>
          showQrLabelSheet(context, itemId: itemId, itemName: itemName),
    );
  }
}
