# Flutter `lib/features/printing/` vs Spoolman — Backend Hand-off Report

**Author:** opencode (caveman/ponytail)
**Date:** 2026-07-18
**Audience:** backend agent building parity work for `/home/kinan/Other/Develope/hoomi_app/backend/` (or its actual backend repo — confirm before starting)
**Frontend repo under audit:** `/home/kinan/Other/Develope/hoomi_app`
**Competitor repos audited:**
- `/home/kinan/Other/Develope/GitHub/Spoolman/client` (React + Refine + AntD, v0.24.0)
- `/home/kinan/Other/Develope/GitHub/Spoolman/spoolman` (FastAPI + SQLAlchemy + asyncio)

---

## 0. Headline — invert the premise

**Spoolman is not a print-management system.** It is a **filament/spool inventory tracker**. The only "printing" Spoolman does is **printing QR-code labels on paper** (`client/src/pages/printing/`). The backend has **zero** printer / print-job / queue / slicer / AMS / telemetry code.

Verified by grep against `spoolman/`: zero matches for `printer|PrintJob|spool_assignment|AMS|extruder|slicer|bambu|prusa|klipper|moonraker|octoprint|orca|queue|celery|arq|asyncio.create_task|aiohttp|mqtt` outside the four `settings_extruder_temp` field references (`spoolman/api/v1/models.py:161`, `spoolman/api/v1/filament.py:43,75,81`).

So the comparison is **inverted**: the Flutter app has **more** than Spoolman in the printing domain. Spoolman's surface is a strict subset, except for the **label-printing** flow which is its one true feature, and a handful of UX primitives the Flutter app hasn't replicated.

This report lists:
- **(P1)** features Flutter should adopt (priority order)
- **(P2)** already-parity items (skip)
- **(P3)** out-of-scope items Spoolman doesn't have (skip)

Each feature lists: **description**, **goal**, **Spoolman location** (file:line citations), **what Flutter has today**, **gap**, **suggested backend work**.

---

## 1. Priority-ordered feature gap list

### Gap A — Print presets / multi-spool batch label printing · **P1**

**Description:**
Spoolman can batch-print labels for N spools on one sheet with a reusable, named "preset" defining paper size, columns/rows, margins, item copies, template, QR mode, and text size. Presets persist as JSON in the `print_presets` global setting.

**Goal:**
Print labels for an entire inventory restock (30+ spools) in one batch instead of one-at-a-time. Save the user's layout choice so they don't reconfigure every print.

**Spoolman location:**
- Frontend model: `client/src/pages/printing/printing.tsx:6-31` (`PrintSettings`, `QRCodePrintSettings`, `SpoolQRCodePrintSettings`)
- Frontend flow: `client/src/pages/printing/index.tsx:1-71` (controller), `spoolSelectModal.tsx:1-221` (multi-select), `spoolQrCodePrintingDialog.tsx:1-367` (preset CRUD), `printingDialog.tsx:1-831` (page grid + react-to-print), `qrCodePrintingDialog.tsx:1-201` (QR rows).
- Frontend persistence: `client/src/utils/querySettings.ts:14-73` (`useGetSetting("print_presets")` + `useSetSetting`)
- Backend: nothing — Spoolman renders entirely client-side via `react-to-print` + `html-to-image`.

**What Flutter has today:**
- `lib/features/printing/ui/widgets/printing_label_sheet.dart:11` — single-spool `/labelmaker/spool/{id}?print=true` PNG; no template editor, no layout config, no presets, no multi-spool batching.

**Gap:**
- No preset CRUD
- No multi-spool batch print
- No layout/paper/margin/template controls on the Flutter side
- Server-side labelmaker renders PNG only, no PDF/grid

**Suggested backend work:**
1. New table `printing_label_preset { id, name, paper_size, custom_w_mm, custom_h_mm, columns, rows, item_copies, skip_items, margin_top/bottom/left/right_mm, printer_margin_top/bottom/left/right_mm, h_spacing_mm, v_spacing_mm, border_show_mode, template, show_qr_code_mode, qr_text_size_mm, show_content, created_at, updated_at }`.
2. New endpoints: `GET/POST/PUT/DELETE /api/v1/printing/label-presets`, `GET/POST/DELETE /api/v1/printing/label-presets/{id}`.
3. New batch endpoint: `POST /api/v1/labelmaker/spool/batch` accepting `{spool_ids: int[], preset_id: uuid, copies: int}` → returns **one multi-page PDF** (use `fpdf2` or `reportlab`) instead of N PNGs. Page grid matches preset.
4. New QR-mode endpoint behavior: `?mode=url` returns payload `{baseUrl}/spool/{id}`, default returns `WEB+HOOMI:S-{id}` (URI scheme to coordinate with Gap B).
5. Update `PrintingRepository` with `fetchLabelPresets`, `saveLabelPreset`, `deleteLabelPreset`, `printBatchLabels`.
6. New widget `printing_label_batch_sheet.dart` for multi-select spools + preset picker.
7. New widget `printing_label_preset_form_dialog.dart` for preset CRUD.
8. i18n keys: `printingLabelPreset*` (CRUD + form fields).

---

### Gap B — QR-code scanner for spool labels · **P1**

**Description:**
The phone's camera scans a QR label and navigates to the matching spool detail page. Accepts both custom URI scheme (`WEB+SPOOLMAN:S-{id}`) and HTTP URL forms.

**Goal:**
Close the loop on label printing. After sticking a QR label on a physical spool, the user can identify the spool in 3 seconds by aiming the phone, instead of search-by-name.

**Spoolman location:**
- `client/src/components/qrCodeScanner.tsx` (formats: `qr_code, micro_qr_code, rm_qr_code, data_matrix, aztec, pdf417`).
- FloatButton in `client/src/components/header/index.tsx`.
- Regex matches `web+spoolman:s-{id}` or `https?://.*/spool/show/{id}` → `navigate('/spool/show/{id}')`.

**What Flutter has today:**
- Nothing. No scanner, no decoder screen.

**Gap:**
- Entirely missing.

**Suggested backend work:**
- **No backend work required for this gap.** It's a frontend-only Flutter feature using `mobile_scanner` (check `pubspec.yaml`; if absent add `mobile_scanner: ^5.x`).
- Coordinate the URI scheme with Gap A5 above: register `WEB+HOOMI:S-{id}` (replace `HOOMI` with actual app slug — confirm) and add route handler on the deep-link side already wired into `adaptive_shell.dart`.

---

### Gap C — Spool "use filament" with 3 input modes (length / used-weight / measured-weight) · **P1**

**Description:**
One modal with three tabs to deduct filament consumption. Length mode converts mm → g via `density·diameter`. Used-weight mode deducts N grams. Measured-weight mode accepts current gross grams from a physical scale and recomputes the delta.

**Goal:**
Universal consumption-update primitive covering every real-world source: slicer reports mm, scale reports g, user reports g. One math layer, one endpoint family.

**Spoolman location:**
- Frontend: `client/src/pages/spools/functions.tsx:199-265` (`useSpoolAdjustModal`, three modes).
- Backend routes:
  - `POST /api/v1/spool/{id}/use` at `spoolman/api/v1/spool.py:107-111` (schema) + `:399-461` (handler). Body `SpoolUse { use_weight?, use_length?, change_remaining_weight? }` — mutually exclusive (`spool.py:386-402`).
  - `PUT /api/v1/spool/{id}/measure` at `spoolman/api/v1/spool.py:111` + `:373-...`. Body `SpoolMeasure { weight: <gross grams> }`.
- DB primitives: `database/spool.py:277-295` (`use_weight_safe`, atomic, race-safe), `:298-323` (`use_weight`, sets `first_used`/`last_used`, commits, WS-notifies), `:326-369` (`use_length`, runs math then `use_weight_safe`), `:372-437` (`measure`, computes `used_delta = initial_gross − tare − current_gross`, calls `use_weight`, may call `reset_initial_weight`).
- Math: `spoolman/math.py:8-25`:
  - `weight_from_length(length_mm, diameter_mm, density_g_per_cm3)` → `volume_cm3 = length_mm · (diameter/2)² · π / 1000` → `grams = volume_cm3 * density`.
  - `length_from_weight(weight_g, diameter_mm, density_g_per_cm3)` → inverse.

**What Flutter has today:**
- `lib/features/printing/data/printing_repository.dart:277` `adjustSpoolWeight` PATCHes `/spools/{id}/adjust-weight` with absolute `weightUsed`. No delta mode, no length mode, no measure mode.
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart:18` — absolute setpoint + advanced delta only.

**Gap:**
- No `POST /spools/{id}/use` equivalent with `use_weight`/`use_length` semantics
- No `PUT /spools/{id}/measure` equivalent
- No length-input mode in UI
- No scale-input mode in UI
- No atomic `UPDATE used_weight = used_weight + :w clamped to >= 0` race-safe primitive

**Suggested backend work:**
1. **Atomic primitive** in printing repo's DB layer:
   ```python
   def use_weight_safe(spool_id: uuid, use_weight_g: float) -> Spool:
       # UPDATE spool SET used_weight = MAX(used_weight + :w, 0)
       # WHERE id = :id; raise NotFound if 0 rows
       # clamping handles scale re-reads that overshoot
       # RETURNING * then ORM refresh
   ```
   Plus helpers `use_length(spool_id, use_length_mm) -> run math -> use_weight_safe` and `measure(spool_id, current_gross_g) -> compute delta -> use_weight_safe`.
2. **New endpoints:**
   - `POST /api/v1/printing/spools/{id}/use` body `{use_weight_g?: float, use_length_mm?: float}` (mutually exclusive; reject 422 if both or neither).
   - `PUT /api/v1/printing/spools/{id}/measure` body `{weight_g: <gross grams>}`.
3. **Length math helper** in `core/math.py`:
   ```python
   def weight_from_length(length_mm: float, diameter_mm: float, density_g_per_cm3: float) -> float:
       volume_cm3 = length_mm * (diameter_mm / 2) ** 2 * math.pi / 1000
       return volume_cm3 * density_g_per_cm3
   def length_from_weight(weight_g: float, diameter_mm: float, density_g_per_cm3: float) -> float:
       return weight_g / density_g_per_cm3 / ((diameter_mm / 2) ** 2 * math.pi / 1000)
   ```
4. **Timestamps:** set `first_used` if null on first increment; always update `last_used`. Emit WS event `printing.spool.updated`.
5. **Idempotency:** accept `idempotency_key` header for retries.
6. Update Flutter `PrintingRepository` with `useSpool(id, {useWeightG, useLengthMm})`, `measureSpool(id, {weightG})`. Update `PrintingWeightAdjustSheet` with three tabs: "By weight (used)", "By length", "From scale".
7. i18n keys: `printingWeightAdjustMode*`, `printingWeightAdjustMeasure*`.

---

### Gap D — Auto-archive on empty spool · **P1**

**Description:**
The moment `remaining_weight` hits 0, the spool flips `archived=true` automatically. Saves the user from forgetting to toggle dead spools.

**Goal:**
Spool list cleanliness without manual bookkeeping.

**Spoolman location:**
- Frontend only: `client/src/pages/spools/list.tsx:194-209`, `spools/show.tsx:62-76`. Note: Spoolman has **no backend hook** — auto-archive happens client-side as a useEffect.

**What Flutter has today:**
- Manual archive via `SpoolUpdate{archived}` + bulk archive at `lib/features/printing/ui/widgets/printing_spool_card.dart`.
- `PUT /api/v1/printing/spools/{id}` toggle.

**Gap:**
- No automatic archiving on weight-decrement.

**Suggested backend work:**
1. Hook into the `use_weight_safe` (Gap C) and `adjustSpoolWeight` paths:
   ```python
   if new_remaining <= 0 and spool.archived is False:
       spool.archived = True
       spool.archived_at = now()
       # emit printing.spool.updated event
   ```
2. Configurable via `PrintingSettings.autoArchiveEmpty: bool` (default `True`).
3. Emit a distinct WS event `printing.spool.archived_auto` so the Flutter side can show a snackbar.
4. Flutter side: no new endpoint needed. Add a snackbar in `PrintingSpoolEventListener` for the new event. Add `printingAutoArchiveEmpty` setting to `SettingsCreate`/`SettingsOut`.

---

### Gap E — External filament catalog (Donkie SpoolmanDB sync) · **P2** (large scope)

**Description:**
A community-curated catalog of filaments (manufacturer, name, material, density, diameter, temps, finish, multi-color direction, translucent/glow flags, spool type). Auto-synced every N seconds. UI lets the user search/browse the catalog and one-click-create an internal filament prefilled with catalog values; vendor auto-created-or-matched by `external_id`.

**Goal:**
Drop the data-entry tax. Users rarely know correct temps/density/weight for unfamiliar brands. Catalog pre-fills and keeps values accurate community-wide.

**Spoolman location:**
- Sync: `spoolman/externaldb.py:1-206`, `:21` `DEFAULT_EXTERNAL_DB_URL = "https://donkie.github.io/SpoolmanDB/"`, `:124` env override, `:129` `EXTERNAL_DB_SYNC_INTERVAL` default 3600s, `:186-206` scheduler hooks (`once` + `cyclic`).
- API: `spoolman/api/v1/externaldb.py` — `GET /api/v1/external/filament`, `GET /api/v1/external/material`.
- Frontend: `client/src/utils/queryExternalDB.ts`, `client/src/pages/filaments/filamentImportModal.tsx`.
- Vendor match by external_id: `client/src/pages/vendors/functions.ts:26-47` (`getOrCreateByExternalId`).
- Catalog fields beyond what hooni currently stores: `finish` (MATTE/GLOSSY), `multi_color_direction` (COAXIAL/LONGITUDINAL), `pattern` (MARBLE/SPARKLE), `translucent`, `glow`, `spool_type` (PLASTIC/CARDBOARD/METAL).

**What Flutter has today:**
- Nothing. No external catalog, no import modal, no `external_id` on `ManufacturerOut`/`FilamentOut`.

**Gap:**
- Entirely missing. Scope: a new table, sync scheduler, REST endpoints, settings toggle, Flutter browse/import UI, schema additions for `external_id` + finish/pattern/glow/translucent.

**Suggested backend work:**
1. New table `printing_external_filament { external_id PK, manufacturer_name, name, material, density, weight_g, spool_weight_g, spool_type, diameter_mm, color_hex, color_hexes JSON, extruder_temp_c, bed_temp_c, finish, multi_color_direction, pattern, translucent, glow, synced_at }`.
2. Sync service `core/externaldb.py` mirroring Spoolman's: `fetch_catalog()`, `apply_delta()`, scheduler-registered with `settings.EXTERNAL_DB_SYNC_INTERVAL` (default 3600s, configurable via `PrintingSettings.externalCatalogEnabled: bool`).
3. New endpoints: `GET /api/v1/printing/external/filaments`, `GET /api/v1/printing/external/materials`, `POST /api/v1/printing/external/filaments/{external_id}/import` body `{manufacturer_id?: uuid, override_fields: {...}}` -> returns new `FilamentOut` and ensures vendor with matching `external_id` is created-or-linked.
4. Schema additions to `ManufacturerOut` / `FilamentOut`: `external_id?: string`, `finish?`, `multiColorDirection?`, `pattern?`, `translucent?`, `glow?`. Optional fields — internal filaments don't need them.
5. i18n keys: `printingExternal*`, `printingFinish*`, `printingPattern*`.
6. Flutter: new `PrintingFilamentImportSheet` with search -> preview -> "Import" CTA; "Import from catalog" button on `PrintingFilamentFormDialog`.

**Risk flag:** the `external_filament` table can balloon. Add `last_synced_at`, prune rows older than N days via the same scheduler.

---

### Gap F — Locations board (drag-drop physical location assignment) · **P2**

**Description:**
A board view of named physical locations (Drawer / Shelf / Box / Cabinet). Each location shows the spools currently in it. Drag a spool between locations or reorder within a location. Location list and per-location spool ordering both persist.

**Goal:**
Find the physical spool. Once a user has 30+ spools, "where is it?" dominates lookup time over "what is it?".

**Spoolman location:**
- Frontend: `client/src/pages/locations/index.tsx`, `dnd.ts` (zustand drag store), `components/{spoolCard,spoolList,location,locationContainer}.tsx`, `locations.css`. Uses `react-dnd` HTML5 backend.
- Backend storage: location name is a **string** on the spool, not FK — `database/models.py:67` `location: Mapped[str | None]`. Per-location spool ordering lives in two settings: `locations` (list of location names) + `locations_spoolorders` (map of name -> ordered spool id list).
- Endpoint: `POST /api/v1/location` (create/upsert), `PATCH /api/v1/location/{old_name}` body `{name: new}` at `spoolman/api/v1/other.py`.

**What Flutter has today:**
- `SpoolOut.locationId?` field (UUID FK).
- Two **placeholder routes** already registered in `manifest.yaml`:
  - `/3d-printing/locations` -> `PrintingLocationsPlaceholder`
  - `/3d-printing/inventory` -> `PrintingInventoryPlaceholder`
- No real screen, no DnD, no location CRUD.

**Gap:**
- No `Location` model
- No location list / create / rename endpoints
- No DnD spool-to-location UI
- No per-location ordering persistence

**Suggested backend work (assuming FK model since hooni uses UUIDs already):**
1. New table `printing_location { id UUID PK, name TEXT UNIQUE NOT NULL, sort_order INT, created_at, updated_at }`.
2. Endpoints: `GET/POST /api/v1/printing/locations`, `GET/PUT/DELETE /api/v1/printing/locations/{id}`, `PUT /api/v1/printing/locations/{id}/spool-order` body `{spool_ids: uuid[]}`.
3. Spool endpoint already supports `locationId`. Add `PATCH /api/v1/printing/spools/{id}` with `{locationId}` for move operations. Audit log on location change for weight-history continuity.
4. Settings additions (optional): `locations_default_view` ("board" | "list").
5. Flutter: replace `PrintingLocationsPlaceholder` with `PrintingLocationsScreen` (board layout, `flutter_reorderable_grid_view` or `drag_and_drop_lists` package). New `PrintingLocationFormDialog`. New `PrintingLocationRepository`.

**Schema decision to confirm with the user:** Spoolman's `location: str` is simpler; hooni's `locationId: UUID` is more relational. If multi-tenant later, FK wins. Confirm direction before implementing.

---

### Gap G — Multi-color filament with direction (coaxial/longitudinal) · **P3**

**Description:**
A filament can be multi-colored. The *direction* (coaxial = spiral around filament cross-section vs longitudinal = stripe along its length) is metadata that changes how the color renders on the spool icon.

**Goal:**
Accurate spool visualization + future filter capability.

**Spoolman location:**
- `client/src/components/multiColorPicker.tsx` (2-14 color picker)
- `client/src/pages/filaments/model.tsx` — `IFilament.multi_color_hexes` + `multi_color_direction`
- `client/src/pages/filaments/{create,edit}.tsx` direction selector
- `spoolman/database/models.py:54` — `multi_color_direction: Mapped[str | None]`

**What Flutter has today:**
- `FilamentOut.colors: List<String>` (max 5 hex)
- `printing_filament_form_dialog.dart:159` — multi-color UI with 5-cap

**Gap:**
- No `multiColorDirection` field anywhere (model, schema, form, server).

**Suggested backend work:**
1. DB: add `multi_color_direction: Mapped[str | None]` to `printing_filament` table (nullable, values: `'coaxial'`, `'longitudinal'`).
2. Pydantic: add `multi_color_direction` to `FilamentCreate`, `FilamentUpdate`, `FilamentOut`.
3. Flutter models: same field on `FilamentCreate`/`FilamentUpdate`/`FilamentOut`.
4. UI: add segmented control to `PrintingFilamentFormDialog` ("Pattern: coaxial / longitudinal"), enabled only when `colors.length > 1`.
5. Render: pass direction to `PrintingSpoolCard` so the spool icon can pick the right visual layout.
6. i18n keys: `printingMultiColorDirection*`, `printingMultiColorDirectionCoaxial`, `printingMultiColorDirectionLongitudinal`.

---

### Gap H — WebSocket push for every CRUD mutation · **P3**

**Description:**
Every spool/filament/vendor/setting CRUD emits a WS event so connected clients can invalidate caches. Today hooni only pushes `printing.spool.low` and `printing.spool.empty`. Spoolman pushes `spool.added/updated/deleted`, `filament.added/updated/deleted`, `vendor.added/updated/deleted`, `setting.updated`.

**Goal:**
Multi-device consistency. Open Spoolman on your phone and your laptop; edits on one device appear on the other in real-time.

**Spoolman location:**
- WS manager: `spoolman/ws.py:17-106` (in-memory pub/sub, tuple-keyed).
- Trigger points (post-commit, fire-and-forget):
  - `spoolman/database/spool.py:461-475` `spool_changed()`
  - `spoolman/database/filament.py:274-289` `filament_changed()`
  - `spoolman/database/vendor.py:148-161` `vendor_changed()`
  - `spoolman/database/setting.py:65-66` `setting_changed()`
- WS endpoints: `WS /api/v1/spool[/{id}]`, `WS /api/v1/filament[/{id}]`, `WS /api/v1/vendor[/{id}]`, `WS /api/v1/setting[/{key}]`, firehose at `WS /api/v1/`.
- Event shape: `{type: "updated"|"deleted"|"added", resource: "spool"|..., date: ISO, payload: {id, ...}}`.

**What Flutter has today:**
- WS events defined in `lib/core/websocket/websocket_event.dart:53-65`: `printingSpoolLow`, `printingSpoolEmpty` only.
- Consumer: `lib/features/printing/data/printing_spool_event_listener.dart:138`.

**Gap:**
- No CRUD-level event broadcast.
- No per-spool WS subscription.

**Suggested backend work:**
1. Extend `printing_spool_event_listener` with new event types: `printing.spool.created`, `printing.spool.updated`, `printing.spool.deleted`, `printing.spool.archived`, `printing.filament.created/updated/deleted`, `printing.manufacturer.created/updated/deleted`, `printing.settings.updated`, `printing.dashboard_config.updated`.
2. Hook event emission into every printing CRUD service method (post-commit, fire-and-forget; matches Spoolman pattern).
3. Flutter: extend the `WebSocketEvent` union in `core/websocket/websocket_event.dart`. Update `PrintingSpoolEventListener` to refresh relevant controllers on each event (e.g. `printing.filament.updated` -> `ref.invalidate(printingFilamentsProvider)`).
4. Optional: add `WS /api/v1/printing/spools/{id}` per-resource subscription in addition to the existing firehose channel.

---

### Gap I — Empty-spool weight cascade (vendor -> filament -> spool) · **P3**

**Description:**
When a vendor is assigned an `emptySpoolWeight`, every filament the user creates from that vendor inherits it. When a filament is assigned a `spoolWeight`, every spool created from that filament inherits it. User sets the tare once.

**Goal:**
Eliminate repetitive tare entry.

**Spoolman location:**
- `spoolman/database/spool.py:58-61` — spool.create() inherits `spool.spool_weight` from `filament.spool_weight` -> `vendor.empty_spool_weight` cascade.
- `spoolman/database/filament.py:54-57` — filament.create() inherits from vendor.
- Pydantic field: `IVendor.empty_spool_weight?` at `client/src/pages/vendors/model.tsx`.

**What Flutter has today:**
- `ManufacturerOut.emptySpoolWeight?` exists (`printing_models.dart:161`).
- `FilamentOut.spoolWeight?` exists (`printing_models.dart:81`).
- `SpoolCreate.emptySpoolWeight?` exists (`printing_models.dart:185`).
- **No cascade logic** — user must manually copy values.

**Gap:**
- No backend cascade on create.

**Suggested backend work:**
1. In `spool.create_service`: if `emptySpoolWeight is None and filament.spoolWeight is None and filament.manufacturer?.emptySpoolWeight is not None`, cascade `manufacturer.emptySpoolWeight -> spool.empty_spool_weight`.
2. Same in `spool.batch_create_service` (the N-row batch endpoint).
3. In `filament.create_service`: cascade `manufacturer.empty_spool_weight -> filament.spool_weight` if user didn't provide.
4. Add `?cascade=false` query param to `POST /spools` and `POST /filaments` so users can opt out per-call.
5. Emit `printing.{spool,filament}.created` events with `emptySpoolWeightCascaded: bool` flag in payload for audit.

---

## 2. Already-parity / no action

Items in this table exist in both hooni and Spoolman with comparable surface. Do not duplicate work here.

| Feature | hooni location | Spoolman location |
|---|---|---|
| Manufacturer CRUD | `printing_manufacturers_controller.dart`, `/manufacturers` | `client/src/pages/vendors/`, `/api/v1/vendor` |
| Filament CRUD | `printing_filaments_controller.dart`, `/materials` | `client/src/pages/filaments/`, `/api/v1/filament` |
| Spool CRUD + archive | `printing_spools_controller.dart`, `/spools` | `client/src/pages/spools/`, `/api/v1/spool` |
| Multi-color filament (colors only — direction is Gap G) | `FilamentOut.colors` | `IFilament.multi_color_hexes` |
| Extra-field defs | `printing_extra_field_defs_controller.dart`, `/extra-field-defs` | `client/src/pages/settings/extraFieldsSettings.tsx`, `/api/v1/field` |
| Spool-show page | `printing_spool_detail_screen.dart` | `client/src/pages/spools/show.tsx` |
| Bulk ops | `bulkDeleteSpools` / `bulkUpdateSpools` | Spoolman only has single PATCH (gap on Spoolman's side, not ours) |
| Settings page (low-stock / window / retention) | `printing_settings_screen.dart` | Spoolman has global KV settings — UI different but feature parity |
| Label PNG endpoint | `/labelmaker/spool/{id}` | `client/src/pages/printing/` (but client renders entirely, see Gap A) |
| Multi-tenancy / roles / quota | n/a | n/a (Spoolman has no auth) |

---

## 3. Out-of-scope (Spoolman doesn't have these — keep them as hooni advantages)

| Feature | hooni location | Spoolman has? |
|---|---|---|
| Moonraker/Klipper printer fleet | `printing_printers_controller.dart` | No |
| Print job lifecycle | `printing_spools_controller.dart` (job CRUD) + `SpoolOut` weight-history sources `print_job` / `auto_track` | No |
| Print job auto-tracking from Moonraker | `PrintingPrinterAutoJobsSection` | No |
| Analytics dashboard (7 widgets) | `printing_analytics_controller.dart` + charts | No |
| Drag-reorder dashboard config | `printing_dashboard_config_screen.dart` | No |
| JSON backup / import (25 MiB envelope) | `printing_backup_screen.dart` | No (only raw SQLite backup) |
| Resin fields (wavelength / exposure / viscosity) | `FilamentOut` | No |
| Weight-history with pagination + 3 sources | `WeightHistoryScreen` / `WeightHistoryEntry` | No |
| Low-stock alerts (server + local fallback) | `PrintingSpoolEventListener` / `/spools/low` | No |
| Batch spool create (<=50 rows) | `PrintingBatchSpoolFormSheet` | No |

**Action:** none. These are hooni advantages; do not "align" with Spoolman by removing.

---

## 4. Cross-cutting behaviors worth copying (small, isolated)

| Behavior | Spoolman location | hooni today | Suggestion |
|---|---|---|---|
| Race-safe atomic weight increment | `database/spool.py:277-295` `use_weight_safe` | `adjustSpoolWeight` uses absolute setpoint | Use the increment primitive in Gap C |
| `first_used`/`last_used` auto-set on first/last use | `database/spool.py:298-323` | `SpoolOut.firstUsedAt?`/`lastUsedAt?` exist but no setter | Set in Gap C/D hooks |
| Per-resource WS topic (`/spool/{id}` vs `/spool`) | `ws.py:17-49` | Single firehose | Add per-id topic in Gap H |
| Single-math-layer length<->weight conversion | `spoolman/math.py:8-25` | Inline `density·volume` in models | Centralize in Gap C |
| Auto-archive on empty (client-side today in Spoolman) | `spools/list.tsx:194-209` | Manual toggle | Move server-side as Gap D |

---

## 5. Localization comparison

| | hooni | Spoolman |
|---|---|---|
| Languages | 3 (en, de, ar) | **24** (en, sv, de, es, zh, zh-Hant, pl, ru, cs, nb-NO, nl, fr, hu, it, uk, el, da, pt, fa, ro, ja, pt-BR, ta, th, lt, tr) |
| CI coverage gate | manual | `scripts/check-i18n.js` — fails CI if >=50% translated locale undeclared |

**Action for backend agent:** none — purely a frontend/ops concern. Flag the gap to the frontend hand-off agent.

---

## 6. Recommended execution order

The backend agent should tackle gaps in this order (each unblocks the next):

1. **Gap C** — atomic `use_weight_safe` + `/spools/{id}/use` + `/spools/{id}/measure` + length math. This is the foundational primitive; Gap D hooks into it.
2. **Gap D** — auto-archive hook inside Gap C's `use_weight_safe`.
3. **Gap I** — empty-spool-weight cascade in spool/filament create.
4. **Gap H** — WS CRUD events, since Gaps C+D+any future feature emit them.
5. **Gap G** — `multiColorDirection` column + schema.
6. **Gap F** — locations model + endpoints (FK vs string-name — **confirm with user first**).
7. **Gap A** — label presets + batch print PDF endpoint (depends on labelmaker existing; coordinate with existing `/labelmaker/spool/{id}` route).
8. **Gap E** — external catalog sync (largest scope; defer or split into its own phase).

**Frontend-only gaps** (no backend work):
- **Gap B** — QR scanner.

---

## 7. Open questions to resolve before coding

1. **Location model:** confirm FK `locationId: UUID` (current hooni) vs Spoolman's `location: str` decision. Affects Gap F schema and existing migration.
2. **External catalog source URL:** Spoolman uses `https://donkie.github.io/SpoolmanDB/` as default. Does hooni want to use the same source, fork it, or self-host? Affects Gap E.
3. **App URI scheme for QR labels:** Spoolman uses `WEB+SPOOLMAN`. What does hooni use? Affects Gap A QR mode + Gap B scanner regex.
4. **Base URL for QR HTTP mode:** Spoolman reads `setting.base_url` first, falls back to `window.location.origin`. Where does hooni store `base_url` (TenantSettings? another module)? Affects Gap A behavior.
5. **PDF generation library preference:** `fpdf2` vs `reportlab` vs `weasyprint`. Affects Gap A batch endpoint.
6. **Multi-tenant scoping for label presets / locations:** Spoolman is single-tenant (global `print_presets` setting). If hooni is multi-tenant, presets need a `tenantId` FK and label-presets become `GET /api/v1/printing/label-presets` filtered by tenant. Affects Gap A.

---

## 8. File:line index for quick reference

**hooni (frontend today):**
- Repository (965 LOC): `lib/features/printing/data/printing_repository.dart:1-965`
- Models (1179 LOC): `lib/features/printing/models/printing_models.dart:1-1179`
- Path constants: `lib/core/api/printing_api_paths.dart`
- Routes: `lib/core/routing/generated/manifest.yaml:443-579`
- WS events: `lib/core/websocket/websocket_event.dart:53-65`
- Event listener: `lib/features/printing/data/printing_spool_event_listener.dart:26-138`
- l10n keys: `lib/l10n/app_en.arb` (`printing*`, 330 unique)

**Spoolman backend:**
- App entry: `spoolman/main.py:51-205`
- Router registry: `spoolman/api/v1/router.py:28-114`
- Spool endpoints (only print-adjacent surface): `spoolman/api/v1/spool.py:107-461`
- Spool DB primitives: `spoolman/database/spool.py:277-485`
- Math: `spoolman/math.py:8-25`
- WS pub/sub: `spoolman/ws.py:17-106`
- Scheduler hooks: `spoolman/main.py:181-183`, `spoolman/externaldb.py:186-206`
- Env vars: `spoolman/env.py:43-468`
- Models: `spoolman/database/models.py:15-118`

**Spoolman frontend:**
- Printing route: `client/src/pages/printing/index.tsx:1-71`
- Presets / model: `client/src/pages/printing/printing.tsx:6-126`
- Preset CRUD UI: `client/src/pages/printing/spoolQrCodePrintingDialog.tsx:1-367`
- Label render engine: `client/src/pages/printing/printingDialog.tsx:1-831`
- QR dialog: `client/src/pages/printing/qrCodePrintingDialog.tsx:1-201`
- Spool select: `client/src/pages/printing/spoolSelectModal.tsx:1-221`
- QR scanner: `client/src/components/qrCodeScanner.tsx`
- Spool adjust modal: `client/src/pages/spools/functions.tsx:199-265`
- Locations board: `client/src/pages/locations/index.tsx` + `dnd.ts`
- External DB: `client/src/utils/queryExternalDB.ts`
- Settings persistence: `client/src/utils/querySettings.ts:14-73`

---

## 9. Hand-off checklist for the backend agent

- [ ] Resolve §7 open questions 1–6 with the user before starting
- [ ] Read this report end-to-end
- [ ] Start with Gap C (atomic primitives); verify atomicity with concurrent-request test
- [ ] Add WS events (Gap H) before any UI work depends on them
- [ ] Run `flutter pub get && flutter analyze` after each merged PR against the Flutter side to catch Pydantic <-> Dart model drift
- [ ] Add OpenAPI schema examples for every new endpoint so Flutter codegen stays clean
- [ ] Update `lib/core/api/printing_api_paths.dart` constants file in lockstep with each new route

---

End of report.
