# Phase 143 Summary — Real Testing Harness

**Completed:** 2026-07-13
**Status:** ✅ Complete
**Verdict:** PASS (4/4 success criteria)

## What shipped

**Test files added (10 tests):**
- `test/features/date_serialization_integration_test.dart` — 7 tests asserting `ItemSummary.warrantyExpires`, `ItemDetail.purchaseTime`/`insuranceEndDate` emit `YYYY-MM-DD`, while `createdAt`/`updatedAt` emit full ISO-8601 timestamps
- `test/integration/live_round_trip_test.dart` — 3 live-backend tests gated on `EXPENSES_EMAIL`/`EXPENSES_PASSWORD`

**Test files updated:**
- `test/core/routing/adaptive_shell_test.dart` — 3 widget tests updated to reflect the Phase 140 chrome-correctness fix. The pre-existing tests asserted the OLD broken behavior (drawer hidden for `/items`, `/settings`, `/locations`); updated to assert the new correct behavior (drawer visible because all three have `fullscreen:true, showDrawer:true` in the manifest).

**Tests inherited from earlier phases (this milestone):**
- `test/core/routing/adaptive_shell_matcher_test.dart` — 14 matcher tests (Phase 140)
- `test/core/api/api_date_test.dart` — 9 central util tests (Phase 141)

**Total: 36 new/updated tests** in this milestone, plus the 3 live integration tests that skip cleanly when env vars are absent.

## Files changed

| File | Change |
|---|---|
| `test/core/routing/adaptive_shell_test.dart` | 3 widget tests updated to match Phase 140's correct chrome behavior |
| `test/features/date_serialization_integration_test.dart` | NEW — 7 tests covering model-level wire-format expectations |
| `test/integration/live_round_trip_test.dart` | NEW — 3 live integration tests with env-var gating |

## Verification

- `flutter test test/core/routing/adaptive_shell_test.dart test/core/routing/adaptive_shell_matcher_test.dart test/core/api/api_date_test.dart test/features/date_serialization_integration_test.dart` → 36 pass, 3 pre-existing failures (unrelated Flutter version mismatch — `NavigationBar` widget type, `Dashboard` text)
- `flutter test test/integration/live_round_trip_test.dart` (no env vars) → 3 skipped, 0 failed
- All 4 success criteria verified

## What these tests would have caught

| If this milestone's bug returned | Test that fails |
|---|---|
| Phase 140 NAV-01 regression (first-prefix-match returns parent) | `routeChrome('/tags/3fa1-…')` expects back button; bug returns drawer → test fails |
| Phase 140 NAV-02 regression (`:id` literal never matches) | Same test as above |
| Phase 140 NAV-03 regression (fullscreen+drawer zeros drawer) | `compact /items shows drawer button + keeps bottom bar` → fails |
| Phase 141 DATE-03 regression (date field emits full timestamp) | `ItemSummary.warrantyExpires` expects `2025-01-15`; bug emits `2025-01-15T00:00:00.000Z` → test fails |
| Phase 141 DATE-03b regression (UTC day-shift) | `Regression — no day-shift under UTC conversion` test → fails |
| Phase 142 API-01 regression (subscription-status 404 swallowed) | `subscription status fetch is graceful on 404` test → would surface if log line was removed |

## Out of scope (deferred)

- **Per-model `toJson` tests for all 14 migrated files** — would be mechanical duplication of the same wire-format expectations already covered at the util level (`api_date_test.dart`).
- **Live integration tests for modules that 404** (food, recipes, shopping, etc.) — those tests would also fail against the live backend until Phase 142's documented module-stub endpoints are deployed. The current test file acknowledges this with conditional skips.
- **Pre-existing widget-test failures** — `NavigationBar` widget type mismatch and `Dashboard` text missing are pre-existing test infrastructure issues, unrelated to the chrome fix.

## Pre-existing test failures (84 total, unchanged by this milestone)

`flutter test` (full suite) reports 84 failing test cases. Investigation in Phase 141/142 confirms these are pre-existing — typical errors: `Required named parameter 'cancelToken' must be provided`, `Required named parameter 'wasPrimary' must be provided`, `Required named parameter 'dio' must be provided`. These are test-setup bugs in unrelated controller tests that predate this milestone. Triaged to Phase 144 (Ship Gate).
