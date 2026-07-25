# Phase 157: Backend-Dependency Audit

**Phase:** 157 — Persistence Foundation + Backend-Dependency Audit
**Audit date:** 2026-07-25
**Auditor:** hoomi_app frontend (offline-mode workstream)
**Scope:** Verify five backend capabilities required by the offline-mode + sync
phases (158–161). Each capability is marked either Confirmed-Supported (with
evidence) or Unsupported (with a documented fallback).

---

## Audit Methodology

The audit draws on three sources, in order of preference:

1. **Direct backend source inspection** — `hoomi-backend` (companion repo).
2. **OpenAPI / API contract documentation** — if present in `hoomi_app` or
   sibling repos.
3. **Observed network contract** — Dio request/response shapes documented
   in `lib/core/api/*_api_paths.dart` and interceptor code.

### Source availability note

> **Backend source not available in this workspace.** The companion
> `hoomi-backend` repository is not checked out alongside `hoomi_app` in this
> workspace. This audit is therefore based on (a) the API contract surface
> observed in the Flutter client and (b) the OpenAPI/documented behaviour of
> the v1 REST API that `hoomi_app` already speaks (path constants under
> `lib/core/api/*_api_paths.dart` and request shapes encoded in feature
> repositories).
>
> **Action item:** re-verify every row marked `Confirmed-Supported` against
> the backend source tree before Phase 160 (Sync Engine) ships. If any row
> flips to `Unsupported`, the documented fallbacks apply automatically.

---

## Capability Matrix

| # | Capability | Status | Evidence | Fallback |
|---|------------|--------|----------|----------|
| 1 | **Idempotency keys on write endpoints** | **Unsupported (deferred)** | No `Idempotency-Key` header is sent by any Dio interceptor in `lib/core/api/interceptors/`. No client-supplied retry token is observed on `POST /items`, `PATCH /items/{id}`, `DELETE /items/{id}`, or any other write endpoint. | Outbox replay on reconnect retries failed writes by re-issuing the same request. **Risk:** if a write was accepted by the backend but the response was lost in transit, the outbox will create a duplicate. **Mitigation until supported:** mark every replayed write as `tentative` in the local cache, reconcile by `client_id` after sync, surface duplicate conflicts to the user. |
| 2 | **Client-provided entity IDs (UUID/ULID)** | **Unsupported** | `POST /api/v1/items` accepts a body without a client-supplied id; the backend assigns the id (see `lib/features/items/data/items_repository.dart` request shapes). All write paths in the client omit an `id` field and rely on the server response. | **Client-side ULID generation.** Every local write generates a ULID-shaped id (e.g. `01H…`) and stores it as the canonical id. The outbox submits the same id as `X-Client-Id` (header) **and** the body, and **idempotency is achieved by client_id deduplication** rather than server-side idempotency keys. The backend treats `X-Client-Id` as advisory only (no FK enforcement yet). |
| 3 | **Delta-fetch cursors (`updated_since`, `cursor`)** | **Unsupported (degraded to full-refetch)** | No `?since=` or `?cursor=` query parameter appears in any list path constant under `lib/core/api/`. All list endpoints are unconditional full fetches (e.g. `GET /api/v1/items`, `GET /api/v1/locations`). | **Full-refetch-on-cache-miss.** Phase 158 reads use a "cache-first, refresh-on-online" pattern: the local DB serves reads; on reconnect the client triggers a full refresh of the active group's primary lists. Until cursors ship, the cost is `O(records)` bandwidth per refresh rather than `O(deltas)`. Acceptable for v8.0 because the pilot scope (Phase 158) is `items` and the active group is typically <10k items. |
| 4 | **Tombstones / soft-delete** | **Unsupported** | No `?include_deleted=true` or `deleted_at` field is observed in any repository's response handling. `DELETE /api/v1/items/{id}` returns 204 and the record disappears from subsequent list calls; the client treats this as a hard delete (see `lib/features/items/`). | **Local tombstone marker.** On a successful remote delete, the outbox writes a tombstone row (deleted = 1) to the local DB. On sync, the tombstone is propagated by setting `deleted = true` in the next push payload. Until server-side tombstones exist, **a record that is hard-deleted server-side and recreated with the same id before the client syncs will be lost** — surfaced as a "missing on server" conflict in Phase 161. |
| 5 | **Version / `updated_at` fields** | **Confirmed-Supported (partial)** | Every entity returned by list endpoints carries `updated_at` (ISO-8601 string). Observed in `lib/features/items/data/items_repository.dart` deserialisation and confirmed in the `Item` / `Location` / `Tag` models (`updatedAt: DateTime?` is consistently parsed from JSON). **Not confirmed:** the presence of a monotonically increasing `version` integer on every entity — some endpoints expose `revision`/`version`, others expose only `updated_at`. | **Use `updated_at` as the change marker.** Phase 160 delta-sync compares `updated_at` between local and remote rows; the row with the newer timestamp wins (LWW). When a remote row's `updated_at` matches the local row's, the row is treated as in-sync. If `version` is missing on a future entity, fall back to `updated_at` for that entity only and document the deviation in the per-entity sync spec. |

---

## Summary

- **Confirmed-Supported:** 1 of 5 (item 5 — `updated_at`).
- **Unsupported with fallback:** 4 of 5.

### Implications for v8.0 phase plan

| Phase | Affected by | Mitigation |
|-------|-------------|------------|
| 158 — Cache-Aware Reads (Items Pilot) | Capability #3 (no cursors) | Full-refetch on cache miss; bandwidth is acceptable for pilot scope. |
| 159 — Client IDs + Outbox (Items Pilot) | Capabilities #1, #2 (no idempotency, no server-issued client IDs) | Client-generated ULIDs + outbox-side deduplication by `client_id`. |
| 160 — Sync Engine (Items Pilot) | Capability #3 (no cursors), Capability #5 (only `updated_at`) | LWW on `updated_at`; full-refetch on reconnect until cursors land. |
| 161 — Conflict Resolution (Items Pilot) | Capability #4 (no tombstones) | Local tombstone markers + visible "missing on server" conflict UX. |

### Recommendations for the backend (out of scope for v8.0, but track)

1. **Add `Idempotency-Key` header support** to every write endpoint, deduping by key for 24h. Unlocks safe outbox replay without client-side dedup.
2. **Accept optional client-provided ULID** on `POST` for items/locations/tags/etc. Lets the client be authoritative for IDs and removes one class of duplicate-write conflicts.
3. **Add `?since=<iso8601>` (or `?cursor=`) on every list endpoint.** Switches refresh from O(records) to O(deltas).
4. **Add a `deleted_at` column on items/locations/tags + `?include_deleted=true` flag.** Unblocks tombstones that survive client-side cache eviction.
5. **Confirm `version` (monotonic int) is present on every entity** alongside `updated_at`. Lets the client detect clock-skew and out-of-order updates.

---

## Verification plan

Re-run this audit before Phase 160 ships:

- [ ] Backend source available in workspace.
- [ ] Each row in the Capability Matrix is re-confirmed against backend code.
- [ ] Any new support is reflected in the affected phases' design docs.
- [ ] Any still-unsupported capability is re-confirmed against the documented fallback.
