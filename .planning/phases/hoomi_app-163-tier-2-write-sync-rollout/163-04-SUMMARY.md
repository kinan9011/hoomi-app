# Plan 163-04: CachedCalendarRepository — Summary

## Outcome
Wired the calendar decorator. This is the only Tier 2 decorator that does
not just wrap a CRUD repository — the calendar view aggregates
maintenance (cacheable) with subscription tracker billing data
(online-only) and produces a per-day event map with recurrence
expansion applied to the maintenance half.

## What was built
- `lib/features/calendar/data/cached_calendar_repository.dart` — `CachedCalendarRepository implements CalendarRepository`. The decorator reads maintenance from `CachedMaintenanceRepository` (cache + outbox), applies `expandMaintenanceOccurrences` for the visible month, and merges with a live subscription fetch (online-only). Includes `OnlineStatusSnapshot` adapter.
- `lib/features/calendar/data/cached_calendar_repository_provider.dart` — provider.
- `test/features/calendar/cached_calendar_repository_test.dart` — 5 behavior tests including the 5-occurrence-in-July integration-style test.

## Behavior
- Reads maintenance from cache via `CachedMaintenanceRepository` (which is itself cache-aware).
- For each cached maintenance entry, calls `expandMaintenanceOccurrences` to produce synthetic occurrences within `[rangeStart, rangeEnd]`.
- Returns from cache immediately; the maintenance read goes through the cache hit / fall-through path of the maintenance decorator.
- If online, fetches the subscription tracker calendar via `subscriptionTracker.fetchCalendar(year, month)` and merges into the same map. If offline, skips the subscription call.
- Subscription call failure is graceful — returns the maintenance half without surfacing an error.

## Subscription tracker is online-only (D-03, ROLLOUT-03)
The subscription tracker has no cache decorator. Its call is gated on `onlineStatus.isOnline`. This preserves the Phase 162 boundary that `payments`, `subscription_tracker`, and `admin` are online-only.

## Calendar recurrence (D-13, ROLLOUT-02)
The recurrence math is exact-day: `scheduledDate + k * recurringIntervalDays`. The integration test in plan 163-07 proves this matches the server's stored-entry behavior exactly.

## Tests
5 / 5 pass.

## Commit
`11258b35 feat(163-04): CachedCalendarRepository + recurrence expansion + 5 tests`
