# Roadmap: Hoomi Flutter App

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Milestones

- [x] **v1.0 MVP** — Phases 1-31 (shipped 2026-05-17)
- [x] **v2.0 UI Redesign** — Phases 33-40 (shipped 2026-05-20)
- [x] **v3.0 Complete Web Frontend Parity** — Phases 41-48 (shipped 2026-05-21) — [archive](.planning/milestones/v3.0-ROADMAP.md)
- [x] **v4.0 Pantry Module** — Phases 49-61 (shipped 2026-05-21)
- [x] **v5.0 Extended Modules** — Phases 62-65 (shipped 2026-05-22)
- [x] **v6.0 Production Hardening** — Phases 66-77 (shipped 2026-06-14) — [archive](.planning/milestones/v6.6-ROADMAP.md)
- [x] **v7.0 Module Expansion** — Phases 78-87 (shipped 2026-07-11)
- [x] **v7.1 Printing Expansion** — Phases 88-92 (shipped 2026-07-06) — [archive](.planning/milestones/v7.1-ROADMAP.md)
- [x] **v7.2 Utilities Parity** — Phase 85 (shipped 2026-07-11) — [archive](.planning/milestones/v7.2-ROADMAP.md)
- [x] **v7.3 Printing Module Compliance** — Phases 95-100 (shipped 2026-07-11)
- [x] **v7.4 App-Wide Compliance Cluster** — Phases 113-120 (shipped 2026-07-12) — [archive](.planning/milestones/v7.4-ROADMAP.md)
- [x] **v7.5 Stability & UX Audit** — Phases 121-128 (shipped 2026-07-12) — [archive](.planning/milestones/v7.5-ROADMAP.md)
- [x] **v7.5.1 Onboarding & Module Personalization** — Phases 129-138 (shipped 2026-07-13) — [archive](.planning/milestones/v7.5.1-ROADMAP.md)
- [x] **v7.6 App Correctness & Real Testing** — Phases 140-144 (shipped-with-known-debt 2026-07-13) — [archive](.planning/milestones/v7.6-ROADMAP.md)
- [x] **v7.7 Test Infrastructure Modernization** — Phases 145-148 (executed-with-known-debt 2026-07-13) — [archive](.planning/milestones/v7.7-ROADMAP.md)
- [ ] **v7.7.1 Test Mocks Completion** — Recommended follow-up to address 91 remaining runtime failures (~1-2 days)
- [ ] **v7.8 Printing v1.3 Frontend** — Phases 149-156 (initialized 2026-07-18, extended 2026-07-21) — match backend v1.3 contract across Filament/Manufacturer metadata, atomic consumption, auto-archive, external catalog, label presets, WS events + QR rendering, SpoolmanDB bulk import

<details>
<summary>📋 v7.8 Printing v1.3 Frontend (Phases 149-156) — INITIALIZED 2026-07-18, EXTENDED 2026-07-21</summary>

**Source contracts:**
- `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md`
- `~/Other/Develope/Hoomi-Modules/printing/docs/spoolman-printing-gap-report.md`

**Goal:** Implement the Flutter side of the backend's v1.3 printing contract across all six backend phases (19–24), plus the "Approved Design — External Catalog JSON + Bulk Import" amendment to backend phase 22 (SpoolmanDB on-demand sync, arbitrary-URL preview, multi-select bulk import). Seven functional phases + one ship-gate = 8 phases.

</details>

## Phases

### v7.8 Printing v1.3 Frontend (Phases 149-156)

- [x] **Phase 149: Filament/Manufacturer Metadata (A)** — backend v1.3 phase 19 — COMPLETE
- [x] **Phase 150: Atomic Consumption Primitive (B)** — backend v1.3 phase 20 — COMPLETE
- [x] **Phase 151: Auto-Archive & Weight Cascade (C)** — backend v1.3 phase 21 — COMPLETE
- [x] **Phase 152: External Catalog Browse/Import + QR Scanner (D)** — backend v1.3 phase 22 — COMPLETE
- [x] **Phase 153: Label Presets CRUD (E)** — backend v1.3 phase 23 — COMPLETE
- [x] **Phase 154: WS Events + QR Rendering (F)** — backend v1.3 phase 24 — COMPLETE
- [x] **Phase 155: SpoolmanDB Sync + JSON Preview + Bulk Import (G)** — backend v1.3 phase 22 (bulk-import amendment) — COMPLETE
- [ ] **Phase 156: Ship Gate** — verification + analyze + integration tests — GAPS FOUND

> Phase 156 verification (`.planning/phases/hoomi_app-156-ship-gate/156-VERIFICATION.md`) recorded `gaps_found` on 2026-07-22. Functional phases 149–155 are complete; milestone remains open until test, coverage, live-integration, deep-link, and audit blockers close.

---

## Phase Details

### Phase 149: Filament/Manufacturer Metadata (A)

**Goal:** Flutter's Filament and Manufacturer Freezed models gain the v1.3 metadata fields (`multiColorDirection`, `finish`, `pattern`, `translucent?`, `glow?`, `externalId` on both, plus `externalId` on Manufacturer). Filament create/edit form exposes the new fields with cross-field validation (`multiColorDirection` requires ≥2 colors) and `externalId` normalization (trim, blank→null, 255-char max, in-group uniqueness). Embedded `manufacturer` JSON object always present on Filament responses.

**Depends on:** Nothing (first v7.8 phase)

**Requirements:** META-01, META-02, META-03, META-04, META-05, META-06, META-07, META-08, META-09, LOC-01

**Backend contract:** `flutter-handoff-v1.3.md` § Phase 19

**Success Criteria** (what must be TRUE):

  1. `Filament` model extended with `multiColorDirection?`, `finish?`, `pattern?`, `translucent?`, `glow?`, `externalId?` — all nullable; `translucent`/`glow` preserve tri-state (null/false/true)
  2. `Manufacturer` model extended with `externalId?`
  3. `FilamentCreate` / `FilamentUpdate` accept all 6 new fields; PUT remains full-replacement (omitting a field → server returns stored value or clears if null sent)
  4. Three new enums registered in `printing_models.dart`: `MultiColorDirection` (`coaxial`/`longitudinal`), `Finish` (`matte`/`glossy`), `Pattern` (`marble`/`sparkle`) — exact lowercase JSON encoding
  5. `Filament.manufacturer` always non-null-or-explicit-null in JSON (no omission); Flutter decoder tolerates both
  6. `FilamentFormDialog` shows segmented control for `multiColorDirection` enabled only when `colors.length > 1`, disabled with tooltip otherwise; backend 422 surfaces as inline error
  7. `Manufacturer` form has `externalId` text field with client-side trim, length validation (≤255), and 422 error mapping for in-group duplicates
  8. New `app_en.arb` / `app_ar.arb` / `app_de.arb` keys for: `printingMultiColorDirection*`, `printingFinish*`, `printingPattern*`, `printingExternalId*` (~18 keys)
  9. `flutter analyze lib` returns 0 new errors (166 baseline held); filament + manufacturer widget tests still pass

**Plans:** TBD

---

### Phase 150: Atomic Consumption Primitive (B)

**Goal:** Flutter's weight-adjust sheet gains two new modes (By length, From scale) on top of the legacy By-weight (absolute-setpoint, now refactored). New repo methods `useSpool({weight|length})` and `measureSpool(grossGrams)`. `adjustSpoolWeight` (PATCH) routes through the same atomic primitive (no parallel code path). `firstUsedAt`/`lastUsedAt` timestamps rendered on spool detail. Optimistic-concurrency 409 surfaces as inline retry button.

**Depends on:** Phase 149 (consumes the new metadata fields for `density`/`diameter` in length→weight conversion)

**Requirements:** CONS-01, CONS-02, CONS-03, CONS-04, CONS-05, CONS-06, CONS-07, CONS-08, CONS-09, CONS-10

**Backend contract:** `flutter-handoff-v1.3.md` § Phase 20

**Success Criteria** (what must be TRUE):

  1. New `useSpool(id, {useWeightG?, useLengthMm?})` and `measureSpool(id, {grossWeightG})` repo methods — request DTOs match backend shapes exactly; 422 surfaced as inline field-level errors
  2. Sending both weight+length OR neither returns 422 — sheet shows `"Choose one of: weight or length"` inline error
  3. Negative values rejected with 422 — sheet shows inline error
  4. `PrintingWeightAdjustSheet` rebuilt with 3 tabs: "By weight (used)", "By length", "From scale" — current "advanced delta" mode deprecated; absolute-setpoint refactored to call the atomic primitive
  5. Length→weight conversion delegates to backend (no client-side math); client validates input format only
  6. Scale tab validates `grossWeightG > emptySpoolWeight`; otherwise 422 inline error
  7. Optimistic-concurrency exhaustion surfaces as 409 + retry button on sheet
  8. Spool detail screen shows `firstUsedAt` and `lastUsedAt` in the metadata section; both timestamps update on next `/use` or `/measure` response
  9. `adjustSpoolWeight` (PATCH) marked internal — calls `/use` with computed delta when going from current→new; legacy absolute-setpoint behavior preserved if value matches current
  10. New `app_en.arb` keys: `printingWeightAdjustMode*` (3 keys), `printingWeightAdjustMeasure*` (5 keys), `printingConsumptionFirstUsed`/`printingConsumptionLastUsed`
  11. Spool repository mock tests for `/use` (weight and length paths), `/measure`, optimistic-concurrency 409

**Plans:** TBD

---

### Phase 151: Auto-Archive & Weight Cascade (C)

**Goal:** Settings UI exposes `autoArchiveEmpty` toggle. Spool card visually distinguishes auto-archived from user-archived. Empty-spool-weight cascade (callers omit → filament.spoolWeight → filament.manufacturer.emptySpoolWeight → 0) and spool-weight cascade (filament.spoolWeight ← manufacturer.emptySpoolWeight) wire through the existing create forms — no client cascade math, all server-enforced. Snackbars surface auto-archive transitions triggered by WS events.

**Depends on:** Phase 150 (race-safe atomic primitive is the chokepoint for archive/unarchive)

**Requirements:** ARCH-01, ARCH-02, ARCH-03, ARCH-04, ARCH-05, ARCH-06, ARCH-07, ARCH-08

**Backend contract:** `flutter-handoff-v1.3.md` § Phase 21

**Success Criteria** (what must be TRUE):

  1. `Settings` model gains `autoArchiveEmpty: bool` (default true) — surfaced in `PrintingSettingsScreen`
  2. Toggle change persists via existing `PUT /printing/settings`; `flutter_secure_storage`-backed settings cache invalidated
  3. Spool card shows badge/icon when `autoArchived=true` vs `archived=true && autoArchived=false` — different labels (auto vs manual)
  4. Spool create form omits `emptySpoolWeight` field optionally; when omitted, server cascades; form sends `null`/`empty` rather than guessing the cascade
  5. Filament create form omits `spoolWeight` field optionally; server cascade enforced
  6. Update forms (PUT) explicitly send current values back — no silent cascade risk
  7. WS event listener (`printing_spool_event_listener.dart`) handles `printing.spool.updated` payload including `autoArchiveEmpty` evaluation — auto-archive snackbar shown when a previously-active spool flips to `autoArchived=true`
  8. Manual archive (long-press / popup menu) and auto-archive visually distinct — UI never overrides manual archive (server-side invariant, but client doesn't offer a "auto-unarchive" button for manual-archived spools)
  9. Settings screen toggle persistence tested via widget test (`printing_settings_screen_test`)
  10. New `app_en.arb` keys: `printingAutoArchiveEmpty`, `printingAutoArchiveExplanation`, `printingSpoolCardAutoArchived`, `printingSpoolCardUserArchived`, `printingExternalCatalogEnabled` (~5 keys)

**Plans:** TBD

---

### Phase 152: External Catalog Browse/Import + QR Scanner (D)

**Goal:** Dedicated catalog browse screen with search + pagination, one-click import with optional overrides, manufacturer match-or-create. QR scanner screen (frontend-only) decodes `WEB+HOOMI:S-{id}` and `{baseUrl}/printing/spools/{id}` URIs and navigates to spool detail. Setting `externalCatalogEnabled` exposed; browse endpoint reads cache regardless.

**Depends on:** Phase 149 (uses filament `externalId` for import); Phase 151 (uses `externalCatalogEnabled` setting)

**Requirements:** CAT-01, CAT-02, CAT-03, CAT-04, CAT-05, CAT-06, CAT-07, CAT-08, CAT-09, CAT-10, CAT-11, QR-05

**Backend contract:** `flutter-handoff-v1.3.md` § Phase 22

**Success Criteria** (what must be TRUE):

  1. New `ExternalFilament` and `ExternalFilamentImportRequest` Freezed models in `printing_models.dart`
  2. New `PrintingRepository.browseCatalog({q?, page, limit})` and `importCatalogEntry(externalId, {overrides?})` methods
  3. New `printing_api_paths.dart` constants: `externalFilaments`, `externalMaterials`, `importExternalFilament(id)` builder
  4. `PrintingCatalogScreen` route registered in GoRouter + manifest (`/printing/catalog`) with search bar, paginated list (page+limit query), pull-to-refresh
  5. Tap on catalog row opens `PrintingCatalogImportSheet` (preview + override fields: name, material, density, diameter, colors) → POST import → success snackbar + navigate to filament detail
  6. "Import from catalog" button added to `PrintingFilamentFormDialog` opening the browse sheet
  7. 422 on duplicate-import (per-group externalId uniqueness) surfaces as inline error
  8. 404 on stale catalog entry surfaces as inline error with "Sync catalog" CTA
  9. New `PrintingQRScanScreen` with `mobile_scanner` (formats: `qr_code`, `data_matrix`, `aztec`, `pdf417`) — decodes both URI forms and pushes SpoolDetailScreen
  10. QR scanner FAB on `PrintingDashboardScreen` and in scanner fallback menu
  11. Deep-link handler in `adaptive_shell.dart` matches `WEB+HOOMI:S-*` URI scheme (custom scheme, opens app directly), routes to `PrintingSpoolDetailScreen`
  12. New `app_en.arb` keys: `printingCatalog*` (search/noResults/import/etc, ~10 keys), `printingQRScanner*` (3 keys)
  13. Repository mock tests for browse (paginated) + import (success, 422 duplicate, 404 stale)

**Plans:** TBD

---

### Phase 153: Label Presets CRUD (E)

**Goal:** Five new endpoints wired through repo, three Freezed model trios (`LabelPreset`, `LabelPresetCreate`, `LabelPresetUpdate`), full CRUD UI (list, create, edit, delete) with all 15 fields including `paperSize=custom` validation requiring `widthMm`/`heightMm`, `qrDisplayMode` 4-option selector, `template` ≤50 chars. Group-scoped; one group cannot read another's presets.

**Depends on:** Phase 154 (consumes `qrDisplayMode` mapping for label rendering)

**Requirements:** LBL-01, LBL-02, LBL-03, LBL-04, LBL-05, LBL-06, LBL-07, LBL-08, LBL-09, LBL-10

**Backend contract:** `flutter-handoff-v1.3.md` § Phase 23

**Success Criteria** (what must be TRUE):

  1. Three new Freezed models in `printing_models.dart`: `LabelPreset`, `LabelPresetCreate` (omit `id`/`createdAt`/`updatedAt`), `LabelPresetUpdate` (full-replacement; `widthMm`/`heightMm` nullable to allow clearing)
  2. `PaperSize` enum: `A4`, `Letter`, `62mm`, `custom`
  3. `QRDisplayMode` enum: `url`, `webscheme`, `both`, `none`
  4. `PrintingRepository.getLabelPresets/getLabelPreset/createLabelPreset/updateLabelPreset/deleteLabelPreset` — 5 new methods
  5. `printing_api_paths.dart`: `labelPresets`, `labelPresetById(id)` constants
  6. `PrintingLabelPresetsScreen` route (`/printing/label-presets`) — list with FAB + popup menu (delete); tap row opens edit form
  7. `PrintingLabelPresetFormDialog` — name field, paperSize 4-option segmented control, conditional width/height rows enabled only when `custom`, columns/rows numeric inputs, 4× margin numeric inputs, perItemCopies numeric, template text input (≤50 chars), qrDisplayMode 4-option segmented control
  8. Client-side validation: name required; `paperSize=custom` → both widthMm+heightMm required; margins ≥ 0
  9. Delete confirm dialog with "Delete preset" CTA — destructive style
  10. Settings → "Label presets" navigation tile OR standalone module entry — choose the path with least duplicate navigation
  11. New `app_en.arb` keys: `printingLabelPreset*` (~25 keys covering all fields and CRUD states)
  12. Repository mock tests for list/create/update/delete (including 422 paperSize=custom missing dims, 422 duplicate name)

**Plans:** TBD

---

### Phase 154: WS Events + QR Rendering (F)

**Goal:** All 16 new durable WS topics wired through `WebSocketEvent` union and `printing_spool_event_listener.dart` refetch handlers. QR rendering mode mapping documented (`webscheme` → `WEB+HOOMI:S-{id}` only; `url` → `{baseUrl}/printing/spools/{id}` only; `both` → two QRs; `none` → no QR). `Locations` integration: spool create form picks from `/locations`, persists `locationId`.

**Depends on:** Phases 149-153 (consumes all prior layer changes)

**Requirements:** EVT-01, EVT-02, EVT-03, EVT-04, EVT-05, EVT-06, EVT-07, EVT-08, EVT-09, EVT-10, EVT-11, EVT-12, EVT-13, QR-01, QR-02, QR-03, QR-04, QR-05, QR-06, LOC-01, LOC-02

**Backend contract:** `flutter-handoff-v1.3.md` § Phase 24 + § QR Label URI scheme

**Success Criteria** (what must be TRUE):

  1. `WebSocketEvent` union in `core/websocket/websocket_event.dart` extended with 16 new event variants: `printingFilamentCreated/Updated/Deleted`, `printingManufacturer{…}`, `printingSpool{Created,Updated,Deleted,Batch}`, `printingPrinter{…}`, `printingSettingsUpdated`, `printingLabelPreset{…}` (each marked `durable: true`)
  2. `printing_spool_event_listener.dart` event-handler map extended — each handler invalidates the correct Riverpod provider (filaments, manufacturers, spools, printers, settings, label-presets) or refetches by id
  3. `printing.spool.batch` payload `{action, ids}` triggers one aggregate invalidation covering all listed ids
  4. Existing events `printing.spool.low` and `printing.spool.empty` continue working unchanged (regression-tested)
  5. `QRDisplayMode` mapping table implemented in printing repo / model: `webscheme` → emit only `WEB+HOOMI:S-{id}`; `url` → emit only `{baseUrl}/printing/spools/{id}`; `both` → emit both as two QRs; `none` → omit
  6. `baseUrl` resolves from app settings (server URL config); fallback if unset shows "Configure server URL in Settings" inline message instead of crashing
  7. Spool create/edit form lists host locations via `GET /locations` (host-owned endpoint); populates `locationId` on submit
  8. Spool detail screens show `location.name` (resolved via cached locations lookup) with tap-to-location-detail navigation
  9. New `app_en.arb` keys: `printingWS*` (3-5 keys for snackbar messages), `printingQRMode*` (already added in Phase 153 — verify), `printingLocation*` (3 keys)
  10. Widget tests for event-driven refetch (mock WebSocket fire → providers invalidated); integration smoke test covering full CRUD round trip

**Plans:** TBD

---

### Phase 155: SpoolmanDB Sync + JSON Preview + Bulk Import (G)

**Goal:** Materials screen gets a full SpoolmanDB catalog workflow beyond single-entry import: opt-in `externalCatalogEnabled` toggle drives an on-demand sync (`POST /external/sync`), multi-select checkboxes with cross-page persistence and a 100-item cap feed a partial-success bulk import (`POST /external/filaments/bulk-import`), and an "Import JSON URL" form previews candidates from any public HTTPS URL (`POST /external/json/preview`, SSRF-guarded, URL never persisted) in the same selectable table. Supersedes conflicting single-import-only assumptions from Phase 152/D for the materials screen's catalog entry point.

**Depends on:** Phase 152 (browse screen + `ExternalFilament`/import plumbing this extends)

**Requirements:** BULK-01, BULK-02, BULK-03, BULK-04, BULK-05, BULK-06, BULK-07, BULK-08, BULK-09, BULK-10, BULK-11, BULK-12, BULK-13, BULK-14

**Backend contract:** `flutter-handoff-v1.3.md` § "Approved Design — External Catalog JSON + Bulk Import" (lines 768–1162)

**Success Criteria** (what must be TRUE):

  1. New `@freezed` models in `printing_models.dart`: `CatalogCandidate`, `CatalogPreview`, `CatalogBulkImportResult` (+ `CatalogImportSuccess`/`CatalogImportSkip`/`CatalogImportError`), `CatalogSyncResult`
  2. New `printing_api_paths.dart` constants: `externalSync`, `externalJsonPreview`, `externalBulkImport`
  3. New `PrintingRepository` methods: `syncExternalCatalog()`, `previewExternalJson(url)`, `bulkImportCatalog(List<CatalogCandidate>)`
  4. `Settings` model gains `externalCatalogEnabled: bool` (default false); opt-in confirmation dialog saves the setting then syncs before showing the catalog (skipped if cache already populated)
  5. Materials screen catalog table gains multi-select checkboxes, select-visible-page, cross-page-persistent selection, and a visible selection count
  6. "Import selected" is disabled at 0 selected and blocked above 100; submits via `bulkImportCatalog` with partial-success semantics (valid rows import even if siblings are duplicate/invalid)
  7. Post-bulk-import result dialog shows imported/skipped(reason)/errors(error) counts and per-item detail; user remains on the catalog page
  8. "Import JSON URL" form accepts an arbitrary HTTPS URL, calls `previewExternalJson`, and renders normalized candidates in the same selectable table with a source indicator + "Back to official catalog" control
  9. Error mapping covers 400/403/413/422/502/504 (preview) and 409/502/504/422/503 (sync) with inline/snackbar messaging matching existing repo error-handling conventions
  10. `printing.filament.created` WS handler refetches materials/filaments after a bulk import (reuses Phase 154's listener, no new topic)
  11. New `app_en.arb` / `app_ar.arb` / `app_de.arb` keys for catalog sync, bulk-select, bulk-import result, and JSON-URL preview strings
  12. Repository mock tests for `syncExternalCatalog`, `previewExternalJson`, `bulkImportCatalog` — success + each documented error path
  13. `flutter analyze lib` returns 0 new errors (baseline held)

**Plans:** TBD

---

### Phase 156: Ship Gate

**Goal:** The v7.8 implementation is integration-tested against the live backend (or recorded fixtures), `flutter analyze` holds the 166 baseline, all 79 v1 requirements verified, and a milestone audit + verification report record the v1.3 printing frontend delivery.

**Depends on:** Phase 155

**Requirements:** All v1 requirements (META, CONS, ARCH, CAT, LBL, EVT, QR, LOC, BULK)

**Success Criteria** (what must be TRUE):

  1. `flutter analyze lib --no-fatal-infos` returns 0 errors (166 baseline info/warnings held)
  2. `flutter analyze test` returns 0 errors
  3. All new repository methods have mock tests with at least one success + 422/409/404 path per method (~33 new tests across Phases 149-155)
  4. New screens have widget tests with mocktail-stubbed repos (catalog browse, bulk-import selection + result dialog, JSON-URL preview, label-preset form, QR scanner, settings autoArchiveEmpty/externalCatalogEnabled toggles, weight-adjust 3-mode sheet)
  5. `PrintingSpoolEventListener` has tests covering all 16 new event topics + the 2 existing (`printing.spool.low` / `.empty`)
  6. Live integration round-trip: filament CRUD, spool `/use`+`/measure`, auto-archive toggle via Settings, external catalog browse+import+sync+bulk-import+JSON-preview (requires backend seeded catalog), label-preset CRUD — all reachable end-to-end without 5xx
  7. Deep-link round-trip: scan `WEB+HOOMI:S-{id}` mock QR → app opens to spool detail
  8. Milestone audit passes (verifies Phases 149-155 collectively delivered all v1.3 requirements)
  9. BACKLOG SCAN: pending `resolves_phase` todos from previous milestones re-evaluated; either assigned to a v7.8 phase or left for v7.7.1 (test mocks completion)

**Plans:** TBD

---

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 149. Filament/Manufacturer Metadata (A) | 1/1 | Complete | 2026-07-21 |
| 150. Atomic Consumption Primitive (B) | 1/1 | Complete | 2026-07-21 |
| 151. Auto-Archive & Weight Cascade (C) | 1/1 | Complete | 2026-07-21 |
| 152. External Catalog Browse/Import + QR Scanner (D) | 4/4 | Complete | 2026-07-21 |
| 153. Label Presets CRUD (E) | 3/3 | Complete | 2026-07-21 |
| 154. WS Events + QR Rendering (F) | 4/4 | Complete | 2026-07-21 |
| 155. SpoolmanDB Bulk Import (G) | 5/5 | Complete | 2026-07-22 |
| 156. Ship Gate | 0/TBD | Gaps found | 2026-07-22 |

## Coverage: v7.8 Requirements

**Total:** 79 v1 requirements mapped to 8 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|---------------|-------|
| 149 (A) | META-01..09 + LOC-01 | 10 |
| 150 (B) | CONS-01..10 | 10 |
| 151 (C) | ARCH-01..08 | 8 |
| 152 (D) | CAT-01..11 + QR-05 | 12 |
| 153 (E) | LBL-01..10 | 10 |
| 154 (F) | EVT-01..13 + QR-01..06 + LOC-01..02 | 20 |
| 155 (G) | BULK-01..14 | 14 |
| 156 | All | (verification gate) |

> Note: LOC-01 is mapped to both 149 (existence check) and 154 (consumption in spool form). Verifier should treat it as 154 ownership to avoid double-counting.

---

*Roadmap updated: 2026-07-22 (Phase 156 ship-gate verification recorded gaps_found; functional phases 149–155 marked complete; 8 phases 149-156; 79 v1 REQ-IDs mapped)*
