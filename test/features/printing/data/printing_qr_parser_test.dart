import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_qr_parser.dart';

void main() {
  group('extractSpoolUuid — accepted forms', () {
    test('web+hoomi lower-case', () {
      expect(
        extractSpoolUuid('web+hoomi:s-12345678-1234-1234-1234-123456789abc'),
        equals('12345678-1234-1234-1234-123456789abc'),
      );
    });

    test('WEB+HOOMI upper-case + upper UUID → lower-cased UUID', () {
      expect(
        extractSpoolUuid('WEB+HOOMI:S-12345678-1234-1234-1234-123456789ABC'),
        equals('12345678-1234-1234-1234-123456789abc'),
      );
    });

    test('Mixed case + trailing whitespace tolerated', () {
      expect(
        extractSpoolUuid('Web+Hoomi:S-12345678-1234-1234-1234-123456789AbC  '),
        equals('12345678-1234-1234-1234-123456789abc'),
      );
    });

    test('HTTPS fallback URL', () {
      expect(
        extractSpoolUuid(
          'https://app.hoomi.dev/printing/spools/'
          '12345678-1234-1234-1234-123456789abc',
        ),
        equals('12345678-1234-1234-1234-123456789abc'),
      );
    });

    test('HTTP URL + trailing slash tolerated', () {
      expect(
        extractSpoolUuid(
          'http://localhost:8080/printing/spools/'
          '12345678-1234-1234-1234-123456789abc/',
        ),
        equals('12345678-1234-1234-1234-123456789abc'),
      );
    });

    test('server spool label URL /printing/{uuid} (labelmaker format)', () {
      expect(
        extractSpoolUuid(
          'https://hoomi.example.com/printing/'
          '12345678-1234-1234-1234-123456789ABC',
        ),
        '12345678-1234-1234-1234-123456789abc',
      );
    });

    test('Arbitrary host passes (no allow-list)', () {
      expect(
        extractSpoolUuid(
          'https://any-host.example/printing/spools/'
          '12345678-1234-1234-1234-123456789abc',
        ),
        equals('12345678-1234-1234-1234-123456789abc'),
      );
    });
  });

  group('extractSpoolUuid — malformed inputs (returns null)', () {
    test('empty string', () {
      expect(extractSpoolUuid(''), isNull);
    });

    test('missing S- prefix', () {
      expect(
        extractSpoolUuid('WEB+HOOMI:12345678-1234-1234-1234-123456789ABC'),
        isNull,
      );
    });

    test('S- with non-UUID payload', () {
      expect(extractSpoolUuid('WEB+HOOMI:S-not-a-uuid'), isNull);
    });

    test('S- with no dashes (UUID missing separators)', () {
      expect(
        extractSpoolUuid('WEB+HOOMI:S-12345678123412341234123456789abc'),
        isNull,
      );
    });

    test('HTTPS URL with wrong path', () {
      expect(
        extractSpoolUuid(
          'https://app.hoomi.dev/spools/'
          '12345678-1234-1234-1234-123456789abc',
        ),
        isNull,
      );
    });

    test('HTTPS URL with extra path segment after UUID', () {
      expect(
        extractSpoolUuid(
          'https://app.hoomi.dev/printing/spools/'
          '12345678-1234-1234-1234-123456789abc/extra',
        ),
        isNull,
      );
    });

    test('Trailing junk after UUID', () {
      expect(
        extractSpoolUuid('WEB+HOOMI:S-12345678-1234-1234-123456789abc<script>'),
        isNull,
      );
    });
  });

  group('extractSpoolUuid — deep-link-shaped web+hoomi inputs', () {
    const uuid = '12345678-1234-1234-1234-123456789abc';

    test('raw uppercase URI', () {
      expect(extractSpoolUuid('WEB+HOOMI:S-$uuid'.toUpperCase()), uuid);
    });

    test('Uri.parse reconstructed URI', () {
      final uri = Uri.parse('web+hoomi:S-$uuid');
      expect(extractSpoolUuid(uri.toString()), uuid);
    });

    test('case-variant scheme reconstructed as string', () {
      expect(extractSpoolUuid('WEB+HOOMI:S-$uuid'), uuid);
    });

    test('missing S- prefix returns null', () {
      expect(
        extractSpoolUuid(Uri.parse('web+hoomi:notaspool').toString()),
        isNull,
      );
    });

    test('empty payload returns null', () {
      expect(extractSpoolUuid(Uri.parse('web+hoomi:').toString()), isNull);
    });
  });
}
