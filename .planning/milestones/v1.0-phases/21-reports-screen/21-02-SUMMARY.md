---
phase: 21-reports-screen
plan: "02"
subsystem: reports
tags: [repository, http, dio, arb, l10n, bytes]
dependency_graph:
  requires:
    - 21-01
  provides:
    - lib/features/reports/data/reports_repository.dart
    - lib/l10n/app_en.arb (28 reports keys)
    - lib/l10n/app_ar.arb (28 reports keys)
  affects:
    - lib/features/reports/ui/controllers/ (plan 03 depends on these methods)
tech_stack:
  added: []
  patterns:
    - ResponseType.bytes for binary HTTP downloads (CRITICAL — prevents DioException on binary responses)
    - Comma-joined query params via List.join(',') (not repeated params)
    - _guard() error mapper wrapping all Dio calls (copied from analytics_repository)
key_files:
  created: []
  modified:
    - lib/features/reports/data/reports_repository.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
decisions:
  - "Used Options(responseType: ResponseType.bytes) on both GET calls — omitting this causes Dio to attempt JSON decode on binary data, producing DioException with 'Unexpected character'"
  - "Comma-joined location_id and tag_id query params via .join(',') to match backend expectation; passing a List to Dio produces repeated params (?id=A&id=B) which returns 400"
  - "28 ARB keys added (3 more than the 25 minimum) — loading state keys (reportsInsuranceGenerating, reportsLabelGenerating, reportsBomDownloading) are included per UI-SPEC"
metrics:
  duration: "~8 minutes"
  completed: "2026-05-16"
  tasks_completed: 2
  tasks_total: 2
  files_created: 0
  files_modified: 3
---

# Phase 21 Plan 02: Reports Repository + ARB Keys Summary

**One-liner:** Real HTTP byte-download methods (ResponseType.bytes + comma-joined params) replacing stubs, plus 28 EN/AR ARB keys covering all 3 report cards.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Implement ReportsRepository with real HTTP byte-download methods | 0b873e3 | lib/features/reports/data/reports_repository.dart |
| 2 | Add 28 ARB localization keys (English + Arabic) | 367b79a | lib/l10n/app_en.arb, lib/l10n/app_ar.arb |

## Verification Results

- `flutter analyze lib/features/reports/ --no-fatal-infos` → 0 errors (2 unused_field warnings from plan 01 stub controllers — out of scope)
- `grep -c '"reports' lib/l10n/app_en.arb` → 28
- `grep -c '"reports' lib/l10n/app_ar.arb` → 28
- `grep -c 'ResponseType.bytes' reports_repository.dart` → 2 (one per method)
- `flutter test test/features/reports/ --no-pub` → 4 tests FAILED (expected RED state — controllers not implemented until plan 03)

## Deviations from Plan

None — plan executed exactly as written. 28 keys added instead of minimum 25 (loading-state keys included per UI-SPEC, not a deviation).

## Known Stubs

Repository stubs from plan 01 are now fully replaced. Remaining stubs in other files:

| File | Stub Methods | Resolved by Plan |
|------|-------------|-----------------|
| insurance_report_controller.dart | generate(), toggleLocation(), toggleTag(), setInsuredOnly() | Plan 03 |
| bom_report_controller.dart | download() | Plan 03 |
| label_sheet_controller.dart | generate() | Plan 03 |
| reports_screen.dart | entire UI | Plan 04 |

## Threat Surface Scan

No new network endpoints, auth paths, or trust boundaries introduced beyond those already in the plan's threat model. GET /v1/reporting/insurance and GET /v1/reporting/bill-of-materials were pre-registered in the threat model.

## Self-Check: PASSED

- lib/features/reports/data/reports_repository.dart: FOUND
- lib/l10n/app_en.arb (28 reports keys): FOUND
- lib/l10n/app_ar.arb (28 reports keys): FOUND
- Commit 0b873e3: FOUND
- Commit 367b79a: FOUND
