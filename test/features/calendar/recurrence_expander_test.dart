import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/calendar/data/recurrence_expander.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';

void main() {
  group('expandMaintenanceOccurrences', () {
    MaintenanceEntrySummary entry({
      required String id,
      required DateTime? scheduledDate,
      int recurringIntervalDays = 0,
    }) {
      return MaintenanceEntrySummary(
        id: id,
        name: 'test-$id',
        itemId: 'item-1',
        itemName: 'Test Item',
        scheduledDate: scheduledDate,
        recurringIntervalDays: recurringIntervalDays,
      );
    }

    test('recurringIntervalDays=0 returns single occurrence in range', () {
      final e = entry(
        id: 'm1',
        scheduledDate: DateTime.utc(2026, 7, 15),
        recurringIntervalDays: 0,
      );
      final result = expandMaintenanceOccurrences(
        entry: e,
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 7, 31),
      );
      expect(result, hasLength(1));
      expect(result.first.entryId, 'm1');
      expect(result.first.date, DateTime.utc(2026, 7, 15));
    });

    test(
      'recurringIntervalDays=0 returns empty when scheduledDate out of range',
      () {
        final e = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 6, 15),
          recurringIntervalDays: 0,
        );
        final result = expandMaintenanceOccurrences(
          entry: e,
          rangeStart: DateTime.utc(2026, 7, 1),
          rangeEnd: DateTime.utc(2026, 7, 31),
        );
        expect(result, isEmpty);
      },
    );

    test(
      'recurringIntervalDays=30 with scheduledDate=2026-07-01 returns 2 occurrences in July (07-01, 07-31)',
      () {
        final e = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 7, 1),
          recurringIntervalDays: 30,
        );
        final result = expandMaintenanceOccurrences(
          entry: e,
          rangeStart: DateTime.utc(2026, 7, 1),
          rangeEnd: DateTime.utc(2026, 7, 31),
        );
        expect(result.map((o) => o.date).toList(), [
          DateTime.utc(2026, 7, 1),
          DateTime.utc(2026, 7, 31),
        ]);
      },
    );

    test(
      'recurringIntervalDays=30 with scheduledDate=2026-07-15 returns only 07-15 in July',
      () {
        final e = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 7, 15),
          recurringIntervalDays: 30,
        );
        final result = expandMaintenanceOccurrences(
          entry: e,
          rangeStart: DateTime.utc(2026, 7, 1),
          rangeEnd: DateTime.utc(2026, 7, 31),
        );
        expect(result.map((o) => o.date).toList(), [DateTime.utc(2026, 7, 15)]);
      },
    );

    test(
      'recurringIntervalDays=7 returns 5 occurrences in July from 07-01',
      () {
        final e = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 7, 1),
          recurringIntervalDays: 7,
        );
        final result = expandMaintenanceOccurrences(
          entry: e,
          rangeStart: DateTime.utc(2026, 7, 1),
          rangeEnd: DateTime.utc(2026, 7, 31),
        );
        expect(result.map((o) => o.date).toList(), [
          DateTime.utc(2026, 7, 1),
          DateTime.utc(2026, 7, 8),
          DateTime.utc(2026, 7, 15),
          DateTime.utc(2026, 7, 22),
          DateTime.utc(2026, 7, 29),
        ]);
      },
    );

    test('null scheduledDate returns empty regardless of interval', () {
      final e = entry(id: 'm1', scheduledDate: null, recurringIntervalDays: 30);
      final result = expandMaintenanceOccurrences(
        entry: e,
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 7, 31),
      );
      expect(result, isEmpty);
    });

    test(
      'recurringIntervalDays=90 with scheduledDate=2026-01-15 returns only 2026-07-14 in July',
      () {
        final e = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 1, 15),
          recurringIntervalDays: 90,
        );
        final result = expandMaintenanceOccurrences(
          entry: e,
          rangeStart: DateTime.utc(2026, 7, 1),
          rangeEnd: DateTime.utc(2026, 7, 31),
        );
        expect(result.map((o) => o.date).toList(), [DateTime.utc(2026, 7, 14)]);
      },
    );

    test('all returned dates are normalized to UTC midnight', () {
      final e = entry(
        id: 'm1',
        scheduledDate: DateTime.utc(2026, 7, 1, 14, 30),
        recurringIntervalDays: 7,
      );
      final result = expandMaintenanceOccurrences(
        entry: e,
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 7, 31),
      );
      for (final occ in result) {
        expect(occ.date.hour, 0);
        expect(occ.date.minute, 0);
        expect(occ.date.second, 0);
        expect(occ.date.isUtc, isTrue);
      }
    });

    test('deterministic across calls', () {
      final e = entry(
        id: 'm1',
        scheduledDate: DateTime.utc(2026, 7, 1),
        recurringIntervalDays: 14,
      );
      final a = expandMaintenanceOccurrences(
        entry: e,
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 12, 31),
      );
      final b = expandMaintenanceOccurrences(
        entry: e,
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 12, 31),
      );
      expect(a, equals(b));
    });

    test('entry scheduledDate is always the first occurrence (k=0)', () {
      final e = entry(
        id: 'm1',
        scheduledDate: DateTime.utc(2026, 7, 10),
        recurringIntervalDays: 5,
      );
      final result = expandMaintenanceOccurrences(
        entry: e,
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 7, 31),
      );
      expect(result.first.date, DateTime.utc(2026, 7, 10));
    });

    test(
      'rangeStart inclusive, rangeEnd inclusive (boundary dates included)',
      () {
        final e = entry(
          id: 'm1',
          scheduledDate: DateTime.utc(2026, 7, 1),
          recurringIntervalDays: 30,
        );
        final result = expandMaintenanceOccurrences(
          entry: e,
          rangeStart: DateTime.utc(2026, 7, 1),
          rangeEnd: DateTime.utc(2026, 7, 31),
        );
        expect(result.first.date, DateTime.utc(2026, 7, 1));
        expect(result.last.date, DateTime.utc(2026, 7, 31));
      },
    );

    test('never throws on any MaintenanceEntrySummary input', () {
      final cases = [
        entry(id: 'a', scheduledDate: null, recurringIntervalDays: 0),
        entry(id: 'b', scheduledDate: null, recurringIntervalDays: 30),
        entry(
          id: 'c',
          scheduledDate: DateTime.utc(2026, 7, 1),
          recurringIntervalDays: 0,
        ),
        entry(
          id: 'd',
          scheduledDate: DateTime.utc(2026, 7, 1),
          recurringIntervalDays: 1,
        ),
        entry(
          id: 'e',
          scheduledDate: DateTime.utc(2026, 7, 1),
          recurringIntervalDays: 365,
        ),
      ];
      for (final e in cases) {
        expect(
          () => expandMaintenanceOccurrences(
            entry: e,
            rangeStart: DateTime.utc(2026, 7, 1),
            rangeEnd: DateTime.utc(2026, 7, 31),
          ),
          returnsNormally,
        );
      }
    });
    test('completed entry is one occurrence on its completedDate', () {
      final result = expandMaintenanceOccurrences(
        entry: MaintenanceEntrySummary(
          id: 'm1',
          itemId: 'item-1',
          name: 'Done',
          scheduledDate: DateTime.utc(2026, 7, 1),
          completedDate: DateTime.utc(2026, 7, 4),
          recurringIntervalDays: 7,
        ),
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 7, 31),
      );
      expect(result.map((o) => o.date), [DateTime.utc(2026, 7, 4)]);
    });

    test('completed entry without scheduledDate still shows', () {
      final result = expandMaintenanceOccurrences(
        entry: MaintenanceEntrySummary(
          id: 'm1',
          itemId: 'item-1',
          name: 'Logged',
          completedDate: DateTime(2026, 7, 9),
        ),
        rangeStart: DateTime.utc(2026, 7, 1),
        rangeEnd: DateTime.utc(2026, 7, 31),
      );
      expect(result.map((o) => o.date), [DateTime.utc(2026, 7, 9)]);
    });

    test('daily entry scheduled years ago lands on every day of the month', () {
      final result = expandMaintenanceOccurrences(
        entry: MaintenanceEntrySummary(
          id: 'm1',
          itemId: 'item-1',
          name: 'Daily',
          scheduledDate: DateTime.utc(2001, 3, 3),
          recurringIntervalDays: 1,
        ),
        rangeStart: DateTime.utc(2026, 2, 1),
        rangeEnd: DateTime.utc(2026, 2, 28),
      );
      expect(result, hasLength(28));
      expect(result.first.date, DateTime.utc(2026, 2, 1));
      expect(result.last.date, DateTime.utc(2026, 2, 28));
    });
  });
}
