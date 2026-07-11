# Phase 96: Missing repository methods — Context

**Gathered:** 2026-07-11
**Status:** Ready for execution

<domain>
## Phase Boundary

Cover the endpoints defined in `Hoomi-Modules/printing/docs/api/extra-field-defs.md` and cross-module labels. After phase 95, the path constants exist (`PrintingApiPaths.extraFieldDefs`, `extraFieldDef(id)`, `spoolLabel`, `itemLabel`, `assetLabel`) but the repository methods are absent. Add the Freezed models, repository methods, and tests.

### Endpoints covered

| Method | Path | Notes |
|---|---|---|
| GET | `/printing/extra-field-defs` | Query `?entity=manufacturer|filament|spool` |
| POST | `/printing/extra-field-defs` | Create |
| PUT | `/printing/extra-field-defs/{id}` | Update |
| DELETE | `/printing/extra-field-defs/{id}` | Delete |
| GET | `/labelmaker/spool/{id}` | Already exists — keep |
| GET | `/labelmaker/spool/{id}?print=true` | Replace POST handler for printing label |
| GET | `/labelmaker/item/{id}` | New — path constant exists, no method |
| GET | `/labelmaker/asset/{id}` | New — path constant exists, no method |

</domain>

<decisions>
## Implementation Decisions

### Locked
- Extra-field-defs repository surfaces `entity` query param, raw value (no enum yet — backend validates inline per divergence #21).
- Label `printSpoolLabel()` (currently POST) becomes a no-op or removes — use `?print=true` GET instead. Backend supports GET with optional print trigger (per `docs/api/labels.md`).
- Cross-module labels share `fetchXxxLabel(id)` shape — return `Uint8List` PNG bytes (matching existing `fetchSpoolLabel`).
- Tests should be TDD red-green.

### Discretion
- Whether to keep `printSpoolLabel` as deprecated alias or delete. Recommend delete (single source of truth).
- `ExtraFieldDefOut.fieldType` — backend accepts arbitrary string. Don't enum it client-side; just keep as String with documented values in doc comment.

</decisions>

<code_context>
## Existing patterns to reuse
- Existing `fetchSpoolLabel(id)` already returns `Uint8List` via `_dio.get<List<int>>()`.
- All repository methods use `_guard()` + `PrintingApiPaths.*` constants + typed DTOs.
- Path constants: `extraFieldDefs`, `extraFieldDef(id)`, `spoolLabel(id)`, `itemLabel(id)`, `assetLabel(id)` already exist in `printing_api_paths.dart`.

### Backend DTO source
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/backend/repo/repo_extra_field_defs.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/docs/api/extra-field-defs.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/printing/docs/api/labels.md`

</code_context>

<deferred>
## Deferred (next phases)

- UI screens for managing extra-field-defs (phase 98)
- Item/asset label UI surfaces (phase 98)
- Generic label-sharing intent implementation if needed (out of scope for now — fetchSpoolLabel callers already handle bytes)

</deferred>
