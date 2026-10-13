import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

/// Phase 21 (v2.3) — bug-fix regression tests.
///
/// Locks in:
///   - `StatsQuery` accepts `fiscalYearStart` and forwards it as
///     `fiscalYearStart` query param ONLY when > 0 (the server treats 0 and
///     omitted as "calendar January").
///   - `cacheKey` includes fiscal year so two different fiscal configurations
///     never collide in offline caches.
///   - `NegativeFormat` does not include the rejected `parentheses` value
///     (server returns 400 on that token post-v2.3).
void main() {
  group('StatsQuery — fiscalYearStart (Phase 21 / v2.3)', () {
    test('toQueryParameters omits fiscalYearStart when zero (default)', () {
      const q = StatsQuery(startTime: '0', endTime: '1');
      final params = q.toQueryParameters();
      expect(params, isNot(contains('fiscalYearStart')));
      expect(params['startTime'], '0');
      expect(params['endTime'], '1');
    });

    test('toQueryParameters forwards fiscalYearStart when > 0', () {
      const q = StatsQuery(startTime: '0', endTime: '1', fiscalYearStart: 7);
      final params = q.toQueryParameters();
      expect(params['fiscalYearStart'], 7);
    });

    test('cacheKey differs across fiscalYearStart values', () {
      const a = StatsQuery(startTime: '0', endTime: '1', fiscalYearStart: 1);
      const b = StatsQuery(startTime: '0', endTime: '1', fiscalYearStart: 7);
      const c = StatsQuery(startTime: '0', endTime: '1', fiscalYearStart: 0);
      expect(a.cacheKey, isNot(b.cacheKey));
      expect(a.cacheKey, isNot(c.cacheKey));
      expect(b.cacheKey, contains('fys=7'));
      expect(c.cacheKey, contains('fys=0'));
    });

    test(
      'copyWith preserves all other fields when overriding fiscalYearStart',
      () {
        const q = StatsQuery(
          startTime: '1700000000000',
          endTime: '1730000000000',
          accountId: 'acc-1',
          fiscalYearStart: 1,
        );
        final next = q.copyWith(fiscalYearStart: 7);
        expect(next.startTime, '1700000000000');
        expect(next.endTime, '1730000000000');
        expect(next.accountId, 'acc-1');
        expect(next.fiscalYearStart, 7);
      },
    );

    test('default fiscalYearStart is 0', () {
      const q = StatsQuery(startTime: '0', endTime: '1');
      expect(q.fiscalYearStart, 0);
    });
  });

  group('NegativeFormat — v2.3 contract (Phase 21)', () {
    test('exposes exactly three variants: minus, parens, none', () {
      expect(NegativeFormat.values.map((e) => e.name).toList(), [
        'minus',
        'parens',
        'none',
      ]);
    });

    test('rejected "parentheses" token is not present', () {
      for (final v in NegativeFormat.values) {
        expect(v.name, isNot('parentheses'));
      }
    });
  });

  group('Decimal precision bounds (Phase 21)', () {
    test('default is 2', () {
      const fp = FormatPreferences(
        dateFormat: 'DD/MM/YYYY',
        timeFormat: TimeFormat.h24,
        numberFormat: '1,234.56',
        firstDayOfWeek: FirstDayOfWeek.monday,
        calendarSystem: CalendarSystem.gregorian,
      );
      expect(fp.decimalPrecision, 2);
    });
  });

  group('Fiscal year start bounds (Phase 21)', () {
    test('default is 0 (calendar January)', () {
      const fp = FormatPreferences(
        dateFormat: 'DD/MM/YYYY',
        timeFormat: TimeFormat.h24,
        numberFormat: '1,234.56',
        firstDayOfWeek: FirstDayOfWeek.monday,
        calendarSystem: CalendarSystem.gregorian,
      );
      expect(fp.fiscalYearStart, 0);
    });
  });
}
