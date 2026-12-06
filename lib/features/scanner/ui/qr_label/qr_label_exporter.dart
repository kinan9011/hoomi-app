import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

/// Thrown when the user denied photo-library access.
class QrLabelGalleryAccessDenied implements Exception {
  const QrLabelGalleryAccessDenied();
}

class QrLabelExporter {
  const QrLabelExporter();

  /// QR payload for an item label. Uses the plural `items` host that the
  /// app's deep-link handler routes (`app.dart`), so scanning the label with
  /// the OS camera opens the item too. The in-app scanner also accepts the
  /// legacy singular `hoomi://item/<id>` form.
  static String payloadFor(String itemId) => 'hoomi://items/$itemId';

  /// Gallery/print/share file name (no extension). Keeps letters and digits
  /// of any script (Arabic/German names stay readable), collapses the rest
  /// to `-`, and falls back to the item ID when nothing usable is left.
  static String fileNameFor(String itemName, String itemId) {
    var slug = itemName
        .trim()
        .replaceAll(RegExp(r'[^\p{L}\p{N}_]+', unicode: true), '-')
        .replaceAll(RegExp(r'-{2,}'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    if (slug.length > 48) slug = slug.substring(0, 48);
    if (slug.isEmpty) {
      slug = itemId.length > 8 ? itemId.substring(0, 8) : itemId;
    }
    return 'hoomi-label-$slug';
  }

  /// Whether [saveToGallery] is available (gal has no Linux/web support).
  static bool get canSaveToGallery =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.windows);

  static double computePixelRatio(
    Size size, {
    double preferredPixelRatio = 3.0,
    double maxDimension = 512.0,
  }) {
    final largestSide = size.longestSide;
    if (largestSide <= 0) {
      return preferredPixelRatio;
    }

    return largestSide * preferredPixelRatio > maxDimension
        ? maxDimension / largestSide
        : preferredPixelRatio;
  }

  Future<Uint8List> captureLabel(GlobalKey boundaryKey) async {
    final boundary =
        boundaryKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary?;
    if (boundary == null) {
      throw StateError('QR label boundary is not ready.');
    }

    final image = await boundary.toImage(
      pixelRatio: computePixelRatio(boundary.size),
    );
    try {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        throw StateError('Failed to encode QR label image.');
      }
      return byteData.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  Future<void> saveToGallery(GlobalKey boundaryKey, String fileName) async {
    final bytes = await captureLabel(boundaryKey);
    if (!await Gal.hasAccess() && !await Gal.requestAccess()) {
      throw const QrLabelGalleryAccessDenied();
    }
    // Without `name`, gal saves every label as "image".
    await Gal.putImageBytes(bytes, name: fileName);
  }

  Future<void> share(
    GlobalKey boundaryKey, {
    required String fileName,
    required String subject,
    Rect? sharePositionOrigin,
  }) async {
    final bytes = await captureLabel(boundaryKey);
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$fileName.png');
    await file.writeAsBytes(bytes, flush: true);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'image/png')],
        subject: subject,
        // Required on iPad, where the share sheet is a popover.
        sharePositionOrigin: sharePositionOrigin,
      ),
    );
  }

  /// Prints the rendered label image (not re-typeset text, so non-Latin item
  /// names print exactly as shown on screen).
  Future<void> printLabel(GlobalKey boundaryKey, String fileName) async {
    final bytes = await captureLabel(boundaryKey);
    final image = pw.MemoryImage(bytes);
    await Printing.layoutPdf(
      name: fileName,
      onLayout: (PdfPageFormat format) async {
        final doc = pw.Document();
        doc.addPage(
          pw.Page(
            pageFormat: format,
            build: (_) => pw.Center(
              child: pw.SizedBox(
                width: 60 * PdfPageFormat.mm,
                child: pw.Image(image, fit: pw.BoxFit.contain),
              ),
            ),
          ),
        );
        return doc.save();
      },
    );
  }
}
