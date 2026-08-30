# Wardrobe Contract — Search / Saved Views (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/internal/core/modules/wardrobe/handlers/wardrobe_search.go` (full), `auth.go`, `errors_as.go`, `wardrobe_bulk.go` (for `newHTTPError`) — all in that internal handlers package; `backend/service/searchsvc/service.go`, `backend/service/viewsvc/service.go`. No dedicated handler test file exists for search/saved-views at this snapshot — see `backend/service/searchsvc/service_test.go` / `viewsvc/service_test.go` for service-level coverage (not read line-by-line here; handler wiring is the gap, not the service logic).

## ⚠️ Headline blocker — read before wiring the Dart repository for this capability

**Almost every non-2xx status this capability intends to return is unreachable; the client will see 500 instead.** This handler file lives in `backend/internal/core/modules/wardrobe/handlers/` (not the main `backend/handlers/` package) and uses a **locally-defined, unexported error type** `httpErr` (`wardrobe_bulk.go:30-40`, shared via `newHTTPError(status, msg)`) instead of `validate.RequestError`. The host's real global error middleware (`homekee/backend/internal/web/mid/errors.go:35-94`, confirmed to be the actual host checkout for `github.com/kinan9011/hoomi/backend`) only recognizes five specific error shapes via `errors.As`/type-switch (`validate.UnauthorizedError`, `validate.InvalidRouteKeyError`, `validate.FieldErrors`, `validate.SubscriptionError`, `validate.RequestError`) plus a direct `ent.IsNotFound(err)` check — **`httpErr` matches none of these**, so it falls to the `default` branch: `resp.Error = "Unknown Error"`, **status 500**, regardless of the status code baked into the `httpErr` struct. Additionally, `Search()`, `CreateView()`, `UpdateView()`, `DeleteView()`, `ReorderViews()`, `PinView()`, and `ApplyView()` all return raw JSON-decode errors and raw service errors **completely unwrapped** (`return err`, no `validate.NewRequestError` at all) — these also fall to the same 500 default unless the underlying error happens to be a genuine `ent` not-found (which the middleware's own `ent.IsNotFound(err)` check does still catch correctly, independent of local wrapping).

**Net effect at this snapshot**: bad UUIDs in `UpdateView`/`DeleteView`/`PinView` (intended 400), `viewsvc.ErrPinLimit` (intended 409), `viewsvc.ErrNotFound` (intended 404), malformed search/view JSON bodies (intended 400), and `searchsvc.ErrInvalidCursor`/`ErrBadFieldKey`/`ErrMissingGroupContext` (intended 400) **all currently surface to the client as `{"error": "Unknown Error"}` with HTTP 500**. Only the owner-check 401/403 (`requireWardrobeOwner`, which correctly uses `validate.NewRequestError`) and a genuine `ent` not-found bubbling raw from a query work as intended. **This is a confirmed, high-severity backend defect — file a follow-up ticket before relying on any non-2xx status code from this capability other than 401/403.** The Flutter client should not attempt to distinguish "bad request" vs "conflict" vs "not found" for this capability's write routes today; every failure will look like a generic 500 until the backend fixes the error wrapping.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes (intended) | Failure codes (**actually reachable**, see blocker) |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/search | `WardrobeSearch.Search` (wardrobe_search.go:34) | any authenticated group member | **no** | 200 | 500 (intended 400) |
| GET | /api/v1/wardrobe/saved-views | `WardrobeSearch.ListViews` (wardrobe_search.go:51) | any authenticated group member | **no** | 200 | 500 |
| POST | /api/v1/wardrobe/saved-views | `WardrobeSearch.CreateView` (wardrobe_search.go:64) | owner-only | **no** | 200 | 401, 403, 500 (intended 409 on pin limit) |
| PUT | /api/v1/wardrobe/saved-views/{id} | `WardrobeSearch.UpdateView` (wardrobe_search.go:87) | owner-only | **no** | 200 | 401, 403, 500 (intended 400/404/409) |
| DELETE | /api/v1/wardrobe/saved-views/{id} | `WardrobeSearch.DeleteView` (wardrobe_search.go:117) | owner-only | **no** | 204 | 401, 403, 500 (intended 400/404) |
| POST | /api/v1/wardrobe/saved-views/reorder | `WardrobeSearch.ReorderViews` (wardrobe_search.go:141) | owner-only | **no** | 204 | 401, 403, 500 |
| POST | /api/v1/wardrobe/saved-views/{id}/pin | `WardrobeSearch.PinView` (wardrobe_search.go:163) | owner-only | **no** | 204 | 401, 403, 500 (intended 400/409) |
| POST | /api/v1/wardrobe/saved-views/{id}/apply | `WardrobeSearch.ApplyView` (wardrobe_search.go:196) | any authenticated group member | **no** | 200 | 500 (intended 400) |

All 8 routes are live-not-declared in `module.json`. `requireWardrobeOwner` (this package's `auth.go:26`) is active-group-role-based — confirmed resolved, same as every other capability.

## Route: POST /api/v1/wardrobe/search

### Request
`searchsvc.SearchInput`:
```json
{
  "query": "blazer",
  "filters": {
    "category": { "op": "eq", "value": "outerwear" },
    "season": { "op": "in", "values": ["fall", "winter"] }
  },
  "sort": { "field": "created_at", "direction": "desc" },
  "limit": 25,
  "cursor": ""
}
```
- `query`: optional free-text (joins host `Item` name/brand/description).
- `filters`: optional map keyed by `fieldkey.FieldKey` (a small closed string-enum type — see notes) → `{op, value|values}`. `op` is `"eq"` or `"in"` only (searchsvc/service.go:51-56); range filters are explicitly reserved for a later phase, not implemented.
- `sort.field`: one of `name`, `item_type`, `category`, `created_at` (`validSortFields`, searchsvc/service.go:68-73) — empty means default (item_id asc, undocumented as a public field name).
- `sort.direction`: `"asc"`, `"desc"`, or empty (default).
- `limit`: optional int, no documented default/clamp read directly in this excerpt — treat as server-controlled; do not assume an exact default without re-checking `Search()`'s body if precise paging behavior becomes load-bearing for Phase 3.
- `cursor`: opaque string — base64 (raw URL encoding, no padding) of `{"i": "<last-item-uuid>"}` (searchsvc/service.go:123-145). **Treat as fully opaque**; never construct client-side.
### Response (success)
```json
{
  "hits": [
    {
      "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
      "name": "Navy wool blazer",
      "wardrobe_type": "clothing",
      "category": "outerwear",
      "primary_color": "navy",
      "score": 0.92,
      "highlight": "Navy wool <em>blazer</em>"
    }
  ],
  "next_cursor": "eyJpIjoiYzljOWM5YzktMDAwMC00MDAwLTgwMDAtMDAwMDAwMDAwMDAyIn0"
}
```
- Status: 200. `next_cursor` is `omitempty` — absent means no more pages.
### Failure modes
See headline blocker: intended 400 for `ErrInvalidCursor`/`ErrBadFieldKey`/`ErrMissingGroupContext`/decode errors currently surfaces as **500 `{"error": "Unknown Error"}`**.
### Owner/member/public behavior
Read-only, any authenticated group member (no owner check).
### Notes
- **Confirmed resolved**: the historical `WARDROBE_RECOVERY_PLAN.md` complaint that a search hit "contains only ID/score/highlight, forcing N+1 name hydration" is **stale at this snapshot** — `SearchHit` (searchsvc/service.go:106-115) already inlines `name`, `wardrobe_type`, `category`, `primary_color` alongside `score`/`highlight`. The doc comment on the struct explicitly says *"Card-ready fields are inlined so the list view does not need to issue per-item detail requests (Phase 1.4 — eliminates the N+1 hydration that the audit found)."* This is genuinely fixed, not just claimed — confirmed by reading the struct directly. Note it still does **not** include a cover-photo URL/thumbnail (moot anyway given the Media capability's storage-not-wired blocker).
- `fieldkey.FieldKey` is a small closed string type defined in `backend/fieldkey/` (not read in full for this freeze; only the subset actually used by `validSortFields`/`indexedColumns` was confirmed: `name`, `item_type`, `category`, `created_at`, `pattern`, `size_system`, `fit`). Any filter key outside the indexed set falls back to a full-text-only match with no dedicated column (searchsvc/service.go:155-166) — treat the exact full FieldKey vocabulary as **unverified beyond this subset**; re-check `backend/fieldkey/*.go` directly before hard-coding a complete filter-key picker in Dart.

## Route: GET /api/v1/wardrobe/saved-views

### Request
No params.
### Response (success)
```json
[
  {
    "id": "99999999-0000-4000-8000-000000000001",
    "user_id": "aaaaaaaa-0000-4000-8000-000000000002",
    "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
    "name": "Machine washable, warm",
    "icon": "washing-machine",
    "position": 0,
    "pinned": true,
    "filter_spec": { "wash_temp": "wash_30" },
    "is_builtin": false
  }
]
```
- Status: 200. Bare array, pinned first then by position (per doc comment). `filter_spec` is a free-form `map[string]any` — its shape is whatever `viewsvc.Apply` knows how to turn back into a `SearchInput` (or, per the care capability, a `caresvc.CareFilter` — the exact dispatch logic inside `viewsvc.Apply` was **not read in this pass**; treat `filter_spec` as an opaque server-owned blob the client should round-trip but never construct field-by-field).
### Failure modes
500 on any error (see headline blocker).
### Owner/member/public behavior
Read-only, any authenticated group member. **Saved views are shown per-user, not per-owner** (`user_id` scoping visible in the `SavedView` struct) — a Member can have their own saved views distinct from the Owner's.
### Notes (tenancy — confirmed by direct read of `viewsvc/service.go`)
**Every saved-view query (`List`, `Get`, `Update`, `Delete`, `Reorder`, `Pin`) filters strictly by `savedview.UserIDEQ(uid)` — none of them also filter by `GroupIDEQ(gid)`**, even though `group_id` is stored on the row at creation (`SetGroupID(gid)`, viewsvc/service.go:132). Since a single Hoomi user account can belong to multiple groups/households, this means **a user's saved views are not scoped to the active group** — switching active groups does not change which saved views a user sees or can apply, unlike every other capability in this API (which all scope strictly by the active `group_id`). This is a genuine tenancy inconsistency, not a data leak of another *user's* views (every query still requires matching `uid`), but it is a real gap worth a backend follow-up before shipping saved views as a "per-household" feature. See capability blockers.

## Route: POST /api/v1/wardrobe/saved-views

### Request
`viewsvc.CreateInput`: `{"name": "...", "icon": "...", "pinned": false, "filter_spec": {...}}`. `name` is required (service-level check, "name required").
### Response (success)
Full `SavedView` object (same shape as list element), status **200** (not 201 — confirmed by the handler literally calling `writeJSON` with the default 200, no explicit `WriteHeader` call anywhere in `CreateView`).
### Failure modes
Intended 409 on `viewsvc.ErrPinLimit` (max pinned views reached) — **unreachable, surfaces as 500** per headline blocker.
### Owner/member/public behavior
Owner-only.

## Route: PUT /api/v1/wardrobe/saved-views/{id}

### Request
`viewsvc.UpdateInput`, all fields nullable pointers — genuinely partial-patch (only sent fields change): `{"name": "...", "icon": "...", "pinned": true, "filter_spec": {...}}`.
### Response (success)
Updated `SavedView`, status 200.
### Failure modes
Intended 400 (bad `id`), 404 (`viewsvc.ErrNotFound`), 409 (`viewsvc.ErrPinLimit`) — **all unreachable, surface as 500** per headline blocker.
### Owner/member/public behavior
Owner-only.

## Route: DELETE /api/v1/wardrobe/saved-views/{id}

### Request
Path param `id`.
### Response (success)
Empty body, status 204.
### Failure modes
Intended 400/404 — **unreachable, surfaces as 500**.
### Owner/member/public behavior
Owner-only.

## Route: POST /api/v1/wardrobe/saved-views/reorder

### Request
`{"ids": ["<uuid>", "<uuid>", ...]}` — full ordered list of view IDs.
### Response (success)
Empty body, status 204.
### Failure modes
Any error surfaces as 500 (no status-code-bearing errors are even attempted here — the handler just does `return err` raw).
### Owner/member/public behavior
Owner-only.

## Route: POST /api/v1/wardrobe/saved-views/{id}/pin

### Request
Path param `id`. Body: `{"pinned": true}`.
### Response (success)
Empty body, status 204.
### Failure modes
Intended 400 (bad id), 409 (`ErrPinLimit`) — **unreachable, surfaces as 500**.
### Owner/member/public behavior
Owner-only.

## Route: POST /api/v1/wardrobe/saved-views/{id}/apply

### Request
Path param `id` only, no body — resolves the saved view's `filter_spec` into a `SearchInput` server-side and runs `Search`.
### Response (success)
Identical shape to POST /search (`{"hits": [...], "next_cursor": "..."}`), status 200.
### Failure modes
Intended 400 (bad id) — **unreachable, surfaces as 500**.
### Owner/member/public behavior
Read-only, any authenticated group member (members may apply views they can see, per the doc comment, but cannot create/update/delete/pin/reorder — those four are owner-only).

## Capability blockers

- **blocked (needs verification)**: saved views are scoped by `user_id` only, never `group_id`, across every query in `viewsvc` — a user's saved-view list/behavior does not change when they switch active groups, unlike every other Wardrobe capability. Not a cross-user leak, but a real tenancy-model inconsistency; confirm with the backend team whether this is intentional ("your views follow you everywhere") or a gap before shipping saved views as a per-household feature.
- **blocked**: `sort.field` values `item_type` and `category` pass validation (`validSortFields` accepts them) but are **silently ignored at the actual query-building step** — the `switch` in `Search()`'s ordering logic (searchsvc/service.go:235-252) only has explicit cases for `fieldkey.Name` and `fieldkey.CreatedAt`; any other validated field (including `item_type`/`category`) falls through to the `default` case, which orders by `item_id asc` regardless of what the client requested. **Only `name` and `created_at` sorting actually works today** — a client sorting by category/type will get a 200 with no error, but the results will not be in the requested order. Do not build a "sort by category" UI control against this snapshot without a backend fix, or clearly label it as best-effort.
- **blocked (severity: critical)**: essentially every intended non-2xx/non-401/403 status code in this capability is unreachable and surfaces as a generic `500 {"error": "Unknown Error"}` instead — see the headline blocker section above for the full root-cause trail (a locally-defined `httpErr` type the global middleware's `errors.As` cannot recognize, plus several raw unwrapped `return err` paths). File a backend follow-up **before** building any UI that needs to distinguish "saved view name conflicts with pin limit" from "saved view not found" from "malformed search query" — today the client cannot tell these apart from the HTTP layer at all.
- **resolved**: owner enforcement is active-group-role-based and current for all 5 owner-gated routes.
- **resolved**: search hit hydration (N+1) — confirmed fixed, see route notes.
- **could not verify**: exact default/max `limit` behavior for `POST /search` when omitted, and the full `fieldkey.FieldKey` vocabulary beyond the subset referenced by `validSortFields`/`indexedColumns` — re-read `backend/fieldkey/*.go` directly if Phase 1 needs a complete filter-key enum.
