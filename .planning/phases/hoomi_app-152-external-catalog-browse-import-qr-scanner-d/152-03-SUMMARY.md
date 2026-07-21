---
phase: hoomi_app-152-external-catalog-browse-import-qr-scanner-d
plan: 03
subsystem: scanner
 tags: [flutter, mobile_scanner, qr, deep-links, printing]
requires:
  - phase: 152-01a
    provides: shared printing QR parser and spool detail route
  - phase: 152-01b
    provides: printing scanner route, localization, platform metadata
provides:
  - Dedicated printing QR scanner with supported format filtering and manual fallback
  - QR lookup entry points from dashboard and generic scanners
  - Case-insensitive web+hoomi deep-link routing to spool detail
  - Focused parser and scanner dispatcher tests
affects: [printing, scanner, routing]
tech-stack:
  added: []
  patterns:
    - Shared pure parser drives scanner and deep-link resolution
    - Scanner processing guard stops invalid and valid detections before feedback/navigation
key-files:
  created:
    - lib/features/scanner/ui/printing_qr_scan_screen.dart
    - test/features/scanner/ui/printing_qr_scan_screen_test.dart
  modified:
    - lib/app.dart
    - lib/core/routing/screen_factories.dart
    - lib/features/scanner/ui/scanner_screen.dart
    - lib/features/scanner/ui/widgets/desktop_scanner_fallback.dart
    - lib/features/printing/ui/printing_dashboard_screen.dart
    - test/features/printing/data/printing_qr_parser_test.dart
key-decisions:
  - "Printing scanner accepts exactly qr_code, data_matrix, aztec, and pdf417 formats."
  - "Invalid payloads remain on scanner and offer a snackbar action to resume."
  - "Deep-link resolution reuses extractSpoolUuid before existing hoomi handling."
requirements-completed: [CAT-06, QR-05]
duration: 25 min
completed: 2026-07-21
---

# Phase 152 Plan 03: Printing QR Scanner Summary

Dedicated printing QR scanning, dashboard/generic scanner entry points, and custom-scheme deep-link routing.

## Accomplishments

- Added `PrintingQRScanScreen` with mobile camera lifecycle, exact barcode format filtering, overlay, torch, permission handling, manual entry, processing guard, and invalid-code snackbar recovery.
- Added desktop fallback lookup using the same spool parser and secondary Hoomi spool lookup actions to generic scanner surfaces.
- Replaced dashboard create FAB with the requested extended Scan spool FAB and registered the scanner screen factory.
- Extended `HoomiApp` deep-link handling for case-insensitive `web+hoomi:S-{uuid}` payloads without changing existing `hoomi://` behavior.
- Added parser deep-link cases and non-camera dispatcher/format tests.

## Task Commits

1. **Task 1: Build scanner and wire entry points/deep links** — `c9c6f57d` (`feat(152-03)`)
2. **Task 2: Extend parser/deep-link tests** — `dedcf3df` (`test(152-03)`)
3. **Auto-fix: restore app imports after integration edit** — `ceb8d2bc` (`fix(152-03)`)

## Deviations and Auto-fixes

- Added `printingScanPrinting` screen factory in `screen_factories.dart`; required because Plan 01b registered route before screen existed.
- Restored existing payment/subscription imports after the deep-link import edit; no behavior change.
- Dashboard’s prior create FAB was replaced by the requested Scan spool FAB because only one FAB slot exists; create remains available through the existing AppBar action.

## Verification

- `flutter test test/features/printing/data/printing_qr_parser_test.dart test/features/scanner/ui/printing_qr_scan_screen_test.dart --no-pub`: passed, 21 tests.
- Targeted `flutter analyze lib/features/scanner/ lib/app.dart lib/features/printing/ui/printing_dashboard_screen.dart --no-pub`: no errors; five pre-existing scanner async-gap infos.
- Full `flutter analyze lib --no-pub`: existing baseline analyzer issues remain; no new scanner/app compile errors after import correction.

## Next Phase Readiness

Printing QR scanner and deep-link flow are ready for manual device verification. Hardware camera tests remain intentionally excluded.

---
*Phase: hoomi_app-152-external-catalog-browse-import-qr-scanner-d*
*Completed: 2026-07-21*
