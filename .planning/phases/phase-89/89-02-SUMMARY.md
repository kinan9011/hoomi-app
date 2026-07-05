---
phase: 89
plan: 02
subsystem: printing
tags: [riverpod, controller, screen, printers-list, status-chip, toggle, refresh]

# Dependency graph
requires:
  - phase: 89-01
    provides: PrintingPrintersController surface (fetchPrinters, PrinterOut), PrintingRepository.fetchPrinters/togglePrinter, freezed Printer models
provides:
  - PrintingPrintersController — StateNotifier with load/refresh + toggleEnabled mutation routed via dedicated /toggle endpoint
  - PrintingPrintersListScreen — ConsumerWidget with loading/failure/empty/populated state guards, RefreshIndicator for live status overlay (divergence #8), HoomiCard row with status chip + inline Switch wired to toggleEnabled, tap-to-detail navigation
affects: [89-03, 89-04]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Mirror of PrintingFilamentsController State + enum + cancelToken + copyWith shape, simplified to one printer + no nested lists"
    - "Status color helper local to the screen maps six printer status strings to HoomiColors semantic tokens (success/warning/accent/danger/inkMuted)"
    - "_PrinterRow widget composes a HoomiCard with leading icon + title + subtitle + colored status chip + trailing Switch; tap goes to detail, switch toggles monitoring"

key-files:
  created:
    - lib/features/printing/data/printing_printers_controller.dart
    - lib/features/printing/ui/printing_printers_list_screen.dart

# Decisions
decisions:
  - "toggleEnabled returns the updated PrinterOut synchronously and re-throws non-cancel errors so the UI can show snackbars; the controller keeps mutationStatus consistent (idle on success, failure on exception)"
  - "Refresh preserves already-loaded printers (state.status stays the same when list is non-empty) so the spinner doesn't blank the screen mid-pull, matching PrintingFilamentsController behaviour"
  - "Create button (AppBar action + EmptyState CTA) opens a modal bottom sheet. Plan 89-03 supplies the PrintingPrinterFormSheet; until then the no-op builder renders a tiny placeholder so the Add button doesn't crash before Plan 03 lands"

metrics:
  duration: 180s
  completed: 2026-07-05T21:51:00Z
  tasks: 2
  files: 2

## Self-Check: PASSED

- `git log --oneline` shows commit aabdcd2 feat(89-02): printers list controller + screen with inline toggle
- `grep PrintingPrintersController printing_printers_controller.dart` returns multiple matches
- `grep printingPrintersControllerProvider printing_printers_list_screen.dart` confirms the screen watches the controller
- `grep toggleEnabled printing_printers_controller.dart` confirms the mutation method exists
- `flutter analyze` on the new controller is clean (`No issues found!`); the list screen's remaining errors are exactly the expected `printingPrinter*` ARB keys + `AppRoutes.printers*` constants that Plan 89-04 supplies (per the plan: "this plan should NOT analyze-clean until Plan 04 lands")
