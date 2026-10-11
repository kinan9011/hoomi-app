# Wardrobe Contract — Sets (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_set.go` (full, 95 lines), `backend/service/looksvc/sets.go` (full, 58 lines).

## ⚠️ Headline finding — Sets is entirely non-functional scaffolding. Defer this surface completely.

This is not a partial gap — **every one of the 3 live Sets routes is either a hardcoded stub or a call into a service function that unconditionally returns an error**, confirmed by direct code read, not inference:

- `ListSets` (wardrobe_set.go:32-41) **never queries the database at all**. It always returns the same hardcoded body regardless of any group's real data: `{"sets": [], "note": "Set list reads from host Items.parent_item_id; landing in a host-side follow-up"}`, status 200.
- `MoveSet` (wardrobe_set.go:44-67) calls `looksvc.New(nil).MoveSetItemGroup(...)` — note the **literal `nil`** passed as the transaction/client. `MoveSetItemGroup` (looksvc/sets.go:29-44) is a **hardcoded stub**: its entire body is `return errors.New("looksvc: MoveSetItemGroup awaits host-side Phase 3 service import — pending host integration")` — it does not touch `nil` at all before returning, but structurally it can never succeed. The handler's own error branch (which is what *always* executes) returns **`202 Accepted`** with `{"accepted": true, "parent_id": ..., "pending_host": "locationsvc.MoveItem fan-out lands via host follow-up"}`. **There is no code path in this handler that returns the "moved: true" success shape** — that branch is dead code at this snapshot.
- `WearSet` (wardrobe_set.go:70-94) calls `looksvc.New(nil).LogWearSet(...)` — same pattern. `LogWearSet` (looksvc/sets.go:46-58) is also a **hardcoded stub**: `return nil, errors.New("looksvc: ListSets awaits host-side Phase 2 service import — pending host integration")` (note: this exact error message says "ListSets", not "LogWearSet" — likely a copy-paste artifact in the backend source, but the effect is identical: always errors). The handler's error branch (always taken) returns **`202 Accepted`** with `{"accepted": true, "parent_id": ..., "pending_host": "wearsvc.LogWear fan-out lands via host follow-up"}`. The "wear: created" success shape is dead code here too.

The handler file's own top-of-file doc comment admits this directly: *"The actual move-set + wear-set execution lands via a host follow-up; this checkout ships the route + DTO shape so a Phase 3/4 host maintainer has the wire-up seams."* This is pre-built **scaffolding for a future implementation**, not a working feature.

**Per the plan's explicit Phase 4 guidance — "Add sets only after list/move/wear behavior is proven. If set creation/edit is not supported, label it honestly or defer the surface" — Sets must be deferred entirely out of the Core MVP/Lifecycle/Planning slices covered by this freeze.** There is also **no create/update/delete route at all** for sets (confirmed by the full live route list captured for this freeze — only `GET /sets`, `POST /sets/{id}/move`, `POST /sets/{id}/wear` exist), so even once move/wear are wired, set creation/membership editing would need entirely new routes that do not exist yet.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Status returned **today** | Intended status (once wired) |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/sets | `WardrobeSet.ListSets` (wardrobe_set.go:32) | any authenticated group member (auth is read but discarded, `_ = auth`) | **no** | 200, always `{"sets": [], "note": "..."}` | unknown — not designed yet |
| POST | /api/v1/wardrobe/sets/{id}/move | `WardrobeSet.MoveSet` (wardrobe_set.go:44) | owner-only | **no** | 400 (bad id) / 401 / 403, else **always 202** with a `pending_host` placeholder | 200 `{"moved": true, ...}` |
| POST | /api/v1/wardrobe/sets/{id}/wear | `WardrobeSet.WearSet` (wardrobe_set.go:70) | owner-only | **no** | 400 (bad id) / 401 / 403, else **always 202** with a `pending_host` placeholder | 201 with a wear result |

All 3 routes are live-not-declared in `module.json`.

## Route: GET /api/v1/wardrobe/sets

### Request
Path/query: none meaningful — no filters are read.
### Response (actual, always)
```json
{ "sets": [], "note": "Set list reads from host Items.parent_item_id; landing in a host-side follow-up" }
```
- Status: 200, unconditionally, regardless of the active group's data.
### Owner/member/public behavior
Read-only, any authenticated group member (the handler reads `auth` but immediately discards it with `_ = auth`, wardrobe_set.go:34-35 — there is no actual authorization or tenancy check on this route at all, though the response contains no data anyway so this has no real security consequence today).

## Route: POST /api/v1/wardrobe/sets/{id}/move

### Request
Path param `id` (the "parent" item id, per the doc comment's `Item.parent_item_id` model). No body is decoded by the handler at all.
### Response (actual, always, given valid auth + id)
```json
{ "accepted": true, "parent_id": "gg000001-0000-4000-8000-000000000001", "pending_host": "locationsvc.MoveItem fan-out lands via host follow-up" }
```
- Status: 202.
### Failure modes
- 400: bad `id` UUID.
- 401/403: not owner.
- (No 404/422/409 path exists — the "success" path from the service's perspective is unreachable, so only auth/parsing failures differ from the universal 202.)
### Owner/member/public behavior
Owner-only (auth check runs, but the underlying operation cannot succeed regardless of role once past that check).

## Route: POST /api/v1/wardrobe/sets/{id}/wear

### Request
Path param `id`. No body decoded.
### Response (actual, always, given valid auth + id)
```json
{ "accepted": true, "parent_id": "gg000001-0000-4000-8000-000000000001", "pending_host": "wearsvc.LogWear fan-out lands via host follow-up" }
```
- Status: 202.
### Failure modes
- 400: bad `id` UUID.
- 401/403: not owner.
### Owner/member/public behavior
Owner-only (same caveat as Move).

## Capability blockers

- **blocked (severity: critical — defer this entire capability)**: all 3 routes are non-functional scaffolding; `ListSets` never reads real data, and `MoveSet`/`WearSet` can never succeed (`looksvc.New(nil)` plus hardcoded-error stub functions). No create/update/delete route exists for sets at all. Per the plan's own Phase 4 guidance, this surface must be **hidden/deferred entirely** from the Flutter module for Phase 3 and Phase 4 — do not build any Sets UI, repository method, or controller against this snapshot. Re-run this exact investigation against a newer backend snapshot before scheduling Sets work in a future phase; look specifically for `looksvc.MoveSetItemGroup`/`LogWearSet` no longer being hardcoded-error stubs, and for new create/update/delete routes appearing in `routes_host.go`.
- **deferred-out-of-scope**: `ListSets` discards the authenticated context (`_ = auth`) — harmless today since it returns no real data, but flag for the backend team so it isn't forgotten when the real implementation is wired (the real query will need proper group scoping).
