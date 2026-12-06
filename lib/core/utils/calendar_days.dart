// Calendar-day arithmetic that is immune to daylight saving and time of day.
//
// `DateTime.difference().inDays` on local values counts 24-hour blocks, so a
// span that crosses the spring DST change (a 23-hour day) comes out one day
// short, and the result also shifts with the hour of [now]. Comparing
// UTC-midnight values built from the local date fields counts days instead.

/// The calendar date [value] refers to, as a UTC-midnight value so day
/// arithmetic is immune to DST.
///
/// Date-only wire values (`2026-10-15`) parse as local midnight and keep their
/// fields. A UTC midnight timestamp carries the date in its own fields; any
/// other UTC instant is converted to the device's local date first.
DateTime calendarDate(DateTime value) {
  var date = value;
  final isUtcMidnight =
      date.isUtc &&
      date.hour == 0 &&
      date.minute == 0 &&
      date.second == 0 &&
      date.millisecond == 0 &&
      date.microsecond == 0;
  if (date.isUtc && !isUtcMidnight) date = date.toLocal();
  return DateTime.utc(date.year, date.month, date.day);
}

/// [now]'s local calendar date as a UTC-midnight value. Unlike
/// [calendarDate], a UTC [now] is always read in the device's time zone,
/// since "today" is a local notion.
DateTime localToday(DateTime now) {
  final local = now.isUtc ? now.toLocal() : now;
  return DateTime.utc(local.year, local.month, local.day);
}

/// Whole calendar days from [now]'s local date to [expiry]'s date. Negative
/// once expired, 0 on the expiry day. Independent of the time of day and DST.
int daysUntilExpiry(DateTime expiry, DateTime now) =>
    calendarDate(expiry).difference(localToday(now)).inDays;
