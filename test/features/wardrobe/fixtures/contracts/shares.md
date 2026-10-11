# Wardrobe Contract — Sharing (Wave 6 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Route file: `backend/app/api/routes_wardrobe.go`
Handler: `backend/handlers/wardrobe_share.go`
Service: `backend/modules/wardrobe/service/sharesvc/` (`redact*.go`)

Host mounting (`hoomi/backend/app/api/bootstrap.go:319`,
`hoomi/backend/app/api/main.go:393-401`): the wardrobe mounter is not wrapped
in `mwRequireModuleEnabled` like `inventory`/`notifications` are, and the
public share handlers are registered with **no middleware at all** — no
auth, no group header, no rate limit. Verified directly in
`routes_wardrobe.go:271-275` (`chain.ToHandlerFunc(...)` with an empty
chain).

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/shares | `Share.Create` (routes_wardrobe.go:264) | owner-only | yes ("auth":"owner") | 201 | 400, 403, 422 |
| GET | /api/v1/wardrobe/shares | `Share.List` (routes_wardrobe.go:265) | any authenticated group member | yes | 200 | — |
| DELETE | /api/v1/wardrobe/shares/{id} | `Share.Revoke` (routes_wardrobe.go:266) | owner-only | yes | 200 | 400, 404 |
| GET | /api/v1/wardrobe/shares/{token} | `Share.PublicResolve` (routes_wardrobe.go:271) | **none — public** | yes ("auth":"public") | 200 | 400, 404, 410 |
| GET | /api/v1/wardrobe/shares/{token}/items | `Share.PublicItems` (routes_wardrobe.go:272) | **none — public** | yes | 200 | 400, 404, 410 |
| GET | /api/v1/wardrobe/shares/{token}/items/{id} | `Share.PublicItem` (routes_wardrobe.go:273) | **none — public** | yes | 200 | 400, 404, 410 |

Not wired into `WardrobeApiPaths` this wave:
`GET /shares/{token}/items/{id}/photos/{photo_id}` (public photo bytes) —
`RedactedItemView.photos[].url` already gives the full path string; the
Flutter viewer builds an `Image.network` URL from it directly instead of a
typed repository method.

## Create (owner)

Request (`wardrobe_share.go:75-130`):
```json
{"item_ids":["<uuid>","<uuid>"],
 "recipient_label":"Mom",
 "policy":{"redact_purchase":true,"redact_private_photos":true,
   "redact_internal_notes":true,"redact_ai_suggestions":true,
   "redact_sell_data":true,"redact_lend_data":true,
   "redact_exact_timestamps":true,"viewer_label":"Mom"},
 "expires_at":"2026-12-31T00:00:00Z"}
```
`item_ids` required, ≥1, must belong to the group and not be deleted.
`recipient_label` required after trim. `expires_at` RFC3339 or omitted.
**`DefaultPolicy` is not applied server-side** — every flag the client
omits defaults to `false`. The Flutter client always sends every flag
explicitly `true` except `redact_exact_timestamps`, which is the one
user-facing toggle ("show date added").

Response: 201 `ShareSummary`
`{id, share_token, recipient_label, item_count, expires_at?, revoked_at?, created_at}`.

## List / Revoke

- List: `{"shares":[ShareSummary...]}`, includes revoked shares.
  **`item_count` is always 0 in the list response** (only correct in the
  create response) — the Flutter UI does not show a count on the list row.
- Revoke: `DELETE /shares/{id}` (share id, not token) →
  `{"revoked":true,"id":"<uuid>"}`. Unknown id/other group → 404.

## Token

Separate random UUIDv4 from the share id (`sharesvc/service.go:94`). Public
handlers `uuid.Parse` it; a non-UUID token is 400.

## Public responses

`GET /shares/{token}` → `PublicShare`:
```json
{"id":"<uuid>","recipient_label":"Mom",
 "policy":{"redact_purchase":true,...},"expires_at":"2026-12-31T00:00:00Z"}
```
Never includes `group_id` or `share_token`. This is the only endpoint that
writes the access-audit row (deduplicated per IP hash per hour).

`GET /shares/{token}/items` → `{"share": PublicShare, "items": [RedactedItemView]}`.
Does **not** write an audit row — the Flutter viewer calls both endpoints so
at least one visit per session is recorded.

`GET /shares/{token}/items/{id}` → one `RedactedItemView`.

`RedactedItemView` (`sharesvc/redact.go:23`):
```json
{"id":"<uuid>","name":"Wool coat","description":"...","category":"outerwear",
 "primary_color":"navy","secondary_colors":["black"],"pattern":"solid",
 "materials":["wool"],"size_label":"M","size_system":"eu","fit":"regular",
 "seasons":["winter"],"occasions":["work"],"style_tags":["classic"],
 "photos":[{"id":"<photo-meta-id>","url":"/api/v1/wardrobe/shares/<token>/items/<id>/photos/<meta-id>"}],
 "created_at":"2026-09-01"}
```
Private photos are never listed. All fields except `id`/`name`/`photos` are
optional/omitempty.

## Status codes (public)

| Case | resolve / items / item | photo endpoint |
|---|---|---|
| Token not a UUID | 400 `invalid token` | 404 |
| Unknown token | 404 | 404 |
| Revoked | 410 | 404 |
| Expired | 410 | 404 |

Error body shape: `{"error":"sharesvc: share not found"}` (or the matching
message) — same envelope as every other wardrobe error.

## Public-share Flutter transport

`WardrobePublicShareRepository` uses a standalone `Dio` (no interceptors,
same pattern as `features/shared/data/shared_view_repository.dart`) —
**no `Authorization` or `X-Group-Id` header is ever sent.** It maps 410 to
an `expired` state and 404/400 to a `notFound` state itself, since the
app's shared `ApiErrorMapper` turns every non-2xx into an `AppException`
subtype that doesn't distinguish "expired" from "not found" the way this
screen needs to.

## Test fixtures (backend)

- `backend/handlers/wardrobe_share_photo_test.go:96-207` — public routes
  mounted with no auth, full assertion set.
- `backend/modules/wardrobe/service/sharesvc/share_db_test.go:23-60` —
  create + anonymous resolve; rejects an item from another group.
- `.../sharesvc/public_test.go:16-46` — `PublicShare` wire format (no
  `group_id`/`share_token` leak).
- `.../sharesvc/redact_test.go` — redaction behavior.

## Mandatory blockers (this capability group)

- Create's `policy` has no server-side default-deny — client must send
  every flag explicitly.
- Only `redact_exact_timestamps` (blanks `created_at`) and
  `redact_private_photos` (server-side id filtering only) have any visible
  effect. The other five flags exist in the request DTO but nothing in
  `RedactedItemView` respects them — `description` is always returned
  regardless of `redact_internal_notes`, for example.
- List's `item_count` is always 0 — backend ask.
- Public `/items` and `/items/{id}` do not write the access-audit row — only
  `/shares/{token}` does — backend ask (viewer analytics undercount).
- Public routes have no rate limit — backend ask (token brute-force
  exposure); not a client-side fix.
- `frontend/test/e2e/wardrobe-route-load-mobile.spec.ts:37-75` (web app) has
  stale mocks expecting 401 for an unknown token; the real backend returns
  400/404. Not this app's bug, flagged for the web team.
