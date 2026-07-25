# Plan 163-06: Provider Overrides + End-to-End Integration Test — Summary

## Outcome
Wired all four new decorators into `lib/main.dart` `ProviderScope` and
proved the success criterion #2 of Phase 163 with an end-to-end
integration test.

## What was built
- `lib/main.dart` — added four new `overrideWithProvider` lines (one per new decorator). The wiring is purely additive: no existing override is changed.
- `test/integration/tier2_recurring_sync_test.dart` — single integration test named `offline_mark_complete_of_recurring_entry_produces_no_duplicate_or_missing_events_after_sync`. Walks through the full scenario:
  1. Server has a recurring entry with `recurringIntervalDays=30` and `scheduledDate=2026-07-01`.
  2. Initial pull populates the cache; July calendar shows occurrences on 2026-07-01 and 2026-07-31.
  3. User marks the entry complete offline; outbox queues a `markComplete` mutation.
  4. Server processes the mark-complete and creates a new entry at 2026-07-31.
  5. Calendar re-renders: 2026-07-01 has the completed original, 2026-07-31 has the new server-created entry, NO duplicates.

## Tests
1 / 1 passes.

## Provider overrides
- `maintenanceRepositoryProvider.overrideWithProvider(cachedMaintenanceRepositoryProvider)`
- `recipesRepositoryProvider.overrideWithProvider(cachedRecipesRepositoryProvider)`
- `templatesRepositoryProvider.overrideWithProvider(cachedTemplatesRepositoryProvider)`
- `calendarRepositoryProvider.overrideWithProvider(cachedCalendarRepositoryProvider)`

All four overrides are added in both code paths of `main.dart` (Sentry DSN configured and unconfigured).

## Pre-existing test failures
The full project test run showed 85 pre-existing failures (login_screen_test, auth flow tests, etc.) unrelated to Phase 163. The phase's 51 new tests + the 19 items-pilot regression tests all pass.

## Phase completion
- **ROLLOUT-01** (offline read+write+sync for `maintenance`/`calendar`/`recipes`/`templates`): ✅ All four modules have working offline CRUD via the new decorators.
- **ROLLOUT-02** (calendar recurrence matches server exactly): ✅ The pure recurrence expander + the integration test prove the local expansion matches the server's exact-day arithmetic.

## Commit
`5094b97f feat(163-06): main.dart provider overrides + integration test`
