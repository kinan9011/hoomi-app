import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/location_models.dart';

class LocationLabelDialog extends StatelessWidget {
  const LocationLabelDialog._({
    required this.location,
    required this.breadcrumb,
    required this.itemCount,
  });

  final LocationSummary location;
  final String breadcrumb;
  final int itemCount;

  static Future<void> show(
    BuildContext context, {
    required LocationSummary location,
    required String breadcrumb,
    required int itemCount,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => LocationLabelDialog._(
        location: location,
        breadcrumb: breadcrumb,
        itemCount: itemCount,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    // Dialog inset (2x40) + content padding (2x24); AlertDialog sizes by
    // intrinsic width, so a LayoutBuilder can't be used here.
    final qrSide = (MediaQuery.sizeOf(context).width - 128).clamp(120.0, 240.0);
    return AlertDialog(
      // Scrollable + width-capped so large text / narrow phones never
      // overflow; the QR shrinks with the available width.
      scrollable: true,
      title: Text(l10n.locationLabelDialogTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              location.name,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              breadcrumb,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Center(
              child: Semantics(
                image: true,
                label: l10n.locationLabelDialogTitle,
                child: SizedBox.square(
                  dimension: qrSide,
                  child: QrImageView(
                    data: _qrData,
                    // Quiet zone stays white in dark mode so scanners can
                    // read it.
                    backgroundColor: Colors.white,
                    version: QrVersions.auto,
                    errorCorrectionLevel: QrErrorCorrectLevel.M,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.locationItemCountLabel(itemCount),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => _shareQr(context, l10n),
          child: Text(l10n.locationLabelShareAction),
        ),
        FilledButton(
          onPressed: () => _print(context, l10n),
          child: Text(l10n.locationLabelPrintAction),
        ),
      ],
    );
  }

  String get _qrData => 'hoomi://location/${location.id}';

  Future<Uint8List?> _qrBytes() async {
    final painter = QrPainter(
      data: _qrData,
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.M,
    );
    final data = await painter.toImageData(240);
    return data?.buffer.asUint8List();
  }

  Future<void> _shareQr(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await _qrBytes();
      if (bytes == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/location-${location.id}.png');
      await file.writeAsBytes(bytes, flush: true);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'image/png')],
          text: location.name,
        ),
      );
    } catch (e) {
      printLog('[LocationLabelDialog] share: $e');
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.labelMakerDownloadError)),
      );
    }
  }

  Future<void> _print(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await _qrBytes();
      await Printing.layoutPdf(
        name: 'location-${location.id}-label',
        onLayout: (PdfPageFormat format) async {
          final doc = pw.Document();
          doc.addPage(
            pw.Page(
              pageFormat: format,
              build: (_) => pw.Center(
                child: pw.Column(
                  mainAxisAlignment: pw.MainAxisAlignment.center,
                  children: [
                    pw.Text(
                      location.name,
                      style: pw.TextStyle(
                        fontSize: 18,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      breadcrumb,
                      style: const pw.TextStyle(fontSize: 12),
                    ),
                    pw.SizedBox(height: 16),
                    if (bytes != null)
                      pw.Image(pw.MemoryImage(bytes), width: 240, height: 240),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      l10n.locationItemCountLabel(itemCount),
                      style: const pw.TextStyle(fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
          );
          return doc.save();
        },
      );
    } catch (e) {
      printLog('[LocationLabelDialog] print: $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.qrPrintError)));
    }
  }
}
