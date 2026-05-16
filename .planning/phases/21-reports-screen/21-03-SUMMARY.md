---
phase: 21-reports-screen
plan: "03"
subsystem: reports
tags: [controllers, riverpod, state-notifier, share-plus, path-provider, tdd, green]
dependency_graph:
  requires:
    - 21-01
    - 21-02
  provides:
    - lib/features/reports/ui/controllers/insurance_report_controller.dart
    - lib/features/reports/ui/controllers/bom_report_controller.dart
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - test/features/reports/insurance_report_controller_test.dart
    - test/features/reports/bom_report_controller_test.dart
    - test/features/reports/label_sheet_controller_test.dart
  affects:
    - lib/features/reports/ui/reports_screen.dart (plan 04 reads controller state)
tech_stack:
  added: []
  patterns:
    - Sentinel-based copyWith() to allow clearing nullable error/id fields (Object? field = _sentinel)
    - StateNotifier loading/error try-catch pattern (analytics_controller analog)
    - share_plus via temp file: getTemporaryDirectory → File.writeAsBytes (await) → Share.shareXFiles
    - RepaintBoundary capture: findRenderObject() as RenderRepaintBoundary → toImage(pixelRatio: 3.0) → toByteData(png) → asUint8List()
    - OOM cap validation before RepaintBoundary.toImage() (prevents >100 label image crash)
    - TestWidgetsFlutterBinding.ensureInitialized() required for GlobalKey.currentContext in unit tests
key_files:
  created: []
  modified:
    - lib/features/reports/ui/controllers/insurance_report_controller.dart
    - lib/features/reports/ui/controllers/bom_report_controller.dart
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - test/features/reports/insurance_report_controller_test.dart
    - test/features/reports/bom_report_controller_test.dart
    - test/features/reports/label_sheet_controller_test.dart
decisions:
  - "Sentinel pattern (const Object _sentinel = Object()) in copyWith() — allows copyWith(error: null) to actually clear the nullable error field; plain `?? this.error` cannot distinguish between 'not provided' and 'explicitly null'"
  - "fromId/toId nullable fields in LabelSheetState also use sentinel so setFromId(null) / setToId(null) work correctly"
  - "RepaintBoundary null guard added (T-21-07): if repaintKey.currentContext == null, set error='Label preview not available' and return — prevents null cast crash"
  - "Tests use catchError({}) on generate()/download() to handle share_plus PlatformException in unit test env, then verify() repository was called — shares are manual-only per VALIDATION.md"
  - "TestWidgetsFlutterBinding.ensureInitialized() in setUpAll() required for label_sheet_controller_test because GlobalKey.currentContext accesses WidgetsBinding.instance"
metrics:
  duration: "~20 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  tasks_total: 2
  files_created: 0
  files_modified: 6
---

# Phase 21 Plan 03: Controller Implementations Summary

**One-liner:** Full InsuranceReportController, BomReportController, and LabelSheetController implementations with sentinel-based copyWith, OOM cap, RepaintBoundary null guard, and 15 GREEN tests covering RPT-02/03/04.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Implement InsuranceReportController and BomReportController | 17e0d32 | 2 controller files |
| 2 | Implement LabelSheetController and make RPT-02/03/04 tests GREEN | ee56b69 | 1 controller + 3 test files |
| Fix | Add TestWidgetsFlutterBinding.ensureInitialized() to label test | 373cfb9 | 1 test file |

## Verification Results

- `dart analyze lib/features/reports/ test/features/reports/` → 0 errors, 0 warnings
- `flutter test test/features/reports/insurance_report_controller_test.dart` → 5 tests GREEN (RPT-02)
- `flutter test test/features/reports/bom_report_controller_test.dart` → 4 tests GREEN (RPT-04)
- `flutter test test/features/reports/label_sheet_controller_test.dart` → 6 tests GREEN (RPT-03 validation)
- Total: 15/15 tests passing

## Test Results by Requirement

| Requirement | Tests | Result |
|-------------|-------|--------|
| RPT-02: InsuranceReportController | 5 (repo called w/ correct params, initial state, toggleLocation, copyWith null-clear, error on failure) | GREEN |
| RPT-03: LabelSheetController validation | 6 (null ids, reversed range, >100 OOM cap, valid range, setters, copyWith null-clear) | GREEN |
| RPT-04: BomReportController | 4 (getBomCsv called, initial state, copyWith null-clear, error on failure) | GREEN |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Sentinel pattern for nullable copyWith fields**
- **Found during:** Task 1 analysis
- **Issue:** Original stubs used `error: error ?? this.error` which cannot clear error to null — `copyWith(error: null)` would leave the previous error value in place
- **Fix:** Introduced `const Object _sentinel = Object()` with `identical(error, _sentinel) ? this.error : error` pattern in all 3 state classes; same fix applied to `fromId`/`toId` in LabelSheetState
- **Files modified:** All 3 controller files
- **Commit:** 17e0d32, ee56b69

**2. [Rule 2 - Missing critical functionality] RepaintBoundary null guard (T-21-07)**
- **Found during:** Task 2 implementation
- **Issue:** Plan required null guard on repaintKey.currentContext per threat model T-21-07 but did not specify the exact check
- **Fix:** Added `if (context == null) { state = state.copyWith(error: 'Label preview not available'); return; }` before findRenderObject() cast
- **Files modified:** label_sheet_controller.dart
- **Commit:** ee56b69

**3. [Rule 1 - Bug] TestWidgetsFlutterBinding required for GlobalKey in unit test**
- **Found during:** Task 2 verification
- **Issue:** RPT-03d test (valid range) reached `repaintKey.currentContext` — this accesses `WidgetsBinding.instance` which throws without binding initialization in unit test environment
- **Fix:** Added `setUpAll(() => TestWidgetsFlutterBinding.ensureInitialized())` to label_sheet_controller_test.dart
- **Files modified:** test/features/reports/label_sheet_controller_test.dart
- **Commit:** 373cfb9

## Known Stubs

All controller stubs from plan 01 are now fully replaced. Remaining stubs:

| File | Stub | Resolved by Plan |
|------|------|-----------------|
| reports_screen.dart | entire UI | Plan 04 |

## Threat Surface Scan

No new network endpoints introduced. Mitigations confirmed:
- T-21-05 (DoS / OOM): `(toId - fromId) > 100` guard present before `toImage()` call — line 53 label_sheet_controller.dart
- T-21-06 (temp file disclosure): `getTemporaryDirectory()` used (OS sandbox) — no world-readable path
- T-21-07 (null dereference): `repaintKey.currentContext == null` guard added before `findRenderObject()` cast — line 63 label_sheet_controller.dart

## Self-Check: PASSED

- lib/features/reports/ui/controllers/insurance_report_controller.dart: FOUND
- lib/features/reports/ui/controllers/bom_report_controller.dart: FOUND
- lib/features/reports/ui/controllers/label_sheet_controller.dart: FOUND
- test/features/reports/insurance_report_controller_test.dart: FOUND
- test/features/reports/bom_report_controller_test.dart: FOUND
- test/features/reports/label_sheet_controller_test.dart: FOUND
- Commit 17e0d32: FOUND
- Commit ee56b69: FOUND
- Commit 373cfb9: FOUND
