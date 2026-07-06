---
phase: 89
plan: 03
subsystem: printing
tags: [riverpod, controller, detail-screen, form-sheet, three-state-api-key, ssrf, restart-banner, unassign]

# Dependency graph
requires:
  - phase: 89-01
    provides: Freezed Printer classes + printerUpdateToJson helper + 8 repo methods (esp. updatePrinter/testSavedPrinterConnection/togglePrinter)
provides:
  - PrintingPrinterDetailController — family-keyed autoDispose StateNotifier with load/refresh/update/delete/testConnection/toggleEnabled; testConnection returns PrinterTestResult verbatim (does not throw on success=false)
  - PrintingPrinterCard — compact card widget rendering one printer (status chip + enabled indicator + lastError when set) for the detail header
  - PrintingPrinterDetailScreen — ConsumerWidget with header + Connection/Active spool/Monitoring/Actions sections, test/edit/delete actions, alert-dialog delete confirm, success-first test result rendering (divergence #4)
  - PrintingPrinterFormSheet — ConsumerStatefulWidget modal sheet handling create+edit with three-state SegmentedButton apiKey picker (divergence #5) + explicit Unassign button (divergence #6) + restart banner in edit mode (divergence #7+#19) + inline Test connection probe
affects: [89-04]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Family-keyed autoDispose controller pattern (mirrors PrintingSpoolDetailController) — keeps each printer's cancelToken scoped to its own provider lifetime"
    - "testConnection at the controller boundary returns the result object unchanged; the UI inspects PrinterTestResult.success before deciding to surface a success snackbar (verbatim version) or a failure snackbar (verbatim message per divergence #4 — SSRF rejections like 'Invalid URL: host not allowed: localhost' show as-is)"
    - "Form sheet builds a PrinterUpdate value object from segmented state instead of touching JSON directly. clearApiKey + clearActiveSpool booleans are encoded ONCE inside the helper (printerUpdateToJson) so the sheet never decides field omission rules"
    - "Sheet uses DraggableScrollableSheet so the form has generous room on mobile and the drag handle stays accessible"

key-files:
  created:
    - lib/features/printing/data/printing_printer_detail_controller.dart
    - lib/features/printing/ui/printing_printer_detail_screen.dart
    - lib/features/printing/ui/widgets/printing_printer_card.dart
    - lib/features/printing/ui/widgets/printing_printer_form_sheet.dart
    - lib/features/printing/data/printing_printers_controller.dart (extended with createPrinter mutation)

# Decisions
decisions:
  - "Detail screen uses family autoDispose so the per-printer provider is freed when the screen pops — important for long-lived printer lists"
  - "Form sheet inline Test connection calls repo.testPrinterConnection() directly (not via a controller) because the test has no side effects on printer state; the controller still owns save"
  - "Active-spool picker is an inline SimpleDialog driven by PrintingSpoolsController.allSpools; we don't create a new spool picker widget — a printer-scoped picker doesn't justify a separate component yet"
  - "Existing printer spools are read off PrintingSpoolsController; the form sheet force-refreshes if the controller is in its initial state so newly-assigned spools pick up"
  - "createPrinter re-runs the full list after a successful create so the server's sort order is reflected without guessing client-side ordering — better than optimistic prepend that risks divergence"
  - "Toggle monitoring Switch in the detail screen uses the dedicated /toggle endpoint via notifier.toggleEnabled — divergence #7+#19"

metrics:
  duration: 600s
  completed: 2026-07-05T22:00:00Z
  tasks: 3
  files: 5

## Self-Check: PASSED

- `git log --oneline` shows commit 2cd990d feat(89-03): printer detail + form sheet + card + create mutation
- `grep PrintingPrinterDetailController printing_printer_detail_controller.dart` returns multiple matches
- `grep printingPrinterDetailControllerProvider printing_printer_detail_controller.dart` confirms family provider declaration
- `grep PrintingPrinterDetailScreen printing_printer_detail_screen.dart` confirms the class exists
- `grep PrintingPrinterFormSheet printing_printer_form_sheet.dart` confirms the widget
- `grep testSavedPrinterConnection printing_printer_detail_controller.dart` confirms the test method (divergence #4 contract — does not throw on success=false)
- `grep clearApiKey printing_printer_form_sheet.dart` confirms three-state apiKey wired
- `grep clearActiveSpool printing_printer_form_sheet.dart` confirms unassign wired
- `grep "restart" printing_printer_form_sheet.dart` confirms banner present
- `flutter analyze` on the 5 Plan-03 files reports zero non-anticipated errors; remaining errors are expected `printingPrinter*` ARB keys + `AppRoutes.printersDetail`/`printersCreate`/`printersEdit` (Plan 89-04 satisfies all)

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] `_Unused` typedef + leftover EmptyStateView import in detail screen**
- **Found during:** Task 2 (detail screen)
- **Issue:** Initial draft added a typedef `_Unused = EmptyStateView` as a placeholder then forgot to remove it after the actual layout was finished
- **Fix:** Removed the typedef plus its now-orphaned `empty_state_view.dart` import. The detail screen has no empty state today.
- **Files modified:** `lib/features/printing/ui/printing_printer_detail_screen.dart`
- **Commit:** 2cd990d

**2. [Rule 1 - Bug] Wrong relative depth in printer_card.dart imports**
- **Found during:** Task 2 verify
- **Issue:** `widgets/` files use `../../../../core/...` (4 levels up), not `../../../core/...`. Initial copy from form sheet mis-spaced the path.
- **Fix:** Adjusted four imports to `../../../../core/...` and `../../models/...`
- **Files modified:** `lib/features/printing/ui/widgets/printing_printer_card.dart`
- **Commit:** 2cd990d

**3. [Rule 2 - Missing critical functionality] PrintingPrintersController lacks createPrinter**
- **Found during:** Task 3 verify (form sheet's create path)
- **Issue:** Plan 02 only declared `toggleEnabled`; the form sheet needed a `createPrinter` mutation for the create-mode flow.
- **Fix:** Extended the list controller with `createPrinter(PrinterCreate)` mirroring the filaments controller pattern (mutationStatus + rethrow on non-cancel errors + re-load list on success).
- **Files modified:** `lib/features/printing/data/printing_printers_controller.dart`
- **Commit:** 2cd990d
