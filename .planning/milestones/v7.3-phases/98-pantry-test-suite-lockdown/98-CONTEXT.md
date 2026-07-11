# Phase 98: Pantry Test Suite Lock-Down - Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Depends on:** Phase 97

<domain>
## Phase Boundary

Lock in test coverage across all Phase 93-97 changes: backfill unit tests for divergence cases, widget tests for new screens, integration tests against the live Hoomi backend for end-to-end pantry flows.

Per-feature tests already added in each implementation phase (93-97). This phase adds: coverage audit, missing-case backfill, integration test scaffolding, CI gating.

</domain>

<decisions>
## Implementation Decisions

### Test configuration helper
- New `test/helpers/pantry_test_config.dart`:
  - Holds test creds + base URL via `--dart-define` (defaults to `https://hoomi-backend.kinan.me` with `kinan@kinan.online` / `2EkUYKVHSL-zTh@JubNVVLXweoJ3LEi#FPmJ-7z7`)
  - Exposes `pantryTestBaseUrl`, `pantryTestEmail`, `pantryTestPassword` consts
  - Only loaded in `integration_test/`; never imported by unit tests
- Integration tests use a dedicated test group (created via admin endpoint or existing test fixture) to avoid polluting real user data

### Integration tests (live backend, on-demand)
- `integration_test/pantry_food_e2e_test.dart` — login → dashboard → scan barcode → create item → restock batch → consume → SSE event arrives
- `integration_test/pantry_shopping_e2e_test.dart` — create list → add items → toggle with actuals → complete → shoppingMutated
- `integration_test/pantry_shopping_sse_e2e_test.dart` — token round-trip → per-list stream → 401 → re-token
- `integration_test/pantry_recipe_e2e_test.dart` — scrape URL → preview → import → edit step → set cover → favorite
- `integration_test/pantry_meal_plan_e2e_test.dart` — add → list-by-date → delete
- `integration_test/pantry_supplies_e2e_test.dart` — create → restock → batch CRUD
- Marked as `tags: ['integration']` so they're excluded from default `flutter test`; run via `flutter test integration_test/ --dart-define=...`

### Coverage audit
- Run `flutter test --coverage`; produce `coverage/lcov.info`
- Audit uncovered lines in `lib/features/{food,supplies,shopping,recipes,tags}/data/*.dart`
- Add unit tests for any uncovered branch > 5 LOC
- Document final coverage in `.planning/phases/98-pantry-test-suite-lockdown/98-COVERAGE.md`

### CI gating
- PR CI: `flutter test` must remain green (unit + widget only, not integration)
- Manual / nightly CI: `flutter test integration_test/pantry/` runs against staging group
- Add `melos`-style script entry `tool/run_pantry_integration.sh` that wraps the integration test invocation

### Test additions (backfill from phases 93-97)
- If 93-97 missed any test case, add it here
- Divergence-specific unit tests (if not covered): #4 supplies update guard, #8 toggle null-omit, #10 requiredQuantity, #11 tags ?? []

### Claude's Discretion
- Coverage threshold target (default: 70% on `lib/features/{pantry-related}/data/`)
- Whether to add mutation testing (default: no, out of scope)

</decisions>

