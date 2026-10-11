# Wardrobe Contract — Care / Wash / Damage Notes (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`, which is a health-only stub).

Source files read: `backend/handlers/wardrobe_care.go`, `backend/service/caresvc/service.go`, `backend/service/caresvc/care_fields.go`, `backend/schema/wardrobe_care.go`, `backend/handlers/auth.go`. No dedicated `wardrobe_care_test.go` exists at this snapshot — every field/status code below is read directly from handler + service source, not inferred from a test.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/items/{id}/care | `WardrobeCare.GetCare` (wardrobe_care.go:40) | any authenticated group member (no owner check) | **no** (live-not-declared) | 200 | 400, 404, 422 |
| PUT | /api/v1/wardrobe/items/{id}/care | `WardrobeCare.PutCare` (wardrobe_care.go:59) | owner-only (`requireWardrobeOwner`, care.go:62) | **no** | 200 | 400, 401, 403, 422 |
| POST | /api/v1/wardrobe/items/{id}/wash | `WardrobeCare.PostWash` (wardrobe_care.go:116) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/items/{id}/wash | `WardrobeCare.ListWash` (wardrobe_care.go:162) | any authenticated group member | **no** | 200 | 400, 422 |
| POST | /api/v1/wardrobe/items/{id}/damage-notes | `WardrobeCare.PostDamageNote` (wardrobe_care.go:184) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/items/{id}/damage-notes | `WardrobeCare.ListDamageNotes` (wardrobe_care.go:231) | any authenticated group member | **no** | 200 | 400, 422 |
| GET | /api/v1/wardrobe/care/search | `WardrobeCare.SearchCare` (wardrobe_care.go:249) | any authenticated group member | **no** | 200 | 422 |

All 7 routes are **live-not-declared** in `module.json` (confirmed by the routes_host.go vs module.json diff run for this Phase 0 freeze — 67 total live-not-declared routes across the whole backend, these 7 among them).

`requireWardrobeOwner` (`backend/handlers/auth.go:30`) reads `services.UseGroupRoleCtx(auth.Context) != "Owner"` — the **active-group role**, not the legacy per-user `repo.UserOut.IsOwner` superuser flag. The doc comment explicitly cites this as the A8 fix. **Confirmed current/resolved** for every care/lending/items/locations/media handler that calls this shared helper.

## Route: GET /api/v1/wardrobe/items/{id}/care

### Request
- Path param: `id` (item UUID)
### Response (success)
```json
{
  "id": "b1c2d3e4-0001-4a00-8000-000000000001",
  "created_at": "2026-01-05T09:00:00Z",
  "updated_at": "2026-02-01T10:15:00Z",
  "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
  "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
  "wash_temp": "wash_30",
  "wash_process": "wash_gentle",
  "bleach": "bleach_none",
  "dry": "dry_tumble",
  "iron": "iron_low",
  "professional_care": "prof_none",
  "symbol_standard": "iso_3758",
  "interval_days": 14,
  "last_washed_at": "2026-02-01T10:00:00Z",
  "times_washed": 3,
  "next_reminder_at": "2026-03-01T00:00:00Z"
}
```
- Status: 200
### Failure modes
```json
{ "error": "caresvc: care record not found" }
```
- 400: `id` is not a valid UUID.
- 404: `caresvc.ErrCareNotFound` — no care row exists yet for this item (handler special-cases this error to redirect the UI to a create flow).
- 422: any other service error (missing group context, db error).
### Owner/member/public behavior
Read-only; any authenticated user in the active group can call it — no `requireWardrobeOwner` call in `GetCare` (wardrobe_care.go:40-56).
### Notes
- `last_washed_at`, `next_reminder_at` are nullable RFC3339 timestamps (`Optional().Nillable()` in schema); `created_at`/`updated_at` always present.
- `symbol_standard` enum has exactly one value today: `iso_3758` (schema default).
- `wash_temp` enum: `wash_cold`, `wash_30`, `wash_40`, `wash_60`, `wash_95` (care_fields.go:19-23).
- `wash_process` enum: `wash_gentle`, `wash_normal`, `wash_hand` (care_fields.go:25-27).
- `bleach` enum: `bleach_none`, `bleach_any`, `bleach_only` (care_fields.go:29-31).
- `dry` enum: `dry_tumble`, `dry_natural`, `dry_both` (care_fields.go:33-35).
- `iron` enum: `iron_none`, `iron_low`, `iron_medium`, `iron_high` (care_fields.go:37-40).
- `professional_care` enum: `prof_clean`, `prof_none` (care_fields.go:42-43).
- Each enum field is independently optional/nullable at the DB level (empty string / absent on read means unset).

## Route: PUT /api/v1/wardrobe/items/{id}/care

### Request
- Decoder: `careBody` (wardrobe_care.go:26-36), strict decode (`json.Decoder.DisallowUnknownFields`).
  - `wash_temp`, `wash_process`, `bleach`, `dry`, `iron`, `professional_care`, `symbol_standard`: string, all optional — **empty string means "leave unchanged"**, this is *skip-update* semantics, not "clear the field" (caresvc/service.go:79-102 only calls `SetX` when the input string is non-empty). There is no way to clear an already-set enum back to empty via this endpoint.
  - `interval_days`: int, optional (0 is a valid explicit value but is indistinguishable from "not sent" because of Go's zero value — the service only writes it when `in.IntervalDays > 0 || row.IntervalDays > 0`).
  - `next_reminder_at`: nullable string, RFC3339 timestamp; empty string or absent leaves it unchanged.
- This is an **upsert** — first PUT for an item creates the row (defaults `symbol_standard=iso_3758`, `times_washed=0`), subsequent PUTs patch it.
### Response (success)
Same `WardrobeCare` shape as GET.
- Status: 200 (both create-on-first-write and update return 200, not 201 — confirmed at wardrobe_care.go:106).
### Failure modes
```json
{ "error": "caresvc: invalid wash_temp \"warm\"" }
```
- 400: bad `id` UUID, malformed JSON / unknown field, bad `next_reminder_at` RFC3339 parse.
- 401: no authenticated user.
- 403: authenticated but active-group role is not `Owner`.
- 422: invalid enum value (rejected by `CareInput.Validate()`, care_fields.go:76-119 — enum validation happens at the Go boundary, not just DB CHECK), or any other service/tx error. **Invalid enum values return 422, not 400**, even though a client might expect a validation error to be a 400 — this is the actual current behavior.
### Owner/member/public behavior
Owner-only via `requireWardrobeOwner` (wardrobe_care.go:62).
### Notes
- Full field/enum list as documented under GET above.
- `interval_days` must be `>= 0` (care_fields.go:115-117), enforced at 422.

## Route: POST /api/v1/wardrobe/items/{id}/wash

### Request
- Decoder: `washBody` (wardrobe_care.go:110-113), strict decode.
  - `washed_at`: string, optional RFC3339 timestamp — defaults to `time.Now().UTC()` if omitted/empty.
  - `notes`: string, optional (empty → stored as `null`, not `""` — `stringPtr` helper converts `""` to `nil`, care.go/service.go `SetNillableNotes`).
### Response (success)
```json
{
  "id": "d4d4d4d4-0000-4000-8000-000000000003",
  "created_at": "2026-02-01T10:00:00Z",
  "updated_at": "2026-02-01T10:00:00Z",
  "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
  "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
  "wardrobe_care_id": "b1c2d3e4-0001-4a00-8000-000000000001",
  "washed_at": "2026-02-01T10:00:00Z",
  "notes": "Cold wash, no dryer"
}
```
- Status: 201
### Failure modes
```json
{ "error": "caresvc: care row required before logging a wash" }
```
- 400: bad `id` UUID, malformed JSON / unknown field, bad `washed_at` RFC3339 parse.
- 401/403: not owner.
- 422: no care row exists yet for the item (a care row must be `PUT` first — there is no auto-create on first wash), or other tx/db error.
### Owner/member/public behavior
Owner-only.
### Notes
- **Append-only, DB-enforced**: schema comment (wardrobe_care.go schema, care.go:47-50 doc) states a Phase 7 migration trigger rejects UPDATE/DELETE on `wardrobe_wash_events` rows. This is a genuine DB-layer guarantee, not just an API convention — confirmed **resolved/by-design**.
- The same transaction increments `WardrobeCare.times_washed` and sets `last_washed_at` — a wash log always mutates the parent care row's counters as a side effect.
- `notes` is nullable on read (`null` when never set).

## Route: GET /api/v1/wardrobe/items/{id}/wash

### Request
- Path param: `id`. No pagination query param is read by the handler — the service call is hardcoded to `limit=100` (wardrobe_care.go:169); a caller cannot request more or fewer.
### Response (success)
```json
{
  "events": [
    {
      "id": "d4d4d4d4-0000-4000-8000-000000000003",
      "created_at": "2026-02-01T10:00:00Z",
      "updated_at": "2026-02-01T10:00:00Z",
      "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
      "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
      "wardrobe_care_id": "b1c2d3e4-0001-4a00-8000-000000000001",
      "washed_at": "2026-02-01T10:00:00Z",
      "notes": "Cold wash, no dryer"
    }
  ]
}
```
- Status: 200. Envelope is `{"events": [...]}`, ordered newest-first (`ent.Desc(FieldWashedAt)`, caresvc/service.go:227).
### Failure modes
- 400: bad `id`.
- 422: db/service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
- No cursor/pagination — fixed cap of 100 rows server-side (service.go:247-249 clamps any bad limit to 100, but the handler never lets the client set it at all).

## Route: POST /api/v1/wardrobe/items/{id}/damage-notes

### Request
- Decoder: `damageNoteBody` (wardrobe_care.go:177-180), strict decode.
  - `note`: string, **required** — service rejects empty at 422 ("note text required").
  - `noted_at`: string, optional RFC3339; defaults to now.
### Response (success)
```json
{
  "id": "e5e5e5e5-0000-4000-8000-000000000004",
  "created_at": "2026-02-10T08:30:00Z",
  "updated_at": "2026-02-10T08:30:00Z",
  "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
  "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
  "note": "Small tear on left cuff, pre-existing",
  "noted_at": "2026-02-10T08:30:00Z"
}
```
- Status: 201
### Failure modes
```json
{ "error": "caresvc: note text required" }
```
- 400: bad `id`, malformed JSON / unknown field, bad `noted_at` parse.
- 401/403: not owner.
- 422: empty `note`, or other tx/db error.
### Owner/member/public behavior
Owner-only.
### Notes
- **Append-only by omission, not enforcement**: there is no PUT/DELETE route for damage notes at all (confirmed by the full live route list) — "correction" can only happen by posting a new note; no DB trigger like wash events, simply no mutate/delete endpoint exists.
- `note` max length 2000 chars at the schema level (no handler-level length check — an over-length value will fail at the DB layer, surfacing as a generic 422).

## Route: GET /api/v1/wardrobe/items/{id}/damage-notes

### Request
- Path param `id`. Fixed server-side limit of 50 (wardrobe_care.go:238), not client-settable, same pattern as wash events.
### Response (success)
```json
{
  "notes": [
    {
      "id": "e5e5e5e5-0000-4000-8000-000000000004",
      "created_at": "2026-02-10T08:30:00Z",
      "updated_at": "2026-02-10T08:30:00Z",
      "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
      "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
      "note": "Small tear on left cuff, pre-existing",
      "noted_at": "2026-02-10T08:30:00Z"
    }
  ]
}
```
- Status: 200, ordered newest-first.
### Failure modes
- 400: bad `id`. 422: db/service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
Same fixed-cap pagination caveat as wash events (no cursor).

## Route: GET /api/v1/wardrobe/care/search

### Request
- Query params (all optional, exact match filters, ANDed): `wash_temp`, `wash_process`, `bleach`, `dry`, `iron`, `professional_care` (wardrobe_care.go:253-260). No `symbol_standard` filter exposed.
### Response (success)
```json
{ "item_ids": ["c9c9c9c9-0000-4000-8000-000000000002", "f6f6f6f6-0000-4000-8000-000000000005"] }
```
- Status: 200. Returns bare item ID list — **no item card data**, callers needing names/photos must hydrate per item.
### Failure modes
- 422: db/service error. No 400 path — unrecognized query values simply produce zero matches (no server-side enum validation on this read path, unlike PUT care), so an invalid `wash_temp` value silently returns an empty `item_ids` array rather than an error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
- This endpoint backs Phase 5 saved views ("everything I can machine wash at 30°"), per the doc comment (wardrobe_care.go:246-248).

## Capability blockers

- **resolved**: owner enforcement (`requireWardrobeOwner`) correctly reads the active-group role via `services.UseGroupRoleCtx`, not the legacy global `IsOwner` flag (auth.go:24-38). Verified current for every PUT/POST route in this capability.
- **resolved**: wash events are genuinely append-only at the DB trigger layer (caresvc/service.go:132-136 doc comment); damage notes are append-only by the simple absence of any mutate/delete route.
- **deferred-out-of-scope**: no way to *clear* an already-set care enum back to unset via PUT — only "leave unchanged" (empty string) or "set to a new value" are possible. Not a blocker for Phase 0-4 UI (forms can simply not expose a clear action), but worth a backend follow-up ticket if product ever needs a "clear my care instructions" action.
- **blocked (needs verification)**: none of the care/wash/damage handlers check whether the referenced item itself is soft-deleted (`itemsvc` active-item state). A client could log wash/damage notes against a soft-deleted item's ID with no distinct error. The historical `WARDROBE_RECOVERY_PLAN.md` 18-site soft-delete-filter audit does **not** explicitly name care/wash/damage in its affected list, so this is a new observation from this freeze, not a re-confirmation of a prior finding — recommend a backend follow-up to confirm this is intentional (append-only history should probably still be viewable for deleted items) rather than an oversight.
- **could not verify**: whether `docs/wardrobe/KNOWN-FAILURES.md` / `KNOWN-FAILURES-FIX-PLAN.md` list any care/wash/damage-specific Chromium failures — those docs' listed failures (A1-A10, B1-B3, C1-C2) are about trips/suggestions/import/RBAC/first-item flows, none reference care/wash/damage specifically, so there is nothing stale to reconcile for this capability.
