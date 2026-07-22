# Phase 151 Summary — Auto-Archive & Weight Cascade (C)

**Phase:** 151 (C) — Auto-Archive & Weight Cascade
**Milestone:** v7.8 Printing v1.3 Frontend
**Executed:** 2026-07-21
**Branch:** `gsd/phase-151-auto-archive-weight-cascade-c`

## Plans Executed

### Plan 1 — Models + ARB
- `lib/features/printing/models/printing_models.dart`:
  - `SettingsCreate`: added `@Default(true) bool autoArchiveEmpty`
  - `SettingsUpdate`: added `@JsonKey(includeIfNull: false) bool? autoArchiveEmpty` (omit-when-null preserves partial-update semantics)
  - `SettingsOut`: added `@Default(true) bool autoArchiveEmpty`
  - `SpoolOut`: added `@Default(false) bool autoArchived`
- Generated freezed/g.dart via `dart run build_runner build`
- Regenerated ARB localizations via `flutter gen-l10n`
- ARB keys added: `printingAutoArchiveEmpty`, `printingAutoArchiveExplanation`, `printingSpoolCardAutoArchived`, `printingSpoolCardUserArchived`, `printingSpoolAutoArchivedSnackbar` (en/ar/de)

### Plan 2 — UI Surfaces
- `lib/features/printing/ui/printing_settings_screen.dart`:
  - Local `_autoArchiveEmpty` form state + dirty tracking
  - New `_AutoArchiveToggle` widget (`SwitchListTile` with archive_outlined icon)
  - `_onSubmit` sends `autoArchiveEmpty` in `SettingsUpdate`
- `lib/features/printing/ui/widgets/printing_spool_card.dart`:
  - New `_ArchiveChip` widget — outlined for auto, filled for manual
  - Chip appears when `spool.archived || spool.autoArchived`
  - Manual chip wins when both flags are true

### Plan 3 — WS Event + Cascade
- `lib/core/websocket/websocket_event.dart`:
  - New `WsEvent.printingSpoolUpdated` variant with `previousAutoArchived`, `autoArchived`, `autoArchiveEmpty`, `filamentName`
- `lib/features/printing/data/printing_spool_event_listener.dart`:
  - New top-level `printingAutoArchiveSnackbarHandler` typedef + variable
  - `_onSpoolUpdated` triggers handler only on transition (prev=false → curr=true, while autoArchiveEmpty=true)
- `lib/features/printing/ui/printing_dashboard_screen.dart`:
  - `initState`/`dispose` registers handler with localized snackbar via ScaffoldMessenger
- Cascade verification:
  - `SpoolCreate` (existing): omits `emptySpoolWeight` when user leaves field empty → backend cascade rule (filament.spoolWeight → manufacturer.emptySpoolWeight → 0)
  - `FilamentCreate` (existing): `spoolWeight: _parseOptional(...)` returns null when field empty → backend cascade (manufacturer.emptySpoolWeight → 0)
  - Update forms: existing `SpoolUpdate` / `FilamentUpdate` already follow "send current values back" semantics — verified by reading

### Plan 4 — Tests
- `test/features/printing/models/printing_settings_auto_archive_wire_test.dart` (NEW): 6 tests covering SettingsUpdate omit-when-null, SettingsOut defaults, SpoolOut defaults
- `test/features/printing/data/printing_settings_controller_test.dart` (extended): `save() persists autoArchiveEmpty toggle`

## Verification

`flutter analyze lib/features/printing/ lib/l10n/ lib/core/websocket/`: 15 issues (14 pre-existing info, 1 new info in g.dart) — no critical/warning.

`flutter test test/features/printing/`: 261 passed / 2 pre-existing failures in `printing_filament_form_dialog_test.dart` (verified pre-existing by stash + re-run on clean tree — not introduced by Phase 151).

## Risks / Notes

- `autoArchiveEmpty` defaults to `true` on both Flutter and backend — no surprise behavior change for existing users.
- Pre-existing `route_generator` build issue (`type 'String' is not a subtype of type 'bool?'`) blocks full `build_runner build` runs. Workaround: targeted `build_runner build --build-filter` + manual `flutter gen-l10n`. Manifest.dart committed as-is.
- Manual archive chips remain unchanged — only the chip variant distinguishes auto vs manual