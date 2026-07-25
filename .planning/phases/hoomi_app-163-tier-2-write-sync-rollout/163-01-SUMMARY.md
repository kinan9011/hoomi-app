# Plan 163-01: Recurrence Expander — Summary

## Outcome
Shipped a pure recurrence-expansion function as the single non-mechanical
piece of Phase 163.

## What was built
- `lib/features/calendar/data/recurrence_expander.dart` — `expandMaintenanceOccurrences(entry, rangeStart, rangeEnd, storedEntryIdsForDedup)` + `CalendarOccurrence` value type. Pure function, no I/O, no Riverpod, no Drift.
- `test/features/calendar/recurrence_expander_test.dart` — 12 unit tests covering all D-13, D-16, D-17, D-19 behavior cases.

## Algorithm
- `entry.scheduledDate == null` => empty list (D-17)
- `recurringIntervalDays <= 0` => at most one occurrence (D-16)
- `recurringIntervalDays > 0` => `scheduledDate + k * N` for `k >= 0`, bounded by the visible month (D-13)
- All returned dates normalized to `DateTime.utc(y, m, d)` (D-19)

## Tests
12 / 12 pass. The function is hermetic; tests need no Drift, no network, no Riverpod.

## Calendar recurrence contract (for downstream plans)
The local recurrence math is **exact-day** (`Duration(days: N * k)`), NOT calendar-month. The server's stored-entry behavior is the source of truth — when a recurring entry is completed, the server creates a new entry at `oldScheduledDate + recurringIntervalDays`. The integration test in plan 163-07 proves the round-trip.

## Commit
`cd60aafc feat(163-01): recurrence expander + 12 unit tests`
