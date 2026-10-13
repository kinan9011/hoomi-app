import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/data/scan_payload.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_exporter.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  test('QrPainter toImageData returns non-null bytes', () async {
    final painter = QrPainter(
      data: 'hoomi://items/test-uuid',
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

  test(
    'payload uses the deep-link host and round-trips through the scanner',
    () {
      const id = '12345678-1234-1234-1234-123456789abc';
      final payload = QrLabelExporter.payloadFor(id);

      expect(payload, 'hoomi://items/$id');
      final parsed = ScanPayload.parse(payload);
      expect(parsed.kind, ScanPayloadKind.item);
      expect(parsed.value, id);
    },
  );

  group('fileNameFor', () {
    test('slugifies latin names', () {
      expect(
        QrLabelExporter.fileNameFor('  Coffee Maker / Kitchen ', 'id'),
        'hoomi-label-Coffee-Maker-Kitchen',
      );
    });

    test('keeps non-latin letters instead of collapsing to dashes', () {
      expect(
        QrLabelExporter.fileNameFor('مكنسة كهربائية', 'id'),
        'hoomi-label-مكنسة-كهربائية',
      );
      expect(
        QrLabelExporter.fileNameFor('Bügeleisen', 'id'),
        'hoomi-label-Bügeleisen',
      );
    });

    test('falls back to the item id when nothing usable remains', () {
      expect(
        QrLabelExporter.fileNameFor('!!!', '12345678-aaaa'),
        'hoomi-label-12345678',
      );
    });

    test('caps very long names', () {
      final name = QrLabelExporter.fileNameFor('a' * 200, 'id');
      expect(name.length, lessThanOrEqualTo('hoomi-label-'.length + 48));
    });
  });
}
