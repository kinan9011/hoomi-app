import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_qr_renderer.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('qrPayloadsFor', () {
    const spoolId = '7f8e9d2a-b12c-4f3e-9a8b-1c2d3e4f5a6b';
    const baseUrl = 'https://hoomi.example.com';

    test('webscheme returns WEB+HOOMI:S-{id} only', () {
      expect(
        qrPayloadsFor(mode: QRDisplayMode.webscheme, spoolId: spoolId),
        ['WEB+HOOMI:S-$spoolId'],
      );
    });

    test('url returns {baseUrl}/printing/spools/{id} only', () {
      expect(
        qrPayloadsFor(
          mode: QRDisplayMode.url,
          spoolId: spoolId,
          baseUrl: baseUrl,
        ),
        ['$baseUrl/printing/spools/$spoolId'],
      );
    });

    test('both returns both URIs in order [webscheme, url]', () {
      expect(
        qrPayloadsFor(
          mode: QRDisplayMode.both,
          spoolId: spoolId,
          baseUrl: baseUrl,
        ),
        ['WEB+HOOMI:S-$spoolId', '$baseUrl/printing/spools/$spoolId'],
      );
    });

    test('none returns empty list', () {
      expect(
        qrPayloadsFor(mode: QRDisplayMode.none, spoolId: spoolId),
        isEmpty,
      );
    });

    test('url mode throws MissingBaseUrlException when baseUrl is null', () {
      expect(
        () => qrPayloadsFor(
          mode: QRDisplayMode.url,
          spoolId: spoolId,
          baseUrl: null,
        ),
        throwsA(isA<MissingBaseUrlException>()),
      );
    });

    test('url mode throws when baseUrl is empty string', () {
      expect(
        () => qrPayloadsFor(
          mode: QRDisplayMode.url,
          spoolId: spoolId,
          baseUrl: '',
        ),
        throwsA(isA<MissingBaseUrlException>()),
      );
    });

    test('url mode throws when baseUrl is whitespace only', () {
      expect(
        () => qrPayloadsFor(
          mode: QRDisplayMode.url,
          spoolId: spoolId,
          baseUrl: '   ',
        ),
        throwsA(isA<MissingBaseUrlException>()),
      );
    });

    test('both mode throws when baseUrl is null', () {
      expect(
        () => qrPayloadsFor(
          mode: QRDisplayMode.both,
          spoolId: spoolId,
          baseUrl: null,
        ),
        throwsA(isA<MissingBaseUrlException>()),
      );
    });

    test('both mode throws when baseUrl is empty', () {
      expect(
        () => qrPayloadsFor(
          mode: QRDisplayMode.both,
          spoolId: spoolId,
          baseUrl: '',
        ),
        throwsA(isA<MissingBaseUrlException>()),
      );
    });

    test('webscheme does not require baseUrl', () {
      expect(
        qrPayloadsFor(
          mode: QRDisplayMode.webscheme,
          spoolId: spoolId,
          baseUrl: null,
        ),
        ['WEB+HOOMI:S-$spoolId'],
      );
    });

    test('none does not require baseUrl', () {
      expect(
        qrPayloadsFor(
          mode: QRDisplayMode.none,
          spoolId: spoolId,
          baseUrl: null,
        ),
        isEmpty,
      );
    });

    test('trailing slash on baseUrl is stripped', () {
      expect(
        qrPayloadsFor(
          mode: QRDisplayMode.url,
          spoolId: spoolId,
          baseUrl: '$baseUrl/',
        ),
        ['$baseUrl/printing/spools/$spoolId'],
      );
    });

    test('id is interpolated verbatim (no encoding)', () {
      const weird = 'AAAA-BBBB-CCCC-DDDD-EEEE-FFFF';
      expect(
        qrPayloadsFor(mode: QRDisplayMode.webscheme, spoolId: weird),
        ['WEB+HOOMI:S-$weird'],
      );
    });

    test('MissingBaseUrlException toString mentions the mode', () {
      const ex = MissingBaseUrlException(QRDisplayMode.url);
      expect(ex.toString(), contains('url'));
    });
  });
}