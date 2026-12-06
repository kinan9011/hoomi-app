import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/printing_qr_renderer.dart';
import '../../models/printing_models.dart';

/// Renders 0/1/2 QR codes for the given mode + spoolId + baseUrl. When
/// the mode requires a URL but baseUrl is missing, renders the inline
/// "Configure server URL in Settings" message instead of a broken QR.
///
/// Phase 154 ships this as a reusable widget for in-app preview surfaces
/// (label-preset detail, spool detail chip). The existing
/// `printing_label_sheet.dart` fetches a PNG from the host; it is
/// intentionally untouched and continues to render the server-side image.
class PrintingQrBadge extends StatelessWidget {
  const PrintingQrBadge({
    super.key,
    required this.mode,
    required this.spoolId,
    this.baseUrl,
    this.size = 160,
  });

  final QRDisplayMode mode;
  final String spoolId;
  final String? baseUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    try {
      final payloads = qrPayloadsFor(
        mode: mode,
        spoolId: spoolId,
        baseUrl: baseUrl,
      );
      if (payloads.isEmpty) return const SizedBox.shrink();
      if (payloads.length == 1) {
        return _qr(payloads.first);
      }
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final p in payloads)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _qr(p),
            ),
        ],
      );
    } on MissingBaseUrlException {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Text(
          l10n.printingQrMissingBaseUrl,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }
  }

  // Always dark-on-white: scanners need the contrast and quiet zone, and a
  // transparent background renders black modules on black in dark mode.
  Widget _qr(String data) =>
      QrImageView(data: data, size: size, backgroundColor: Colors.white);
}
