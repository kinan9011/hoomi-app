import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/routing/app_router.dart';
import '../../../features/printing/data/printing_qr_parser.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/scanner_camera_view.dart';

String? resolvePrintingSpoolDeepLink(Uri uri) =>
    extractSpoolUuid(uri.toString());

/// Barcode formats used on Hoomi spool labels.
const printingSpoolScanFormats = <BarcodeFormat>[
  BarcodeFormat.qrCode,
  BarcodeFormat.dataMatrix,
  BarcodeFormat.aztec,
  BarcodeFormat.pdf417,
];

class PrintingQRScanScreen extends ConsumerStatefulWidget {
  const PrintingQRScanScreen({super.key, this.controllerFactory});

  final MobileScannerController Function()? controllerFactory;

  @override
  ConsumerState<PrintingQRScanScreen> createState() =>
      _PrintingQRScanScreenState();
}

class _PrintingQRScanScreenState extends ConsumerState<PrintingQRScanScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ScannerCameraView(
      title: l10n.printingScanSpoolTitle,
      instruction: l10n.printingScanSpoolInstruction,
      manualHint: l10n.printingScanSpoolManualHint,
      manualSubmitLabel: l10n.printingScanSpoolManualSubmit,
      closeSemanticLabel: l10n.printingScanSpoolCloseSemantic,
      formats: printingSpoolScanFormats,
      controllerFactory: widget.controllerFactory,
      onCode: _processValue,
    );
  }

  /// Completes when the user is back on the scanner; the shared view keeps
  /// the camera paused until then and restarts it afterwards.
  Future<void> _processValue(String raw) async {
    final id = extractSpoolUuid(raw);
    if (id != null) {
      await GoRouter.of(
        context,
      ).push<void>(Routes.printingSpoolDetail_(id: id));
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.printingScanSpoolInvalidCode)));
  }
}
