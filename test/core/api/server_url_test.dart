import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_url.dart';

void main() {
  group('validateServerUrl', () {
    test('accepts valid https urls', () {
      final result = validateServerUrl('https://demo.hoomi.app');

      expect(result.status, ServerUrlStatus.validHttps);
      expect(result.normalizedValue, 'https://demo.hoomi.app');
    });

    test('accepts valid http urls as insecure', () {
      final result = validateServerUrl('http://localhost:8080');

      expect(result.status, ServerUrlStatus.validHttpInsecure);
      expect(result.isInsecure, isTrue);
    });

    test('rejects non-http schemes', () {
      final result = validateServerUrl('ftp://example.com');

      expect(result.status, ServerUrlStatus.invalid);
      expect(result.isValid, isFalse);
    });

    test('trims whitespace and removes trailing slash', () {
      final result = validateServerUrl('  https://demo.hoomi.app/  ');

      expect(result.normalizedValue, 'https://demo.hoomi.app');
    });
  });
}
