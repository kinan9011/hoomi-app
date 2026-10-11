# Wardrobe Backend Contract — Incremental Freeze

Status: living contract artifact, extended per wave as new capability groups ship.
Produced by: Phase 0 of `docs/wardrobe-flutter-module-implementation-plan.md` ("Freeze the real backend contract"); extended by Wave 5 (bulk/style-profile), Wave 6 (import/export/sharing) and Wave 7 (outbox acknowledgement/AI) of `docs/plans/2026-09-27-module-journey-waves.md`.

- **hoomi_app HEAD (Phase 0 freeze):** `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
- **Wardrobe backend HEAD (Phase 0 freeze):** `9a049aadcacc69ae38f07a3c51f476b934990ae4` (differs from the plan doc's recorded snapshot `eef2acb9`; everything in this ledger was re-verified against this HEAD, not the doc's stale details)
- **Wave 6 re-check:** `backend/handlers/routes_host.go` was renamed to `backend/app/api/routes_wardrobe.go` (commit `0253808`, "wave 3") since the Phase 0 freeze; the installed host symlinks the same file. Route behavior for the Phase 0–5 capability groups below was not re-audited at Wave 6 — only Import/Export/Sharing were freshly verified.
- **Backend source:** `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe` (read-only reference — never edited to produce this freeze)
- **Scope:** Phase 0's freeze covered only Core MVP + Lifecycle + Planning (63 routes). Phase 5 (trips/wishlist/resale/dedup) and the Wave 5 additions (bulk, style-profile) were fixture-frozen at the time but never folded into this master document — folded in now. Phase 6 (import/export/sharing) was frozen at Wave 6. **Phase 7 (outbox acknowledgement + AI settings/perception/suggestions) is frozen for the first time below (Wave 7)** — the offline outbox's underlying mutation endpoints (items/wear/move/status) are *not* re-audited here since Phase 0 already froze them; only the new `outbox/ack` route and the AI capability group are new to this freeze.

## Contract authority order (do not violate)

1. installed host behavior and `backend/handlers/routes_host.go` (the live route mounter — ground truth for what is actually reachable);
2. handler request decoding and response writing (`backend/handlers/*.go`, `backend/internal/core/modules/wardrobe/handlers/*.go`);
3. service DTOs and handler/service tests (`backend/service/*/*.go`, `*_test.go`);
4. `module.json` endpoint declarations (informational metadata only — proven stale/incomplete below);
5. `docs/wardrobe/WARDROBE_RECOVERY_PLAN.md` / `KNOWN-FAILURES-FIX-PLAN.md` as historical risk evidence only — every claim from them used in this ledger was independently re-verified against the current HEAD, never copied uncritically;
6. `docs/plan.md` only as future product intent — never as proof a route or response exists.

`docs/api/openapi.yaml` was **not used** anywhere in this freeze — it documents only a health operation and cannot drive any Dart generation.

## Route/module.json drift (Task 1 — rerun at current HEAD)

A programmatic comparison of every `r.Get/Post/Put/Patch/Delete("...")` registration in `backend/handlers/routes_host.go` against every entry in `module.json`'s `api_endpoints` array, at backend HEAD `9a049aad`:

| Metric | Count |
|---|---|
| Live routes registered by `mountWardrobeRoutes` | **153** |
| Endpoints declared in `module.json` | **86** |
| Live routes absent from `module.json` (live-not-declared) | **67** |
| `module.json` entries with no matching live route (stale) | **0** |

This confirms the plan doc's finding (152 live / 86 declared / 66 undeclared) still holds in essence — one additional live route exists now (Phase 19 Codex/AI settings routes were added since the doc's `eef2acb9` snapshot), and `module.json` remains otherwise not stale (nothing declared has actually been removed).

Within this Phase 0 scope (63 routes across 13 capability groups), only **5 routes are declared in `module.json`**: `DELETE /wardrobe/items/{id}`, and all four Calendar/Plans routes (`GET /calendar`, `POST/PUT/DELETE /plans...`), plus `GET /reports/{verb}` — 6 total, all with auth values that match the live code. Every other in-scope route (57 of 63) is live-not-declared. **Do not use `module.json` as a completeness source for Wardrobe API paths** — use the fixtures in this freeze instead.

## Fixture files

One fixture per capability group under `test/features/wardrobe/fixtures/contracts/`, each with a route inventory table, a per-route request/response/status-code/auth breakdown, sanitized success + failure JSON, and a capability-scoped blockers list:

| Fixture | Capability | Routes |
|---|---|---|
| `items.md` | Item CRUD | 5 |
| `location.md` | Placement / unknown-location queue | 3 |
| `media.md` | Photos + cutout | 6 |
| `search.md` | Search + saved views | 8 |
| `status_timeline.md` | Status transitions + timeline | 2 |
| `wear.md` | Wear logging + cost-per-wear | 5 |
| `care.md` | Care instructions, wash log, damage notes | 7 |
| `lending.md` | Lending (out) + borrowing (in) | 6 |
| `looks.md` | Outfit looks CRUD/clone/item-swap | 8 |
| `rules.md` | Outfit rules CRUD + per-item rule visibility | 5 |
| `sets.md` | Sets (list/move/wear only — see blockers) | 3 |
| `calendar.md` | Month calendar + plans | 4 |
| `reports.md` | Decision reports (keep/repair/sell/donate/replace/buy) | 1 |
| **Phase 0 subtotal** | | **63** |
| `trips.md` | Trip CRUD + packing + warnings (Phase 5) | 11 |
| `wishlist.md` | Wishlist CRUD + price events + advice + fulfill (Phase 5) | 9 |
| `resale.md` | Resale lifecycle + photos + export (Phase 5) | 11 |
| `dedup.md` | Duplicate/similarity detection (Phase 5) | 5 |
| **Phase 5 subtotal** | | **36** |
| bulk ops (`WardrobeApiPaths.bulk*`, no dedicated fixture file — see items.md's Wave 5 note) | Bulk move/soft-delete + undo | 2 |
| style profile (`WardrobeApiPaths.styleProfile*`, no dedicated fixture file) | Deterministic style profile + recompute | 2 |
| **Wave 5 subtotal** | | **4** |
| `import.md` | Staged import: paste/barcode/url/spreadsheet (Wave 6) | 8 |
| `export.md` | Synchronous CSV export (Wave 6) | 1 |
| `shares.md` | Owner share create/list/revoke + public redacted viewer (Wave 6) | 6 |
| **Wave 6 subtotal** | | **15** |
| `outbox.md` | Outbox acknowledgement (record-keeping, not mutation replay) (Wave 7) | 1 |
| `ai.md` | AI settings, per-group flags, perception, generative suggestions, audit (Wave 7) | 21 |
| **Wave 7 subtotal** | | **22** |
| **Total** | | **140** |

Each fixture states, per route: absolute path (`/api/v1` + the `routes_host.go` path), the handler function and file:line, the actual auth enforcement verified in code (not assumed from `module.json`'s `auth` field), success/failure status codes, and a sanitized JSON example for at least one success and one meaningful failure. All example data uses fake UUIDs (`00000000-...` pattern), fake names/dates, and no real tokens, measurements, or user data.

## Master route inventory

`/api/v1` is the absolute prefix for every route below (confirmed by `lib/core/api/pantry_api_paths.dart`'s existing convention and `docs/wardrobe/WARDROBE_RECOVERY_PLAN.md`'s API audit table).

### Items (`items.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/items | any authenticated | 200 | 500 (unexpected) | no |
| GET | /wardrobe/items/{id} | any authenticated | 200 | 400, 404, 500 (soft-deleted item — bug, see blockers) | no |
| POST | /wardrobe/items | owner | 201 | 400, 403, 422 | no |
| PUT | /wardrobe/items/{id} | owner | 200 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/items/{id} | owner | 204 | 400, 403, 404 | **yes** |

### Location (`location.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/items/{id}/location | any authenticated | 200 | 400, 404, 422 | no |
| POST | /wardrobe/items/{id}/move | owner | 200 | 400, 403, 404, 422 | no |
| GET | /wardrobe/locations/unknown | any authenticated | 200 | 422 | no |

### Media (`media.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/items/{id}/photos | any authenticated | 200 | 400, 404, 422 | no |
| POST | /wardrobe/items/{id}/photos | owner | 201 | 400, 403, 404, 413, 422 | no |
| PATCH | /wardrobe/items/{id}/photos/{photoID} | owner | 200 | 400, 403, 404, 409, 422 | no |
| DELETE | /wardrobe/items/{id}/photos/{photoID} | owner | 204 | 400, 403, 404, 409, 422 | no |
| POST | /wardrobe/items/{id}/photos/{photoID}/cutout | owner | 204 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/items/{id}/photos/{photoID}/cutout | owner | 204 | 400, 403, 404, 422 | no |

### Search + saved views (`search.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/search | any authenticated | 200 | 400 | no |
| GET | /wardrobe/saved-views | any authenticated | 200 | — | no |
| POST | /wardrobe/saved-views | owner | 200 | 403, 409, 400 | no |
| PUT | /wardrobe/saved-views/{id} | owner | 200 | 403, 400, 404, 409 | no |
| DELETE | /wardrobe/saved-views/{id} | owner | 204 | 403, 400, 404 | no |
| POST | /wardrobe/saved-views/reorder | owner | 204 | 403, 400 | no |
| POST | /wardrobe/saved-views/{id}/pin | owner | 204 | 403, 400, 409 | no |
| POST | /wardrobe/saved-views/{id}/apply | any authenticated | 200 | 400, 404 (unverified) | no |

### Status / timeline (`status_timeline.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/items/{id}/timeline | any authenticated | 200 | 400, 422 | no |
| POST | /wardrobe/items/{id}/status | owner (test-verified) | 200 | 400, 403 (test-verified), 422 (test-verified) | no |

### Wear + cost-per-wear (`wear.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/items/{id}/wear | owner | 201 (200 idempotent branch unreachable via HTTP) | 400, 422 | no |
| GET | /wardrobe/items/{id}/wear/today-count | any authenticated | 200 | 400, 404, 422 | no |
| GET | /wardrobe/wear/today | any authenticated | 200 | 422 | no |
| POST | /wardrobe/wear/rebuild | owner | 200 | 403, 422 | no |
| GET | /wardrobe/dashboard/cost-per-wear | any authenticated | 200 | 400, 422 | no |

### Care / wash / damage notes (`care.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/items/{id}/care | any authenticated | 200 | 400, 404, 422 | no |
| PUT | /wardrobe/items/{id}/care | owner | 200 | 400, 401, 403, 422 | no |
| POST | /wardrobe/items/{id}/wash | owner | 201 | 400, 401, 403, 422 | no |
| GET | /wardrobe/items/{id}/wash | any authenticated | 200 | 400, 422 | no |
| POST | /wardrobe/items/{id}/damage-notes | owner | 201 | 400, 401, 403, 422 | no |
| GET | /wardrobe/items/{id}/damage-notes | any authenticated | 200 | 400, 422 | no |
| GET | /wardrobe/care/search | any authenticated | 200 | 422 | no |

### Lending + borrowing (`lending.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/items/{id}/lend | owner | 201 | 400, 401, 403, 409, 422 | no |
| POST | /wardrobe/items/{id}/lend/return | owner | 200 | 400, 401, 403, 422 (also covers "not found") | no |
| GET | /wardrobe/lending/active | any authenticated | 200 | 422 | no |
| POST | /wardrobe/borrowing | owner | 201 | 400, 401, 403, 422 | no |
| POST | /wardrobe/borrowing/{id}/return | owner | 200 | 400, 401, 403, 422 (also covers "not found") | no |
| GET | /wardrobe/borrowing/active | any authenticated | 200 | 422 | no |

### Looks (`looks.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/looks | owner | 201 | 400, 401, 403, 422 | no |
| GET | /wardrobe/looks | any authenticated | 200 | — | no |
| GET | /wardrobe/looks/{id} | any authenticated | 200 | 400, 404 | no |
| PUT | /wardrobe/looks/{id} | owner | 200 | 400, 401, 403, 404, 422 | no |
| DELETE | /wardrobe/looks/{id} | owner | 200 | 400, 401, 403, 404 | no |
| POST | /wardrobe/looks/{id}/clone | owner | 201 | 400, 401, 403, 404 | no |
| PUT | /wardrobe/looks/{id}/items/{itemID} | owner | 200 | 400, 401, 403, 404, 422 (item-not-in-look uses 422, not 404) | no |
| DELETE | /wardrobe/looks/{id}/items/{itemID} | owner | 200 | 400, 401, 403, 404, 422 (same 422-not-404 note) | no |

### Rules (`rules.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/rules | owner | 201 | 400, 401, 403, 422 | no |
| GET | /wardrobe/rules | any authenticated | 200 | — | no |
| PUT | /wardrobe/rules/{id} | owner | 200 | 400, 401, 403, 404, 422 | no |
| DELETE | /wardrobe/rules/{id} | owner | 200 | 400, 401, 403, 404 | no |
| GET | /wardrobe/items/{id}/rules | any authenticated | 200 | 400, 404 | no |

### Sets (`sets.md`) — non-functional stub, see blockers
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/sets | any authenticated | 200 (always empty list) | — | no |
| POST | /wardrobe/sets/{id}/move | owner | 202 (fake-accept, nothing moved) | — | no |
| POST | /wardrobe/sets/{id}/wear | owner | 202 (fake-accept, nothing logged) | — | no |

### Calendar / plans (`calendar.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/calendar | any authenticated | 200 | — | **yes** |
| POST | /wardrobe/plans | owner | 201 | — | **yes** |
| PUT | /wardrobe/plans/{id} | owner | 200 (note: `note` field update never actually takes effect — see blockers) | — | **yes** |
| DELETE | /wardrobe/plans/{id} | owner | 200 | — | **yes** |

### Reports (`reports.md`)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/reports/{verb} | any authenticated (never owner-gated) | 200 | 400, 422 | **yes** |

### Trips / packing (`trips.md`, Phase 5)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/trips | owner | 201 | 400, 403, 422 | no |
| GET | /wardrobe/trips | any authenticated | 200 | — | no |
| GET | /wardrobe/trips/{id} | any authenticated | 200 | 400, 404 | no |
| PUT | /wardrobe/trips/{id} | owner | 200 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/trips/{id} | owner | 200 | 400, 403, 404 | no |
| POST | /wardrobe/trips/{id}/items | owner | 201 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/trips/{id}/items/{packItemID} | owner | 200 | 400, 403, 404 | no |
| PATCH | /wardrobe/trips/{id}/items/{packItemID}/state | owner | 200 | 400, 403, 404, 422 | no |
| POST | /wardrobe/trips/{id}/items/from-look | owner | 201 | 400, 403, 404, 422 | no |
| POST | /wardrobe/trips/{id}/warnings | any authenticated | 200 | 400, 404 | no |
| POST | /wardrobe/trips/{id}/warnings/dismiss | owner | 200 | 400, 403, 404, 422 | no |

### Wishlist (`wishlist.md`, Phase 5)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/wishlist | owner | 201 | 400, 403, 422 | no |
| GET | /wardrobe/wishlist | any authenticated | 200 | — | no |
| GET | /wardrobe/wishlist/{id} | any authenticated | 200 | 400, 404 | no |
| PUT | /wardrobe/wishlist/{id} | owner | 200 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/wishlist/{id} | owner | 200 | 400, 403, 404 | no |
| POST | /wardrobe/wishlist/{id}/price-events | owner | 201 | 400, 403, 404, 422 | no |
| GET | /wardrobe/wishlist/{id}/price-events | any authenticated | 200 | 400, 404 | no |
| GET | /wardrobe/wishlist/{id}/advice | any authenticated | 200 | 400, 404 | no |
| POST | /wardrobe/wishlist/{id}/fulfill | owner | 200 | 400, 403, 404, 422 | no |

### Resale (`resale.md`, Phase 5)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/items/{id}/resale | any authenticated | 200 | 400, 404 | no |
| POST | /wardrobe/items/{id}/resale | owner | 201 | 400, 403, 404, 422 | no |
| PUT | /wardrobe/items/{id}/resale | owner | 200 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/items/{id}/resale | owner | 200 | 400, 403, 404 | no |
| POST | /wardrobe/items/{id}/resale/reduce | owner | 200 | 400, 403, 404, 422 | no |
| POST | /wardrobe/items/{id}/resale/sold | owner | 200 | 400, 403, 404, 409 (below-floor without force) | no |
| POST | /wardrobe/items/{id}/resale/unmark | owner | 200 | 400, 403, 404, 409 | no |
| GET | /wardrobe/items/{id}/resale/description | any authenticated | 200 (text/plain) | 400, 404 | no |
| GET | /wardrobe/items/{id}/resale/export | any authenticated | 200 (zip bytes) | 400, 404 | **yes** |
| POST | /wardrobe/items/{id}/resale/photos | owner | 201 | 400, 403, 404, 422 | no |
| DELETE | /wardrobe/items/{id}/resale/photos/{photoID} | owner | 200 | 400, 403, 404 | no |

### Duplicate & similarity detection (`dedup.md`, Phase 5)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/dedup/compare | any authenticated | 200 | 400, 422 | no |
| POST | /wardrobe/dedup/dismiss | owner | 200 | 400, 403, 422 | no |
| GET | /wardrobe/dedup/flag | any authenticated | 200 | 422 | no |
| PUT | /wardrobe/dedup/flag | owner | 200 | 400, 403, 409, 422 | no |
| POST | /wardrobe/dedup/precision | owner | 201 | 400, 403, 422 | no |

### Bulk operations (no dedicated fixture — Wave 5 addition)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/bulk | owner | 200 | 400, 403, 422 | no |
| POST | /wardrobe/bulk/{id}/undo | owner | 200 | 400, 403, 404, 409 | no |

### Style profile (no dedicated fixture — Wave 5 addition)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/style-profile | owner | 200 | 403 | no |
| POST | /wardrobe/style-profile/recompute | owner | 200 (30s cooldown returns cached profile silently, not 429) | 403 | no |

### Import (`import.md`, Wave 6)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/import/capabilities | any authenticated | 200 | — | **yes** |
| POST | /wardrobe/import/paste | owner | 201 | 400, 422 | **yes** |
| POST | /wardrobe/import/barcode | owner | 201 | 400, 422 | **yes** |
| POST | /wardrobe/import/url | owner | 200 (200 even on fetch failure — see import.md) | 400, 422 | **yes** |
| GET | /wardrobe/import/preview/{source_id} | any authenticated | 200 | 400, 404 | **yes** |
| POST | /wardrobe/import/apply | owner | 200 | 400, 422 | **yes** |
| POST | /wardrobe/import/reject | owner | 204 | 400, 422 | **yes** |
| POST | /wardrobe/import/spreadsheet | owner | 201 | 400, 422 | **yes** |

### Export (`export.md`, Wave 6)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/export | owner | 200 (streamed CSV) | 500 (see blockers — bad input is 500, not 400) | no |

### Sharing (`shares.md`, Wave 6)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/shares | owner | 201 | 400, 403, 422 | **yes** |
| GET | /wardrobe/shares | any authenticated | 200 | — | **yes** |
| DELETE | /wardrobe/shares/{id} | owner | 200 | 400, 404 | **yes** |
| GET | /wardrobe/shares/{token} | **public, no middleware** | 200 | 400, 404, 410 | **yes** |
| GET | /wardrobe/shares/{token}/items | **public, no middleware** | 200 | 400, 404, 410 | **yes** |
| GET | /wardrobe/shares/{token}/items/{id} | **public, no middleware** | 200 | 400, 404, 410 | **yes** |

### Outbox acknowledgement (`outbox.md`, Wave 7)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| POST | /wardrobe/outbox/ack | global `User.IsOwner` (not active-group role — see blockers) | 200 | 400, 401, 403, 409, 422 |

Record-keeping only — does not replay a mutation. No mutation endpoint
itself is idempotent (no `Idempotency-Key`/client-id/version anywhere in
the backend); see `outbox.md` for the exact double-send effect of every
mutation the app may replay.

### AI: settings (`ai.md`, Wave 7)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/ai/settings | any authenticated | 200 | — | no |
| PUT | /wardrobe/ai/settings | owner | 200 | 400, 422, 503 | no |
| POST | /wardrobe/ai/settings/test | owner | 200 (ready) / 422 (not ready) | 400 | no |

PUT is a full replace of the settings resource (omitted fields are zeroed,
except the stored API key when `api_key` is omitted).

### AI: perception (`ai.md`, Wave 7)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/perception/flag | any authenticated | 200 | — | no |
| PUT | /wardrobe/perception/flag | owner | 200 | 400, 422 | no |
| POST | /wardrobe/perception/proposals | owner | **always 503** (nil runner) | 400, 409 | no |
| GET | /wardrobe/perception/proposals | any authenticated | 200 | — | no |
| GET | /wardrobe/perception/proposals/{id} | any authenticated | 200 | 404 | no |
| POST | /wardrobe/perception/proposals/{id}/accept | owner | 200 | 404, 409 | no |
| POST | /wardrobe/perception/proposals/{id}/reject | owner | 200 | 404, 409 | no |
| POST | /wardrobe/perception/proposals/{id}/undo | owner | 200 | 404, 409 | no |
| GET | /wardrobe/perception/batches | any authenticated | 200 | — | no |
| POST | /wardrobe/vision/ocr | owner | 200 (always `unavailable:true`) | 409 | no |

The route mounter wires `NewWardrobePerception(db, nil, aiSettings)` — the
run callback is nil, so submit always 503s on the installed host.

### AI: generative suggestions (`ai.md`, Wave 7)
| Method | Path | Auth | Success | Failure | module.json |
|---|---|---|---|---|---|
| GET | /wardrobe/suggestions/flag | any authenticated | 200 | — | no |
| PUT | /wardrobe/suggestions/flag | owner | 200 | 400, 422 | no |
| POST | /wardrobe/suggestions | owner | 202 | 400, 409, 422 | no |
| GET | /wardrobe/suggestions | any authenticated | 200 | — | no |
| GET | /wardrobe/suggestions/{id} | any authenticated | 200 | 404 | no |
| POST | /wardrobe/suggestions/{id}/accept | owner | 200 | 404, 409 | no |
| POST | /wardrobe/suggestions/{id}/reject | owner | 200 (200 if already rejected) | 404 | no |
| GET | /wardrobe/suggestions/audit | any authenticated | 200 | — | no |

The create-side gate reads a **global** `AppSetting` key that no route ever
writes (independent of the per-group flag above) — 409 in practice on the
installed host regardless of what the flag reports.

## Enum ledger (exact strings, from code, not assumption)

- **Item**: `wardrobe_type` (7 values); `attributes.category` (15); `.pattern` (9); `.size_system` (6); `.fit` (6); `.usage_frequency` (6); `purchase.return_status` (5); `purchase.currency` free-form (regex-validated, not an enum); per-type `long_tail` attribute-key allowlist. — `items.md`
- **Location**: `pseudo_location` (9 values, e.g. laundry/storage-style pseudo-locations distinct from real physical locations). — `location.md`
- **Media**: `photo_type` (9 values). — `media.md`
- **Status/lifecycle**: item lifecycle status (16 values, `wardrobe_status_event.go:24-29`); status source (7 values, `source.go:9-17`). — `status_timeline.md`
- **Search**: `FieldKey` filter/sort keys (`category`, `wardrobe_type`, `pattern`, `size_system`, `fit` indexed; `name`, `item_type`, `category`, `created_at` sortable, though only `name`/`created_at` actually reorder results); `FilterValue.Op` (`eq`, `in`); statsvc `Sort` (5 values) / `Order` (`asc`, `desc`). — `search.md`
- **Wear**: `kind` (`manual`, `passive`, `correction` — `passive` unreachable via the current HTTP surface). — `wear.md`
- **Care**: `wash_temp` (`wash_cold`, `wash_30`, `wash_40`, `wash_60`, `wash_95`); `wash_process` (`wash_gentle`, `wash_normal`, `wash_hand`); `bleach` (`bleach_none`, `bleach_any`, `bleach_only`); `dry` (`dry_tumble`, `dry_natural`, `dry_both`); `iron` (`iron_none`, `iron_low`, `iron_medium`, `iron_high`); `professional_care` (`prof_clean`, `prof_none`); `symbol_standard` (only `iso_3758` exists today). Each field is independently optional/nullable. — `care.md`
- **Lending/borrowing**: `condition_before`/`condition_after` (`new`, `excellent`, `good`, `fair`, `poor`). Borrowing records carry no comparable condition enum in this snapshot beyond free-text `description`. — `lending.md`
- **Looks**: `occasion` (12 values incl. `any`); `season` (5, incl. `all_season`); `weather` (7, incl. `any`); `dress_code` (9, incl. `none`); `source` (server-only, `manual`/`cloned`/`template`/`imported`); look-item `role` (7, incl. `other`). — `looks.md`
- **Rules**: `kind` (`excludes`, `requires`, `clashes_with`, `restricted_to`); `subject_kind` (`item`, `category`, `subcategory`, `colour`, `season`, `formality`, `care_class`); `target_kind` (`item`, `category`, `colour`, `season`, `formality`, `care_class`, `any` — has `any` but lacks `subcategory`, a genuinely different set from `subject_kind`, not a superset); `severity` (`warning`, `block`). — `rules.md`
- **Calendar**: `plan_states[].state` (`matched`, `different`, `not_logged`, or `""` meaning a future/not-yet-evaluated day — not an error state). — `calendar.md`
- **Reports**: verb path param, closed set `keep, repair, sell, donate, replace, buy` (code-verified against `validReportVerbs`, matches `module.json`'s description exactly). — `reports.md`

## Date / timestamp conventions (verified, not assumed)

- Every timestamp field observed across all 13 fixtures is **RFC3339** (`2026-02-01T10:00:00Z` style) — no bare date-only field was found anywhere in this Phase 0 scope (contrary to the plan doc's general expectation that some fields would be date-only; calendar `plans` use a `date` field that is date-only at the wire level per the Calendar fixture — verify exact field name against `calendar.md` before modeling, since this ledger aggregates but the fixture is authoritative).
- Nullable timestamps use `Optional().Nillable()` at the schema level and serialize as JSON `null` when unset (e.g. care's `last_washed_at`/`next_reminder_at`, lending's `condition_after`/`next_reminder_at`, borrowing's `returned_at`).
- Several "optional RFC3339 request field" inputs silently default to `time.Now().UTC()` server-side when omitted (wash `washed_at`, damage-note `noted_at`, lend `lent_on`, borrow `borrowed_at`) — Flutter should treat these as **optional** on the request DTO, never force a client-side clock value.
- Bad RFC3339 parsing on a request field is a **400**, but several downstream *business-rule* date checks (e.g. lending's `due_back` must be after `lent_on`) surface as **422**, not 400 — the distinction is "malformed" (400) vs. "well-formed but semantically invalid" (422). Do not collapse these into one client-side error path.

## Money conventions (verified)

- All money fields are **nullable integer minor units** (e.g. `deposit_minor`, `cost_per_wear_minor`), consistent with the plan's mandated convention.
- `omitempty`-style absence (not `null`) is used for some nullable money fields when the underlying value is not computable (e.g. Reports' `cost_per_wear_minor` is entirely absent, not `null`, for a never-worn item) — Flutter's JSON model must treat "key absent" and "key null" as the same "no value" case, but be aware server responses are not perfectly consistent about which representation they use per field; check each fixture's own notes.
- No response in this scope carries an explicit currency code alongside every money field — lending carries an optional free-text `currency` string, but Reports' `cost_per_wear_minor` has **no currency field at all** (flagged as "could not verify" in `reports.md` — treat the app's existing group-level currency setting as authoritative until a backend ticket resolves this).

## Pagination / cursor conventions (verified)

- **Search** (`POST /wardrobe/search`) is the only endpoint in this scope with real cursor-based pagination: an opaque base64-JSON keyset cursor of the shape `{"i": "<last_item_id>"}`, strict `>` comparison, limit clamped to `1..200` with a default of `50`. Treat the cursor as fully opaque — do not construct or parse it client-side beyond passing it back verbatim.
- **Wash events** (cap 100) and **damage notes** (cap 50) are hard server-side caps with **no client-settable limit and no cursor at all** — a client cannot page past the cap. Do not build "load more" UI against these two endpoints; if a group exceeds the cap, older history becomes unreachable through this API in its current form (worth a backend follow-up before the Lifecycle UI ships, not a Phase 0 blocker).
- **Lending/borrowing active lists**, **item list** (`GET /wardrobe/items`), **looks**, **rules**, **sets** (empty anyway) all return **unpaginated full result sets** — no cursor, no limit param observed. Do not build pagination UI against these; if/when group data volume becomes a problem, that is a backend contract gap to raise, not something to paper over client-side.

## Response envelope shapes (verified)

There is **no single uniform envelope** across the Wardrobe API — envelopes are capability-specific and must be modeled per-endpoint, not with one generic wrapper:

- Single-resource reads/writes (items, care, a single look, a single rule, a single lending detail) return the **resource object directly** at the top level — no wrapper key.
- List endpoints use a **named plural key** that varies by capability: `{"events": [...]}` (wash), `{"notes": [...]}` (damage), `{"item_ids": [...]}` (care search — bare ID list, no card data), `{"lendings": [...]}` (lending active), `{"borrowed": [...]}` (borrowing active). There is no single `data`/`items`/`results` convention — each fixture documents its exact key.
- Lending's `POST /lend` wraps its resource in `{"detail": {...}, "host_record_id": "..."}` — the only endpoint in this scope with a nested + sibling-echoed shape (`host_record_id` duplicates `detail.host_lending_record_id`).
- Error bodies observed are `{"error": "<message>"}` (simple string) for most service-level errors; the plan's "structured field errors" (`{"error": ..., "fields": [...]}`) shape exists at the host `mid/errors.go` layer but **items' Create/Update validation errors do not reach it cleanly** — see blockers below. Do not assume every 400/422 carries a `fields` array; treat the structured shape as best-effort and always have a plain-string fallback path in the error mapper.
- Reports and Calendar return richer nested objects (`coverage` + `candidates[]`, month-grid + `plan_states[]`) — see their fixtures for exact shape; these are the two "aggregate view" endpoints in this scope and don't follow the plain-resource or named-list pattern at all.

## Mandatory backend blockers ledger

Tagged **resolved** (confirmed fixed at current HEAD, safe to build against), **blocked** (a real defect the Flutter team must work around or file a backend ticket for before/while building), or **deferred-out-of-scope** (real but not this milestone's problem).

### Resolved
- Route/`module.json` drift is real (67 live-not-declared) but **is metadata staleness only** — no live route is missing or broken because of it. Do not block Phase 1 on fixing `module.json`.
- `requireWardrobeOwner` (`backend/handlers/auth.go:30`) reads the **active-group role** via `services.UseGroupRoleCtx`, not the legacy global `User.IsOwner` claim — confirmed current for every handler in this scope that calls it (items, location, media, care, lending/borrowing, looks, rules, calendar). The plan's warning about "revalidate active-group owner enforcement; do not rely on global `User.IsOwner`" is **resolved** for this entire release scope. (Sets/reports/search/wear/status use the same pattern independently — see their fixtures.)
- The historical "`DELETE /wardrobe/items/{id}` is missing" finding (`WARDROBE_RECOVERY_PLAN.md:232`) is **stale** — the route exists and is fully wired.
- Wash events are genuinely append-only at the **DB trigger layer** (not just API convention) — a migration trigger rejects UPDATE/DELETE on `wardrobe_wash_events`.
- Calendar/Plans/Reports auth matches `module.json` exactly — zero drift for these four capability groups specifically.
- Search's saved-view writes are correctly owner-gated (the historical "omits owner guard" claim is stale); search hits are already card-ready (no N+1 hydration risk, contrary to the historical claim).

### Blocked (real defects — flag to backend, do not silently work around in Flutter)
- **Critical — Media upload has no storage backend wired**: photo/cutout upload handlers accept the multipart request and return success, but **discard the file bytes** — there is no storage backend and no stable display-URL field on the photo DTO. Uploads "succeed" with nothing viewable. **This blocks any real Phase 3 photo feature** until backend wires storage; the Flutter team should build the photo UI against the fixture contract but cannot demo working uploads until this is fixed.
- **Sets is a non-functional stub, not just missing routes**: `looksvc/sets.go`'s `MoveSetItemGroup`/`LogWearSet`/`ListSets` unconditionally return an error internally; `ListSets` doesn't even call the stub (hardcodes an empty list); `MoveSet`/`WearSet` call the stub with a **nil transaction**, swallow the guaranteed error, and return a fake 202 "accepted" body — nothing is ever created, moved, or logged. There is no way, through this API, for a Set to exist at all. Per the plan's own anti-pattern guard ("do not invent set creation/update endpoints... remain hidden if the real workflow is incomplete"), **Sets must be hidden from the Phase 4 UI entirely**, not built against these three routes.
- Items: `GET /items/{id}` on a soft-deleted item returns an unhandled **500**, not 404 (unwrapped `ErrDeleted`) — file a ticket; Flutter must not special-case 500 as "deleted," treat it as a generic server error until fixed.
- Items: Create/Update field-validation errors don't reach the clean `{error, fields}` shape — they render as an escaped JSON string inside the `error` field (traced through the host's `mid/errors.go`). Flutter's error mapper needs a fallback parse path, not a hard dependency on structured field errors, for this route specifically.
- Media: `PATCH .../photos/{photoID}` is all-or-nothing (not a true partial patch) for `private`/`exportable`/`ai_shareable`.
- Location: the "unknown location" queue and move responses key by `wardrobe_profile_id` with no batch resolver back to item summaries — the UI will need an extra hydration step or a backend follow-up.
- Search: `ReorderViews`/`PinView` don't map a not-found saved view to 404 the way sibling routes do — inconsistent, unverified exact status; treat as "any non-2xx" rather than relying on 404 there.
- Search: saved views are scoped by `user_id` only, not `group_id` — a possible cross-group data leak; needs product/backend clarification before shipping saved-view sharing semantics.
- Wear: 404-vs-422 is inconsistent between sibling routes (`wear/today-count` uses 404 for "item not in group," `wear`/`status` use 422 for the same class of condition) — document per-route, do not assume one convention app-wide.
- Looks: response DTOs (`SaveResult`/`LookDetail`/`CloneResult`) have **no `json:` tags** — they serialize as capitalized Go field names (`Look`, `Items`, `NewLookID`), inconsistent with every other snake_case response in this freeze. Model these DTOs exactly as documented in `looks.md`, do not assume snake_case.
- Calendar: `PUT /plans/{id}`'s `note` field update **never actually takes effect** — `planBody.NoteSet` is declared `json:"-"` (unsettable from the wire) and the handler never sets it manually either, so `calendarsvc.UpdatePlanInput.SetNote` is always `false` and the conditional `SetNote` branch never fires. A client sending an updated `note` will see it silently ignored.
- Looks: `SwapLookItem`/`RemoveLookItem` return 422 (not 404) for "item not in this look" — same don't-assume-404 caveat as elsewhere.
- Lending: `lendsvc.hostLendingCreate`/`hostLendingMarkReturned` are **hardcoded stubs** — create always returns a fresh random UUID with no real host record backing it; mark-returned is an unconditional no-op with zero validation. Treat `host_record_id` as a purely opaque round-trip token; do not assume it references any verifiable cross-system record until a backend ticket confirms the real host integration is wired.
- Lending: not-found lookups on `lending_detail_id`/borrowing `id` in both "return" routes surface as **422, not 404** (ent's not-found error isn't special-cased) — the Flutter repository layer must not treat 422 as exclusively "bad state"; it can also mean "doesn't exist" for these two routes specifically.
- Lending: `PostReturnBorrow` silently swallows JSON decode errors and skips `DisallowUnknownFields()`, unlike every sibling write route — a backend inconsistency; do not replicate this leniency in the Dart request encoder (always send well-formed, fully-typed bodies).

### Blocked — Wave 6 additions (import/export/sharing)
- Import: `GET /import/capabilities` reports `email:true`, but `StageEmail` always fails 422 because the orchestrator's crypto dependency is nil (`orchestrator.go:215-217`) — the Flutter capability model hardcodes `email` to `false` regardless of the server's report; file a backend ticket to fix the capability report or wire crypto.
- Import: `POST /import/apply` only ever writes `ean`/`sku` to the target item (`apply.go:142-160`) — every other accepted field (`name`, `brand`, `color`, `price`, `size`, …) is recorded as a decision but never persisted, and a staged `name` only names a brand-new draft item. Worked around client-side (Wave 6) by opening the item edit form prefilled from the accepted preview fields after apply, rather than trusting apply to have saved them.
- Export: a malformed export request body returns **HTTP 500** `{"error":"Unknown Error"}`, not 400 — `newHTTPError` (`handlers/wardrobe_bulk.go:39`) returns a private error type the host's error middleware doesn't recognize. The client must not branch on 400 for export validation errors.
- Export: async export jobs are wired with a non-nil runner (unlike the Phase 0 freeze's assumption) but the *output* is broken — the "zip" payload is actually manifest JSON served with `Content-Type: application/zip`, item names in the manifest are raw UUIDs (`manifest.go:269`), all three `*_count` fields are always 0, and the job response leaks a server filesystem path via `payload_path`. Wave 6 deliberately does not wire async export jobs into the app until this is fixed.
- Sharing: `POST /shares`'s `Policy` has no server-side default-deny — every flag the client omits defaults to `false`, contrary to what the code comments imply. The client must send every flag explicitly.
- Sharing: only `redact_exact_timestamps` and `redact_private_photos` have any observable effect on `RedactedItemView` — the other five policy flags exist in the request DTO but nothing in the redaction path reads them; e.g. `description` is always returned regardless of `redact_internal_notes`.
- Sharing: `GET /shares` (list) always reports `item_count: 0` for every share — only the create response's `item_count` is correct.
- Sharing: only `GET /shares/{token}` (resolve) writes the access-audit row; `GET /shares/{token}/items` and `.../items/{id}` do not, so viewer visits that only ever call the `/items` endpoint (as the app does) are under-counted in analytics.
- Sharing: the public share routes carry no rate limiting at all (confirmed: they're mounted with an empty middleware chain, and `tierLimiter` only lives inside `userMW`) — a token is brute-forceable with no backend throttling. Not a client-side fix; flag for backend.
- Sharing: `frontend/test/e2e/wardrobe-route-load-mobile.spec.ts:37-75` (the web app's own e2e suite) has stale mocks expecting 401 for an unknown share token; the real backend returns 400 (non-UUID) or 404 (unknown UUID). Not this app's bug — flagged for the web team, not actioned here.

### Blocked — Wave 7 additions (outbox/AI)
- **No mutation endpoint honors an idempotency key.** A replayed wear
  double-logs, a replayed move writes an extra history row, a replayed
  status change 422s (no-op), a replayed create makes a duplicate item.
  `outbox/ack` only records that a replay happened after the fact — it does
  not make the replay itself safe. The Flutter offline design must not
  treat wear/move as safely replayable; see `outbox.md`.
- Outbox ack is gated on the legacy global `User.IsOwner` claim, not
  `requireWardrobeOwner` like every real mutation — a genuine group Owner
  without that global flag can mutate successfully and then get 403 acking
  it.
- Outbox ack is not transactional with the mutation it records, despite an
  internal code comment implying otherwise.
- Perception submit is unconditionally 503 (`NewWardrobePerception(db, nil, aiSettings)`)
  — no photo/OCR proposal can ever be created on the installed host.
- `RawProposal` (perception submit body) has no `json:` tags — the wire
  format is capitalized Go field names, not snake_case.
- Suggestion/perception **create** gates read a global `AppSetting` key no
  route writes, while the flag GET/PUT surface reads/writes a different,
  per-group setting — a flag showing `enabled:true` does not predict
  whether create will succeed.
- AI settings PUT accepts and stores `request_timeout_seconds: 0` literally
  instead of clamping to a default.
- AI settings test rejects `run_live_prompt:true` with a field error when
  the draft `api_key` is blank, even though a saved key would be used.
- Duplicate suggestion creation (same kind+seed) is a 422 unique-constraint
  failure, not the graceful suppress an internal comment implies.
- Perception/suggestion audit and flag-GET routes' code comments claim
  owner/admin gating that is not actually enforced — any authenticated
  group member can read them today.

### Deferred-out-of-scope (real, but not this milestone's problem)
- Care/wash/damage/lending/borrowing writes do not check whether the referenced item is soft-deleted — a client could log history against a deleted item's ID with no distinct error. New observation from this freeze (not in the historical 18-site soft-delete audit); recommend a backend follow-up, but not a Phase 0-4 blocker since it's a data-integrity edge case, not a broken happy path.
- No way to clear an already-set Care enum back to "unset" via `PUT /care` (only "leave unchanged" or "set new value") — acceptable for Phase 4 forms that simply don't expose a clear action; file a ticket if product later needs one.
- **Superseded by Wave 6 — see "Blocked — Wave 6 additions" above.** This freeze originally deferred import/export/sharing entirely, on the assumption (per the plan doc) that the assisted-import providers, async export runner, and perception runner were all mounted with nil dependencies. Re-verified at Wave 6: the import orchestrator (`importsvc.New(db, items.Service(), nil, nil, nil, nil, nil)`) and perception runner are indeed still nil-backed (screenshot/invoice/receipt import correctly report `unavailable`; AI/perception remains fully out of scope). **The async export runner is not nil** — `exportjobsvc.RunJob` is wired — but its output is broken in a different way (see the Wave 6 blockers above), which is why the app still doesn't use it. Public share routes are genuinely unauthenticated at the router level, confirmed against `routes_wardrobe.go:271-275` (zero middleware arguments on the three public routes vs. `userMW...` on every owner route) — this is now load-bearing for the Wave 6 public viewer, not just a historical note.
- `WardrobeStyleProfile`'s duplicate group-scoping index and the historical "18 unfiltered soft-delete read sites" claim from `WARDROBE_RECOVERY_PLAN.md` were **not independently re-audited** in this freeze (or at Wave 7) — still out of scope; flag for whoever next touches style-profile internals.

## Handoff note for Phase 1 (contract-drift test)

Phase 1 added `test/features/wardrobe/data/wardrobe_api_paths_contract_test.dart`, a Dart contract-drift test that compares `WardrobeApiPaths` against this fixture set. Each fixture's route-inventory table row (method + absolute path) is written as a stable, greppable table so that test can enumerate expected paths without re-parsing prose. As of Wave 6 the frozen total is **118 routes across 20 fixture files** (13 Phase 0 + 4 Phase 5 + 2 Wave 5 additions with no dedicated fixture file + 3 Wave 6). Do not add new capability groups to `WardrobeApiPaths` beyond what is frozen here without repeating this contract-freeze process for the new group first — per the plan's anti-pattern guard, no Dart model may be based solely on a UI assumption or on `docs/plan.md`.
