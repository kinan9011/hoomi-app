# Wardrobe Contract — Wear / Cost-per-wear (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/internal/core/modules/wardrobe/handlers/wardrobe_wear.go` (full), `backend/internal/core/modules/wardrobe/handlers/wardrobe_dashboard.go` (full), `backend/service/wearsvc/service.go` (types/errors extracted), `backend/service/statsvc/service.go` (types/enums extracted). No dedicated handler test exists for wear/dashboard at this snapshot.

These handlers live in the **same internal package** (`backend/internal/core/modules/wardrobe/handlers/`) as Search/Saved-Views, but — unlike that capability — `wardrobe_wear.go` and `wardrobe_dashboard.go` correctly use `validate.NewRequestError` throughout, **not** the broken local `httpErr` type. This capability's status codes are reachable as intended (only the sort/order validation on the dashboard route was double-checked below).

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/items/{id}/wear | `WardrobeWear.LogWear` (wardrobe_wear.go:50) | owner-only | **no** | 200 (idempotent passive wear), 201 (new wear) | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/items/{id}/wear/today-count | `WardrobeWear.TodayCount` (wardrobe_wear.go:111) | any authenticated group member | **no** | 200 | 400, 404, 422 |
| GET | /api/v1/wardrobe/wear/today | `WardrobeWear.ListToday` (wardrobe_wear.go:98) | any authenticated group member | **no** | 200 | 422 |
| POST | /api/v1/wardrobe/wear/rebuild | `WardrobeWear.RebuildStats` (wardrobe_wear.go:132) | owner-only | **no** | 200 | 401, 403, 422 |
| GET | /api/v1/wardrobe/dashboard/cost-per-wear | `WardrobeDashboard.CostPerWear` (wardrobe_dashboard.go:38) | any authenticated group member | **no** | 200 | 400, 422 |

All 5 routes are live-not-declared in `module.json`. `requireWardrobeOwner` (this package's `auth.go`) is active-group-role-based — confirmed resolved.

## Route: POST /api/v1/wardrobe/items/{id}/wear

### Request
- Decoder: `wearBody` (wardrobe_wear.go:35-43), strict decode.
  - `worn_on`: optional RFC3339 timestamp; defaults to `time.Now().UTC()`.
  - `occasion`, `location`, `weather`, `notes`: optional strings.
  - `rating`: nullable int — no range validation observed in the handler itself (not re-checked inside `wearsvc.LogWear`'s body in this pass; treat as unvalidated until re-confirmed).
  - `laundry_required`: optional bool.
### Response (success)
Normal new wear (201):
```json
{
  "id": "cc000001-0000-4000-8000-000000000001",
  "wardrobe_profile_id": "66666666-0000-4000-8000-000000000001",
  "worn_on": "2026-08-04T09:00:00Z",
  "occasion": "work",
  "location": "office",
  "weather": "cold",
  "rating": 4,
  "notes": "Comfortable all day",
  "laundry_required": false,
  "kind": "manual",
  "items": [
    { "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "item_name": "Navy wool blazer", "item_type": "clothing" }
  ]
}
```
Idempotent passive-wear case (200):
```json
{ "idempotent": true }
```
### Failure modes
- 400: bad `id` UUID, malformed JSON/unknown field, bad `worn_on` RFC3339 parse.
- 401/403: not owner.
- 422: any other `wearsvc.LogWear` service error.
### Owner/member/public behavior
Owner-only.
### Notes
- **Two distinct success shapes on the same route, distinguished only by status code**: 201 with the full `WearEvent` object for a genuinely new wear row, vs. **200 with a bare `{"idempotent": true}` sentinel** (no event data at all) when `wearsvc.ErrPassiveWearExists` fires (wardrobe_wear.go:86-88). The doc comment clarifies the distinction: *"idempotent for passive wears... Manual wears are always a new row — the user can wear the same item twice in a day and that's two events."* **The Flutter client must branch on status code, not just parse-and-hope** — a 200 response will not have `id`/`worn_on`/etc. at all.
- `WearEvent.Items` (`items`, `omitempty`) is a denormalized list of `{item_id, item_name, item_type}` — likely populated for "look"-driven wear logging (multiple items worn together) vs. single-item logging; for the single-item route documented here it will contain exactly the one item, but do not assume it is always length 1 without re-checking `LogWear`'s service body if a multi-item wear flow is built later.
- `kind` enum, confirmed (wearsvc/service.go:24-29): `manual`, `passive`, `correction`. Doc comment: *"Only 'manual' and 'passive' are used in Phase 4; 'correction' is reserved for Phase 9"* — the client should not expose a "correct a past wear" action yet even if the enum value exists.

## Route: GET /api/v1/wardrobe/items/{id}/wear/today-count

### Request
Path param `id`.
### Response (success)
```json
{ "count": 1 }
```
- Status: 200
### Failure modes
- 400: bad `id`.
- 404: `ent.IsNotFound` from `TodayWearCountByItem` (wardrobe_wear.go:119-122) — the only route in this capability with a genuine 404 (presumably when the item/profile itself doesn't resolve).
- 422: other service error.
### Owner/member/public behavior
Read-only, any authenticated group member.

## Route: GET /api/v1/wardrobe/wear/today

### Request
No params. Group-scoped "daily checkoff" list.
### Response (success)
```json
{
  "items": [
    { "profile_id": "66666666-0000-4000-8000-000000000001", "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "name": "Navy wool blazer", "times_worn": 1, "last_worn": "2026-08-04T09:00:00Z" }
  ]
}
```
- Status: 200. (`wearsvc.TodayItem` shape, wearsvc/service.go:359-364.)
### Failure modes
- 422: service error.
### Owner/member/public behavior
Read-only, explicitly **member-visible by design** — doc comment: *"member-visible (no owner guard) so read-only members can also participate in the daily flow."*
### Notes
`last_worn` is nullable (`omitempty`) even though this is specifically "today's" list — presumably null only in an edge case; not fully explained in the excerpt read. `times_worn` here is scoped to "today" per the route's purpose, not lifetime total (compare with `ProfileStats.TimesWorn`, which is likely lifetime — the two must not be confused when building a Dart model; consider distinct field names/types in the client even though the wire JSON key `times_worn` repeats across contexts).

## Route: POST /api/v1/wardrobe/wear/rebuild

### Request
No body.
### Response (success)
```json
{
  "stats": [
    { "profile_id": "66666666-0000-4000-8000-000000000001", "times_worn": 12, "last_worn": "2026-08-04T09:00:00Z", "cost_per_wear_minor": 3500 }
  ]
}
```
- Status: 200. `stats` is an **array** of `ProfileStats`, one row per profile in the group (wearsvc/service.go:398-402, `RebuildStats` in full).
### Failure modes
- 401/403: not owner.
- 422: service error.
### Owner/member/public behavior
Owner-only. Doc comment: *"The host CLI calls into the wardrobe module's public surface... which delegates here"* — this is primarily an **admin/maintenance operation** (recomputing `times_washed`/`times_worn`/`cost_per_wear` counters from the append-only event logs after drift), not a normal user action. Per the plan's Phase 3 guidance ("Keep rebuild/admin operations owner-gated and outside normal quick actions"), this should not be exposed as a casual button in the main item UI — if surfaced at all in Phase 3-4, it belongs in a settings/maintenance screen.

## Route: GET /api/v1/wardrobe/dashboard/cost-per-wear

### Request
Query params: `sort` (one of `name`, `times_worn`, `last_worn`, `cost_per_wear`, `purchase_price`; default `cost_per_wear`), `order` (`asc`/`desc`; default `desc`). Both validated with an explicit whitelist switch (wardrobe_dashboard.go:49-57) — invalid values are **correctly** rejected 400 via `validate.NewRequestError` (this route does NOT share the Search capability's httpErr bug — it uses the standard `validate` package throughout).
### Response (success)
```json
{
  "headline": { "avg_cost_per_wear_minor": 850, "total_items": 42, "total_wears": 310 },
  "rows": [
    {
      "profile_id": "66666666-0000-4000-8000-000000000001",
      "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
      "name": "Navy wool blazer",
      "price_minor": 42000,
      "currency": "USD",
      "times_worn": 12,
      "last_worn": "2026-08-04T09:00:00Z",
      "cost_per_wear_minor": 3500
    }
  ],
  "coverage": {
    "worn_at_least_once": 38,
    "never_worn": 4,
    "days_since_first_log": 210,
    "wears_last_30_days": 27,
    "gaps_in_last_90": 3,
    "stale": false,
    "logged_fraction": 0.83
  }
}
```
- Status: 200. (`statsvc.DashboardResponse`, statsvc/service.go:57-60; `Headline`/`Coverage`/`DashboardRow` types, statsvc/service.go:39-52,474-481.)
### Failure modes
```json
{ "error": "invalid sort: bogus" }
```
- 400: invalid `sort`/`order` query value (correctly reachable, unlike Search's broken error path).
- 422: `stats.CostPerWear` service error.
### Owner/member/public behavior
Read-only, explicitly member-visible ("no owner guard — members see it too").
### Notes
- `DashboardRow.PriceMinor`/`Currency`/`CostPerWearMinor` are all nullable (`omitempty`) — an item with no purchase record shows all three absent, not `0`. `CostPerWearMinor` is a **precomputed, stored** counter on `WardrobeProfile` (`p.CostPerWearMinor`, statsvc/service.go:495-499 via `LoadForDashboard`), not computed on-the-fly from `price_minor/times_worn` at request time — this is exactly the counter `POST /wardrobe/wear/rebuild` recomputes (`ProfileStats.CostPerWearMinor`, wearsvc/service.go:398-402, same field name/shape). If a client logs a wear and the item's stored `cost_per_wear_minor` looks stale, that is a real drift-until-rebuild scenario, not a client caching bug.
- `LoadForDashboard` correctly filters `wardrobeprofile.DeletedAtIsNil()` (statsvc/service.go:488-491, explicit Phase-1.5 comment) — **confirmed resolved** for this route re: the general soft-delete-filter concern.
- Money is minor-unit integer, consistent with every other capability.
- `Coverage.LoggedFraction` is a float ratio (0-1), not a percentage integer — format client-side.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current for the 2 owner-gated routes (`LogWear`, `RebuildStats`).
- **resolved**: this capability's error handling correctly uses `validate.NewRequestError`/`ent.IsNotFound` throughout (confirmed by reading every handler in the file) — it does **not** share the Search/Saved-Views capability's broken `httpErr`/unwrapped-error problem, despite living in the same package.
- **resolved**: `DashboardRow` does carry `cost_per_wear_minor`, confirmed by direct read — it is a precomputed stored counter, not derived at request time (see route notes).
- **resolved**: `RebuildStats` returns `[]ProfileStats` where each row is `{profile_id, times_worn, last_worn, cost_per_wear_minor}` (wearsvc/service.go:398-402) — so the `{"stats": [...]}` envelope wraps an **array** of these, not a single summary object as the earlier placeholder example implied; update the Dart model accordingly (array of `ProfileStats`, not a `{profiles_updated: n}` count).
- **deferred-out-of-scope**: no rating-range validation was observed for `wear.rating` in the handler; whether `wearsvc.LogWear` validates it server-side was not confirmed in this pass.
