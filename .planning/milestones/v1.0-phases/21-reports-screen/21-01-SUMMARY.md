---
phase: 21-reports-screen
plan: "01"
subsystem: reports
tags: [tdd, stubs, testing, riverpod, flutter]
dependency_graph:
  requires: []
  provides:
    - lib/features/reports/data/reports_repository.dart
    - lib/features/reports/ui/controllers/insurance_report_controller.dart
    - lib/features/reports/ui/controllers/bom_report_controller.dart
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - lib/features/reports/ui/reports_screen.dart
    - test/features/reports/reports_screen_test.dart
    - test/features/reports/insurance_report_controller_test.dart
    - test/features/reports/label_sheet_controller_test.dart
    - test/features/reports/bom_report_controller_test.dart
    - test/core/routing/reports_route_test.dart
  affects: []
tech_stack:
  added: []
  patterns:
    - StateNotifier + StateNotifierProvider (Riverpod) for controller stubs
    - _guard() error mapper pattern copied from analytics_repository.dart
    - TDD RED state via fail() in test bodies
key_files:
  created:
    - lib/features/reports/data/reports_repository.dart
    - lib/features/reports/ui/controllers/insurance_report_controller.dart
    - lib/features/reports/ui/controllers/bom_report_controller.dart
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - lib/features/reports/ui/reports_screen.dart
    - test/features/reports/reports_screen_test.dart
    - test/features/reports/insurance_report_controller_test.dart
    - test/features/reports/label_sheet_controller_test.dart
    - test/features/reports/bom_report_controller_test.dart
    - test/core/routing/reports_route_test.dart
  modified: []
decisions:
  - "Stub source files use UnimplementedError('stub') rather than throw to be explicit; _guard() is included to maintain pattern parity with analytics_repository"
  - "Test files use fail() at top of body so compile succeeds but test is RED — consistent with project TDD wave pattern"
  - "label_sheet_controller has no repository dependency; constructor takes no args, matching plan spec"
metrics:
  duration: "~5 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  tasks_total: 2
  files_created: 10
  files_modified: 0
---

# Phase 21 Plan 01: Reports TDD Stub Scaffolding Summary

**One-liner:** 5 compile-clean stub source files + 5 RED test stubs establishing the acceptance contract for RPT-01..05.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Create stub source files | 27461c1 | 5 lib files |
| 2 | Write 5 failing test files (RED state) | 8956787 | 5 test files |

## Verification Results

- `flutter analyze lib/features/reports/ --no-fatal-infos` → 0 errors (4 expected warnings: unused fields/elements in stubs)
- `flutter test test/features/reports/ test/core/routing/reports_route_test.dart --no-pub` → 5 tests, all FAILED via `fail()`, 0 ERROR/compile failures

## Deviations from Plan

None — plan executed exactly as written.

## Known Stubs

All source files are intentional stubs. Methods throw `UnimplementedError('stub')`. These will be implemented in plans 02-05.

| File | Stub Methods | Resolved by Plan |
|------|-------------|-----------------|
| reports_repository.dart | getInsurancePdf(), getBomCsv() | Plan 02 |
| insurance_report_controller.dart | generate(), toggleLocation(), toggleTag(), setInsuredOnly() | Plan 03 |
| bom_report_controller.dart | download() | Plan 03 |
| label_sheet_controller.dart | generate() | Plan 03 |
| reports_screen.dart | entire UI | Plan 04 |

## TDD Gate Compliance

- RED gate: `test(21-01)` commit `8956787` — 5 tests failing via fail()
- GREEN gate: will be established by plans 02-05
- REFACTOR gate: deferred to later plans

## Self-Check: PASSED

- lib/features/reports/data/reports_repository.dart: FOUND
- lib/features/reports/ui/controllers/insurance_report_controller.dart: FOUND
- lib/features/reports/ui/controllers/bom_report_controller.dart: FOUND
- lib/features/reports/ui/controllers/label_sheet_controller.dart: FOUND
- lib/features/reports/ui/reports_screen.dart: FOUND
- test/features/reports/reports_screen_test.dart: FOUND
- test/features/reports/insurance_report_controller_test.dart: FOUND
- test/features/reports/label_sheet_controller_test.dart: FOUND
- test/features/reports/bom_report_controller_test.dart: FOUND
- test/core/routing/reports_route_test.dart: FOUND
- Commit 27461c1: FOUND
- Commit 8956787: FOUND
