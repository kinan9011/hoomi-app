import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/force_update/force_update_checker.dart';

void main() {
  group('isVersionLessThan', () {
    test('1.0.0 is less than 1.0.1', () {
      expect(isVersionLessThan('1.0.0', '1.0.1'), isTrue);
    });

    test('1.0.1 is NOT less than 1.0.0', () {
      expect(isVersionLessThan('1.0.1', '1.0.0'), isFalse);
    });

    test('1.0.0 is NOT less than 1.0.0 (equal is not less-than)', () {
      expect(isVersionLessThan('1.0.0', '1.0.0'), isFalse);
    });

    test('2.0.0 is NOT less than 1.9.9', () {
      expect(isVersionLessThan('2.0.0', '1.9.9'), isFalse);
    });

    test('compares numerically: 1.9.0 < 1.10.0', () {
      expect(isVersionLessThan('1.9.0', '1.10.0'), isTrue);
      expect(isVersionLessThan('1.10.0', '1.9.0'), isFalse);
    });

    test('ignores build/prerelease suffixes and a leading v', () {
      // Regression: '3+45' parsed as 0, so 1.2.3+45 counted as 1.2.0 < 1.2.3.
      expect(isVersionLessThan('1.2.3+45', '1.2.3'), isFalse);
      expect(isVersionLessThan('1.2.3', 'v1.2.3'), isFalse);
      expect(isVersionLessThan('1.2.2', 'v1.2.3-rc1'), isTrue);
      expect(isVersionLessThan('1.2', '1.2.0'), isFalse);
    });

    test('malformed versions never force an update', () {
      expect(isVersionLessThan('garbage', '1.0.0'), isFalse);
      expect(isVersionLessThan('', '1.0.0'), isFalse);
      expect(isVersionLessThan('1.0.0', 'latest'), isFalse);
    });

    test('0.9.9 is less than 1.0.0', () {
      expect(isVersionLessThan('0.9.9', '1.0.0'), isTrue);
    });
  });
}
