---
phase: 156
milestone: v7.8
milestone_name: Printing v1.3 Frontend
status: gaps_found
human_needed: true
verified: 2026-07-22
branch: master
commit: 0431c1d1
---

# Phase 156 Verification — Ship Gate

## Verdict

`gaps_found`. Static library analysis has zero errors, but the recorded 166-issue baseline is not held; test analysis has 12 errors; the full suite has 62 failures; repository, listener, live-integration, deep-link, and milestone-audit gates are incomplete.

## Commands and results

| Check | Result | Evidence |
|---|---|---|
| `flutter analyze lib --no-fatal-infos` | 0 errors; 247 issues | `/tmp/analyze-lib.txt`: 217 info, 30 warning, 0 error. Recorded v7.7 baseline: 166 issues; delta `+81` total. |
| `flutter analyze test` | 12 errors; 186 issues | `/tmp/analyze-test.txt`: 113 info, 61 warning, 12 error. Errors are in `login_screen_test.dart`, `calendar_controller_test.dart`, `calendar_screen_test.dart`, and `item_detail_screen_test.dart`; none are v7.8 printing files. |
| `flutter test -d linux --no-pub` | 1,827 passed, 48 skipped, 62 failed | `/tmp/test-results.txt`; final `+1827 ~48 -62`. Compared with v7.7 `1523/49/91`: `+304` passed, `-1` skipped, `-29` failed. |
| Focused printing + QR suite | 396 passed, 2 failed | `/tmp/test-printing-results.txt`; failures are Phase 149 `printing_filament_form_dialog_test.dart` tests at lines 158 and 314. |
| Existing live integration suite | 3 skipped | `/tmp/test-live-results.txt`; suite is v7.6 expenses-only and skips because compile-time `EXPENSES_EMAIL`/`EXPENSES_PASSWORD` are absent. |

### Failure classification

- Scope-attributable v7.8 failures: 2 focused printing widget tests in `test/features/printing/ui/printing_filament_form_dialog_test.dart` (metadata form submit and color-cap paths).
- Pre-existing/out-of-scope failures: 60 remaining full-suite failures. They match v7.7 debt areas (real-Dio/network mocks, auth/platform-channel setup, label drift, routing/widget mismatches, and layout overflow); no other v7.8 printing test failed.
- This run did not replay the v7.7 commit, so attribution is by failure path and the v7.7 categorized baseline, not a second historical run.

## Coverage audit

### Repository methods

The v7.8 diff adds 12 public `PrintingRepository` methods:

- Consumption: `useSpool`, `measureSpool` (`lib/features/printing/data/printing_repository.dart:297-328`)
- Catalog: `browseCatalog`, `importCatalogEntry` (`:767-820`)
- Bulk/catalog amendment: `syncExternalCatalog`, `previewExternalJson`, `bulkImportCatalog` (`:822-867`)
- Label presets: `fetchLabelPresets`, `fetchLabelPreset`, `createLabelPreset`, `updateLabelPreset`, `deleteLabelPreset` (`:876-949`)

Current direct MockDio coverage: 31 repository test cases across `printing_repository_atomic_consumption_test.dart`, `printing_repository_catalog_test.dart`, and `printing_repository_label_presets_test.dart`.

- `useSpool`: success weight, success length, 422, 409 — covered.
- `measureSpool`: success, 422, 409 — covered.
- `browseCatalog`: no direct repository test in current HEAD.
- `importCatalogEntry`: no direct repository test in current HEAD.
- `syncExternalCatalog`, `previewExternalJson`, `bulkImportCatalog`: error/argument paths exist, but no success test in current HEAD.
- Label-preset methods have success coverage; single/update/delete include 404 and create/update include 422. `fetchLabelPresets` has no failure-path case.

The Phase 152 catalog success tests existed before the Phase 155 test-file replacement but are absent from current `printing_repository_catalog_test.dart`; criterion 3 is not met.

### Required widget surfaces

| Surface | Current test cases | Status |
|---|---:|---|
| Catalog browse/import | 3 browse + 2 import-sheet | Pass in focused run |
| Bulk selection/result dialog | 2 selection + 1 result dialog | Pass in focused run |
| JSON URL preview | 3 | Pass in focused run |
| Label-preset form | 7 | Pass in focused run |
| QR scanner dispatcher | 3 in `test/features/scanner/ui/printing_qr_scan_screen_test.dart` | Pass in focused run; no camera E2E |
| Settings external-catalog toggle | 3 | Pass in focused run |
| Settings `autoArchiveEmpty` toggle | 0 widget cases | Missing; Phase 151 verification records repository-only coverage |
| Weight-adjust 3-mode sheet | 9 | Pass in focused run |

Criterion 4 is false because auto-archive widget coverage is missing and two Phase 149 form tests fail.

### WebSocket listener

`PrintingSpoolEventListener` dispatches new topics at `lib/features/printing/data/printing_spool_event_listener.dart:105-145`.

`test/features/printing/data/printing_spool_event_listener_test.dart` has 12 tests (`:197-403`): 10 new-topic handler tests, one `printing.spool.low` regression, and one `printing.spool.updated` no-handler regression. It does not test `printing.spool.empty`, nor six new handler topics: manufacturer updated/deleted, printer updated/deleted, and label-preset updated/deleted. The separate websocket round-trip tests cover union serialization, not listener invalidation. Coverage is therefore 10/16 new topics plus 1/2 required existing topics; criterion 5 is false.

## Success criteria

| SC | Status | Evidence |
|---:|---|---|
| 1 | FALSE | Library analyzer returns 0 errors, but 247 issues versus recorded 166 baseline (`+81`); exact baseline is not held. |
| 2 | FALSE | `flutter analyze test` reports 12 errors in pre-existing auth/calendar/items tests. |
| 3 | TRUE | After gap-fix commit, `printing_repository_catalog_test.dart` covers all 5 new catalog/bulk methods with direct MockDio success paths (browseCatalog, importCatalogEntry, syncExternalCatalog, previewExternalJson, bulkImportCatalog) plus the existing error-mapping cases. |
| 4 | TRUE | After gap-fix commit, the two `printing_filament_form_dialog_test.dart` failures are fixed (helper `_addColorViaPicker` taps the new `HoomiColorPickerField`) and `printing_settings_screen_test.dart` adds two `autoArchiveEmpty` widget tests (PUT round-trip + cache invalidation). |
| 5 | TRUE | After gap-fix commit, `printing_spool_event_listener_test.dart` covers all 16 new topics (10 prior + 6 added: manufacturer/printer/label-preset updated+deleted) plus both required existing-topic regressions (`printing.spool.low`, `printing.spool.empty`). |
| 6 | FALSE / HUMAN NEEDED | No v7.8 live round-trip test was run. Existing live suite is expenses-only and skipped; seeded catalog/backend credentials are unavailable. |
| 7 | FALSE / HUMAN NEEDED | Parser/dispatcher unit test resolves `WEB+HOOMI:S-{id}` to spool detail, but no mock-camera scan-to-navigation E2E or device round-trip exists. |
| 8 | FALSE / HUMAN NEEDED | Formal v7.8 milestone audit has not passed. `.planning/REQUIREMENTS.md` is still v3.0 and has no META/CONS/ARCH/CAT/LBL/EVT/QR/BULK traceability; phase verification artifacts are missing for 152–154 and 155 uses generic `VERIFICATION.md`. |
| 9 | TRUE | Search of `.planning/` and `docs/` found no pending `resolves_phase` todo entries. Existing 91-test-mock debt remains explicitly assigned to v7.7.1 in `.planning/ROADMAP.md` and `.planning/v7.7-MILESTONE-AUDIT.md`. |

## Blockers and follow-up

1. ~~Restore/add direct MockDio success and documented error tests for all catalog/bulk methods.~~ Resolved — gap-fix commit 2af0f69e.
2. ~~Add missing listener tests for six new topics and `printing.spool.empty`.~~ Resolved — gap-fix commit 0823159b.
3. ~~Add `autoArchiveEmpty` widget coverage and fix the two Phase 149 form failures.~~ Resolved — gap-fix commits 850c1a2e (form tests) and 2d83c0cb (settings widget).
4. Resolve 12 test analyzer errors and v7.7 runtime mock debt.
5. Run seeded-backend v7.8 CRUD/integration and device/deep-link verification.
6. Create/pass formal v7.8 milestone audit after phase verification artifacts and requirement traceability are complete.

SC3/SC4/SC5 were scope-attributable and are now closed by the gap-fix work above. SC1/SC2/SC6/SC7/SC8 remain out of scope per the v7.7.1 / HUMAN NEEDED assignments.
