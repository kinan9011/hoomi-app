# Wardrobe Contract — Rules (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_rule.go` (full), `backend/service/rulesvc/service.go` (full through validation), `backend/service/looksvc/rules.go` (the `RuleKind`/`SubjectKind`/`TargetKind`/`Severity` enums — shared vocabulary between `rulesvc` CRUD and the `looksvc` evaluator).

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/rules | `WardrobeRule.CreateRule` (wardrobe_rule.go:51) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/rules | `WardrobeRule.ListRules` (wardrobe_rule.go:149) | any authenticated group member | **no** | 200 | 422 |
| PUT | /api/v1/wardrobe/rules/{id} | `WardrobeRule.UpdateRule` (wardrobe_rule.go:82) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |
| DELETE | /api/v1/wardrobe/rules/{id} | `WardrobeRule.DeleteRule` (wardrobe_rule.go:120) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |
| GET | /api/v1/wardrobe/items/{id}/rules | `WardrobeRule.ListRulesForItem` (wardrobe_rule.go:163) | any authenticated group member | **no** | 200 | 400, 422 |

All 5 routes are live-not-declared in `module.json`. `requireWardrobeOwner` confirmed active-group-role-based/resolved.

## Route: POST /api/v1/wardrobe/rules

### Request
`ruleBody` (wardrobe_rule.go:27-36), strict decode:
```json
{
  "kind": "clashes_with",
  "subject_kind": "category",
  "subject_value": "formal",
  "target_kind": "category",
  "target_value": "activewear",
  "severity": "block",
  "reason": "Formal and activewear pieces don't pair",
  "enabled": true
}
```
- `kind`, `subject_kind`, `subject_value`, `target_kind`, `target_value`, `severity`, `reason`: all **required non-empty** (rulesvc/service.go:196-205, "reason required" / "subject_value required" / "target_value required" / "enum fields required").
- `enabled`: nullable bool.
### Response (success)
Full ent-generated `WardrobeOutfitRule` row (snake_case, unlike Looks — this capability's response uses standard ent JSON tags):
```json
{
  "id": "ee000001-0000-4000-8000-000000000001",
  "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
  "kind": "clashes_with",
  "subject_kind": "category",
  "subject_value": "formal",
  "target_kind": "category",
  "target_value": "activewear",
  "severity": "block",
  "reason": "Formal and activewear pieces don't pair",
  "enabled": true
}
```
- Status: 201
### Failure modes
```json
{ "error": "rulesvc: reason required" }
```
- 400: malformed JSON/unknown field.
- 401/403: not owner.
- 422: any missing-required-field validation error, or invalid enum value (see notes — enum validation was not independently confirmed to reject unknown strings; only presence/non-empty was confirmed in `validateRule`).
### Owner/member/public behavior
Owner-only.
### Notes
- **`kind` enum, confirmed (looksvc/rules.go:14-18)**: `excludes`, `requires`, `clashes_with`, `restricted_to`. (The doc comment on the type claims "The 5-value enum" but only 4 constants are actually declared — **flag this as a minor doc/code mismatch**, not a functional issue; do not hardcode a 5th value without re-verifying against the DB CHECK constraint / ent schema directly.)
- **`subject_kind` enum, confirmed (looksvc/rules.go:29-35)**: `item`, `category`, `subcategory`, `colour`, `season`, `formality`, `care_class`.
- **`target_kind` enum, confirmed exhaustively from the ent schema (`backend/schema/wardrobe_outfit_rule.go:32-34`)**: `item`, `category`, `colour`, `season`, `formality`, `care_class`, `any` — **note this is NOT identical to `subject_kind`**: `target_kind` has `any` but lacks `subcategory`, while `subject_kind` has `subcategory` but lacks `any`. Model these as two distinct Dart enums, not one shared type, despite both being declared as separate Go types (`SubjectKind`/`TargetKind`) with overlapping-but-different value sets.
- **`severity` enum, confirmed (looksvc/rules.go:37-41)**: `warning`, `block`. `block` severity findings block a look save unless `force_save=true` (see `looks.md`).
- **British spelling**: `colour` (not `color`) is the confirmed wire value for the colour subject kind — do not "correct" this to American spelling in the Dart enum, it must match the backend exactly.
- Whether an *invalid* (non-empty but unrecognized) enum string is rejected server-side, or silently accepted and only fails later at the ent CHECK-constraint/DB layer, was **not confirmed** — `validateRule` (referenced at rulesvc/service.go:63, body not read in this pass) may only check non-emptiness. Flag as a gap; the Flutter client should still constrain its own pickers to the known-good enum values as defense-in-depth regardless.

## Route: GET /api/v1/wardrobe/rules

### Request
No params — hardcoded `limit=200, offset=0` server-side (wardrobe_rule.go:153), not client-adjustable.
### Response (success)
```json
{ "rules": [ { "...same WardrobeOutfitRule shape as POST response..." } ] }
```
- Status: 200
### Failure modes
422 on service error.
### Owner/member/public behavior
Read-only, any authenticated group member.

## Route: PUT /api/v1/wardrobe/rules/{id}

### Request
Same `ruleBody` as POST — **appears to be full-replacement** (all fields required non-empty per the same `validateRule` call), not a partial patch; there is no nullable-pointer variant for update unlike Looks/SavedViews.
### Response (success)
Updated `WardrobeOutfitRule` row, status 200.
### Failure modes
- 400: bad `id`, malformed JSON.
- 401/403: not owner.
- 404: `rulesvc.ErrRuleNotFound` — correctly mapped (wardrobe_rule.go:108-110).
- 422: validation failure or other error.
### Owner/member/public behavior
Owner-only.

## Route: DELETE /api/v1/wardrobe/rules/{id}

### Request
Path param `id`. No body.
### Response (success)
```json
{ "deleted": true, "id": "ee000001-0000-4000-8000-000000000001" }
```
- Status: 200 (not 204, consistent with Looks' delete, unlike Items/Media).
### Failure modes
- 400: bad `id`.
- 401/403: not owner.
- 404: `rulesvc.ErrRuleNotFound` — correctly mapped.
- 422: other error.
### Owner/member/public behavior
Owner-only.

## Route: GET /api/v1/wardrobe/items/{id}/rules

### Request
Path param `id` (item UUID) — powers the per-item "Rules" tab.
### Response (success)
```json
{ "rules": [ { "...WardrobeOutfitRule rows relevant to this item, exact matching logic (by subject_value/target_value against the item's category/colour/etc.) not independently confirmed in this pass..." } ] }
```
- Status: 200
### Failure modes
- 400: bad `id`.
- 422: service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
The exact matching logic `ListForItem` uses to decide which rules are "for" a given item (rulesvc/service.go:177, body not read in this pass) was not independently confirmed — likely resolves the item's category/colour/season/formality via `looksvc.ItemMetaFromEnt` and matches against `subject_value`/`target_value`, mirroring the evaluator, but this is an inference, not a confirmed read. Flag as **could not fully verify**.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current for all 3 owner-gated routes.
- **resolved**: not-found handling is consistent here (unlike Looks) — both `UpdateRule` and `DeleteRule` correctly map `ErrRuleNotFound` → 404.
- **deferred-out-of-scope**: `kind` enum's doc comment claims 5 values but only 4 are declared — cosmetic doc/code mismatch, does not affect the wire contract; do not invent a 5th value.
- **resolved**: full `target_kind`/`subject_kind` enums confirmed exhaustively from the ent schema — see route notes.
- **could not verify**: whether invalid (but non-empty) enum strings are rejected server-side at request time vs. only at the DB CHECK-constraint layer, and the exact item-matching logic for `ListRulesForItem`. Both would need a direct read of `rulesvc/service.go`'s `validateRule` function body, which was not read in full during this pass (only its call sites and error messages were confirmed).
- **deferred-out-of-scope**: both list routes (`GET /rules`, `GET /items/{id}/rules`) have hardcoded, non-client-adjustable limits — acceptable for the current expected data volume.
