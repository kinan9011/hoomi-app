# Phase 95: Path + DTO foundational fixes — Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Mode:** Auto-generated (audit-spec driven — full discussion held in chat)

<domain>
## Phase Boundary

Eliminate the 12 silent breakages that prevent the Flutter `lib/features/printing/` module from correctly
talking to the Hoomi backend's 3D Printing v1.0.0 API. No UI changes, no new features. Backend modules
file authoritative source: `Hoomi-Modules/printing/docs/api/` + `Hoomi-Modules/printing/backend/repo/*.go`.

### Bugs fixed in this phase

| # | Surface | Wrong today | Backend wants | Severity |
|---|---|---|---|---|
| 1 | Materials path | `/printing/filaments/*` | `/printing/materials/*` (route file + openapi both) | P0 — all materials CRUD currently 404 |
| 2 | Materials request JSON | `manufacturer: string, colorHex: string` | `manufacturerId: uuid`, `colors: string[]` | P0 — 400 on create/update |
| 3 | Materials response | Freezed missing 12 fields | full DTO from `repo_filament.go` | P0 — partial DTO loses data |
| 4 | SpoolCreate | missing `weightUsed`, `emptySpoolWeight`, `extraFields`, `volumeTotal`, `lotNumber`, `openedAt`, `archived` | match `SpoolCreate` struct in `repo_spool.go` | P0 — cannot create spool with all fields |
| 5 | SpoolUpdate | emits `null` for omitted optionals → backend treats as "clear"; should omit-on-absent | match `SpoolUpdate` struct; backend PUT semantics: omit=keep, present-null=clear, present-value=set | P0 — patch edits silently clear FKs |
| 6 | SpoolOut | missing `emptySpoolWeight`, `lastUsedAt`, `extraFields` | match `SpoolOut` | P1 — UI surfaces incomplete data |
| 7 | PrintJob | missing `source`, `moonrakerJobId`, `printerId` | match `PrintJobCreate` + `PrintJobOut` | P0 — auto-tracked jobs cannot be created |
| 8 | WeightHistory envelope | parser reads `entries[]` | backend returns `PaginationResult{items,total,page,pageSize}` | P0 — page errors |
| 9 | WeightHistory model | has `reason` field; missing `printJobId` | match `WeightHistoryOut`: no `reason`, has `*printJobId` | P1 — bogus field ignored by backend |
| 10 | Bulk spool body | `{ spoolIds: [...] }` | `{ ids: [...] }` per `BulkSpoolRequest` | P0 — bulk delete errors |
| 11 | Batch spool body | `{ spools: [...], limit: 500 }` | flat array of `SpoolBatchCreate` items, each with `count 1-50`; cap is 50 not 500 | P0 — batch errors |
| 12 | Envelope parser | all list endpoints parsed as raw array | half return pagination envelope, half return flat array; need per-endpoint dispatcher | P0 — lists with `items` envelope fail |
| 13 | Manufacturer | `List<dynamic>` parser; no GET /{id}; no DTO | typed `Manufacturer*` Freezed models + envelope parser + GET /{id} | P1 |
| 14 | Consumption months clamp | repo passes raw `months` | clamp 1..120 client-side; backend validates | P1 — UX error after invalid input |

</domain>

<decisions>
## Implementation Decisions

### Locked (from prior chat discussion)
- **Weight-adjust**: future phase (97) — absolute `weightRemaining` setter UI; not in this phase
- **Materials**: full backend DTO rewrite (all fields, not minimal)
- **Job status enum**: future phase (97) — restrict to `{completed,failed,cancelled}` client-side; not in this phase
- **ExtraFieldDef CRUD UI**: future phase (98) — only repository methods + models in this phase
- **Tests**: full repo method coverage + key widget/screen tests — phase 99 (after 95-98 ship functional code)

### Discretion
- How to split sub-plans: TDD red → green order (write failing test first, then fix). Sub-plan 95-01..95-04 sequenced bottom-up: enum → path → DTO models → repository parsers → sheets → tests.
- Custom JSON serializer pattern: `Freezed class with toJson() override` for SpoolUpdate triple-state (omit/present-null/present-value). Pattern matches existing printer `apiKey` three-state serializer in repo_printer.
- Envelope parser: small util `parseListOrEnvelope<T>(json, fromJson)` returns `List<T>` regardless of array vs `{items:[...]}` shape.

### Convention (stick to existing)
- All DTOs under `lib/features/printing/models/printing_models.dart` Freezed — single file, multiple `@freezed` classes.
- Errors raise `AppException` (existing) on 4xx/5xx — repo uses `_guard()` helper (existing).
- Mocktail for tests, Riverpod `ProviderScope.overrides`, `MaterialApp` + `pumpAndSettle` pattern from existing `printing_dashboard_screen_test.dart`.

</decisions>

<code_context>
## Existing Code Insights

### Authoritative source files (already read)
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/docs/api/README.md` (endpoint index)
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/docs/api/divergences.md` (27 documented client/handler mismatches)
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/backend/repo/repo_spool.go, repo_filament.go, repo_print_job.go, repo_printer.go, repo_manufacturer.go, repo_extra_field_defs.go, repo_settings.go, repo_dashboard_config.go, repo_printing_analytics.go, repo_weight_history.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/backend/app/api/routes_printing.go` (route paths authoritative)
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/docs/api/openapi.yaml` (DTO shapes)

### Current Flutter printing
- `/home/kinan/Other/Develope/hoomi_app/lib/core/api/printing_api_paths.dart` — `/printing/filaments*` → fix to `/printing/materials*`
- `/home/kinan/Other/Develope/hoomi_app/lib/features/printing/models/printing_models.dart` (923 lines) — needs DTO additions
- `/home/kinan/Other/Develope/hoomi_app/lib/features/printing/data/printing_repository.dart` (712 lines) — needs envelope dispatch + bulk/batch body fixes
- `/home/kinan/Other/Develope/hoomi_app/lib/features/printing/ui/**` — sheet/form changes only (95-04 sub-plan)

### Existing test patterns
- `/home/kinan/Other/Develope/hoomi_app/test/helpers/mock_settings_repository.dart` — mock infra
- `printing_dashboard_screen_test.dart` — pattern: ProviderScope overrides + MaterialApp + pumpAndSettle + minimal Smoke test
- Utilities tests: `utilities_meter_form_controller_test.dart`, `csv_export_test.dart` — form controller + JSON parse test pattern

</code_context>

<specifics>
## Specific Ideas

- Use `// ponytail:` comments only on deliberate simplifications (none expected — this is a correctness-fix phase).
- `parseListOrEnvelope` returns `List<T>`. If JSON is array, return it as-is. If JSON is `Map`, look for `items` key (and optional `total/page/pageSize` for future pagination support).
- `SpoolUpdate.toJson` only emits fields actually set via `copyWith` (use the same `clear*`/`absent*` sentinel pattern as existing `PrinterUpdate`). Freezed's default emits `null` for unset; need override.
- Bulk body: `{ ids: [...], action: "delete" }` (and `archive`/`unarchive` once UI exists in phase 98; for now keep `delete` only and add type stubs for archive/unarchive).
- Batch body: per backend, `SpoolBatchCreate` is one row + count; clients wanting N rows send N separate items each with `count`. Implement `SpoolCreate.copyWith(count: N)` wrapper.
- Test divergence compliance explicitly: each divergence in `divergences.md` has a corresponding red test.

</specifics>

<deferred>
## Deferred Ideas

- Manufacturer + extra-field-defs CRUD UI (phase 98).
- Weight-adjust UX rewrite (phase 97).
- Job fit-check + status enum (phase 97).
- Printers list polling / dashboard bulk UI (phase 98).
- 100+ test files (phase 99).
- Cross-module label methods (phase 96).
- ws/wss URL support for printer test probe (phase 97).

</deferred>
