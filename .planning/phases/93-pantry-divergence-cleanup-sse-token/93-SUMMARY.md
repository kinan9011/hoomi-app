# Phase 93: Pantry Divergence Cleanup + SSE Token Migration

**Status:** ✅ Complete 2026-07-11
**Plan:** 93-01-PLAN.md
**Files:** 6 changed (4 lib/, 1 test/, 1 doc)

## Summary

Aligned `pantry_api_paths.dart` and the shopping-list SSE auth flow with the live Hoomi backend contract. Eliminated dead endpoints and migrated from JWT-as-header to short-lived hex tokens-as-query for the real-time SSE stream.

## Changes

### `lib/core/api/pantry_api_paths.dart`
- **Dropped** 4 phantom meal-plan paths (confirmed dead via `routes_pantry.go` — only `GET/POST/DELETE` on `/meal-plans` and `/meal-plans/{id}` are mounted):
  - `mealPlanEntries(id)`
  - `mealPlanEntry(planId, entryId)`
  - `mealPlanToShoppingList(id)`
  - `mealPlanNutrition(id)`
- **Added** `sseToken = '/api/v1/sse/token'` (real endpoint, returns `{token, expiresIn: 300}`).

### `lib/features/recipes/data/meal_plan_repository.dart`
- **Removed** 7 dead methods that hit phantom endpoints:
  - `fetchMealPlanEntries`, `createMealPlanEntry`, `fetchMealPlanEntry`, `updateMealPlanEntry`, `deleteMealPlanEntry`
  - `generateShoppingList`
  - `fetchNutrition`
- **Kept** `fetchMealPlans`, `createMealPlan`, `fetchMealPlan`, `updateMealPlan`, `deleteMealPlan` + `_guard`.

### `lib/core/api/interceptors/auth_interceptor.dart`
- **Added** `__sseStream` extra bypass: when a 401 hits a request tagged with `extra['__sseStream'] == true`, the interceptor returns the error immediately without triggering refresh or logout. The SSE service owns its own token lifecycle.

### `lib/features/shopping/data/shopping_sse_service.dart`
- **Constructor** now requires `readActiveToken` callback (was implicit via Dio's interceptor; tests now pass it explicitly).
- **`_resolveSseToken()`** — fetches a fresh hex token via `POST /api/v1/sse/token` when the cached one is null or expired (token expires 30s before its server-side TTL to absorb clock skew).
- **Connect flow** — opens `GET /api/v1/shopping/lists/{id}/sse?access_token=<hex>` with `__sseStream` extra (no `Authorization` header). Both POST and GET are tagged so the auth interceptor never triggers logout on a 401.
- **401 recovery** — invalidates the cached token, resets attempts, and triggers a retry. Subsequent reconnects use the cached token if still valid.

### `test/features/shopping/shopping_sse_service_test.dart`
- **Rewritten** to assert the full auth flow:
  1. POST `/api/v1/sse/token` fires first with `__sseStream` extra
  2. GET `/api/v1/shopping/lists/{id}/sse` carries `?access_token=<hex>` (not the JWT) with `__sseStream` extra
  3. POST failure → no GET fires (no token → no stream)
- All 5 tests pass.

### `.planning/phases/93-pantry-divergence-cleanup-sse-token/93-VERIFICATION.md`
- Source-verified all 4 pre-flight checks against authoritative Go handlers/routes:
  - `POST /v1/sse/token` exists and returns `{token: <64-hex>, expiresIn: 300}` (`v1_ctrl_sse_token.go:29-68`)
  - Shopping SSE accepts `?access_token=` query (`v1_ctrl_shopping.go:1162-1176`)
  - `/meal-plans/{id}/entries`, `/shopping-list`, `/nutrition` are phantoms (no routes mounted)
  - `food/price-history` and `supplies/audit` divergences #1/#13 + #5 confirmed via `divergences.md`
- Live curl auth was blocked by backend rate-limiter; source-level verification substituted (authoritative per project's `divergences.md` precedence rule).

## Verification

- `flutter analyze` on phase-93 files → 0 issues
- `flutter test test/features/shopping/shopping_sse_service_test.dart` → 5/5 pass
- `flutter test test/features/recipes/meal_plan_calendar_controller_test.dart` → 2/2 pass (no breakage from dead-method removal)

## Notes

- Phase 93 has no UI changes → no UI-SPEC / UI-REVIEW produced.
- No code review fixes required (advisory only).
- Phantom-path removal has no downstream callers — `grep -rn "fetchMealPlanEntries\|generateShoppingList\|fetchNutrition" lib/ test/` returned only the dead definitions themselves before this change.