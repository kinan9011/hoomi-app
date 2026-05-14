import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class QrLabelExporter {
  const QrLabelExporter();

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
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) {
      throw StateError('Failed to encode QR label image.');
    }

    return byteData.buffer.asUint8List();
  }

  Future<void> saveToGallery(GlobalKey boundaryKey) async {
    final bytes = await captureLabel(boundaryKey);
    await Gal.putImageBytes(bytes);
  }

  Future<void> share(GlobalKey boundaryKey, String itemName) async {
    final bytes = await captureLabel(boundaryKey);
    final directory = await getTemporaryDirectory();
    final sanitized = itemName.replaceAll(RegExp(r'[^A-Za-z0-9_-]+'), '-');
    final file = File('${directory.path}/hoomi-label-$sanitized.png');
    await file.writeAsBytes(bytes, flush: true);
    await Share.shareXFiles([
      XFile(file.path),
    ], subject: 'Hoomi QR Label: $itemName');
  }
}
