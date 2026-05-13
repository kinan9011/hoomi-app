import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return FeaturePlaceholderView(
      icon: Icons.qr_code_scanner_outlined,
      title: l10n.scannerPlaceholderTitle,
      body: l10n.scannerPlaceholderBody,
      actionLabel: l10n.comingSoon,
    );
  }
}
