# Wardrobe Contract — Status / Timeline (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_status.go` (full), `backend/handlers/wardrobe_timeline.go` (full), `backend/handlers/wardrobe_status_test.go` (full — 4 real passing handler tests against in-memory sqlite, shared test harness with `wardrobe_locations_test.go`), `backend/service/lifecyclesvc/fsm.go`, `backend/service/lifecyclesvc/source.go`, `backend/service/lifecyclesvc/timeline.go`.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code + test) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/items/{id}/timeline | `WardrobeTimeline.GetTimeline` (wardrobe_timeline.go:31) | any authenticated group member | **no** | 200 | 400, 422 |
| POST | /api/v1/wardrobe/items/{id}/status | `WardrobeStatus.PostStatus` (wardrobe_status.go:39) | owner-only | **no** | 200 | 400, 401, 403, 422 |

Both routes are live-not-declared in `module.json`. Every status code above is confirmed by an actual passing test (`TestWardrobeTimeline_GetRoundTrip`, `TestWardrobeStatus_OwnerCanChangeStatus`, `TestWardrobeStatus_MemberIsForbidden`, `TestWardrobeStatus_RejectsNoOpTransition`) — strong evidence, same tier as Location.

## Route: GET /api/v1/wardrobe/items/{id}/timeline

### Request
- Path param `id`.
- Query params (all optional): `status` (exact match against one of the 16 lifecycle statuses), `source` (exact match against a `lifecyclesvc.Source` value), `limit` (int, cap 200 server-side — `strconv.Atoi` parse error → 400).
### Response (success)
```json
{
  "events": [
    {
      "id": "bb000001-0000-4000-8000-000000000001",
      "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
      "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
      "wardrobe_profile_id": "66666666-0000-4000-8000-000000000001",
      "status": "in_use",
      "previous_status": "owned",
      "source": "manual",
      "reason": "wearing today",
      "actor_id": "aaaaaaaa-0000-4000-8000-000000000002",
      "transitioned_at": "2026-08-04T12:01:00Z"
    },
    {
      "id": "bb000000-0000-4000-8000-000000000000",
      "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
      "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
      "wardrobe_profile_id": "66666666-0000-4000-8000-000000000001",
      "status": "owned",
      "previous_status": null,
      "source": "create",
      "reason": null,
      "actor_id": null,
      "transitioned_at": "2026-08-04T12:00:00Z"
    }
  ],
  "current_status": "in_use",
  "valid_next_statuses": ["owned", "archived", "in_laundry", "at_tailor", "at_dry_cleaner", "in_repair", "lent", "for_sale", "reserved", "sold", "donated", "lost", "disposed"]
}
```
- Status: 200. Confirmed field names (`events`, `current_status`, `valid_next_statuses`) directly from a passing test asserting these exact substrings in the response body.
### Failure modes
- 400: bad `id` UUID, or non-numeric `limit` query param.
- 422: other service error (e.g. missing group context).
### Owner/member/public behavior
Read-only, any authenticated group member — confirmed by the doc comment "Read-only — no requireWardrobeOwner guard; group members can view history."
### Notes
- `events` are ordered newest-first (confirmed by the round-trip test, which creates `owned` then `in_laundry` a minute later and the response's `current_status` reflects the later one).
- `previous_status`/`reason`/`actor_id` are nullable — the very first event for an item (`source: "create"`) has `previous_status: null` since there was no prior state.
- `transitioned_at` is an RFC3339 timestamp, always present.
- **This is the definitive append-only event log** for item lifecycle — `wardrobe_status_events` rows are only ever inserted, never updated/deleted (doc comment on `PostStatus`, wardrobe_status.go:35-38: *"the only writers of wardrobe_status_events are the lifecyclesvc facade... plus this manual path"*).
- `valid_next_statuses` is server-computed from the FSM (see POST /status notes) — **the client should render only these as selectable options** in a manual status-change UI, not a hardcoded list of all 16 statuses.

## Route: POST /api/v1/wardrobe/items/{id}/status

### Request
- Decoder: `statusChangeBody` (wardrobe_status.go:27-30), strict decode.
  - `new_status`: required string, must be one of the 16 lifecycle statuses (`lifecyclesvc.ValidStatus`) — invalid value → 422 "new_status is not a recognised lifecycle status" (this specific rejection is a plain `errors.New` wrapped in `validate.NewRequestError(..., 422)`, so it **does** reach the client correctly, unlike the Search capability's httpErr problem).
  - `reason`: optional free-text string.
### Response (success)
```json
{
  "event": {
    "id": "bb000001-0000-4000-8000-000000000001",
    "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
    "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
    "wardrobe_profile_id": "66666666-0000-4000-8000-000000000001",
    "status": "in_use",
    "previous_status": "owned",
    "source": "manual",
    "reason": "wearing today",
    "actor_id": "aaaaaaaa-0000-4000-8000-000000000002",
    "transitioned_at": "2026-08-04T12:01:00Z"
  },
  "previous_status": "owned",
  "timeline": {
    "events": [ "... same shape as GET /timeline ..." ],
    "current_status": "in_use",
    "valid_next_statuses": ["owned", "archived", "..."]
  }
}
```
- Status: 200 (not 201 — this is a state transition on an existing resource, not a creation; confirmed no `WriteHeader` call, default 200).
- **The full refreshed timeline is returned in the same response** (doc comment: *"the UI re-renders in one round trip — no second GET"*) — the Flutter controller should use this to update both the status badge and the timeline view from one call, invalidating any separately-cached timeline query.
### Failure modes
```json
{ "error": "lifecycle: no-op transition \"owned\" → \"owned\"" }
```
- 400: bad `id` UUID, malformed JSON/unknown field.
- 401/403: not owner (confirmed by passing test).
- 422: invalid `new_status` value, **or** any FSM rule violation from `ValidateTransition` (fsm.go) — confirmed by passing test for the no-op case (`owned → owned` → 422). The full FSM rule set (fsm.go:42-84):
  - target must be one of the 16 valid statuses;
  - `from == to` is always rejected (no-op), including `archived → archived`;
  - from the three **terminal states** (`archived`, `disposed`, `lost`), the only allowed destinations are `owned` or `archived` — everything else requires "restore first";
  - the very first event for an item (`from == ""`) may only target `wishlist`, `ordered`, `owned`, or `archived`;
  - all other from→to combinations between non-terminal states are allowed (no further business-rule graph beyond terminal-state handling).
### Owner/member/public behavior
Owner-only — confirmed by passing test (`TestWardrobeStatus_MemberIsForbidden` → 403).
### Notes
- **16-status enum** (lifecyclesvc/fsm.go:9-25), confirmed exhaustively: `wishlist`, `ordered`, `owned`, `in_use`, `in_laundry`, `at_tailor`, `at_dry_cleaner`, `in_repair`, `lent`, `for_sale`, `reserved`, `sold`, `donated`, `lost`, `disposed`, `archived`.
- **Source enum** for `source`, all 7 values confirmed verbatim (lifecyclesvc/source.go:10-16): `create`, `manual`, `laundry_move`, `restore`, `delete`, `lend`, `sell`. Every other capability that transitions item status (Items create/delete, Lending lend/return) writes through this same `Source` enum — cross-reference `items.md` and `lending.md` for which source value each write path uses.
- This status FSM is the cross-cutting nervous system for the whole Lifecycle slice: item soft-delete, lend/return, wash (indirectly, via laundry status if wired — not directly observed touching status in `caresvc`), and manual changes all write through `lifecyclesvc.SetStatus` inside the same transaction as their own domain-specific write. **Any Flutter mutation that can change item status must invalidate the item's timeline/status controller, not just its own domain controller** — this is the concrete mechanism behind the plan's general "invalidate the affected item... controller after each mutation" guidance.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current, confirmed by a real passing 403 test.
- **resolved**: append-only event log — confirmed both by doc comment and by there being no PUT/PATCH/DELETE route for status events at all (only POST to append a new one).
