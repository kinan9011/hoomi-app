---
phase: 88-foundations-divergence-hardening
plan: 02
subsystem: printing
tags: [error-handling, typed-exceptions, http-status, divergence-2, divergence-26, divergence-27]

# Dependency graph
requires:
  - phase: 88-01
    provides: manufacturers path constants for deleteManufacturer wiring
provides:
  - ManufacturerHasFilamentsException (HTTP 409, divergence #2)
  - FilamentHasSpoolsException (HTTP 409, divergence #26)
  - _guard extended with optional statusMap hook for per-call typed exception override
  - Manufacturer CRUD methods (fetch/create/update/delete as raw Map stubs)
  - fetchSpoolJobs accepts optional limit param (?limit=N divergence #14)
  - kPrintingDefaultPageSize = 50 constant exposed
affects: [89, 91]

# Tech tracking
tech-stack:
  added: []
  patterns:
    - Per-call statusMap override on _guard<T>() — typed exceptions thrown only when response status matches
    - "Classify by HTTP status only" — no substring matching on error.message anywhere in printing_repository.dart

key-files:
  created: []
  modified:
    - lib/core/api/app_exception.dart (2 new typed subclasses appended after NotFoundException)
    - lib/features/printing/data/printing_repository.dart (_guard signature extended, manufacturer CRUD added, deleteFilament wired with 409 map, fetchSpoolJobs limit param)

key-decisions:
  - "Manufacturer CRUD returns raw Map<String, dynamic> / List<dynamic> since no Manufacturer freezed model exists yet — Phase 89 will introduce one. Keeps the public surface parallel to existing filament CRUD"
  - "kPrintingDefaultPageSize = 50 lives in printing_repository.dart (not core/) — it's printing-specific and matches the page sizes used elsewhere in the app per CONTEXT.md"

patterns-established:
  - "Typed exception per documented 409 — message text comes from raw['error'] if present, otherwise a stable English fallback. Future 4xx mappings follow the same statusMap shape"

requirements-completed: [FOUND-02, FOUND-03, FOUND-08]

# Metrics
duration: 8min
completed: 2026-07-05
---

# Phase 88 Plan 02: Typed Exceptions + Error Mapping Summary

**Refactored error mapping to classify by HTTP status only; added two typed AppException subclasses for documented 409 divergences; extended `_guard` with a per-call `statusMap` hook.**

## Performance

- **Duration:** 8 min
- **Started:** 2026-07-05T23:15Z
- **Completed:** 2026-07-05T23:23Z
- **Tasks:** 2/2
- **Files modified:** 2

## Accomplishments

- **FOUND-02**: `deleteManufacturer` throws `ManufacturerHasFilamentsException` on HTTP 409 (divergence #2). Divergence doc source cited in class docstring.
- **FOUND-03**: `deleteFilament` throws `FilamentHasSpoolsException` on HTTP 409 (divergence #26). Divergence doc source cited in class docstring.
- **FOUND-08**: `_guard<T>()` now accepts an optional `Map<int, AppException Function(Response<dynamic>)>` parameter; matches HTTP status, throws the typed exception, falls back to `ApiErrorMapper.map(error)` otherwise. All existing call sites compile-clean (default `const {}`).
- **FOUND-06 (partial)**: `fetchSpoolJobs` accepts optional `limit` int; appends `?limit=N` when provided; preserves existing behaviour when null. `kPrintingDefaultPageSize = 50` constant exposed.
- Bonus: 3 manufacturer CRUD methods (fetchManufacturers / createManufacturer / updateManufacturer) added so Phase 89 can build the printers/admin screens without further divergence cleanup. They return raw `Map`/`List` since no `Manufacturer` freezed model exists yet.

## Task Commits

Plan-level atomic commit (tasks 1-2 are tightly coupled — the new typed exceptions only become usable once `_guard` and the delete methods are wired):

1. **Tasks 1-2: Typed exceptions + _guard refactor + manufacturer CRUD** - `bd0e848` (feat)

## Files Created/Modified

- `lib/core/api/app_exception.dart` — appended `ManufacturerHasFilamentsException` and `FilamentHasSpoolsException` after `NotFoundException` with divergence doc source citations
- `lib/features/printing/data/printing_repository.dart` —
  - Added `import '../../../core/api/app_exception.dart';`
  - Added top-level `const int kPrintingDefaultPageSize = 50;`
  - Refactored `_guard<T>()` to accept optional `statusMap` parameter; default `const {}` keeps all existing call sites compile-clean
  - Added `deleteFilament` statusMap that maps HTTP 409 → `FilamentHasSpoolsException`
  - Added `fetchManufacturers`, `createManufacturer`, `updateManufacturer`, `deleteManufacturer` (with 409 → `ManufacturerHasFilamentsException` map)
  - Added optional `limit` parameter to `fetchSpoolJobs` with `?limit=N` query param injection

## Decisions Made

- Committed as one plan-level atomic commit. Splitting into "add exceptions" + "refactor _guard" + "wire deleteFilament" would create 3 commits with intermediate broken states (the new exceptions referenced in `_guard` would be unused).
- Kept manufacturer CRUD return types as raw `Map<String, dynamic>` / `List<dynamic>` rather than introducing ad-hoc stub models. Phase 89 owns the proper `Manufacturer*` freezed models.

## Deviations from Plan

None - plan executed exactly as written.

## Verification

- `grep -c "substring\|error\.message" lib/features/printing/data/printing_repository.dart` returns 0 (only `raw['error']` JSON key accesses, no substring matching)
- Both `ManufacturerHasFilamentsException` and `FilamentHasSpoolsException` present in `printing_repository.dart` calls
- `flutter analyze lib/features/printing/data/printing_repository.dart` and `lib/core/api/app_exception.dart` both report "No issues found!"
- `flutter analyze lib/features/printing/` reports only 4 pre-existing l10n errors unrelated to this plan

## Self-Check: PASSED