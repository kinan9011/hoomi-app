# SSE Token Endpoint Missing on Backend

**Opened:** 2026-07-17
**Reporter:** Flutter client (live crash report from `ShoppingSSEService`)
**Severity:** P1 — shopping-list real-time sync (SSE) is fully non-functional; falls through to infinite backoff loop.
**Surface:** `https://hoomi-backend.kinan.me`

---

## TL;DR

`POST /api/v1/sse/token` (and every plausible variant) returns **404** from the deployed backend. The Flutter client calls it correctly per the contract documented in `.planning/milestones/v7.3-phases/93-pantry-divergence-cleanup-sse-token/93-CONTEXT.md`. The endpoint was never deployed (or was rolled back). Deploy it.

## Symptom (from device log)

```
[ShoppingSSEService] POST https://hoomi-backend.kinan.me/api/v1/sse/token
[Dio] ERROR 404 POST https://hoomi-backend.kinan.me/api/v1/sse/token
[ShoppingSSEService] /sse/token failed
```

Loop repeats forever (cap 60s reconnect, see `lib/features/shopping/data/shopping_sse_service.dart:166-169`).

## Evidence (live curl, 2026-07-17)

```text
POST /api/v1/sse/token          -> 404  (text/plain 404 page not found  ← real backend, not SPA)
POST /api/v1/sse/               -> 404
POST /api/v1/shopping/sse/token -> 404
POST /v1/sse/token              -> 200  (text/html  ← Nuxt SPA fallback, not an API)
POST /api/sse/token             -> 200  (text/html  ← Nuxt SPA fallback)
```

Sanity check that the rest of `/api/v1` is alive:

```text
GET /api/v1/shopping/lists          -> 405  (real endpoint, wrong verb)
GET /api/v1/shopping/lists/x/sse    -> 401  (real endpoint, needs auth)
GET /api/v1/shopping/lists          -> 200  ?  (works)
```

→ The `/api/v1` prefix and the shopping module are mounted. Only the `sse/token` route is missing.

## What the backend is supposed to expose

From Phase 93 spec (`93-CONTEXT.md`, lines 21, 31, 36) and from `lib/core/api/pantry_api_paths.dart:305-308`:

- `POST /api/v1/sse/token`
- Auth: normal JWT (`Authorization: Bearer <jwt>`), the interceptor on the client already attaches it
- Response: JSON `{ "token": "<64-char hex>", "expiresIn": 300 }`
- Token is single-use, ~5 min TTL; client passes it as `?access_token=<hex>` on the shopping-list SSE stream
- Client bypasses the auth-interceptor logout on 401 via `extra: {'__sseStream': true}` (see `shopping_sse_service.dart:153`), so the SSE handler in the backend must tolerate token expiry mid-stream
- Spec cited: `v1_ctrl_sse_token.go` (file not present in this Flutter repo — lives in the backend)

## Why this is a backend bug, not a Flutter bug

- `PantryApiPaths.sseToken = '/api/v1/sse/token'` matches `.planning/v7.5/api-parity-baseline.md:491` and the Phase 93 spec.
- The call site (`lib/features/shopping/data/shopping_sse_service.dart:151-153`) uses the correct path and the correct bypass flag.
- All other `/api/v1/*` endpoints Phase 93 touched return real responses, so the prefix is correct.
- "Changing the client path" would re-introduce exactly the phantom-path drift Phase 93 was created to clean up. **Do not change the client to "fix" this.**

## What "fixed" looks like

After the backend change ships, this command must return `200 application/json`:

```bash
curl -i -X POST \
  -H "Authorization: Bearer <valid-jwt>" \
  -H "Content-Type: application/json" \
  https://hoomi-backend.kinan.me/api/v1/sse/token
```

Expected body:

```json
{ "token": "<64 hex chars>", "expiresIn": 300 }
```

And the live shopping-list screen must stop logging `[ShoppingSSEService] /sse/token failed` and start emitting `[ShoppingSSEService] connected to list <id>`.

## What to investigate in the backend repo

1. Did `v1_ctrl_sse_token.go` ever get committed?
2. Is the route mounted in the shopping router (grep for `sse/token` in router registration, not in docs)?
3. Was it deployed on `hoomi-backend.kinan.me` and later rolled back?
4. Does the production build's router config include it (env-conditional mount, build tag, etc.)?

## Client-side out of scope

No Flutter changes required for this fix. `ShoppingSSEService` already handles `null` token + reconnects with backoff — once the endpoint is live, the loop will resolve on the next reconnect.

If a temporary client-side workaround is needed before the backend ships, raise it separately and explicitly — it's a contract deviation, not a fix.

## References

- Phase 93 spec: `.planning/milestones/v7.3-phases/93-pantry-divergence-cleanup-sse-token/93-CONTEXT.md:21,31,36`
- Client path constant: `lib/core/api/pantry_api_paths.dart:305-308`
- Client call site: `lib/features/shopping/data/shopping_sse_service.dart:143-170`
- Client tests asserting the contract: `test/features/shopping/shopping_sse_service_test.dart:89-195`
- Parity baseline: `.planning/v7.5/api-parity-baseline.md:491`
