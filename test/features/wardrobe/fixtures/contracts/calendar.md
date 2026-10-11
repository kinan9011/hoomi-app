# Wardrobe Contract — Calendar / Plans (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_calendar.go` (full), `backend/service/calendarsvc/dto.go` (types), `backend/service/calendarsvc/service.go` (errors + `computeDayStates`/`futureStates` state-labeling logic, read in full for the relevant sections).

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/calendar | `WardrobeCalendar.GetMonth` (wardrobe_calendar.go:34) | any authenticated group member | **no** | 200 | 400, 422 |
| POST | /api/v1/wardrobe/plans | `WardrobeCalendar.CreatePlan` (wardrobe_calendar.go:57) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| PUT | /api/v1/wardrobe/plans/{id} | `WardrobeCalendar.UpdatePlan` (wardrobe_calendar.go:89) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |
| DELETE | /api/v1/wardrobe/plans/{id} | `WardrobeCalendar.DeletePlan` (wardrobe_calendar.go:132) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |

All 4 routes are live-not-declared in `module.json`. `requireWardrobeOwner` confirmed active-group-role-based/resolved. This capability correctly uses `validate.NewRequestError` throughout — no error-wrapping bugs found (unlike Search/Saved-Views).

## Route: GET /api/v1/wardrobe/calendar

### Request
Query param `month` (optional, `YYYY-MM` format — bad format → 400). Defaults to the current UTC month if omitted.
### Response (success)
```json
{
  "month": "2026-08",
  "coverage": {
    "worn_at_least_once": 38, "never_worn": 4, "days_since_first_log": 210,
    "wears_last_30_days": 27, "gaps_in_last_90": 3, "stale": false, "logged_fraction": 0.83
  },
  "days": [
    {
      "date": "2026-08-04",
      "plans": [
        { "id": "hh000001-0000-4000-8000-000000000001", "look_id": "dd000001-0000-4000-8000-000000000001", "look_name": "Casual Friday", "note": "team offsite", "created_at": "2026-07-20T10:00:00Z" }
      ],
      "actuals": [
        { "event_id": "cc000001-0000-4000-8000-000000000001", "profile_id": "66666666-0000-4000-8000-000000000001", "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "item_name": "Navy wool blazer", "item_type": "clothing", "kind": "manual" }
      ],
      "plan_states": [
        { "plan_id": "hh000001-0000-4000-8000-000000000001", "state": "matched" }
      ]
    }
  ]
}
```
- Status: 200. `days` covers every day of the requested month (`DayCell`, calendarsvc/dto.go:23-28).
### Failure modes
- 400: bad `month` format.
- 422: service error.
### Owner/member/public behavior
Read-only, any authenticated group member (doc comment: "Members read").
### Notes
- **`plan_states[].state` enum, confirmed by direct read of `computeDayStates`/`futureStates` (calendarsvc/service.go:22-25,296-333,335-341)**: `matched`, `different`, `not_logged`, and — critically — **an empty string `""` for any plan on a future date** (`futureStates` builds `PlanState{PlanID: p.ID}` with `State` left at its Go zero value, never set). The client **must** treat a missing/empty `state` as "not yet due" / "future plan", distinct from `not_logged` (which specifically means "past day, plan existed, but zero wear events were logged that day at all"). Do not render an empty state the same as "not logged" in the UI — they mean different things (future vs. past-with-no-data).
  - `not_logged`: the day has zero actual wear events at all (calendarsvc/service.go:305-308).
  - `different`: actuals exist but don't cover the full planned item set for that look, or the plan's look items couldn't be loaded (service.go:310-322).
  - `matched`: every planned item for the look was actually worn that day (service.go:323-327).
- `actuals[].kind` mirrors the Wear capability's `WearEvent.Kind` (`manual`, `passive`, `correction` — see `wear.md`).
- Date fields: `date` is date-only `YYYY-MM-DD` (not RFC3339) — a distinct convention from `plans[].created_at`, which **is** RFC3339. Two different date conventions coexist in the same response; do not use one parser for both.
- `coverage` is the shared `statsvc.Coverage` struct, identical shape to the one in `GET /wardrobe/dashboard/cost-per-wear` (see `wear.md`) and in Reports (below) — a genuinely reused cross-capability DTO, safe to model once in Dart and share.

## Route: POST /api/v1/wardrobe/plans

### Request
`planBody` (wardrobe_calendar.go:152-157), strict decode:
- `look_id`: nullable UUID — **effectively required** for a meaningful plan (an omitted/nil `look_id` becomes `uuid.Nil` via `derefUUID`, which will almost certainly fail `calendarsvc.CreatePlan`'s validation as "look not in group" or similar — not independently confirmed as a distinct message, but functionally required).
- `planned_on`: **required** string, accepts either `YYYY-MM-DD` **or** RFC3339 (`parsePlanDate`, wardrobe_calendar.go:159-172 tries date-only first, then RFC3339) — empty or unparseable in both formats → 400 "planned_on must be YYYY-MM-DD or RFC3339". **This is the one place in the whole Wardrobe API confirmed to accept two different date formats for the same field** — flag as a deliberate flexibility, not an inconsistency to "fix" client-side; the Dart request encoder may pick either format when sending, but should prefer `YYYY-MM-DD` for consistency with the rest of the date-only fields elsewhere in the API.
- `note`: optional string.
### Response (success)
`PlanEntry` shape (calendarsvc/dto.go:33-39): `{id, look_id, look_name, note, created_at}`, status 201.
### Failure modes
```json
{ "error": "calendarsvc: look not in active group" }
```
- 400: malformed JSON/unknown field, bad `planned_on` format.
- 401/403: not owner.
- 422: `calendarsvc.ErrLookNotInGroup` (the referenced look doesn't belong to the active group), or any other service error — **both currently map to the same 422 status** (wardrobe_calendar.go:78-83 has an explicit `if err == calendarsvc.ErrLookNotInGroup` branch, but it returns the exact same `validate.NewRequestError(err, http.StatusUnprocessableEntity)` as the generic fallback — the branch exists but doesn't currently change behavior; only the error message text differs).
### Owner/member/public behavior
Owner-only.

## Route: PUT /api/v1/wardrobe/plans/{id}

### Request
Same `planBody`, genuinely **partial-patch**: `look_id` only changes if present (nullable pointer forwarded as-is), `planned_on` only changes if non-empty, `note` uses a dedicated `NoteSet` internal flag (`json:"-"`, wardrobe_calendar.go:156) — **note this flag is never actually set from the wire body** (`json:"-"` means it can never be populated by decode, and the handler never sets it manually either, e.g. `body.NoteSet = true` is absent from `UpdatePlan`) — so `SetNote` is **always false** in the constructed `UpdatePlanInput` regardless of whether the client sent a `note` field. **This means `note` can currently never be updated via PUT** — a confirmed, real gap (see blockers).
### Response (success)
Updated `PlanEntry`, status 200.
### Failure modes
- 400: bad `id`, malformed JSON, bad `planned_on` format.
- 401/403: not owner.
- 404: `calendarsvc.ErrPlanNotFound` — correctly mapped.
- 422: `calendarsvc.ErrLookNotInGroup` or other error (same "branch exists but same status" pattern as POST).
### Owner/member/public behavior
Owner-only.

## Route: DELETE /api/v1/wardrobe/plans/{id}

### Request
Path param `id`. No body.
### Response (success)
```json
{ "deleted": true, "id": "hh000001-0000-4000-8000-000000000001" }
```
- Status: 200 (not 204).
### Failure modes
- 400: bad `id`.
- 401/403: not owner.
- 404: `calendarsvc.ErrPlanNotFound` — correctly mapped.
- 422: other error.
### Owner/member/public behavior
Owner-only. Doc comment on the service confirms **hard delete** for plans specifically ("Cancel a scheduled look (hard delete; no triggers on this table)" — from `module.json`'s own endpoint description, cross-referenced against the plan doc's route table) — unlike almost everything else in Wardrobe, a cancelled calendar plan is genuinely gone, not soft-deleted/append-only. This is a deliberate, documented exception; do not treat plan cancellation with the same "preserve history" caution as item/lifecycle deletes.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current for all 3 owner-gated routes; error handling correctly uses `validate.NewRequestError` throughout (no `httpErr`-style bug here).
- **blocked**: `PUT /plans/{id}` can **never** update a plan's `note` field — `planBody.NoteSet` is declared `json:"-"` (so the wire body can't set it) and the handler never sets it manually either, so `UpdatePlanInput.SetNote` is always `false`. File a backend follow-up before promising a "edit plan note" UI action; until fixed, the Flutter client should either hide that field on edit or expect it to silently no-op.
- **deferred-out-of-scope**: `ErrLookNotInGroup` is explicitly branched in both `CreatePlan` and `UpdatePlan` but currently produces the exact same status/response shape as the generic error path — harmless today (both are 422), but if the backend later wants to distinguish this case with a different status, the branch is already half-wired.
- **could not verify**: the exact validation behavior when `look_id` is omitted/nil on `CreatePlan` (whether it's a distinct clear error message or just falls into the generic `ErrLookNotInGroup`/other-error 422) — not independently confirmed against the `CreatePlan` service body in this pass.
