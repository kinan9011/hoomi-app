# Wardrobe Contract — Lending / Borrowing (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_lending.go` (contains both `WardrobeLending` and `WardrobeBorrowing` handler types), `backend/service/lendsvc/service.go`, `backend/schema/wardrobe_lending.go`, `backend/handlers/auth.go`. No dedicated `wardrobe_lending_test.go` exists at this snapshot; every field/status code below comes directly from handler + service source.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/items/{id}/lend | `WardrobeLending.PostLend` (wardrobe_lending.go:38) | owner-only | **no** | 201 | 400, 401, 403, 409, 422 |
| POST | /api/v1/wardrobe/items/{id}/lend/return | `WardrobeLending.PostReturnLent` (wardrobe_lending.go:110) | owner-only | **no** | 200 | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/lending/active | `WardrobeLending.ListActiveLendings` (wardrobe_lending.go:163) | any authenticated group member | **no** | 200 | 422 |
| POST | /api/v1/wardrobe/borrowing | `WardrobeBorrowing.PostBorrow` (wardrobe_lending.go:194) | owner-only | **no** | 201 | 400, 401, 403, 422 |
| POST | /api/v1/wardrobe/borrowing/{id}/return | `WardrobeBorrowing.PostReturnBorrow` (wardrobe_lending.go:250) | owner-only | **no** | 200 | 400, 401, 403, 422 |
| GET | /api/v1/wardrobe/borrowing/active | `WardrobeBorrowing.ListActiveBorrowed` (wardrobe_lending.go:289) | any authenticated group member | **no** | 200 | 422 |

All 6 routes are live-not-declared in `module.json`.

`requireWardrobeOwner` (auth.go:30) reads the active-group role (`services.UseGroupRoleCtx`), confirmed current/resolved (see care.md for the shared audit note).

## Route: POST /api/v1/wardrobe/items/{id}/lend

### Request
- Decoder: `lendOutBody` (wardrobe_lending.go:26-35), strict decode.
  - `contact`: string (goes to the host lending record's contact field).
  - `lent_on`: string, optional RFC3339 — defaults to `time.Now().UTC()` inside `lendsvc.LendOut` if left zero.
  - `due_back`: string, RFC3339 — effectively **required**: the service rejects `due_back` zero/before `lent_on` (422, not 400 — this validation is inside `LendOut`, past the handler's own date-parse step).
  - `condition_before`: string enum, optional.
  - `deposit_minor`: nullable int64 (minor units).
  - `currency`: string, optional (nullable on read via `stringPtr`).
  - `notes`: string, optional.
  - `reminder_days`: int, optional — if `<= 0`, service defaults it to `3`.
### Response (success)
```json
{
  "detail": {
    "id": "11111111-0000-4000-8000-000000000001",
    "created_at": "2026-02-15T12:00:00Z",
    "updated_at": "2026-02-15T12:00:00Z",
    "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
    "item_id": "c9c9c9c9-0000-4000-8000-000000000002",
    "host_lending_record_id": "22222222-0000-4000-8000-000000000002",
    "deposit_minor": 5000,
    "currency": "USD",
    "condition_before": "good",
    "condition_after": null,
    "condition_notes": "Lent to a friend for a wedding",
    "reminder_days": 3,
    "next_reminder_at": "2026-02-27T00:00:00Z"
  },
  "host_record_id": "22222222-0000-4000-8000-000000000002"
}
```
- Status: 201
### Failure modes
```json
{ "error": "lendsvc: item is already lent out" }
```
- 400: bad `id` UUID, malformed JSON / unknown field, bad `lent_on`/`due_back` RFC3339 parse.
- 401/403: not owner.
- 409: `lendsvc.ErrAlreadyLent` — an open lending (one with a non-null `next_reminder_at`) already exists for this item (service.go:96-106). **This is the one route in this capability with a 409.**
- 422: `due_back` missing/before `lent_on` ("lendsvc: due_back must be after lent_on" — note this surfaces as 422, not 400, even though it is a request-shape problem, because the check lives in the service not the handler's own decode step), or any other tx/db error.
### Owner/member/public behavior
Owner-only via `requireWardrobeOwner`.
### Notes
- **`condition_before`/`condition_after` enum**: `new`, `excellent`, `good`, `fair`, `poor` (schema wardrobe_lending.go:27-28).
- `deposit_minor` is nullable integer minor units, paired with an optional ISO-4217-shaped `currency` string (no server-side currency code validation observed).
- The transaction also writes an item lifecycle status transition `status=lent, source=lend` through `lifecyclesvc.SetStatus` (lendsvc/service.go:130-142) — a successful lend always flips the item's status; **the client must invalidate/refetch item status/timeline after this call**.
- `host_record_id` in the response is the same value as `detail.host_lending_record_id` — echoed twice for caller convenience. Treat it as an **opaque server-issued value**; do not construct or derive it client-side (see blockers below — it is not backed by a real host record at this snapshot).

## Route: POST /api/v1/wardrobe/items/{id}/lend/return

### Request
- Decoder: `returnLentBody` (wardrobe_lending.go:100-105), strict decode.
  - `lending_detail_id`: string UUID, **required** (parsed to UUID; bad/missing → 400).
  - `host_record_id`: string UUID, **required** (bad/missing → 400). **Not independently validated against a real host record** — see blockers.
  - `condition_after`: string enum, optional.
  - `notes`: string, optional.
### Response (success)
Returns the updated `WardrobeLendingDetail` row directly (not wrapped) — same shape as `detail` above but with `condition_after` populated and `next_reminder_at: null` (cleared on return).
- Status: 200
### Failure modes
```json
{ "error": "lendsvc: detail does not belong to item" }
```
- 400: bad `id`/`lending_detail_id`/`host_record_id` UUID parse, malformed JSON / unknown field.
- 401/403: not owner.
- 422: `lendsvc: detail does not belong to item` (the given `lending_detail_id` exists but its `item_id` ≠ the path `id`), **or a genuinely nonexistent `lending_detail_id`** — `ent`'s not-found error from `s.tx.WardrobeLendingDetail.Get` is not special-cased by the handler, so a not-found lending detail also surfaces as **422, not 404**. Clients should not rely on 404 semantics for this route.
### Owner/member/public behavior
Owner-only.
### Notes
- Also transitions item status to `status=owned, source=restore` via `lifecyclesvc.SetStatus` (service.go:192-204) — client must invalidate item status/timeline after this call too.
- `hostLendingMarkReturned` (service.go:323-325) is currently a **no-op stub returning nil unconditionally** — see blockers.

## Route: GET /api/v1/wardrobe/lending/active

### Request
No params. Group-scoped, no pagination — returns the full list of open lendings (`next_reminder_at IS NOT NULL`), ordered by soonest due date (`ent.Asc(FieldNextReminderAt)`).
### Response (success)
```json
{ "lendings": [ { "id": "11111111-0000-4000-8000-000000000001", "created_at": "2026-02-15T12:00:00Z", "updated_at": "2026-02-15T12:00:00Z", "group_id": "a0a0a0a0-0000-4000-8000-000000000000", "item_id": "c9c9c9c9-0000-4000-8000-000000000002", "host_lending_record_id": "22222222-0000-4000-8000-000000000002", "deposit_minor": 5000, "currency": "USD", "condition_before": "good", "condition_after": null, "condition_notes": "Lent to a friend for a wedding", "reminder_days": 3, "next_reminder_at": "2026-02-27T00:00:00Z" } ] }
```
- Status: 200
### Failure modes
- 422: db/service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
No cursor — every open lending returns in one response; there is currently no server-side cap visible in `ListActiveLentOut` (service.go:268-285), unlike wash/damage which cap at 100/50.

## Route: POST /api/v1/wardrobe/borrowing

### Request
- Decoder: `borrowBody` (wardrobe_lending.go:183-191), strict decode.
  - `lender_name`: string, **required** (422 "lender_name required" if empty).
  - `lender_contact`: string, optional (nullable on read).
  - `borrowed_at`: string, optional RFC3339 — defaults to now.
  - `due_back_at`: string, RFC3339 — effectively required (422 if missing/before `borrowed_at`).
  - `description`: string, **required** (422 "description required" if empty).
  - `serial_or_photo_url`: string, optional (nullable on read).
  - `notes`: string, optional (nullable on read).
### Response (success)
```json
{
  "id": "33333333-0000-4000-8000-000000000003",
  "created_at": "2026-03-01T09:00:00Z",
  "updated_at": "2026-03-01T09:00:00Z",
  "group_id": "a0a0a0a0-0000-4000-8000-000000000000",
  "lender_name": "Alex Rivera",
  "lender_contact": "alex@example.com",
  "borrowed_at": "2026-03-01T09:00:00Z",
  "due_back_at": "2026-03-15T09:00:00Z",
  "returned_at": null,
  "description": "Black leather jacket, size M",
  "serial_or_photo_url": null,
  "notes": "Return before her trip"
}
```
- Status: 201
### Failure modes
```json
{ "error": "lendsvc: description required" }
```
- 400: malformed JSON / unknown field, bad `borrowed_at`/`due_back_at` RFC3339 parse. Note there is **no path `id`** for this route (borrowing records are not attached to an owned item — see notes).
- 401/403: not owner.
- 422: empty `lender_name`/`description`, `due_back_at` missing/before `borrowed_at`, or db error.
### Owner/member/public behavior
Owner-only.
### Notes
- **No `item_id` field at all** — `WardrobeBorrowingRecord` has no wardrobe profile / item link (schema wardrobe_lending.go:41-45 doc: "borrowed items don't appear in the user's owned list"). This is a deliberate design choice, not an oversight: borrowed items belong to someone else's wardrobe.
- No lifecycle/status hook — borrowing has no effect on any item's status.

## Route: POST /api/v1/wardrobe/borrowing/{id}/return

### Request
- Path param: `id` (borrowing record UUID).
- Decoder: `returnBorrowBody` (wardrobe_lending.go:244-246) — **decode errors are silently ignored** (`_ = json.NewDecoder(r.Body).Decode(&body)`, wardrobe_lending.go:261): malformed JSON does **not** produce a 400 here, it just leaves `returned_at` at its zero value and the handler falls back to `time.Now().UTC()`. This route also does **not** call `DisallowUnknownFields()`, unlike every other write route in this capability — an inconsistency worth flagging.
  - `returned_at`: string, optional RFC3339.
### Response (success)
Updated `WardrobeBorrowingRecord` (same shape as POST /borrowing, with `returned_at` populated).
- Status: 200
### Failure modes
- 400: bad `id` UUID, or bad `returned_at` RFC3339 parse (this one **is** still checked even though the JSON decode error itself is swallowed).
- 401/403: not owner.
- 422: `MarkBorrowedReturned` db error (e.g. record truly doesn't exist — `ent.UpdateOneID` returns a not-found error which is not special-cased, so again **422, not 404**, mirroring the lend/return behavior above).
### Owner/member/public behavior
Owner-only.
### Notes
Idempotency is not enforced — calling this twice on an already-returned record just overwrites `returned_at` again with no conflict signal.

## Route: GET /api/v1/wardrobe/borrowing/active

### Request
No params. Returns open borrowings (`returned_at IS NULL`), ordered by soonest due date.
### Response (success)
```json
{ "borrowed": [ { "id": "33333333-0000-4000-8000-000000000003", "created_at": "2026-03-01T09:00:00Z", "updated_at": "2026-03-01T09:00:00Z", "group_id": "a0a0a0a0-0000-4000-8000-000000000000", "lender_name": "Alex Rivera", "lender_contact": "alex@example.com", "borrowed_at": "2026-03-01T09:00:00Z", "due_back_at": "2026-03-15T09:00:00Z", "returned_at": null, "description": "Black leather jacket, size M", "serial_or_photo_url": null, "notes": "Return before her trip" } ] }
```
- Status: 200
### Failure modes
- 422: db/service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
No pagination/cursor, same as lending/active.

## Capability blockers

- **resolved**: owner enforcement is active-group-role-based and current for all 4 write routes.
- **blocked**: `lendsvc.hostLendingCreate` and `lendsvc.hostLendingMarkReturned` (service.go:311-325) are **hardcoded stubs** — `hostLendingCreate` always returns a freshly-generated random UUID handle regardless of any real host `LendingRecord` state, and `hostLendingMarkReturned` always returns `nil` (no-op) with **no validation whatsoever** that the given `host_record_id` corresponds to anything real. The code comment confirms this is intentional for the module's standalone repo ("For Phase 7 we keep the seam and let the host integration test (in the host repo) bind it"), but at this exact snapshot (backend HEAD `9a049aad`) there is no evidence the host has actually wired a real implementation — the local host checkout (`/home/kinan/Other/homekee/backend`) has no wardrobe files installed at all, so this cannot be verified against a live integration. **File a backend follow-up ticket**: confirm whether the real host binds a genuine `LendingRecord` service before shipping the Lifecycle lending UI; until confirmed, the Flutter client should treat `host_record_id` purely as an opaque round-trip token and never assume it references a verifiable cross-system record.
- **blocked (needs verification)**: `PostReturnBorrow` silently swallows JSON decode errors (`_ = json.NewDecoder(...).Decode(&body)`) and skips `DisallowUnknownFields()`, unlike every sibling route. Not necessarily harmful (only one optional field), but it is an inconsistency in the handler's own error-handling pattern — flag for backend cleanup, do not replicate this leniency in the Dart request encoder.
- **blocked (needs verification)**: not-found lookups on `lending_detail_id`/borrowing `id` in the two "return" routes surface as 422 rather than 404 (ent's not-found error is not special-cased). The Flutter repository/controller layer must not assume 404 means "not found" for these two specific routes — 422 can mean either "bad state" or "doesn't exist."
- **deferred-out-of-scope**: no soft-delete/active-item check observed for lend/borrow writes (same class of gap noted in care.md) — recommend the same backend follow-up.
