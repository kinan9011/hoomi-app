import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/data/scan_payload.dart';

void main() {
  const uuid = '12345678-1234-1234-1234-123456789abc';

  void expectPayload(String raw, ScanPayloadKind kind, String value) {
    final payload = ScanPayload.parse(raw);
    expect(payload.kind, kind, reason: raw);
    expect(payload.value, value, reason: raw);
  }

  group('item labels', () {
    test(
      'hoomi://items/<id> (deep-link form) and legacy hoomi://item/<id>',
      () {
        expectPayload('hoomi://items/$uuid', ScanPayloadKind.item, uuid);
        expectPayload('hoomi://item/$uuid', ScanPayloadKind.item, uuid);
      },
    );

    test('bare UUID from the in-app label maker, lowercased', () {
      expectPayload(uuid.toUpperCase(), ScanPayloadKind.item, uuid);
      expectPayload('  $uuid \n', ScanPayloadKind.item, uuid);
    });

    test('backend label maker URL, any host, sub-path tolerated', () {
      expectPayload(
        'https://hoomi.example.com/item/$uuid',
        ScanPayloadKind.item,
        uuid,
      );
      expectPayload(
        'https://example.org/hoomi/item/$uuid/',
        ScanPayloadKind.item,
        uuid,
      );
    });

    test('non-UUID id in a hoomi item link is unknown (no blind request)', () {
      expect(
        ScanPayload.parse('hoomi://item/not-a-uuid').kind,
        ScanPayloadKind.unknown,
      );
    });
  });

  group('asset IDs', () {
    test('backend format, hash prefix, and bulk-sheet plain ints', () {
      expectPayload('000-123', ScanPayloadKind.assetId, '000123');
      expectPayload('#000-123', ScanPayloadKind.assetId, '000123');
      expectPayload('42', ScanPayloadKind.assetId, '42');
      expectPayload(
        'https://h.example/a/000-007',
        ScanPayloadKind.assetId,
        '000007',
      );
    });

    test('zero is not an asset id', () {
      expect(ScanPayload.parse('0').kind, isNot(ScanPayloadKind.assetId));
    });
  });

  test('location labels', () {
    expectPayload('hoomi://location/$uuid', ScanPayloadKind.location, uuid);
    expectPayload(
      'https://h.example/location/$uuid',
      ScanPayloadKind.location,
      uuid,
    );
  });

  test('printing spool labels', () {
    expectPayload('web+hoomi:S-$uuid', ScanPayloadKind.spool, uuid);
    expectPayload(
      'https://h.example/printing/spools/$uuid',
      ScanPayloadKind.spool,
      uuid,
    );
  });

  test('product barcodes (8+ alphanumerics, 8+ digit EAN/UPC)', () {
    expectPayload('4006381333931', ScanPayloadKind.barcode, '4006381333931');
    expectPayload('12345678', ScanPayloadKind.barcode, '12345678');
    expectPayload('SN-ABC-12345', ScanPayloadKind.barcode, 'SN-ABC-12345');
  });

  test('unknown / malformed payloads', () {
    for (final raw in [
      '',
      '   ',
      'abc',
      'WIFI:S:home;T:WPA;P:secret;;',
      'https://example.com/some/page',
      'mailto:someone@example.com',
      'hoomi://subscription/confirm',
    ]) {
      expect(ScanPayload.parse(raw).kind, ScanPayloadKind.unknown, reason: raw);
    }
  });
}
