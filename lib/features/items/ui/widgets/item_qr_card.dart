import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';

class ItemQrCard extends StatelessWidget {
  const ItemQrCard({
    super.key,
    required this.assetId,
    required this.itemName,
  });

  final String assetId;
  final String itemName;

  Future<void> _printQr(BuildContext context, AppLocalizations l10n) async {
    try {
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async {
          final doc = pw.Document();

          // Generate QR as image bytes via QrPainter
          final painter = QrPainter(
            data: assetId,
            version: QrVersions.auto,
            errorCorrectionLevel: QrErrorCorrectLevel.M,
          );
          final imageData = await painter.toImageData(200);
          final imageBytes = imageData?.buffer.asUint8List();

          doc.addPage(
            pw.Page(
              pageFormat: format,
              build: (pw.Context ctx) {
                return pw.Center(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    children: [
                      if (imageBytes != null)
                        pw.Image(
                          pw.MemoryImage(imageBytes),
                          width: 200,
                          height: 200,
                        ),
                      pw.SizedBox(height: 8),
                      pw.Text(
                        itemName,
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text(
                        assetId,
                        style: const pw.TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
          return doc.save();
        },
      );
    } catch (e) {
      printLog('[ItemQrCard] _printQr: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.qrPrintError)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(itemName, style: Theme.of(context).textTheme.titleMedium),
              IconButton(
                icon: const Icon(Icons.print_outlined),
                tooltip: l10n.printQrTooltip,
                onPressed: () => _printQr(context, l10n),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          QrImageView(
            data: assetId,
            size: 150.0,
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(assetId, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
