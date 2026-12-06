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

    // Regression: these parsed with an authority, so they were accepted and
    // produced a Dio base URL with no host or with a query glued to paths.
    test('rejects urls without a host or with a query/fragment', () {
      for (final input in [
        'https:///api',
        'https://?a=1',
        'https://:443',
        'https://demo.hoomi.app?x=1',
        'https://demo.hoomi.app#top',
        'https://demo .hoomi.app',
        'http://localhost:99999',
      ]) {
        expect(validateServerUrl(input).isValid, isFalse, reason: input);
      }
    });

    test('removes every trailing slash', () {
      expect(
        validateServerUrl('https://demo.hoomi.app//').normalizedValue,
        'https://demo.hoomi.app',
      );
    });
  });
}
