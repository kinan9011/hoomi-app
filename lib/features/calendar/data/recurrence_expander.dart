import '../../items/models/item_models.dart';

/// One occurrence of a maintenance entry in the calendar view.
///
/// `date` is normalized to `DateTime.utc(y, m, d)` — no time component.
class CalendarOccurrence {
  const CalendarOccurrence({required this.entryId, required this.date});

  final String entryId;
  final DateTime date;

  @override
  bool operator ==(Object other) =>
      other is CalendarOccurrence &&
      other.entryId == entryId &&
      other.date == date;

  @override
  int get hashCode => Object.hash(entryId, date);

  @override
  String toString() => 'CalendarOccurrence($entryId, $date)';
}

/// Expands a maintenance entry's recurrence rule into the set of dates
/// it occupies within `[rangeStart, rangeEnd]`.
///
/// The math is exact-day: `scheduledDate + k * recurringIntervalDays` for
/// `k >= 0`. The server's stored-entry behavior is the source of truth
/// (a completion of a recurring entry creates a new entry at the next
/// `+N` date), so the local expansion produces the same set of dates the
/// server's stored entries would occupy after all completions. This is
/// the algorithm the integration test in
/// `test/integration/tier2_recurring_sync_test.dart` proves.
///
/// Rules:
/// - `entry.scheduledDate == null` => empty list (no base date, no expansion).
/// - `recurringIntervalDays <= 0` => at most one occurrence (the entry's
///   own `scheduledDate`, if it falls within range).
/// - `recurringIntervalDays > 0` => `scheduledDate + k * N` for `k >= 0`,
///   bounded by the range. The entry's own `scheduledDate` is always
///   included (k=0) if it falls within range.
///
/// The function never throws. The caller is responsible for composing
/// the synthetic occurrences with the cached stored-entry list to dedup
/// against any entries the server has already created from prior
/// completions.
List<CalendarOccurrence> expandMaintenanceOccurrences({
  required MaintenanceEntrySummary entry,
  required DateTime rangeStart,
  required DateTime rangeEnd,
  Set<String> storedEntryIdsForDedup = const <String>{},
}) {
  final base = entry.scheduledDate;
  if (base == null) return const <CalendarOccurrence>[];

  final baseUtc = DateTime.utc(base.year, base.month, base.day);
  final startUtc = DateTime.utc(
    rangeStart.year,
    rangeStart.month,
    rangeStart.day,
  );
  final endUtc = DateTime.utc(rangeEnd.year, rangeEnd.month, rangeEnd.day);

  final interval = entry.recurringIntervalDays;
  if (interval <= 0) {
    if (baseUtc.isBefore(startUtc) || baseUtc.isAfter(endUtc)) {
      return const <CalendarOccurrence>[];
    }
    return <CalendarOccurrence>[
      CalendarOccurrence(entryId: entry.id, date: baseUtc),
    ];
  }

  final out = <CalendarOccurrence>[];
  for (var k = 0; ; k++) {
    final occ = baseUtc.add(Duration(days: interval * k));
    if (occ.isAfter(endUtc)) break;
    if (!occ.isBefore(startUtc)) {
      out.add(CalendarOccurrence(entryId: entry.id, date: occ));
    }
  }
  return out;
}
