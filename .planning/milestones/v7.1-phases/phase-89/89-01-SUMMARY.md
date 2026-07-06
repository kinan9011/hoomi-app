---
phase: 89
plan: 01
subsystem: printing
tags: [freezed, json_serializable, api-paths, repository, printers, klipper, moonraker]

# Dependency graph
requires:
  - phase: 88
    provides: PrintingApiPaths printing constants (printers, printer(id), printerTest(id), printerToggle(id)), existing _guard + freezed helpers, divergence-aware JSON conventions
provides:
  - 4 new freezed Printer classes: PrinterCreate, PrinterUpdate, PrinterOut (with hasApiKey bool + lastError + activeSpoolName), PrinterTestResult (success-first HTTP-200 trap)
  - public printerUpdateToJson top-level helper expanding the three-state apiKey (divergence #5) and explicit clearActiveSpool flag (divergence #6)
  - PrintingApiPaths.printerTestProbe constant for POST /printers/test (no-save probe)
  - 8 new PrintingRepository methods: fetchPrinters / fetchPrinter / createPrinter / updatePrinter (calls printerUpdateToJson) / deletePrinter / testPrinterConnection (probe) / testSavedPrinterConnection (by-id) / togglePrinter (preferred /toggle path)
  - Regenerated printing_models.freezed.dart + printing_models.g.dart
affects: [89-02, 89-03, 89-04]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Public printerUpdateToJson helper (instead of @JsonKey includeToJson hacks) centralises the three-state field expansion so the repository never sees PrinterUpdate.toJson for write paths"
    - "Defensive list decoding: GET /printers accepts both top-level array and {items:[]} shapes per divergence reading"
    - "All Printer mutation methods route through _guard so DioException → AppException mapping stays consistent with the existing repo surface"

key-files:
  created:
    - lib/features/printing/models/printing_models.dart (4 classes appended + printerUpdateToJson helper)
    - lib/core/api/printing_api_paths.dart (printerTestProbe constant)
    - lib/features/printing/data/printing_repository.dart (8 methods before // --- Guard ---)
  modified:
    - lib/features/printing/models/printing_models.freezed.dart (regenerated)
    - lib/features/printing/models/printing_models.g.dart (regenerated)

# Decisions
decisions:
  - "Storing PrinterOut.status as String (not enum) matches the existing SpoolOut.type precedent and avoids a parse-time mapping; the spec only ships six string values"
  - "testSavedPrinterConnection exposes PrinterTestResult to the controller verbatim — the controller does NOT throw on success=false; the UI must inspect success first (divergence #4)"
  - "togglePrinter uses PUT /printers/{id}/toggle (the dedicated path) rather than the generic PUT /printers/{id} so the goroutine start/stop stays centralised (divergence #7+#19)"
  - "PrinterUpdate auto-generated toJson still ships from build_runner; the helper ignores it. Callers MUST go through printerUpdateToJson"
  - "fetchPrinters defensively handles both array and {items:List} response shapes — the Phase 89 backend currently returns a top-level array; the wrapper support future-proofs against a /spools-style change"

metrics:
  duration: 600s
  completed: 2026-07-05T21:48:00Z
  tasks: 3
  files: 5

## Self-Check: PASSED

- `git log --oneline` shows two commits on master:
  - 96da1d6 feat(89-01): add Printer freezed models + 8 repository methods
  - eb8b8dd build(89-01): regenerate freezed + json code for Printer classes
- `grep -cE '^class (PrinterCreate|PrinterUpdate|PrinterOut|PrinterTestResult) ' printing_models.dart` returns 4
- `grep '^class PrinterOut' printing_models.dart` confirms the canonical printer record exists
- `grep printerTestProbe printing_api_paths.dart` returns 1
- `grep printerUpdateToJson printing_repository.dart` returns 1 call-site (inside updatePrinter)
- `flutter analyze lib/features/printing/` reports the same 4 pre-existing `semantics*` ARB errors as before this plan (untracked, out of scope) — zero new errors attributable to Printer classes
