# Wardrobe Contract — Looks (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_look.go` (full), `backend/service/looksvc/dto.go` (full), `backend/service/looksvc/rules.go` (types/enums), `backend/service/looksvc/service.go` (types/errors, `BlockError` at line 513-519).

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/looks | `WardrobeLook.CreateLook` (wardrobe_look.go:65) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/looks | `WardrobeLook.ListLooks` (wardrobe_look.go:214) | any authenticated group member | **no** | 200 | 422 |
| GET | /api/v1/wardrobe/looks/{id} | `WardrobeLook.GetLook` (wardrobe_look.go:195) | any authenticated group member | **no** | 200 | 400, 404, 422 |
| PUT | /api/v1/wardrobe/looks/{id} | `WardrobeLook.UpdateLook` (wardrobe_look.go:114) | owner-only | **no** | 200 | 400, 401, 403, 422 |
| DELETE | /api/v1/wardrobe/looks/{id} | `WardrobeLook.DeleteLook` (wardrobe_look.go:166) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |
| POST | /api/v1/wardrobe/looks/{id}/clone | `WardrobeLook.CloneLook` (wardrobe_look.go:226) | owner-only | **no** | 201 | 400, 401, 403, 404, 422 |
| PUT | /api/v1/wardrobe/looks/{id}/items/{itemID} | `WardrobeLook.SwapLookItem` (wardrobe_look.go:259) | owner-only | **no** | 200 | 400, 401, 403, 422 |
| DELETE | /api/v1/wardrobe/looks/{id}/items/{itemID} | `WardrobeLook.RemoveLookItem` (wardrobe_look.go:305) | owner-only | **no** | 200 | 400, 401, 403, 422 |

All 8 routes are live-not-declared in `module.json`. `requireWardrobeOwner` confirmed active-group-role-based/resolved.

## Route: POST /api/v1/wardrobe/looks

### Request
`lookBody` (wardrobe_look.go:29-40), strict decode:
- `name`: required (trimmed; service rejects empty — "look name required").
- `occasion`, `season`, `weather`, `dress_code`: optional strings, each defaults to a specific fallback if empty: `occasion → "any"`, `season → "all_season"`, `weather → "any"`, `dress_code → "none"` (wardrobe_look.go:84-87 — the same defaulting applies on both create and update).
- `notes`: optional.
- `rating`: int, no range validation observed at the handler layer.
- `cover_photo_meta_id`: nullable UUID (references a Media photo — subject to the Media capability's storage-not-wired caveat).
- `items`: array of `{item_id, role, slot, position, required}` — the initial item set.
- `force_save`: bool — bypasses a **block**-severity rule finding (see failure modes).
### Response (success)
```json
{
  "look": { "id": "dd000001-0000-4000-8000-000000000001" },
  "items": [
    { "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "role": "top", "slot": "torso", "position": 0, "required": true }
  ],
  "warnings": [],
  "blocks": []
}
```
- Status: 201. Note: `SaveResult.Look` is typed `any` in the service (looksvc/dto.go:60) — the exact nested shape of the created look row was **not independently confirmed** in this pass beyond "some representation of the look"; treat as needing re-verification before building a strict Freezed model for this one sub-field (safe to model the rest — `items`/`warnings`/`blocks` — precisely).
### Failure modes
```json
{ "error": "would_be_blocked", "message": "save blocked by rule; pass force_save=true to override", "blocks": [ { "Severity": "block", "RuleID": "ee000001-...", "SubjectSummary": "...", "Explanation": "...", "Forced": false } ] }
```
- 400: malformed JSON/unknown field.
- 401/403: not owner.
- 422, two distinct shapes:
  - **Rule-block shape** (`looksvc.BlockError`, service.go:513-519): when saving would commit at least one `block`-severity rule finding and `force_save` was not `true`. The handler special-cases this via `errors.As` into a **custom JSON body** `{"error": "would_be_blocked", "message": "...", "blocks": [...]}` — note this does **not** go through the standard `validate.RequestError`/field-error envelope at all; it is server.JSON'd directly with its own ad-hoc shape. **The `Finding` struct's JSON field names are PascalCase** (`Severity`, `RuleID`, `SubjectSummary`, `Explanation`, `Forced` — looksvc/dto.go:69-75 has no `json:` tags at all, so Go's default field-name-as-key applies) — this is inconsistent with every other snake_case response in the API and must be modeled as PascalCase keys in the Dart `Finding` type, not snake_case.
  - **Generic shape**: any other service error, standard `{"error": "..."}`.
### Owner/member/public behavior
Owner-only.
### Notes
- Rule evaluation happens **inside** `CreateLook`/`UpdateLook` before commit — the look row and its rule findings (warnings always persisted; blocks persisted only when force-saved) are written atomically.
- **Findings PascalCase quirk applies everywhere `Finding` appears** — also affects `warnings`/`blocks` in the normal 201/200 success body, not just the 422 block body.
- **Enum values, confirmed exhaustively from the ent schema (`backend/schema/wardrobe_look.go:28-45`)** — note these are enforced only as DB CHECK constraints / ent enum types; `looksvc` itself does **no** Go-level whitelist validation of these strings (unlike Items' `validateAttributes`), so an invalid value fails at the DB layer and surfaces as a generic 422, not a friendly field-specific message:
  - `occasion` (13 values incl. default): `casual`, `work`, `formal`, `athletic`, `loungewear`, `outdoor`, `wedding`, `funeral`, `date`, `party`, `travel`, `any` (default).
  - `season` (5): `spring`, `summer`, `autumn`, `winter`, `all_season` (default).
  - `weather` (8): `hot`, `warm`, `mild`, `cool`, `cold`, `rainy`, `snowy`, `any` (default).
  - `dress_code` (9): `business`, `business_casual`, `smart_casual`, `casual`, `black_tie`, `cocktail`, `costume`, `activewear`, `none` (default).
  - `source` (4, server-only — not client-settable via `lookBody`): `manual` (default), `cloned`, `template`, `imported`.
  - `rating`: integer, DB-enforced `0..5` range (schema `Min(0).Max(5)`) — the handler itself does not re-validate this range, so an out-of-range value fails at the DB layer as a generic 422.
  - look-item `role` (7): `top`, `bottom`, `outerwear`, `footwear`, `accessory`, `onesie`, `other`.
  - look-item `slot`: free-text string, max 80 chars, no enum.
  - look-item `available` (bool, not in `lookItemBody` — server-managed only): flips to `false` when the referenced item is marked sold via the Resale capability (out of scope for this freeze) — a look-item can silently become unavailable through a completely different capability's write; the Flutter item-swap UI should treat `available: false` as a signal to prompt a swap, not just display it inertly.
- **Looks are mutable, not append-only** — confirmed by the schema doc comment: *"Look edits are not append-only at the DB layer; the Look itself is a mutable document, but its evaluation history lives in wardrobe_rule_finding (append-only)."* This is a deliberate, documented exception to the append-only pattern used almost everywhere else in Wardrobe — editing a look's name/occasion/items really does overwrite the previous state, only the rule-finding evaluation trail is preserved.

## Route: GET /api/v1/wardrobe/looks

### Request
No params — hardcoded server-side `limit=100, offset=0` (wardrobe_look.go:217); **not client-adjustable** at this snapshot despite the service method accepting limit/offset parameters.
### Response (success)
```json
{ "looks": [ { "...LookDetail or list-row shape, not independently confirmed beyond the envelope key..." } ] }
```
- Status: 200. Envelope key `looks` confirmed; the exact per-row shape (whether it's the full `LookDetail` with items, or a lighter list-card row) was **not independently confirmed** in this pass — `ListLooks` in the service was not read line-by-line. Re-check `looksvc/service.go` around line 266 before finalizing the Dart list-row model; do not assume it matches `LookDetail` (single-look GET) without confirming.
### Failure modes
422 on service error.
### Owner/member/public behavior
Read-only, any authenticated group member.

## Route: GET /api/v1/wardrobe/looks/{id}

### Request
Path param `id`.
### Response (success)
```json
{
  "Look": { "id": "dd000001-0000-4000-8000-000000000001", "name": "Casual Friday" },
  "Items": [ { "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "role": "top", "slot": "torso", "position": 0, "required": true } ]
}
```
- Status: 200. `LookDetail` (service.go:523-526) has **no JSON tags at all** — field names `Look`/`Items` serialize as **PascalCase**, another instance of the same inconsistency noted above. `Look` is `*ent.WardrobeLook` (an ent-generated type — its own JSON tags, if any, are ent's default snake_case per-field convention, unlike the wrapping struct).
### Failure modes
- 400: bad `id`.
- 404: `looksvc.ErrLookNotFound`.
- 422: other error.
### Owner/member/public behavior
Read-only, any authenticated group member.

## Route: PUT /api/v1/wardrobe/looks/{id}

### Request
Same `lookBody` as POST. **`items: null`/omitted leaves the existing item set untouched**; providing `items` (even `[]`) replaces the whole set in one transaction (doc comment, looksvc/dto.go:29-31: *"A nil Items leaves the existing items untouched"*) — this is the same "full replacement only when the section is present" pattern seen in the Items capability's `attributes`/`purchase`.
### Response (success)
Same `SaveResult` shape as POST, status 200 (not 201 — it's an update).
### Failure modes
Same two 422 shapes as POST (rule-block vs. generic). **No explicit 404-for-missing-look was observed on this specific route** — `UpdateLook`'s error handling (wardrobe_look.go:147-157) only special-cases the `BlockError` type; a genuine "look not found" from the service falls to the generic `validate.NewRequestError(err, 422)` branch, **not 404** (unlike `DeleteLook`, which explicitly checks `err == looksvc.ErrLookNotFound` → 404). Flag as an inconsistency vs. Delete/Get.
### Owner/member/public behavior
Owner-only.

## Route: DELETE /api/v1/wardrobe/looks/{id}

### Request
Path param `id`. No body.
### Response (success)
```json
{ "deleted": true, "id": "dd000001-0000-4000-8000-000000000001" }
```
- Status: 200 (not 204 — unlike Items/Media delete, this capability returns a body).
### Failure modes
- 400: bad `id`.
- 401/403: not owner.
- 404: `looksvc.ErrLookNotFound`.
- 422: other error.
### Owner/member/public behavior
Owner-only.

## Route: POST /api/v1/wardrobe/looks/{id}/clone

### Request
Path param `id`. No body.
### Response (success)
```json
{ "NewLookID": "dd000002-0000-4000-8000-000000000002", "Items": [ { "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "role": "top", "slot": "torso", "position": 0, "required": true } ] }
```
- Status: 201. `CloneResult` (looksvc/dto.go:91-95) also has **no JSON tags** — PascalCase `NewLookID`/`Items` again.
### Failure modes
- 400: bad `id`.
- 401/403: not owner.
- 404: `looksvc.ErrLookNotFound`.
- 422: other error.
### Owner/member/public behavior
Owner-only.

## Route: PUT /api/v1/wardrobe/looks/{id}/items/{itemID}

### Request
- Path: `id` = look id, `itemID` = the **old** item id being replaced.
- Body: `lookItemBody` (wardrobe_look.go:42-48) describing the **new** item: `{item_id, role, slot, position, required}` — strict decode.
### Response (success)
```json
{ "swapped": true, "look_id": "dd000001-0000-4000-8000-000000000001", "old_item_id": "c9c9c9c9-...002", "new_item_id": "ff000001-...003" }
```
- Status: 200
### Failure modes
- 400: bad `id`/`itemID`, malformed JSON.
- 401/403: not owner.
- 422: any service error, including "looksvc: old look item not found" (service.go:410) — **note this is 422, not 404**, despite being a not-found-shaped condition; the handler here does not special-case `ErrLookNotFound`-style sentinels for this route the way `GetLook`/`DeleteLook`/`CloneLook` do.
### Owner/member/public behavior
Owner-only.

## Route: DELETE /api/v1/wardrobe/looks/{id}/items/{itemID}

### Request
Path params `id`, `itemID`. No body.
### Response (success)
```json
{ "removed": true, "look_id": "dd000001-0000-4000-8000-000000000001", "item_id": "c9c9c9c9-0000-4000-8000-000000000002" }
```
- Status: 200
### Failure modes
- 400: bad `id`/`itemID`.
- 401/403: not owner.
- 422: any service error, including "looksvc: look item not found" (service.go:318) — again 422, not 404.
### Owner/member/public behavior
Owner-only.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current for all 6 owner-gated routes.
- **blocked (needs verification)**: `LookDetail`, `SaveResult.Look` (`any`), `CloneResult`, and `Finding` all lack `json:` tags and therefore serialize as **PascalCase**, breaking from the snake_case convention used by every other capability in this freeze. Confirm this is intentional (unlikely) or file a backend follow-up; in the meantime, the Dart response models for Looks **must** use PascalCase JSON keys where noted above (`Look`, `Items`, `NewLookID`, `Severity`, `RuleID`, `SubjectSummary`, `Explanation`, `Forced`) while the request-side and most other fields remain snake_case — a genuinely mixed-case contract, not a documentation error.
- **blocked (needs verification)**: not-found conditions are handled inconsistently across this capability's own routes — `GetLook`/`DeleteLook`/`CloneLook` map `ErrLookNotFound` to 404, but `UpdateLook`/`SwapLookItem`/`RemoveLookItem` do not check for not-found sentinels at all and will surface equivalent conditions as generic 422. The Flutter error mapper should not assume 404 semantics uniformly across this capability's write routes.
- **could not verify**: the exact per-row shape of `GET /looks` (list) — whether it matches `LookDetail` or a lighter card shape; re-read `looksvc/service.go` around `ListLooks` (line 266) before finalizing the Dart list model.
- **deferred-out-of-scope**: `GET /looks` has a hardcoded `limit=100, offset=0` with no client-adjustable pagination at this snapshot — acceptable for Phase 4 given wardrobes are unlikely to have 100+ looks soon, but note for future pagination work.
