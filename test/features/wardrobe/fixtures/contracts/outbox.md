# Wardrobe Contract — Outbox acknowledgement (Wave 7 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Route file: `backend/app/api/routes_wardrobe.go`
Handler: `backend/handlers/wardrobe_outbox.go`
Service: `backend/modules/wardrobe/service/outboxsvc/service.go`
Migration: `migrations/{postgres,sqlite3}/20260805131000_wardrobe_outbox.sql`

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/outbox/ack | `Outbox.Ack` (wardrobe_outbox.go:49) | global `User.IsOwner` claim (**not** `requireWardrobeOwner` — see blockers) | no | 200 | 400, 401, 403, 422, 409 |

There is no GET/lookup route for an ack — `outboxsvc.LookupAck` exists in the
service but is never exposed over HTTP.

## What this endpoint actually is

**The ack is a record-keeping call. It is not mutation replay and it does
not make a replay safe.** The client must replay the original mutation
itself (a normal POST/PUT to the normal endpoint), then call this route to
log that the replay happened. The ack and the mutation are **not** in the
same database transaction, despite a stale code comment claiming otherwise
(`schema/wardrobe_outbox_ack.go:118-119`) — see blockers.

## Request

```json
{
  "idempotency_key": "b2b6c1d2-....",
  "operation": "mark_worn",
  "payload_hash": "b7e23ec29af22b0b4e41da31e868d57226121c84c1f8a1a3e1c4f7c0d3a5c1e",
  "response_status": 201,
  "response_body_hash": "3a7bd3e2360a3d29eea436fcfb7e44c735d117c42d1c1835420b6b9942dd4f1",
  "source": "offline_replay"
}
```

| field | type | rules |
|---|---|---|
| `idempotency_key` | string | required; blank/whitespace → 422; max 64 chars; client-generated (UUID v4 recommended). |
| `operation` | string | free text, max 100; not checked for blank. |
| `payload_hash` | string | max 64; not checked for blank; compared as an exact string, never recomputed server-side. |
| `response_status` | int | the real mutation's HTTP status; stored as sent, not validated. |
| `response_body_hash` | string | max 64; stored as sent. |
| `source` | string | `mobile`, `offline_replay`, `share_menu` — any other value is silently rewritten to `mobile` (`:63-65`). |

**Hashing is entirely client-side.** The server never computes or verifies
a hash from request bytes — it only compares the `payload_hash` string
against whatever was stored under the same key. The app must therefore hash
the exact same bytes it sends on every replay of that operation (not a
"canonical JSON" re-encoding, which could drift from what was actually
sent).

## Response

```json
{"replay": false, "response_status": 201, "response_body_hash": "3a7bd3e2..."}
```

| status | body | meaning |
|---|---|---|
| 200 | `{replay:false, response_status, response_body_hash}` | new key — row inserted, values echoed back. |
| 200 | `{replay:true, response_status, response_body_hash}` | key already existed with the **same** `payload_hash` — the *originally stored* values are returned, not the ones just sent. |
| 409 | `{error:"idempotency_conflict", idempotency_key, operation}` | key already existed with a **different** `payload_hash` — the operation was replayed with a materially different body than the first time it was acked. |
| 400 | host error envelope | body is not valid JSON. |
| 401 | host error envelope | no active-group context. |
| 403 | host error envelope | `auth.User == nil \|\| !auth.User.IsOwner`. |
| 422 | host error envelope | empty/oversized key, or a database/transaction error. |

## Dedupe semantics

- Unique per `(group_id, idempotency_key)` — the same key in a different
  group does not collide.
- The table is append-only: DB triggers reject UPDATE and DELETE on
  `wardrobe_outbox_ack`.
- A concurrent double-insert race is handled by re-checking for the row
  after a unique-constraint violation (`service.go:117-133`), so two
  simultaneous acks with the same key and same hash both get a normal 200,
  not a spurious 409.

## Storage (`wardrobe_outbox_ack` table)

`id` (uuid pk), `created_at`, `updated_at`, `group_id` (fk groups, cascade),
`idempotency_key`, `operation`, `payload_hash`, `response_status` (int),
`response_body_hash`, `source` (check: mobile/offline_replay/share_menu,
default mobile), `applied_at` (timestamptz). Indexes: unique
`(group_id, idempotency_key)`, plus `(group_id, applied_at)`.

## No mutation endpoint is itself idempotent

A repo-wide search for `Idempotency-Key`, `X-Client-Id` and `If-Match`
across all backend Go code found **zero matches**. No wardrobe mutation
route reads a client id, an idempotency header, or an optimistic-concurrency
token (version/etag/`updated_at`). Replaying the same request twice has a
different real effect per route:

| op | route | effect of sending it twice |
|---|---|---|
| Item create | `POST /items` | **two items** created (201 both times). |
| Item update | `PUT /items/{id}` | full-resource replace — last write wins, 200 both times (safe by construction, not by idempotency key). |
| Item delete | `DELETE /items/{id}` | 204, then **404** on the second call. |
| Wear | `POST /items/{id}/wear` | **two wear events** logged (201 both times) — the passive-wear dedupe in `wearsvc` never applies to HTTP-originated wears, which are always `kind:"manual"`. |
| Move | `POST /items/{id}/move` | current location is unchanged, but **one extra history row** is written per call — there is no no-op check. |
| Status | `POST /items/{id}/status` | second call fails **422** `ErrNoOpTransition` (from == to). |

Consequence for the Flutter offline design: the ack alone can never tell a
client "this was already applied" *before* it replays — by the time the
ack call happens, the mutation has already run again. A client must decide
**before** replaying whether it is safe to (wear/move: never replay blind;
update: safe; status/delete: replay is naturally rejected by the backend
with 422/404, which the client can treat as "already applied, ignore").

## Mandatory blockers (this capability group)

- **Role-gate inconsistency**: the ack checks the legacy global
  `User.IsOwner` claim, while every real mutation route uses
  `requireWardrobeOwner` (the active-group role). A genuine group Owner who
  lacks the global flag can perform the mutation and then get **403** on
  the ack that is supposed to record it — backend ask.
- **Ack is not transactional with the mutation** despite an internal code
  comment claiming it is — a crash between "mutation succeeded" and "ack
  sent" leaves no record either way. The client cannot rely on the ack to
  detect a lost mutation; it can only use the ack for its own local
  bookkeeping and 409 detection.
- No endpoint exists to look up a previously-recorded ack
  (`outboxsvc.LookupAck` is unused) — a client that loses its own local
  outbox state cannot ask the server "did this idempotency key already run".
