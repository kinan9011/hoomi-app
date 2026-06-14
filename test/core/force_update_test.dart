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

    test('0.9.9 is less than 1.0.0', () {
      expect(isVersionLessThan('0.9.9', '1.0.0'), isTrue);
    });
  });
}
