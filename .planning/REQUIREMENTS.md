# Requirements: Hoomi Flutter App v7.8 Printing v1.3 Frontend

**Defined:** 2026-07-18
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.
**Milestone:** v7.8 — implement Flutter side of backend v1.3 printing contract.

**Source contracts:**
- `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md`
- `~/Other/Develope/Hoomi-Modules/printing/docs/spoolman-printing-gap-report.md`

## v1 Requirements

### Filament/Manufacturer Metadata (Phase A)

- [ ] **META-01**: User can view filament `multiColorDirection` ("coaxial"/"longitudinal") on filament list and detail
- [ ] **META-02**: User can view filament `finish` ("matte"/"glossy"), `pattern` ("marble"/"sparkle"), `translucent` (bool?), `glow` (bool?) on filament list and detail
- [ ] **META-03**: User can view manufacturer `externalId` on manufacturer list and detail
- [ ] **META-04**: User can edit `multiColorDirection`, `finish`, `pattern`, `translucent`, `glow`, `externalId` on filament create/edit form
- [ ] **META-05**: User can edit manufacturer `externalId` on manufacturer create/edit form
- [ ] **META-06**: Setting `externalId` empty/whitespace-only normalizes to null on save (rejected as 422 if over 255 chars or duplicates per-group)
- [ ] **META-07**: Filament form shows "Pattern: coaxial/longitudinal" segmented control enabled only when `colors.length > 1`; disabled with informative tooltip otherwise
- [ ] **META-08**: Embedded `manufacturer` JSON object always present on Filament responses (object if linked, explicit `null` if not) — Flutter tolerates both
- [ ] **META-09**: New enums: MultiColorDirection, Finish, Pattern — exact lowercase strings; case mismatch → 422 surfaced as inline error

### Atomic Consumption Primitive (Phase B)

- [ ] **CONS-01**: User can record filament consumption by weight via `POST /spools/{id}/use {useWeightG}` from weight-adjust sheet
- [ ] **CONS-02**: User can record filament consumption by length via `POST /spools/{id}/use {useLengthMm}` (server converts via density × diameter)
- [ ] **CONS-03**: Sending both `useWeightG` AND `useLengthMm` (or neither) shows 422 error inline
- [ ] **CONS-04**: Negative values rejected with 422 error inline
- [ ] **CONS-05**: User can record scale gross weight via `PUT /spools/{id}/measure {grossWeightG}`; server computes delta, clamps to ≥0
- [ ] **CONS-06**: `grossWeightG < emptySpoolWeight` returns 422 — sheet shows inline error
- [ ] **CONS-07**: Optimistic-concurrency retry exhaustion (3 retries) returns 409 — sheet shows retry button
- [ ] **CONS-08**: Spool detail shows `firstUsedAt` timestamp (set on first positive delta; never advanced on subsequent consumption)
- [ ] **CONS-09**: Spool detail shows `lastUsedAt` timestamp (advanced on every positive-delta consumption; NOT advanced on negative deltas clamped to 0)
- [ ] **CONS-10**: `PATCH /spools/{id}/adjust-weight` (legacy absolute-setpoint) routes through atomic primitive — no separate code path; race-safe

### Auto-Archive & Weight Cascade (Phase C)

- [ ] **ARCH-01**: When `autoArchiveEmpty=true` and `weightUsed` reaches `weightTotal`, spool flips `archived=true` + new `autoArchived=true` flag; server emits WS event
- [ ] **ARCH-02**: When previously-auto-archived spool's `weightUsed` drops below `weightTotal` (e.g. manual correction), it auto-unarchives (`archived=false`, `autoArchived=false`)
- [ ] **ARCH-03**: User-archived spools (`autoArchived=false`, `archived=true`) stay archived even if weight restored — manual archive wins over auto
- [ ] **ARCH-04**: Setting `autoArchiveEmpty: bool` exposed in Settings UI; default-on toggle
- [ ] **ARCH-05**: Creating a spool without `emptySpoolWeight` cascades: explicit caller value → filament.spoolWeight → filament.manufacturer.emptySpoolWeight → 0 — atomic inside create transaction
- [ ] **ARCH-06**: Creating a filament without `spoolWeight` cascades from linked manufacturer's `emptySpoolWeight` — atomic inside create transaction
- [ ] **ARCH-07**: Update endpoints do NOT cascade (PUT preserves existing `emptySpoolWeight`/`spoolWeight` unless user sends new value)
- [ ] **ARCH-08**: Spool card visually distinguishes auto-archived from user-archived (badge/icon)

### External Catalog Browse + Import + QR Scanner (Phase D)

- [ ] **CAT-01**: User can browse global SpoolmanDB catalog via `GET /printing/external/filaments?q&page&limit` in dedicated screen
- [ ] **CAT-02**: Catalog browse supports search by name OR manufacturer (case-insensitive substring) + pagination (default limit=20, max 200)
- [ ] **CAT-03**: Browse screen is NOT tenant-scoped — every authenticated group sees the same catalog cache
- [ ] **CAT-04**: User can one-click import a catalog entry via `POST /printing/external/filaments/{externalId}/import` with optional overrides (name/material/density/diameter/colors)
- [ ] **CAT-05**: Imported filament inherits `externalId=<path param>` permanently; repeat import of same catalog entry by same group returns 422
- [ ] **CAT-06**: Import auto-creates-or-links Manufacturer by `manufacturerExternalId` (group-scoped — cross-tenant isolation holds)
- [ ] **CAT-07**: `externalCatalogEnabled: bool` setting in Settings UI; default `false` (fresh installs make no surprise network calls); browse endpoint reads cache regardless
- [ ] **CAT-08**: "Import from catalog" button on `PrintingFilamentFormDialog` opens CAT-01 browse sheet
- [ ] **CAT-09**: QR scanner screen (mobile_scanner) decodes `WEB+HOOMI:S-{id}` URI and navigates to spool detail
- [ ] **CAT-10**: QR scanner screen decodes `{baseUrl}/printing/spools/{id}` HTTP URL and navigates to spool detail
- [ ] **CAT-11**: QR scanner `FAB` available from printing module home + scanner fallback

### External Catalog Bulk Import (Phase G)

- [ ] **BULK-01**: `Settings` model gains `externalCatalogEnabled` (bool, default `false`); read on `GET /printing/settings`, flipped via `PUT /printing/settings`
- [ ] **BULK-02**: "Import from catalog" entry point beside "Add Material" on the materials screen
- [ ] **BULK-03**: Opt-in flow — when `externalCatalogEnabled=false`, show confirmation dialog; on accept, save setting then `POST /printing/external/sync` before showing catalog; skip forced sync if cache already populated
- [ ] **BULK-04**: On-demand sync via `POST /printing/external/sync` with loading state + success (`{synced, fetchedAt}`) and error mapping (409 not-enabled, 502/504 upstream, 422 shape, 503 syncer unavailable)
- [ ] **BULK-05**: Catalog rows gain multi-select checkboxes; select-visible-page; selection persists across pagination; visible selection count
- [ ] **BULK-06**: "Import selected" action capped at 100 items; blocked/disabled when 0 or >100 selected
- [ ] **BULK-07**: Bulk import via `POST /printing/external/filaments/bulk-import {items: CatalogCandidate[]}` (1–100 items); partial-success handling — valid rows import even if siblings fail
- [ ] **BULK-08**: Result dialog after bulk import shows imported/skipped(reason)/errors(error) counts + per-item details; user stays on the catalog page
- [ ] **BULK-09**: "Import JSON URL" form — arbitrary public HTTPS URL → `POST /printing/external/json/preview {url}`; renders normalized candidates in the same selectable table; URL never persisted
- [ ] **BULK-10**: Preview error mapping: 400 (missing/invalid URL), 403 (blocked scheme/credential/host/private-address/redirect), 413 (>25 MiB), 422 (malformed JSON/unsupported shape/invalid fields/>5000 candidates), 502 (DNS/conn/TLS/non-2xx), 504 (15s timeout)
- [ ] **BULK-11**: Source indicator distinguishes URL-preview results from the official cache + "Back to official catalog" control
- [ ] **BULK-12**: New `@freezed` models in `printing_models.dart`: `CatalogCandidate`, `CatalogPreview`, `CatalogBulkImportResult` (+ `CatalogImportSuccess`/`CatalogImportSkip`/`CatalogImportError`), `CatalogSyncResult`
- [ ] **BULK-13**: New path constants in `printing_api_paths.dart` (`externalSync`, `externalJsonPreview`, `externalBulkImport`) + repo methods in `printing_repository.dart` (`syncExternalCatalog`, `previewExternalJson`, `bulkImportCatalog`)
- [ ] **BULK-14**: WS event `printing.filament.created` triggers materials/filaments provider refetch after a bulk import

### Label Presets (Phase E)

- [ ] **LBL-01**: User can list label presets via `GET /printing/label-presets?page&limit`
- [ ] **LBL-02**: User can create label preset via `POST /printing/label-presets` (full 15 fields: name, paperSize, widthMm, heightMm, columns, rows, 4× margins, perItemCopies, template, qrDisplayMode)
- [ ] **LBL-03**: User can update label preset via `PUT /printing/label-presets/{id}` — full-replacement semantics
- [ ] **LBL-04**: User can delete label preset via `DELETE /printing/label-presets/{id}` — 204 on success, 404 with retry option
- [ ] **LBL-05**: User can fetch single preset via `GET /printing/label-presets/{id}` for edit form prefill
- [ ] **LBL-06**: Form validates `paperSize=custom` requires widthMm + heightMm; missing → 422 inline error
- [ ] **LBL-07**: Duplicate preset name within same group returns 422 with descriptive error
- [ ] **LBL-08**: `qrDisplayMode` enum: `url` | `webscheme` | `both` | `none` — surfaced as 4-option selector in form
- [ ] **LBL-09**: `template` field accepts free-form string ≤50 chars; client-side length validation
- [ ] **LBL-10**: Label presets are group-scoped — one group cannot read/modify another's presets (enforced server-side; Flutter UI ignores cross-group entries)

### WS Event Refetch + QR Rendering (Phase F)

- [ ] **EVT-01**: WebSocket event `printing.filament.created` invalidates filaments list provider
- [ ] **EVT-02**: WebSocket event `printing.filament.updated` refetches filament by id (payload `{id}`)
- [ ] **EVT-03**: WebSocket event `printing.filament.deleted` removes filament from local cache by id
- [ ] **EVT-04**: WebSocket events `printing.manufacturer.{created,updated,deleted}` invalidate manufacturers providers and refetch/remove by id
- [ ] **EVT-05**: WebSocket event `printing.spool.created` invalidates spools list provider
- [ ] **EVT-06**: WebSocket event `printing.spool.updated` refetches spool by id (covers /use, /measure, /adjust-weight, moonraker auto-track, auto-archive hook)
- [ ] **EVT-07**: WebSocket event `printing.spool.deleted` removes spool from local cache
- [ ] **EVT-08**: WebSocket event `printing.spool.batch` (action: "create"/"archive"/"unarchive"/"delete", ids:[]) refetches by all ids in one aggregate invalidation
- [ ] **EVT-09**: WebSocket events `printing.printer.{created,updated,deleted}` invalidate printers providers
- [ ] **EVT-10**: WebSocket event `printing.settings.updated` invalidates settings provider + downstream (autoArchiveEmpty-driven UI gating)
- [ ] **EVT-11**: WebSocket events `printing.label_preset.{created,updated,deleted}` invalidate label-presets providers
- [ ] **EVT-12**: All 16 new WS events are `Durable: true` — consumers refetch by `id` on update/delete
- [ ] **EVT-13**: Existing events `printing.spool.low` and `printing.spool.empty` continue to work unchanged

### QR Label URI Scheme

- [ ] **QR-01**: QR rendering mode `webscheme` encodes only `WEB+HOOMI:S-{id}`
- [ ] **QR-02**: QR rendering mode `url` encodes only `{baseUrl}/printing/spools/{id}`
- [ ] **QR-03**: QR rendering mode `both` produces two QR codes per label (one per URI)
- [ ] **QR-04**: QR rendering mode `none` omits QR from label
- [ ] **QR-05**: Deep-link handler in `adaptive_shell.dart` matches `WEB+HOOMI:S-*` URI scheme and routes to spool detail
- [ ] **QR-06**: `baseUrl` for QR HTTP mode resolves from existing app settings (server URL config) — fallback if unset

### Locations (Host-Owned)

- [ ] **LOC-01**: Spool create/edit form can pick a host location from `GET /locations` and persist `spool.locationId`
- [ ] **LOC-02**: QR scan navigation reads `spool.locationId` after resolving spool and can navigate to location detail (no QR format change)

## v2 Requirements (Deferred)

- **LBL-11**: Batch/PDF label rendering UI — depends on host labelmaker module's `POST /labelmaker/spool/batch` (shipped separately)
- **LBL-12**: "Refresh from catalog" action for previously-imported filaments — refreshes from upstream catalog on change (flagged in Phase 22 out-of-scope)
- **LOC-03**: Drag-drop locations board (`PrintingLocationsPlaceholder` route replacement + DnD package) — large UI scope, separate milestone
- **LOC-04**: Per-location spool ordering persistence — separate from CRUD
- **WS-14**: Real-time WS event when external catalog cache refreshes (Phase 24 defers; surface in v3.x)
- **WS-15**: Per-resource WS topic subscription (e.g. `WS /api/v1/printing/spools/{id}`) — firehose sufficient for v1.3

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend implementation changes | Hoomi Go backend is owned by backend team; v1.3 already shipped |
| OIDC / 2FA UI for printing module | No printing module authentication scheme beyond group auth |
| Reordering columns inside label preset grid editor | LBL-04 (batch/PDF render) is deferred — host labelmaker owns rendering |
| Bulk auto-archive sweep across many spools | Not in v1.3; re-evaluate if traffic warrants |
| Auto-archive on configurable threshold (not just empty) | Out of scope — server is binary at-empty |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| META-01..09 | A | Pending |
| CONS-01..10 | B | Pending |
| ARCH-01..08 | C | Pending |
| CAT-01..11 | D | Pending |
| LBL-01..10 | E | Pending |
| EVT-01..13 | F | Pending |
| QR-01..06 | F | Pending |
| LOC-01..02 | A or C (depending on cascade rules) | Pending |
| BULK-01..14 | G | Pending |

**Coverage:**
- v1 requirements: 79 total (66 functional + 13 metadata WS)
- Mapped to phases: 79
- Unmapped: 0 ✓

---
*Requirements defined: 2026-07-18 — derived from `flutter-handoff-v1.3.md` v1.3 Consolidated contract*
*Last updated: 2026-07-21 — added BULK-01..14 (Phase G: SpoolmanDB sync + JSON preview + bulk import)*
