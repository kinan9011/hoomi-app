import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/utils/calendar_days.dart';

void main() {
  group('calendarDate', () {
    test('keeps the fields of a local date-only value', () {
      expect(
        calendarDate(DateTime.parse('2026-03-29')),
        DateTime.utc(2026, 3, 29),
      );
      expect(
        calendarDate(DateTime(2026, 3, 29, 23, 59)),
        DateTime.utc(2026, 3, 29),
      );
    });

    test('reads a UTC midnight timestamp as its own calendar date', () {
      expect(
        calendarDate(DateTime.utc(2026, 3, 29)),
        DateTime.utc(2026, 3, 29),
      );
    });

    test('converts any other UTC instant to the local date first', () {
      final instant = DateTime.utc(2026, 3, 29, 12, 30);
      final local = instant.toLocal();
      expect(
        calendarDate(instant),
        DateTime.utc(local.year, local.month, local.day),
      );
    });
  });

  group('daysUntilExpiry', () {
    test('counts across the Europe spring-forward change (2026-03-29)', () {
      // In Europe/* the local day 2026-03-29 has only 23 hours, so the old
      // `DateUtils.dateOnly(b).difference(dateOnly(a)).inDays` gave 0 here.
      final now = DateTime(2026, 3, 29, 12);
      expect(daysUntilExpiry(DateTime.parse('2026-03-30'), now), 1);
      expect(daysUntilExpiry(DateTime.parse('2026-04-05'), now), 7);

      final dayBefore = DateTime(2026, 3, 28, 23, 30);
      expect(daysUntilExpiry(DateTime.parse('2026-03-29'), dayBefore), 1);
      expect(daysUntilExpiry(DateTime.parse('2026-03-30'), dayBefore), 2);
    });

    test('counts across the autumn fall-back change (2026-10-25)', () {
      final now = DateTime(2026, 10, 24, 23, 59);
      expect(daysUntilExpiry(DateTime.parse('2026-10-25'), now), 1);
      expect(daysUntilExpiry(DateTime.parse('2026-10-26'), now), 2);
    });

    test('does not depend on the time of day', () {
      final expiry = DateTime.parse('2026-03-30');
      for (final hour in [0, 1, 2, 3, 12, 22, 23]) {
        expect(
          daysUntilExpiry(expiry, DateTime(2026, 3, 29, hour, 59, 59)),
          1,
          reason: 'at $hour:59',
        );
      }
      expect(
        daysUntilExpiry(expiry, DateTime(2026, 3, 29, 23, 59, 59, 999)),
        1,
      );
      expect(daysUntilExpiry(expiry, DateTime(2026, 3, 30)), 0);
    });

    test('is 0 on the expiry day and negative afterwards', () {
      final expiry = DateTime.parse('2026-03-29');
      expect(daysUntilExpiry(expiry, DateTime(2026, 3, 29, 23, 59)), 0);
      expect(daysUntilExpiry(expiry, DateTime(2026, 3, 30, 0, 1)), -1);
      expect(daysUntilExpiry(expiry, DateTime(2026, 4, 5)), -7);
    });

    test('reads a UTC [now] in the local time zone', () {
      final local = DateTime(2026, 3, 29, 23, 30);
      expect(
        daysUntilExpiry(DateTime.parse('2026-03-30'), local.toUtc()),
        daysUntilExpiry(DateTime.parse('2026-03-30'), local),
      );
    });

    test('reads a UTC-midnight expiry as its calendar date', () {
      final now = DateTime(2026, 3, 29, 23, 30);
      expect(daysUntilExpiry(DateTime.utc(2026, 3, 29), now), 0);
      expect(daysUntilExpiry(DateTime.utc(2026, 3, 30), now), 1);
      expect(daysUntilExpiry(DateTime.utc(2026, 3, 28), now), -1);
    });

    test('counts across month and year ends', () {
      expect(
        daysUntilExpiry(
          DateTime.parse('2027-01-01'),
          DateTime(2026, 12, 31, 23),
        ),
        1,
      );
      expect(
        daysUntilExpiry(DateTime.parse('2028-03-01'), DateTime(2028, 2, 28)),
        2, // 2028 is a leap year
      );
    });
  });
}
