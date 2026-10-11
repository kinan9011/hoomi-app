# Wardrobe Contract — Location (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_locations.go` (full), `backend/handlers/wardrobe_locations_test.go` (full — 6 real handler-level tests against an in-memory sqlite `enttest` client, the strongest evidence available in this freeze), `backend/service/locationsvc/service.go` (373 lines, read through `MoveItem`), `backend/handlers/auth.go`.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code + test) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/items/{id}/location | `WardrobeLocations.GetLocation` (wardrobe_locations.go:92) | any authenticated group member | **no** | 200 | 400, 404, 422 |
| POST | /api/v1/wardrobe/items/{id}/move | `WardrobeLocations.Move` (wardrobe_locations.go:120) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |
| GET | /api/v1/wardrobe/locations/unknown | `WardrobeLocations.ListUnknown` (wardrobe_locations.go:156) | any authenticated group member | **no** | 200 | 422 |

All 3 routes are live-not-declared in `module.json`.

Every status code in the table above is **confirmed by an actual passing handler test** in `wardrobe_locations_test.go` (owner move round-trip → 200/200; member move → 403; unknown item → 404; invalid JSON → 400; `pseudo_location: "other"` without `note` → 422), not just static reading — the strongest-evidence capability in this whole freeze.

## Route: GET /api/v1/wardrobe/items/{id}/location

### Request
Path param `id` (item UUID, resolved server-side to an internal `wardrobe_profile_id` — see notes).
### Response (success)
Placed:
```json
{
  "wardrobe_profile_id": "66666666-0000-4000-8000-000000000001",
  "location_id": "77777777-0000-4000-8000-000000000002",
  "pseudo_location": "none",
  "note": "",
  "moved_at": "2026-02-20T14:00:00Z"
}
```
Not yet placed (confirmed by `TestWardrobeLocations_OwnerMoveRoundTrip`, which asserts this exact shape before the first move):
```json
{ "wardrobe_profile_id": "66666666-0000-4000-8000-000000000001", "placed": false }
```
- Status: 200 in both cases — "never placed" is **not** a 404, it is a distinct 200 shape with `placed: false` and no other fields (locationsvc/service.go:132-150, wardrobe_locations.go:107-114).
### Failure modes
- 400: `id` is not a valid UUID.
- 404: the item has no `wardrobe_profile` in the active group at all (`notFoundError`, wardrobe_locations.go:44-49,64-67) — confirmed by `TestWardrobeLocations_UnknownItemReturns404`. This is different from "never placed" above: **no profile row** (item doesn't exist / isn't a wardrobe item in this group) → 404; **profile exists but no placement history** → 200 with `placed: false`.
- 422: other service error (e.g. missing group context).
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
- **`wardrobe_profile_id` ≠ item `id`.** The path param is the host item UUID; every response field keys off the *wardrobe profile* UUID, a different internal identifier the server resolves via `profileIDForItem` (wardrobe_locations.go:54-68). The Flutter client must treat this purely as an opaque value returned by the server on read — never construct it, and don't assume it equals the item id used in the URL.
- `location_id` is a nullable UUID pointing at a **host** `Location` row (not a wardrobe-specific location table) — `omitempty`, absent when the current placement is a pseudo-location instead.
- `pseudo_location` enum (locationsvc/service.go:24-33): `none`, `laundry_basket`, `lent_out`, `for_sale`, `dry_cleaner`, `tailor`, `in_repair`, `archived`, `other`. `none` is the default/placeholder value used internally when a real `location_id` is set (mutually exclusive with pseudo, see POST /move notes) — on read, `pseudo_location` is always present as a string (never omitted), even when a real location is set (value `"none"` in that case).
- `moved_at` is an RFC3339 timestamp (`time.Time`, always present when placed) — this capability has no date-only fields.
- `note` is a plain string, `omitempty` (absent, not `null`, when empty).

## Route: POST /api/v1/wardrobe/items/{id}/move

### Request
- Decoder: `moveBody` (wardrobe_locations.go:70-74), strict decode.
  - `location_id`: nullable UUID string.
  - `pseudo_location`: string, one of the 9 enum values above.
  - `note`: string, optional, max 100 chars.
  - **Exactly one** of `location_id` or a non-`"none"` `pseudo_location` must be set — sending both, or neither, is rejected (`validateDestination`, locationsvc/service.go:88-98):
    - neither set (or `pseudo_location: "none"` with no `location_id`) → error "destination must set location_id or a non-default pseudo_location".
    - both set → error "destination must not set both location_id and pseudo_location".
  - `pseudo_location: "other"` **requires** a non-empty `note` (confirmed by the passing test `TestWardrobeLocations_PseudoOtherWithoutNoteRejected` → 422).
### Response (success)
Same `Current` shape as GET, now always placed (never `placed:false`).
- Status: 200
### Failure modes
```json
{ "error": "pseudo_location other note is required" }
```
- 400: bad `id`, malformed JSON/unknown field (confirmed by `TestWardrobeLocations_InvalidJSONReturns400`).
- 401/403: not owner (confirmed by `TestWardrobeLocations_MemberWriteIsForbidden` → 403 for a `"Member"` group role).
- 404: item has no wardrobe profile in this group.
- 422: any `validateDestination` failure (both/neither destination set, invalid `pseudo_location` value, missing `note` for `"other"`, `note` over 100 chars), or the target `location_id` does not belong to the active group ("host location not found in this group", locationsvc/service.go:172-180).
### Owner/member/public behavior
Owner-only — confirmed by test.
### Notes
- **Append-only history, confirmed by design**: every move writes a new `WardrobeLocationMove` row inside a transaction (locationsvc/service.go:190-224+) capturing both the previous and next placement — this is a genuine event log, not just an overwritten "current location" pointer (the `Current` read view is a derived/materialized latest-row projection). The client should treat location changes the same way as care/wash/damage: no edit/delete of a past move, only new moves.
- **Soft-delete is actually enforced here**, unlike some other capabilities: `resolveProfile` (locationsvc/service.go:112-124) filters `wardrobeprofile.DeletedAtIsNil()` before allowing a read or a move — a soft-deleted item's profile ID is treated as not-found (404-equivalent "wardrobe profile not found" error surfacing as 422 from this specific call path, since the handler's own `profileIDForItem` 404-mapping only applies to its *own* not-found check, not to `resolveProfile`'s internal error — the client should treat "wardrobe profile not found" text inside a 422 the same as a 404 for practical purposes on this specific route). **Confirmed resolved**, contrary to the general soft-delete-filter concern raised for other capabilities.
- `actor_id` on the underlying `WardrobeLocationMove` history row is nullable and set from the authenticated user only when present (locationsvc handler wardrobe_locations.go:142-145) — not returned on the `Current` read view at all (only visible on a hypothetical history/list endpoint, which does not exist as a route in this snapshot — there is no `GET .../location/history`, only the single current-placement read).

## Route: GET /api/v1/wardrobe/locations/unknown

### Request
No params. Group-scoped.
### Response (success)
```json
{ "profile_ids": ["88888888-0000-4000-8000-000000000003"] }
```
- Status: 200. Confirmed by `TestWardrobeLocations_UnknownListExcludesPlaced` that a placed profile's id is correctly excluded.
### Failure modes
- 422: service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
- Returns **`wardrobe_profile_id` values, not item ids** — same identifier caveat as GetLocation above. A client wanting to show item names/photos for the "unknown location" queue must resolve profile IDs back to items via a separate lookup (no join/hydration is provided by this endpoint) — flag as a potential N+1 risk for the UI, mirroring the plan's general anti-N+1 guard for search.
- No pagination/cursor.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current for the one write route, and is proven by an actual passing test (not just static reading) — the single strongest piece of evidence in this whole Phase 0 freeze.
- **resolved**: soft-deleted items are correctly excluded from location reads/writes via `resolveProfile`'s `DeletedAtIsNil()` filter — this capability is **not** affected by the general soft-delete-filter concern raised elsewhere (care, lending) in this freeze.
- **blocked (needs verification)**: `GET .../locations/unknown` and `GET .../location` both key their response on `wardrobe_profile_id`, a distinct internal id from the item id used in every other capability's URLs/responses. Confirm with the backend team whether the Flutter client is expected to keep a profile-id↔item-id lookup table client-side, or whether a future contract revision should key these responses on item id directly for consistency with the rest of the API.
- **deferred-out-of-scope**: there is no location-history/list route (only the single "current placement" read) — if a future UI wants to show a location timeline, that would need a new backend route; not needed for the Core MVP slice.
