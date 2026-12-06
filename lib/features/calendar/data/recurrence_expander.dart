import '../../../core/utils/calendar_days.dart';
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

/// Expands a maintenance entry into the dates it occupies within
/// `[rangeStart, rangeEnd]` (both inclusive).
///
/// Rules:
/// - A completed entry is one occurrence on its `completedDate` — the day the
///   work was done, which is also the date its card shows. Completing a
///   recurring entry makes the server create the follow-up entry
///   (once, on completion), so expanding the completed one too would
///   duplicate it. Entries logged as already done have no `scheduledDate` at
///   all, so anchoring on it hid them.
/// - A scheduled entry without `scheduledDate` has no date => empty list.
/// - `recurringIntervalDays <= 0` => at most one occurrence on `scheduledDate`.
/// - `recurringIntervalDays > 0` => `scheduledDate + k * N` for `k >= 0`,
///   bounded by the range — the dates the server's follow-up entries will
///   occupy as each one is completed.
///
/// The function never throws.
List<CalendarOccurrence> expandMaintenanceOccurrences({
  required MaintenanceEntrySummary entry,
  required DateTime rangeStart,
  required DateTime rangeEnd,
}) {
  final completed = entry.completedDate;
  final base = completed ?? entry.scheduledDate;
  if (base == null) return const <CalendarOccurrence>[];

  final baseUtc = calendarDate(base);
  final startUtc = DateTime.utc(
    rangeStart.year,
    rangeStart.month,
    rangeStart.day,
  );
  final endUtc = DateTime.utc(rangeEnd.year, rangeEnd.month, rangeEnd.day);

  final interval = completed == null ? entry.recurringIntervalDays : 0;
  if (interval <= 0) {
    if (baseUtc.isBefore(startUtc) || baseUtc.isAfter(endUtc)) {
      return const <CalendarOccurrence>[];
    }
    return <CalendarOccurrence>[
      CalendarOccurrence(entryId: entry.id, date: baseUtc),
    ];
  }

  final out = <CalendarOccurrence>[];
  // Jump straight to the first occurrence in range instead of stepping from
  // an entry scheduled years ago one interval at a time.
  var k = baseUtc.isBefore(startUtc)
      ? (startUtc.difference(baseUtc).inDays / interval).ceil()
      : 0;
  for (; ; k++) {
    final occ = baseUtc.add(Duration(days: interval * k));
    if (occ.isAfter(endUtc)) break;
    if (!occ.isBefore(startUtc)) {
      out.add(CalendarOccurrence(entryId: entry.id, date: occ));
    }
  }
  return out;
}
