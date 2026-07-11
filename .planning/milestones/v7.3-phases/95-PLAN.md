# Phase 95: Path + DTO foundational fixes — Plan

**Phase goal:** Eliminate the 12 silent breakages that prevent Flutter `lib/features/printing/` from correctly talking to the Hoomi backend's 3D Printing v1.0.0 API. No UI changes; pure data-layer + repository correctness.

**Approach:** TDD red-green. Each sub-plan writes failing tests first, then fixes the source to make them green. Bottom-up: constants → models → repo → consumer sheets.

**Verification:** `flutter analyze` clean, `flutter test` green for all printing tests, manual curl smoke against `/printing/materials` and `/printing/spools/bulk` confirms.

---

## Sub-plan 95-01 — Path rename + envelope parser

### Files

- `lib/core/api/printing_api_paths.dart` — rename `filaments`/`filament()` → `materials`/`material()`
- `lib/features/printing/data/printing_repository.dart` — add `_parseListOrEnvelope` helper; refactor `fetchFilaments/fetchManufacturers/fetchSpools/fetchSpoolJobs` to use it

### Tasks

1. **Tests first** (red):
   - `test/features/printing/data/printing_repository_materials_path_test.dart` — assert `fetchFilaments()` calls `/api/v1/printing/materials` (not `/filaments`)
   - Same for `fetchFilament(id)`, `createFilament/updateFilament/deleteFilament` (4 tests)
   - `test/features/printing/data/printing_repository_envelope_test.dart` — assert `fetchSpools` parses both `[]` and `{items:[],total:0}` envelope
   - Same for `fetchManufacturers`, `fetchSpoolJobs`, `fetchFilaments`
2. **Green**:
   - Edit `printing_api_paths.dart`: change constant names and string paths
   - Edit `printing_repository.dart`: add `_parseListOrEnvelope<T>(json, fromJson)` util returning `List<T>`; replace raw `List<dynamic>` decoders for materials, manufacturers, spools, jobs

### Acceptance

- All 8 new tests pass.
- `printing_api_paths.dart` has zero `/filaments` occurrences (`rg "/filaments"` → 0 hits).
- Existing printing tests still pass (no regression in `/printing/filaments` callers).

---

## Sub-plan 95-02 — Freezed model DTO rewrites

### Files

- `lib/features/printing/models/printing_models.dart` — rewrite 6 model families
- `lib/features/printing/models/printing_models.freezed.dart` — auto-regenerate (`dart run build_runner build --delete-conflicting-outputs`)
- `lib/features/printing/models/printing_models.g.dart` — auto-regenerate

### Model families

1. **FilamentCreate / FilamentUpdate / FilamentOut** — full backend parity from `repo_filament.go`. Fields: `name, material, manufacturerId?, colorName?, colors[] (hex), diameter?, printTempMin/Max?, bedTempMin/Max?, density (gt=0), type ('filament'|'resin'), wavelength?, exposureTime?, bottomExposureTime?, viscosity?, price?, netWeight?, spoolWeight?, articleNumber?, comment?, extraFields{}.`
2. **SpoolCreate / SpoolBatchCreate / SpoolUpdate / SpoolOut** — full backend parity from `repo_spool.go`. Fields: `weightTotal? (gte=0), weightUsed? (gte=0), price?, purchaseDate?, openedAt?, lotNumber?, notes?, visibility?, archived?, materialId (required for create), locationId? (nullable), volumeTotal?, volumeUsed?, emptySpoolWeight?, extraFields{}.` SpoolOut adds `weightRemaining, percentRemaining, volumeRemaining?, lastUsedAt?, filament?, createdAt, updatedAt`.
3. **PrintJobCreate / PrintJobUpdate / PrintJobOut** — full backend parity from `repo_print_job.go`. Fields: `name (required, max=255), weightUsed (required, gte=0), durationMins?, status (required, oneof completed/failed/cancelled), printedAt?, printerName?, notes?, source? (default 'manual'), moonrakerJobId?, printerId?`. Update: all optional pointers.
4. **WeightHistoryEntry** — backend has `source (manual|print_job), delta, resultingWeight, printJobId?, createdAt`. No `reason`.
5. **BulkSpoolRequest** — `{ action: 'archive'|'unarchive'|'delete', ids: [uuid, ...] }`. Min 1, max 500 IDs.
6. **SpoolBatchRequest** — flat `[SpoolBatchCreate, ...]` array (max 50). Each item is `SpoolCreate + count:int 1-50`. Helper `SpoolCreate.batch(count: n)` factory.
7. **SpoolBatchCreate item** — `SpoolCreate` + `count (int, required, min=1, max=50)`.
8. **ManufacturerCreate / ManufacturerUpdate / ManufacturerOut** — `{ name (required, max=255), comment?, emptySpoolWeight?, extraFields{}, createdAt, updatedAt }`. Update pointers nullable; `extraFields` and `emptySpoolWeight` follow omit-vs-null-clear semantics.
9. **Envelope parser raw types** — add `PaginatedResult<T>` Freezed model `{ items, total?, page?, pageSize? }` for typed parsing where needed.

### Tasks

1. **Tests first** (red):
   - `test/features/printing/models/printing_models_filament_test.dart` — round-trip JSON parse → toJson for `FilamentCreate` (colors array hex), `FilamentUpdate` (manufacturerId null clear), `FilamentOut` (full fields)
   - `test/features/printing/models/printing_models_spool_test.dart` — `SpoolUpdate.toJson` triple-state (omit/clear/set); `SpoolOut` missing field handling; `SpoolBatchCreate` count validation (1-50)
   - `test/features/printing/models/printing_models_print_job_test.dart` — round-trip with `source/moonrakerJobId/printerId`; status enum validation
   - `test/features/printing/models/printing_models_weight_history_test.dart` — `printJobId` field, no `reason`; `source` enum
   - `test/features/printing/models/printing_models_manufacturer_test.dart` — round-trip; nullable `emptySpoolWeight` clear semantics
   - `test/features/printing/models/printing_models_bulk_batch_test.dart` — bulk request JSON shape `{action,ids}`; batch array flat with count
2. **Green**:
   - Rewrite each Freezed class block, then `dart run build_runner build --delete-conflicting-outputs`

### Acceptance

- All model tests pass.
- `flutter analyze` clean.
- Generated `.freezed.dart` + `.g.dart` files regenerable from clean state.

---

## Sub-plan 95-03 — Repository methods fix (body shapes + envelope dispatch)

### Files

- `lib/features/printing/data/printing_repository.dart` — fix 12 methods

### Methods to fix

| method | fix |
|---|---|
| `fetchFilaments()` | already uses path (will hit new `/materials`); parser uses envelope helper |
| `fetchFilament(id)` | renamed to `fetchMaterial(id)` for parity, OR keep alias — pick: keep public name `fetchFilament` for backward compat with controllers, internal path uses `/materials` |
| `createFilament(...)` | send `FilamentCreate` body (not raw map) |
| `updateFilament(id, ...)` | send `FilamentUpdate` body |
| `deleteFilament(id)` | error path handles non-409 errors (per divergence #26) |
| `fetchManufacturers()` | envelope parser; retyped to `ManufacturerOut` |
| `fetchManufacturer(id)` | NEW — `GET /materials/{id}` … no, `GET /manufacturers/{id}` |
| `createManufacturer(...)` | typed `ManufacturerCreate` body |
| `updateManufacturer(id, ...)` | typed `ManufacturerUpdate` body |
| `fetchSpools()` | envelope parser; retyped to `SpoolOut` |
| `fetchSpoolWeightHistory(id)` | envelope parser; retyped to `WeightHistoryEntry` (no `reason`); default `limit=100` |
| `fetchSpoolJobs(spoolId)` | envelope parser; default `limit=100` query param (divergence #14) |
| `createPrintJob(...)` | typed `PrintJobCreate` (with `source`/`moonrakerJobId`/`printerId`) |
| `updatePrintJob(...)` | typed `PrintJobUpdate` |
| `bulkDeleteSpools(...)` | sends `{ action: "delete", ids: [...] }`, NOT `{ spoolIds: [...] }` |
| `batchCreateSpools(...)` | sends flat array, each row max count 50 (NOT a single `count` field); cap 50 rows |
| `fetchConsumption(months)` | clamp `months` to 1..120 before passing |

### Tasks

1. **Tests first** (red):
   - `test/features/printing/data/printing_repository_filaments_test.dart` — full roundtrip 5 methods (GET list, GET one, POST, PUT, DELETE)
   - `test/features/printing/data/printing_repository_manufacturers_test.dart` — 5 methods including new `fetchManufacturer(id)`
   - `test/features/printing/data/printing_repository_spools_test.dart` — 7 methods, divergence #1 (bulk delete returns `{affected}`), bulk body key
   - `test/features/printing/data/printing_repository_weight_history_test.dart` — `entries` no longer used; `printJobId` surface
   - `test/features/printing/data/printing_repository_batch_test.dart` — batch flat-array with count, cap 50
   - `test/features/printing/data/printing_repository_consumption_test.dart` — months clamp 1, 120, 0 (→ 1), 121 (→ 120), negative (→ 1)
   - `test/features/printing/data/printing_repository_print_jobs_test.dart` — POST/PUT with `source/moonrakerJobId/printerId`, default `limit=100` on GET
2. **Green**:
   - Update each method in `printing_repository.dart` per spec above

### Acceptance

- All 7 new test files pass.
- `grep "spoolIds" lib/` → 0 hits.
- `grep "FilamentCreate\|FilamentUpdate"` finds typed body, not raw map.

---

## Sub-plan 95-04 — Consumer call sites + sheets updates

### Files

- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` — `FilamentUpdate.toJson()` result feeds Form submit, surface all 12 fields
- `lib/features/printing/ui/widgets/printing_job_form_sheet.dart` — `PrintJobCreate` body has `source` field; fix status enum (this sub-plan only renames/sorts dropdown — full UI gate is phase 97)
- `lib/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart` — adjust cap to 50 rows, fix body shape (flat array with `count`); UI shows remaining slots
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` — backend still expects `weightUsed`; for now, keep current UI but change submit to send `weightUsed: weightTotal - delta` (phase 97 will redo UX)
- `lib/features/printing/ui/printing_weight_history_screen.dart` — surface `printJobId`, drop `reason` column
- `lib/features/printing/ui/printing_spool_create_screen.dart` — send `weightUsed`, `emptySpoolWeight`, `volumeTotal`, `lotNumber`, `openedAt` if user provided
- `lib/features/printing/ui/printing_spool_detail_screen.dart` — read `emptySpoolWeight`, `lastUsedAt`, `extraFields`, `volumeRemaining`, `archived` from `SpoolOut` (no new fields to display yet)
- `lib/features/printing/data/printing_backup_controller.dart` — already typed, but verify it reads `manufacturers`/`spools`/`filaments`/`extraFieldDefs` arrays as dynamic (loose map OK per docs warning)
- `lib/features/printing/data/printing_printers_controller.dart` — toggle still uses `/toggle` (divergence #7); keep

### Tasks

1. **Tests first** (red):
   - `test/features/printing/ui/printing_filament_form_dialog_test.dart` — submit produces JSON with `manufacturerId` not `manufacturer`, `colors` not `colorHex`
   - `test/features/printing/ui/printing_batch_spool_form_sheet_test.dart` — cap to 50 rows; submit flat array with `count` items
   - `test/features/printing/ui/printing_weight_history_screen_test.dart` — render row with `printJobId` (deep-link if not null), no `reason` text
   - `test/features/printing/ui/printing_spool_create_screen_test.dart` — submit sends all backend-acceptable fields when provided
   - `test/features/printing/ui/printing_weight_adjust_sheet_test.dart` — submit computes `weightUsed = weightTotal - delta`
2. **Green**: update consumer code to use new model fields/methods.

### Acceptance

- All 5 new tests pass.
- `flutter analyze` clean (no unused fields, no `reason` references).
- Existing widget tests (dashboard + weight gauge) still pass.

---

## Phase 95 verification

After all 4 sub-plans complete:

1. `cd /home/kinan/Other/Develope/hoomi_app && flutter analyze` → clean.
2. `flutter test test/features/printing/` → all ~30+ tests pass (existing 2 + ~28 new).
3. Manual smoke (live backend):
   - `curl https://hoomi-backend.kinan.me/api/v1/printing/materials -H "Authorization: Bearer $JWT"` → 200 (not 404).
   - `curl .../materials/<id>` with bad UUID → 404 inline error.
   - `curl .../spools/bulk -X POST -d '{"action":"delete","ids":["..."]}'` → 200 with `{affected}`.
   - `curl .../filaments` → 404 confirming the rename was correct.
4. `git log --oneline -10` shows atomic commits per sub-plan.
5. `flutter pub deps --no-dev` reports no new package additions.

## Critical files (TOUCHED in 95)

- `lib/core/api/printing_api_paths.dart` (rename)
- `lib/features/printing/models/printing_models.dart` (rewrites)
- `lib/features/printing/models/printing_models.freezed.dart` (regenerate)
- `lib/features/printing/models/printing_models.g.dart` (regenerate)
- `lib/features/printing/data/printing_repository.dart` (12 methods)
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart`
- `lib/features/printing/ui/widgets/printing_job_form_sheet.dart`
- `lib/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart`
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart`
- `lib/features/printing/ui/printing_weight_history_screen.dart`
- `lib/features/printing/ui/printing_spool_create_screen.dart`
- `lib/features/printing/ui/printing_spool_detail_screen.dart`
- 12 new test files in `test/features/printing/`

## Out of scope (next phases)

- Manufacturer + extra-field-defs CRUD UI (98)
- Job fit-check UX (97)
- ws/wss printer URL support (97)
- Weight-adjust absolute UX (97)
- 100+ test file coverage (99)
- Cross-module labels (96)
