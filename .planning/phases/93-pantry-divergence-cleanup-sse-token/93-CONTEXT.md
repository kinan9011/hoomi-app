# Phase 93: Pantry API Divergence Cleanup + SSE Token Migration - Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Source:** Audit of `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/pantry/docs/api/` + `divergences.md` (21 known gotchas) against current Flutter app at `/home/kinan/Other/Develope/hoomi_app/lib/features/{food,supplies,shopping,recipes,tags}/`.

<domain>
## Phase Boundary

Align `pantry_api_paths.dart` and the per-list SSE auth flow with the live Hoomi backend contract; eliminate dead or broken endpoints from the Flutter client surface; fix the shopping list SSE auth so it matches the server's token-as-query contract.

This phase is foundational — every downstream phase (94-98) depends on the cleaned-up paths and SSE plumbing.

</domain>

<decisions>
## Implementation Decisions

### Pre-flight verification (blocking)
- Run curl checks against `https://hoomi-backend.kinan.me` (creds: `kinan@kinan.online` / `2EkUYKVHSL-zTh@JubNVVLXweoJ3LEi#FPmJ-7z7`):
  1. `POST /v1/sse/token` returns hex token + expiresIn=300
  2. `GET /v1/shopping/lists/{id}/sse?access_token=<hex>` accepts token-as-query (with and without `Authorization` header)
  3. `GET /v1/meal-plans` confirms only `/meal-plans` and `/meal-plans/{id}` exist (no `/entries`, `/shopping-list`, `/nutrition`)
  4. `GET /v1/food/price-history?id=<uuid>` returns 400 (divergence #1/#13 — endpoint dead upstream)
  5. `GET /v1/supplies/audit` returns 404 (divergence #5 — endpoint not mounted)
- Save outputs to `.planning/phases/93-pantry-divergence-cleanup-sse-token/93-VERIFICATION.md`; gate W2+ on results

### `pantry_api_paths.dart` surgery
- **Drop**: `mealPlanEntries(id)`, `mealPlanEntry(planId, entryId)`, `mealPlanToShoppingList(id)`, `mealPlanNutrition(id)` — phantom paths not backed by backend
- **Keep**: `mealPlans` (collection) + `mealPlan(id)` — match the 3 real routes (GET, POST, DELETE)
- **Add**: `sseToken = '/api/v1/sse/token'`
- Comment `food/price-history` constant with divergence #1/#13 marker; do not call it from any new code

### Shopping SSE token migration
- `ShoppingSSEService.connect()` flow:
  1. `POST /v1/sse/token` via raw Dio (extra `__sseStream=true` to bypass auth-interceptor logout on 401)
  2. Cache token by `DateTime.now().add(Duration(seconds: expiresIn - 30))`
  3. Open `GET /v1/shopping/lists/{id}/sse?access_token=<hex>` via raw Dio, parse `text/event-stream`
  4. On 401 mid-stream: invalidate cache, refetch token, retry once
  5. Reconnect (exp backoff cap 60s) uses same cached token if still valid
- Preserve `WsEvent.shoppingMutated` WebSocket path (separate channel, already correct)
- The shopping list SSE is the only place token-as-query is needed — no other endpoint uses it

### Test rewrite
- `test/features/shopping/shopping_sse_service_test.dart`: assert POST `/v1/sse/token` fires first, then GET stream with `?access_token=` not `Authorization` header
- Existing test already covers `extra['__sseStream']` — preserve that assertion

### Claude's Discretion
- Exact token cache eviction timing on app cold-start
- Whether to keep the existing WebSocket `WsEvent.shoppingMutated` consumer unchanged (default: yes — it's a separate channel and works)

</decisions>

