import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/api_date.dart';

void main() {
  group('apiDateOnly', () {
    test('emits YYYY-MM-DD with zero-padded month and day', () {
      expect(apiDateOnly(DateTime(2025, 1, 15)), '2025-01-15');
      expect(apiDateOnly(DateTime(2025, 12, 31)), '2025-12-31');
      expect(apiDateOnly(DateTime(2025, 3, 3)), '2025-03-03');
    });

    test('does not shift the calendar day under UTC conversion', () {
      // DateTime(2025, 1, 15) is a local-timezone date in Dart constructor.
      // The buggy old impl called .toUtc().toIso8601String().substring(0,10),
      // which for an east-of-UTC user would produce "2025-01-14".
      final dt = DateTime(2025, 1, 15);
      final s = apiDateOnly(dt);
      expect(
        s,
        '2025-01-15',
        reason: 'must use the DateTime\'s own y/m/d, no UTC shift',
      );
    });

    test('handles leap-year boundary', () {
      expect(apiDateOnly(DateTime(2024, 2, 29)), '2024-02-29');
    });
  });

  group('apiDateTime', () {
    test('emits UTC ISO-8601 with Z suffix', () {
      final dt = DateTime.utc(2025, 1, 15, 12, 30, 45);
      expect(apiDateTime(dt), '2025-01-15T12:30:45.000Z');
    });

    test('converts local DateTime to UTC', () {
      final dt = DateTime(2025, 1, 15, 12, 30, 45);
      final s = apiDateTime(dt);
      // Should end in Z (UTC) and contain 2025-01-15
      expect(s.endsWith('Z'), isTrue);
      expect(
        s.contains('2025-01-15') || s.contains('2025-01-14'),
        isTrue,
        reason: 'converts to UTC, may shift date for local-time users',
      );
    });
  });

  group('nullable variants', () {
    test('apiDateOnlyOrNull returns null for null', () {
      expect(apiDateOnlyOrNull(null), isNull);
    });

    test('apiDateOnlyOrNull delegates for non-null', () {
      expect(apiDateOnlyOrNull(DateTime(2025, 6, 1)), '2025-06-01');
    });

    test('apiDateTimeOrNull returns null for null', () {
      expect(apiDateTimeOrNull(null), isNull);
    });

    test('apiDateTimeOrNull delegates for non-null', () {
      expect(
        apiDateTimeOrNull(DateTime.utc(2025, 6, 1, 10, 0, 0)),
        '2025-06-01T10:00:00.000Z',
      );
    });
  });
}
