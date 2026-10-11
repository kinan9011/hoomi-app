# Wardrobe Contract — Items (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_items.go`, `backend/handlers/wardrobe_items_test.go` (auth-only, no item-CRUD handler test exists), `backend/service/itemsvc/service.go` (954 lines, read in full), `backend/handlers/auth.go`, `backend/internal/sys/validate/errors.go` + `backend/internal/web/mid/errors.go` (host, at `/home/kinan/Other/homekee/backend` — confirmed this is the real `github.com/kinan9011/hoomi/backend` host checkout; it currently has **no wardrobe files installed at all**, so nothing here could be verified against a live running host — everything below is static code reading).

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/items | `WardrobeItems.List` (wardrobe_items.go:133) | any authenticated group member | **no** | 200 | 500* |
| GET | /api/v1/wardrobe/items/{id} | `WardrobeItems.Get` (wardrobe_items.go:144) | any authenticated group member | **no** | 200 | 400, 404, 500* |
| POST | /api/v1/wardrobe/items | `WardrobeItems.Create` (wardrobe_items.go:162) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| PUT | /api/v1/wardrobe/items/{id} | `WardrobeItems.Update` (wardrobe_items.go:184) | owner-only | **no** | 200 | 400, 401, 403, 404, 422 |
| DELETE | /api/v1/wardrobe/items/{id} | `WardrobeItems.Delete` (wardrobe_items.go:227) | owner-only | **no** | 204 | 400, 401, 403, 404 |

`*` = see blockers — a soft-deleted item hit via GET currently 500s instead of 404ing.

All 5 routes are live-not-declared in `module.json`. Historical note: `docs/wardrobe/WARDROBE_RECOVERY_PLAN.md` (~line 232) claimed `DELETE /items/{id}` was **"Missing"** — that claim is **STALE**; the route exists and is a real, correctly-implemented soft delete at this snapshot (confirmed below).

`requireWardrobeOwner` is active-group-role-based (auth.go:30), confirmed resolved for all 3 write routes here.

## Route: GET /api/v1/wardrobe/items

### Request
No params — returns every active (non-soft-deleted) item in the group. No pagination/cursor at all.
### Response (success)
```json
[
  {
    "id": "c9c9c9c9-0000-4000-8000-000000000002",
    "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
    "name": "Navy wool blazer",
    "description": "Tailored, single-breasted",
    "attributes": {
      "wardrobe_type": "clothing",
      "category": "outerwear",
      "primary_color": "navy",
      "secondary_colors": [],
      "pattern": "solid",
      "materials": ["wool"],
      "size_label": "40R",
      "size_system": "us",
      "fit": "tailored",
      "usage_frequency": "monthly",
      "seasons": ["fall", "winter"],
      "occasions": ["work"],
      "style_tags": ["formal"]
    },
    "long_tail": {},
    "purchase": {
      "purchase_date": "2025-11-02",
      "price_minor": 42000,
      "currency": "USD",
      "discount_minor": 5000,
      "tax_minor": 3200,
      "shipping_minor": 0,
      "store": "Nordstrom",
      "payment_method": "credit_card",
      "order_number": "NS-88213",
      "return_deadline": "2025-12-02",
      "warranty_expires": null,
      "return_status": "none",
      "refund_minor": null
    }
  }
]
```
- Status: 200. **Bare JSON array**, not wrapped in an envelope object (unlike almost every other list route in the Wardrobe API, which wraps in `{"key": [...]}`).
### Failure modes
- No documented 4xx from this handler; any service/db error returns the raw `error` unwrapped, which is **not** a `RequestError`/`FieldError`/not-found, so it falls to the global middleware's `default` branch → `{"error": "Unknown Error"}`, **500**.
### Owner/member/public behavior
Read-only, any authenticated group member — no `requireWardrobeOwner` call.
### Notes
See the field-by-field notes under GET /items/{id} below — the shape is identical per element.

## Route: GET /api/v1/wardrobe/items/{id}

### Request
- Path param `id` (item UUID).
### Response (success)
Single object, same shape as one array element above.
- Status: 200
### Failure modes
```json
{ "error": "Not Found" }
```
- 400: `id` is not a valid UUID.
- 404: item does not exist / does not belong to the group, OR its `wardrobe_profile` query itself returns not-found (`ent.IsNotFound`). **Confirmed correct.**
- **500 (confirmed bug, not documented anywhere)**: when the item genuinely exists but is **soft-deleted**, `itemsvc.GetItem` deliberately loads the profile *including* soft-deleted rows so it can distinguish "truly missing" from "deleted" (service.go:603-620), and returns the sentinel `itemsvc.ErrDeleted` in the latter case. The HTTP handler's `Get()` (wardrobe_items.go:144-160) only special-cases `ent.IsNotFound(err)`; it does **not** check `errors.Is(err, itemsvc.ErrDeleted)`. The global error middleware (`homekee/backend/internal/web/mid/errors.go:88-93`) also only checks `ent.IsNotFound` before defaulting to `500 "Unknown Error"`. So **fetching a soft-deleted item's detail currently returns 500, not 404** — see capability blockers. Contrast with `Delete()` (wardrobe_items.go:227-249) which correctly checks `errors.Is(err, itemsvc.ErrDeleted)` and returns 404.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
- **Confirmed-current DTO asymmetry** (matches the historical `WARDROBE_RECOVERY_PLAN.md` claim, still true at this snapshot): the **read** response nests `wardrobe_type` under `attributes.wardrobe_type` (itemsvc/service.go:122-123), while the **create/update request body** carries `wardrobe_type` **top-level**, sibling to `attributes` (wardrobe_items.go:76-83, `itemBody.WardrobeType`). A Dart model **must** use separate `CreateItemRequest`/`UpdateItemRequest` types (top-level `wardrobe_type`) and a distinct `ItemResponse` type (`attributes.wardrobe_type`), never one shared model — the plan's Phase 1 guidance already anticipates this.
- `purchase` is entirely omitted (`null`/absent, via `omitempty`) when no purchase row exists — this is a real "no purchase" state, distinct from an empty `{}` object (the create/update wire body can send `{}` for purchase, but note per the create-side handler mapping this always produces a real purchase row with defaulted `currency: "EUR"` and `return_status: "none"` — see POST notes).
- `description`, `long_tail`, every `attributes.*` and `purchase.*` field are `omitempty` (Go `json:"...,omitempty"`) — **absent, not `null`**, when empty/unset (except `purchase.currency` and `purchase.return_status`, which have no `omitempty` tag and are always present strings once a purchase exists).
- Date-only fields (`purchase_date`, `return_deadline`, `warranty_expires`) use a custom `itemsvc.DateOnly` marshaler: `YYYY-MM-DD` string, or JSON `null` when unset — **never** an RFC3339 timestamp. This is a hard distinction: these three fields are the *only* date-only fields in the Items capability; there is no top-level item timestamp (no `created_at`/`updated_at` on the `WardrobeItem` DTO at all).
- Money fields (`price_minor`, `discount_minor`, `tax_minor`, `shipping_minor`, `refund_minor`) are nullable `int64` minor units. **Internally** the host `Item.purchase_price` mirror is a float dollars value (`price_minor/100`, service.go:491) used for legacy host reporting, but the wardrobe wire contract only ever exposes the minor-unit integers — the Flutter client should never touch the float mirror.
- Enum values, all confirmed live in `itemsvc/service.go`:
  - `wardrobe_type`: `clothing`, `shoes`, `accessory`, `watch`, `bag`, `jewelry`, `perfume` (service.go:223).
  - `attributes.category`: `tops`, `bottoms`, `outerwear`, `dress`, `suit`, `underwear`, `activewear`, `swimwear`, `footwear`, `accessory`, `watch`, `bag`, `jewelry`, `perfume`, `other` (service.go:230).
  - `attributes.pattern`: `solid`, `striped`, `checked`, `floral`, `graphic`, `animal`, `geometric`, `textured`, `other` (service.go:237).
  - `attributes.size_system`: `eu`, `us`, `uk`, `jp`, `international`, `other` (service.go:244).
  - `attributes.fit`: `slim`, `regular`, `relaxed`, `oversized`, `tailored`, `other` (service.go:248).
  - `attributes.usage_frequency`: `daily`, `weekly`, `monthly`, `occasionally`, `rarely`, `other` (service.go:255).
  - `purchase.return_status`: `none`, `return_requested`, `returned`, `partially_refunded`, `refunded` (service.go:334-338; defaults to `none` if omitted).
  - Any field whose value is `"other"` requires its paired `*_other`/`*_other_text` companion non-empty, max 100 chars (`validateOther`, service.go:212-220) — applies to `category`, `pattern`, `fit`, `usage_frequency`.
  - `secondary_colors`, `materials`, `seasons`, `occasions`, `style_tags`: free-text string arrays, max 20 entries, each entry 1-50 chars, no enum constraint (service.go:262-277).
  - `long_tail` map keys are constrained per `wardrobe_type`: `perfume` → `fragrance_concentration`; `watch` → `watch_movement`; `bag` → `bag_capacity_liters` (service.go:281-285). Any other key/value combination is rejected 422.

## Route: POST /api/v1/wardrobe/items

### Request
- Decoder: `itemBody` (wardrobe_items.go:76-83) — **not** strict (no `DisallowUnknownFields` on this specific decode call, unlike every other wardrobe write route — see blockers).
  - `name`: required, trimmed, max 255 chars.
  - `description`: optional.
  - `wardrobe_type`: required, top-level, must be one of the 7 enum values.
  - `attributes`: optional nested object (see enum list above); required sub-fields only apply when present.
  - `long_tail`: optional map, keys constrained by `wardrobe_type`.
  - `purchase`: optional nested object; if present, `currency` defaults to `EUR` (must match `^[A-Z]{3}$` if given) and `return_status` defaults to `none`; all `*_minor` amounts must be `>= 0`.
### Response (success)
Same shape as GET /items/{id}.
- Status: 201
### Failure modes
```json
{ "error": "[{\"field\":\"name\",\"error\":\"item name is required\"}]" }
```
- 400: malformed JSON top-level decode error (e.g. truncated body); **note**: because unknown fields are NOT rejected here, an extra/misspelled field is silently ignored rather than causing a 400 — this is a real, current looseness (see blockers).
- 401/403: not owner.
- 422: **every** validation failure (missing name, invalid enum, invalid `*_other` companion, invalid long-tail key, invalid purchase amount/currency/return_status, invalid date format) surfaces as **422**, and the error body's `error` string is a **JSON-encoded string of an array of `{field, error}` objects** — see the "structured field errors" note below, this is a genuinely surprising wire shape.
### Owner/member/public behavior
Owner-only.
### Notes
- **Full item creation is transactional**: host `Item` row + `WardrobeProfile` + long-tail `ItemField` rows + optional `WardrobePurchase` row + an initial `status=owned, source=create` lifecycle event (service.go:527-533) all commit together, then the handler re-fetches via `GetItem` to build the response (so the response is never a partially-populated echo of the request).
- **Structured field errors are effectively unreachable for item writes.** `itemsvc` validation failures are `validate.FieldErrors` (via `newFieldError`, service.go:208-210), but both `Create()` and `Update()` always re-wrap the returned error with `validate.NewRequestError(err, http.StatusUnprocessableEntity)` (wardrobe_items.go:178, 214) before returning it. `validate.RequestError` has **no `Unwrap()` method** (confirmed by reading `homekee/backend/internal/sys/validate/errors.go` in full), so the host's global error middleware's `validate.IsFieldError(err)` check (which uses `errors.As`) **cannot see through the wrapper** — it falls instead to the `validate.IsRequestError(err)` branch, which just does `resp.Error = requestError.Error()`. Since `FieldErrors.Error()` itself returns `json.Marshal(fe)` as a **string**, the client receives `{"error": "[{\"field\":\"name\",\"error\":\"...\"}]"}` — a JSON array **encoded as a string value**, not the structured `{"error": "Validation Error", "fields": {"name": "..."}}` shape the same middleware produces for an *unwrapped* `FieldErrors`. **This is a real, current backend inconsistency** — recommend a backend follow-up (stop double-wrapping, or give `RequestError` an `Unwrap()`), but until fixed, the Flutter error mapper must attempt to `jsonDecode` the `error` string value when it looks like a JSON array of `{field,error}` objects, since the structured `fields` map will never be populated for these routes as currently coded.

## Route: PUT /api/v1/wardrobe/items/{id}

### Request
- Same `itemBody` decoder as POST, also **not** using `DisallowUnknownFields` (wardrobe_items.go:195).
- **`wardrobe_type` is immutable after create.** The handler passes it through, but `UpdateItem` compares it against the stored profile's type and rejects with a **field error "wardrobe_type is immutable after create"** (422, via the same field-error-as-string path) if it differs from the stored value (service.go:729-779). Sending the current unchanged value (or omitting it) is fine.
- **Full-replacement semantics, precisely defined** (this contradicts the historical doc's "partly replacement, partly patch" complaint — it is fully specified, just non-obvious):
  - `name`/`description` are **always** replaced with whatever is sent (empty `description` clears it).
  - `attributes`: if the `attributes` object is present at all in the request, **every** sub-field is replaced — any omitted enum sub-field is explicitly **cleared** (`ClearCategory()`, `ClearPattern()`, etc., service.go:390-445), not left alone. Omitting the whole `attributes` object leaves the stored profile completely untouched.
  - `purchase`: if the `purchase` object is present, its fields are fully overwritten (unconditional `Set*`, not conditional like attributes) — sending `"purchase": {}` **is not a no-op**, it will blank out `store`/`payment_method`/`order_number` to empty and reset amounts to `null` because every field is explicitly set from the (mostly zero-valued) input. Omitting `purchase` entirely leaves any existing purchase row untouched.
  - **Blocker**: `itemsvc.UpdateInput.ClearPurchase` exists in the service (service.go:710) specifically to delete an existing purchase row outright, but the HTTP handler's `Update()` **never sets it** (wardrobe_items.go:202-209 constructs the `UpdateInput` literal without a `ClearPurchase` field, so it defaults to `false`) — **there is currently no way to remove a previously-set purchase via the wire API.** See capability blockers.
### Response (success)
Same shape as GET.
- Status: 200
### Failure modes
- 400: bad `id` UUID, malformed JSON.
- 401/403: not owner.
- 404: item not found in group, **or** item is soft-deleted (this path correctly 404s — the profile lookup filters `DeletedAtIsNil()`, so a deleted item's profile genuinely isn't found by the query, service.go:765-767 — unlike the GET 500 bug above).
- 422: any validation failure (same string-encoded field-error shape as POST), including the immutable-`wardrobe_type` rejection.
### Owner/member/public behavior
Owner-only.

## Route: DELETE /api/v1/wardrobe/items/{id}

### Request
- Path param `id` only, no body.
### Response (success)
Empty body.
- Status: 204
### Failure modes
- 400: bad `id` UUID.
- 401/403: not owner.
- 404: item not found, **or** already soft-deleted — `SoftDelete` (service.go:865-886) does a conditional `UPDATE ... WHERE deleted_at IS NULL`; if zero rows match (`n == 0`), it returns `itemsvc.ErrDeleted`, and the handler correctly maps this via `errors.Is(err, itemsvc.ErrDeleted)` → 404 (wardrobe_items.go:238-240). **A second delete on an already-deleted item is idempotently treated as "not found," by explicit design** (doc comment at wardrobe_items.go:220-226) — it is not a 409 conflict.
### Owner/member/public behavior
Owner-only.
### Notes
- **Genuine soft delete, append-only-safe**: only `wardrobe_profile.deleted_at` is set; the host `Item` row and all wardrobe extension rows (purchase, care, wash events, damage notes, lending history, timeline/status events) remain in the database untouched — confirmed by reading `SoftDelete` in full. History is preserved.
- **Blocker**: `itemsvc.Restore` and `itemsvc.ListDeleted` (service.go:888-953) both exist and are fully implemented (undo-delete + trash view), but **no HTTP route exposes either one** — confirmed absent from the full live route list captured for this freeze. A user who soft-deletes an item currently has **no way to undo it through the API**, despite the backend already supporting restore. See capability blockers.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current.
- **resolved**: soft delete is genuine, transactionally safe, and append-only-preserving; the historical "DELETE /items/{id} is Missing" claim is stale — the route exists and works correctly, including correct idempotent-404 semantics on double-delete.
- **confirmed-current (not a regression, still true)**: the `wardrobe_type` top-level-on-write vs. nested-under-`attributes`-on-read DTO asymmetry the historical recovery doc flagged is still exactly present at this snapshot. Not fixable by the Flutter client alone — mitigate with separate request/response Freezed models per the plan's Phase 1 guidance; no backend fix is required for the Flutter client to work correctly as long as separate types are used.
- **blocked**: GET /items/{id} on a soft-deleted item returns **500**, not 404 (see route notes above, full citation trail given). File a backend follow-up before shipping any deep-link/bookmark/"recently viewed" surface that could resolve to a deleted item.
- **blocked**: there is no way to clear a previously-set `purchase` section via PUT — `ClearPurchase` exists in the service but is never wired from the handler. File a backend follow-up before promising a "remove purchase info" UI action; until then, the Flutter client should not expose that action (or should expect it to silently no-op).
- **blocked**: structured per-field validation errors (`{"fields": {...}}`) never reach the client for item writes because of the double-wrapping/no-`Unwrap()` issue described above — every validation failure instead arrives as a JSON-array-string inside `error`. This affects **all** item create/update validation errors, not just an edge case.
- **blocked**: `Restore`/trash-view for soft-deleted items is fully implemented server-side but has zero exposed routes — there is no way to build an "undo delete" feature against the current live API.
- **deferred-out-of-scope**: POST/PUT item bodies do not call `DisallowUnknownFields()` (every other wardrobe write handler does) — an extra/misspelled JSON key is silently ignored rather than rejected with 400. Low severity, but inconsistent with the rest of the API; not blocking for Phase 1-4 client work since the Dart encoder controls exactly what keys it sends.
