---
phase: 152
plan: 01a
subsystem: printing-data
tags: [freezed, dio, repository, qr-parser, settings]

# Dependency graph
requires: []
provides:
  - ExternalFilament / ExternalFilamentPage / ExternalFilamentImportRequest / CatalogImportOverrides DTOs
  - externalFilaments + externalMaterials + importExternalFilament(id) path builders
  - PrintingRepository.browseCatalog({q,page,limit}) + importCatalogEntry(externalId, overrides)
  - externalCatalogEnabled setting field on SettingsCreate/Update/Out (default false, omit-on-null)
  - printing_qr_parser.dart extractSpoolUuid (both WEB+HOOMI:S-{uuid} and /printing/spools/{uuid} URL forms)
affects:
  - 152-01b (catalog controller + screen)
  - 152-02 (QR scanner screen + deep link)
  - 152-03 (settings UI toggle)

# Tech tracking
tech-stack:
  added: []
  patterns:
    - freezed + json_serializable DTO with explicitToJson on ExternalFilament
    - manual omit-if-null serializer (externalFilamentImportToJson) parallels manufacturerUpdateToJson
    - per-method status mapping via existing _guard + ApiErrorMapper (422→ValidationException, 404→NotFoundException)
    - pure parser with module-level regex identifiers (no I/O, no host allow-list)

key-files:
  created:
    - lib/features/printing/data/printing_qr_parser.dart
    - test/features/printing/data/printing_qr_parser_test.dart
    - test/features/printing/data/printing_repository_catalog_test.dart
    - test/features/printing/data/printing_repository_settings_test.dart
  modified:
    - lib/features/printing/models/printing_models.dart
    - lib/features/printing/models/printing_models.freezed.dart (regenerated)
    - lib/features/printing/models/printing_models.g.dart (regenerated)
    - lib/core/api/printing_api_paths.dart
    - lib/features/printing/data/printing_repository.dart

key-decisions:
  - "ExternalFilamentPage keeps items as canonical list key so repository _parseListOrEnvelope round-trips cleanly; totalPages added for explicit pagination chrome"
  - "CatalogImportOverrides is a plain value object (no codegen) — the import sheet edits one and converts to ExternalFilamentImportRequest"
  - "externalCatalogEnabled uses includeIfNull=false on SettingsUpdate so omit-on-null semantics survive the controller path; defaulted to false on SettingsOut"
  - "importCatalogEntry body merges {externalId, ...externalFilamentImportToJson(overrides)} so unset override fields never reach the wire (D-08)"
  - "QR parser regexes use caseSensitive: false so WEB+HOOMI:S-... and Web+Hoomi:S-... both match"
  - "Bare-list catalog response falls back to items-only page (defensive against older backends)"

patterns-established:
  - "Pattern: phase-local page DTO that exposes both items and total/totalPages without inventing a generic Paged<T> abstraction"

requirements-completed:
  - CAT-02
  - CAT-03
  - CAT-04
  - CAT-07
  - CAT-08
  - CAT-11
  - QR-05

# Metrics
duration: 6 min
completed: 2026-07-21
---

# Phase 152 Plan 01a: External Catalog + QR Data Contracts Summary

**Catalog DTOs + path builders + repository browse/import + settings field + pure QR parser, with named test coverage**

## Performance

- **Duration:** 6 min
- **Started:** 2026-07-21T17:19:00Z
- **Completed:** 2026-07-21T17:25:02Z
- **Tasks:** 2
- **Files modified:** 7

## Accomplishments

- `ExternalFilament`, `ExternalFilamentPage(items)`, `ExternalFilamentImportRequest`, plain `CatalogImportOverrides` value object, with `externalFilamentImportToJson` helper that omits unset fields per D-08
- `externalCatalogEnabled` (default `false`) on `SettingsCreate`/`SettingsUpdate`/`SettingsOut`; `SettingsUpdate` uses `includeIfNull: false` so the wire body stays compact when the controller doesn't change the toggle
- `PrintingApiPaths.externalFilaments`, `externalMaterials` alias, `importExternalFilament(id)` string interpolator
- `PrintingRepository.browseCatalog({q, page, limit})` accepts both envelope and bare-list shapes; `importCatalogEntry(externalId, overrides)` POSTs the merged `{externalId, ...overrides}` body via the existing `_guard`
- `extractSpoolUuid(raw)` — pure parser accepts `WEB+HOOMI:S-{uuid}` (case-insensitive, optional trailing whitespace) and `https?://…/printing/spools/{uuid}` (optional trailing slash, no host allow-list)
- All 31 named tests pass; `dart analyze` clean on the touched paths

## Task Commits

1. **Task 1: Catalog contracts, paths, repository methods, settings field, parser** — `17c217ea` (feat)
2. **Task 2: Data-layer tests** — `a99ed912` (test)

## Files Created/Modified

- `lib/features/printing/models/printing_models.dart` — added `ExternalFilament`, `ExternalFilamentPage`, `ExternalFilamentImportRequest`, `CatalogImportOverrides`, `externalCatalogEnabled` setting field, `externalFilamentImportToJson` helper
- `lib/features/printing/models/printing_models.freezed.dart` — regenerated
- `lib/features/printing/models/printing_models.g.dart` — regenerated
- `lib/core/api/printing_api_paths.dart` — added `externalFilaments`, `externalMaterials`, `importExternalFilament(id)`
- `lib/features/printing/data/printing_repository.dart` — added `browseCatalog`, `importCatalogEntry`
- `lib/features/printing/data/printing_qr_parser.dart` — new pure `extractSpoolUuid`
- `test/features/printing/data/printing_qr_parser_test.dart` — 13 cases
- `test/features/printing/data/printing_repository_catalog_test.dart` — 11 cases
- `test/features/printing/data/printing_repository_settings_test.dart` — 7 cases

## Decisions Made

- `ExternalFilamentPage` keeps `items` as the canonical list key so the existing `_parseListOrEnvelope` helper round-trips cleanly. Bare-list responses fall back to a single-page envelope so older backends stay readable.
- `CatalogImportOverrides` is a plain Dart value object (no codegen) — the import sheet edits one, then converts to `ExternalFilamentImportRequest` with `externalFilamentImportToJson` doing the omit-on-null discipline.
- `externalCatalogEnabled` defaults to `false` on `SettingsOut` and uses `includeIfNull: false` on `SettingsUpdate` so the PUT body stays compact when the controller didn't touch the toggle.
- QR regexes use `caseSensitive: false` so `WEB+HOOMI:S-...`, `web+hoomi:s-...`, and `Web+Hoomi:S-...` all match; the UUID capture group is always lower-cased before return.
- `_guard` already maps 422 → `ValidationException` and 404 → `NotFoundException` via `ApiErrorMapper`, so the new repository methods reuse it without per-method `statusMap` overrides.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Case-insensitive regex flag missing**
- **Found during:** Task 2 (parser test)
- **Issue:** First parser test pass failed for `WEB+HOOMI:S-...` (uppercase) and `Web+Hoomi:S-...` (mixed case). The regex pattern matched `web\+hoomi:` literally instead of case-insensitively; the UUID character class `[0-9a-fA-F]` already covered hex digits, but the literal scheme/prefix string did not.
- **Fix:** Added `caseSensitive: false` to both `RegExp` declarations. UUID capture group already lower-cased on return.
- **Files modified:** `lib/features/printing/data/printing_qr_parser.dart`
- **Verification:** All 13 parser tests pass (6 accepted, 7 malformed).
- **Committed in:** `a99ed912` (folded into test commit)

---

**Total deviations:** 1 auto-fixed (1 bug)
**Impact on plan:** Same scope, same line count; one parameter on the regex declarations. No behavior drift.

## Issues Encountered

- `dart run build_runner build` errors on `route_generator` (`type 'String' is not a subtype of type 'bool?' in type cast`). This is the known v7.7 baseline failure documented in `152-CONTEXT.md` and pre-dates this plan — `manifest.yaml` is unchanged so the failure is dormant. Our Freezed/JSON outputs regenerated cleanly (the only parts we modify).

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

Data contracts + parser are stable. Plan 152-01b can build the catalog controller/screen/import sheet on top of `browseCatalog` + `importCatalogEntry`. Plan 152-02 can wire the QR scanner screen + deep-link handler to `extractSpoolUuid`. Plan 152-03 can extend the settings screen with the `externalCatalogEnabled` toggle.

---

*Phase: 152*
*Completed: 2026-07-21*