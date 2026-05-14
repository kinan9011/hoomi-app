import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_exporter.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  test('QrPainter toImageData returns non-null bytes', () async {
    final painter = QrPainter(
      data: 'hoomi://item/test-uuid',
      version: QrVersions.auto,
      gapless: true,
    );

    final data = await painter.toImageData(200, format: ImageByteFormat.png);

    expect(data, isNotNull);
    expect(data!.buffer.lengthInBytes, greaterThan(0));
  });

  test('computePixelRatio caps rendered image size at 512dp', () {
    final ratio = QrLabelExporter.computePixelRatio(const Size(300, 300));

    expect(ratio, closeTo(512 / 300, 0.0001));
  });
}
