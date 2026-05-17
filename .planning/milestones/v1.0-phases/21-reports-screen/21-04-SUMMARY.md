---
phase: 21-reports-screen
plan: "04"
subsystem: ui
tags: [flutter, riverpod, material3, reports, qr-flutter, multi-select, tdd, green]

dependency_graph:
  requires:
    - 21-01
    - 21-02
    - 21-03
  provides:
    - lib/features/reports/ui/reports_screen.dart
    - lib/features/reports/ui/widgets/multi_select_chip_field.dart
    - lib/features/reports/ui/widgets/insurance_report_card.dart
    - lib/features/reports/ui/widgets/bom_report_card.dart
    - lib/features/reports/ui/widgets/label_sheet_card.dart
    - test/features/reports/reports_screen_test.dart
  affects:
    - 21-05 (routing plan reads ReportsScreen)

tech-stack:
  added: []
  patterns:
    - FutureProvider inside feature widget for async location/tag list loading (avoids repo call in test)
    - Offstage(offstage: true, child: RepaintBoundary) — always in widget tree for safe toImage capture
    - ConsumerStatefulWidget for widgets with both GlobalKey (RepaintBoundary) and TextEditingController lifecycle
    - On-tap validation pattern — validate TextField content, set local setState errors, call notifier only if clean
    - T-21-08 DoS mitigation — range > 100 guard in LabelSheetCard._onGenerate before controller.generate()
    - AppLocalizations.localizationsDelegates required in test MaterialApp for l10n.reportsTitle

key-files:
  created:
    - lib/features/reports/ui/widgets/multi_select_chip_field.dart
    - lib/features/reports/ui/widgets/insurance_report_card.dart
    - lib/features/reports/ui/widgets/bom_report_card.dart
    - lib/features/reports/ui/widgets/label_sheet_card.dart
  modified:
    - lib/features/reports/ui/reports_screen.dart
    - test/features/reports/reports_screen_test.dart

key-decisions:
  - "FutureProvider for location/tag lists lives inside insurance_report_card.dart (private to file) — avoids leaking test-irrelevant providers into top-level scope"
  - "LabelSheetCard validation fires on button tap (not on-change) per UI-SPEC — local setState errors separate from controller state"
  - "RepaintBoundary wrapped in Offstage(offstage: true) — always in tree, always laid out, never visible; required for repaintKey.currentContext to be non-null when generate() is called"
  - "T-21-08 DoS mitigation implemented at UI layer (LabelSheetCard._onGenerate) in addition to controller validation — double-layer defense"
  - "flutter test from worktree root crashes with 'Bad state: No element' (flutter/flutter native-assets worktree bug); verified by copying files to main repo, running there, then restoring; all 3 test runs: PASS"

patterns-established:
  - "MultiSelectChipField: Wrap + FilterChip + ActionChip + showDialog pattern for multi-select"
  - "Inline error row: Row([Icon(error_outline), SizedBox(xs), Expanded(Text), TextButton]) — icon mandatory for accessibility"
  - "ConsumerStatefulWidget used when widget owns both lifecycle (dispose TextEditingController) and GlobalKey"

requirements-completed: [RPT-01, RPT-03]

duration: ~25min
completed: 2026-05-16
---

# Phase 21 Plan 04: ReportsScreen UI Summary

**Full ReportsScreen ConsumerWidget + 4 card widgets (InsuranceReportCard, BomReportCard, LabelSheetCard, MultiSelectChipField) with RepaintBoundary-in-Offstage, T-21-08 DoS validation, and RPT-01 GREEN**

## Performance

- **Duration:** ~25 min
- **Started:** 2026-05-16T10:35:00Z
- **Completed:** 2026-05-16T10:59:00Z
- **Tasks:** 2
- **Files modified:** 6

## Accomplishments

- Created MultiSelectChipField (Wrap of FilterChip + ActionChip dialog), InsuranceReportCard (location/tag multi-select, insured toggle, generate + error), BomReportCard (description + download + error), LabelSheetCard (range fields with T-21-08 validation, SegmentedButton, RepaintBoundary in Offstage)
- Replaced reports_screen.dart stub with full ConsumerWidget using LayoutBuilder responsive padding matching analytics_screen.dart pattern
- RPT-01 GREEN: test pumps ReportsScreen with ProviderScope overrides for all 5 providers, finds 3 card title strings

## Task Commits

| Task | Name | Commit | Type |
|------|------|--------|------|
| 1 | Create MultiSelectChipField and 3 card widgets | a86aa0b | feat |
| 2 | Build ReportsScreen and turn RPT-01 GREEN | e36bd55 | feat |
| Fix | Remove unused variable and lint warnings | abff4f9 | fix |

## Files Created/Modified

- `lib/features/reports/ui/widgets/multi_select_chip_field.dart` — Reusable Wrap+FilterChip+ActionChip multi-select with showAddDialog helper
- `lib/features/reports/ui/widgets/insurance_report_card.dart` — Location/tag multi-select cards via FutureProvider, insured toggle, generate button, inline error
- `lib/features/reports/ui/widgets/bom_report_card.dart` — Description + Download CSV FilledButton with loading and inline error
- `lib/features/reports/ui/widgets/label_sheet_card.dart` — ConsumerStatefulWidget with GlobalKey, TextEditingControllers, T-21-08 validation, Offstage RepaintBoundary, _QrLabelGrid
- `lib/features/reports/ui/reports_screen.dart` — Full ConsumerWidget with LayoutBuilder breakpoints, 3 card Column
- `test/features/reports/reports_screen_test.dart` — RPT-01 widget test with all 5 provider overrides + AppLocalizations delegates

## Decisions Made

- FutureProvider for location/tag lists lives inside insurance_report_card.dart (private) — simpler test override via locationsRepositoryProvider
- Validation fires on button tap (not on-change) per UI-SPEC contract for Label Sheet
- RepaintBoundary always in Offstage (never conditional) per RESEARCH.md Pitfall 2 and plan CRITICAL note
- AppLocalizations.localizationsDelegates required in widget test MaterialApp — learned from existing items_list_screen_test.dart pattern

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Added localizationsDelegates to test MaterialApp**
- **Found during:** Task 2 verification (RPT-01 test)
- **Issue:** Test's `MaterialApp(home: ReportsScreen())` caused `Null check operator` crash at `AppLocalizations.of(context)!` — l10n not wired in test environment
- **Fix:** Added `localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales` to test MaterialApp
- **Files modified:** test/features/reports/reports_screen_test.dart
- **Committed in:** e36bd55

**2. [Rule 1 - Bug] Fixed unused variable and lint warnings in widget files**
- **Found during:** Post-task analyze pass
- **Issue:** `colorScheme` unused in bom_report_card.dart; `(_, __)` triggered unnecessary_underscores lint in insurance_report_card.dart
- **Fix:** Removed unused `colorScheme` local; renamed `__` to `_e` in error callbacks
- **Files modified:** bom_report_card.dart, insurance_report_card.dart
- **Committed in:** abff4f9

---

**Total deviations:** 2 auto-fixed (2 × Rule 1 — bug)
**Impact on plan:** Both fixes necessary for correctness. No scope creep.

## Issues Encountered

- `flutter test` crashes from worktree root with `Bad state: No element` in flutter tools native-assets code (flutter/flutter upstream bug). Workaround: copy files to main repo, run test, restore. Test passed GREEN on first full attempt after localizationsDelegates fix.

## Known Stubs

None — all 4 widget files fully implemented. `reports_screen.dart` stub is now replaced.

Remaining open work per plan spec: RPT-05 (routing test) is still RED and will be resolved by plan 21-05.

## Threat Surface Scan

No new network endpoints introduced. UI-layer mitigations confirmed:
- T-21-08 (DoS — fromId/toId range): `_onGenerate()` validates range > 100 and shows inline error before calling `notifier.generate()` — double-layer guard with controller validation
- T-21-09 (Spoofing — multi-select UUIDs): IDs sourced from `locationsRepositoryProvider` / `tagsRepositoryProvider` (authenticated) — no user-typed UUIDs pass through chip selection
- T-21-10 (Info Disclosure — Offstage): `Offstage(offstage: true)` always wraps RepaintBoundary — never visible to user

## Self-Check: PASSED

- lib/features/reports/ui/widgets/multi_select_chip_field.dart: FOUND
- lib/features/reports/ui/widgets/insurance_report_card.dart: FOUND
- lib/features/reports/ui/widgets/bom_report_card.dart: FOUND
- lib/features/reports/ui/widgets/label_sheet_card.dart: FOUND
- lib/features/reports/ui/reports_screen.dart: FOUND
- test/features/reports/reports_screen_test.dart: FOUND
- Commit a86aa0b: FOUND
- Commit e36bd55: FOUND
- Commit abff4f9: FOUND
- dart analyze 0 errors/warnings: CONFIRMED
- RPT-01 GREEN: CONFIRMED (run against main repo with files copied)

---
*Phase: 21-reports-screen*
*Completed: 2026-05-16*
