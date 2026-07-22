# Phase 151: Auto-Archive & Weight Cascade (C) — Context

**Gathered:** 2026-07-21
**Status:** Ready for planning
**Mode:** yolo (auto-decided, no user prompts)

<domain>
## Phase Boundary

Phase 151 (C) delivers Flutter frontend parity with backend v1.3 Phase 21 (auto-archive on empty + weight cascade):

1. **Settings surface:** `SettingsOut.autoArchiveEmpty: bool` (default true) exposed in `PrintingSettingsScreen` and persisted via existing `PUT /printing/settings`.
2. **Spool card visual distinction:** Spool card visually distinguishes auto-archived (`autoArchived=true`) from user-archived (`archived=true && autoArchived=false`) — different labels/icons.
3. **Weight cascade wiring:** Empty-spool-weight cascade (callers omit → filament.spoolWeight → filament.manufacturer.emptySpoolWeight → 0) and spool-weight cascade (filament.spoolWeight ← manufacturer.emptySpoolWeight) wired through existing create forms. NO client cascade math — server enforces. Form sends `null`/`empty` to trigger cascade.
4. **WS event handling:** `printing_spool_event_listener.dart` handles `printing.spool.updated` payload including `autoArchiveEmpty` evaluation. Auto-archive snackbar shown when previously-active spool flips to `autoArchived=true`.
5. **Manual vs auto archive:** Manual archive (long-press / popup menu) and auto-archive visually distinct — UI never overrides manual archive.

**Source contract:** `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 21.

**Out of scope (deferred):**
- Server-side cascade logic (backend owns; client trusts)
- New archive categories beyond auto/user
- Bulk-archive operations

</domain>

<decisions>
## Implementation Decisions

### Settings Model & Persistence
- **D-01:** Add `autoArchiveEmpty: bool` field to `SettingsOut` (default `true`), `SettingsCreate`, `SettingsUpdate`. All three Freezed models updated; required since `SettingsOut` is non-default constructor.
- **D-02:** Existing `PUT /printing/settings` endpoint accepts the new field. Use `SettingsUpdate` Freezed model which already supports partial update via omitted fields (omit-to-keep semantics on backend).
- **D-03:** `flutter_secure_storage`-backed settings cache invalidated on PUT success. Existing `PrintingSettingsController` already calls `invalidateSettingsCache()` after PUT — reuse.
- **D-04:** Toggle persisted via standard `SwitchListTile` in `PrintingSettingsScreen`. Inline snackbar on save success/error. No optimistic UI — wait for PUT round-trip to confirm.

### Spool Card Distinction
- **D-05:** Add `autoArchived: bool` field to `SpoolOut` (default `false`). Required since `SpoolOut` is non-default constructor.
- **D-06:** `PrintingSpoolCard` shows distinct badge:
  - `autoArchived=true` → "Auto-archived" chip with subtle outline (informational; system action)
  - `archived=true && autoArchived=false` → "Archived" chip with solid background (user action)
  - Both true → "Archived" chip wins (manual archive dominates display)
- **D-07:** Card visual state derives from `spool.archived` and `spool.autoArchived`. No new boolean flag on the card widget itself — keeps the card stateless.

### Weight Cascade Wiring (Create Forms)
- **D-08:** `PrintingSpoolCreate` (already exists) sends `emptySpoolWeight: null` when user omits the field. Backend cascade: filament.spoolWeight → filament.manufacturer.emptySpoolWeight → 0. Form does NOT compute the cascade client-side.
- **D-09:** `PrintingFilamentCreate` (already exists) sends `spoolWeight: null` when user omits the field. Backend cascade: filament.manufacturer.emptySpoolWeight → 0. Form does NOT compute the cascade client-side.
- **D-10:** Update forms (`PUT`) explicitly send current values back. NO silent cascade risk. Existing `PrintingFilamentUpdate` / `PrintingSpoolUpdate` already follow this pattern — verify and lock in tests.

### WS Event Handling
- **D-11:** `printing_spool_event_listener.dart` already listens for `printing.spool.low` and `printing.spool.empty`. Add handler for `printing.spool.updated` event with payload `{spool: SpoolOut, previousAutoArchived: bool, autoArchiveEmpty: bool}` (shape TBD — read backend contract before locking payload keys).
- **D-12:** Auto-archive snackbar shown ONLY when `previousAutoArchived=false && autoArchived=true && autoArchiveEmpty=true`. Manual archive changes do NOT trigger this snackbar.
- **D-13:** Snackbar text: `printingSpoolAutoArchivedSnackbar` — "Spool '{name}' auto-archived (empty)". Includes spool name when available.

### Manual vs Auto Archive UX
- **D-14:** Manual archive (existing long-press → popup menu "Archive" / "Unarchive") marks `archived=true, autoArchived=false`. Server invariant enforced.
- **D-15:** UI never offers an "auto-unarchive" button. If `autoArchived=true`, manual "Unarchive" action sends `archived=false, autoArchived=false`. Server may re-trigger auto-archive on next `/use` or `/measure` if `autoArchiveEmpty=true` and weight hits 0.
- **D-16:** Existing archive flow unchanged in core behavior. Only add: card distinguishes the source of archive via D-06.

### Localization
- **D-17:** Add ARB keys:
  - `printingAutoArchiveEmpty` — toggle label
  - `printingAutoArchiveExplanation` — toggle subtitle/help text
  - `printingSpoolCardAutoArchived` — auto-archive chip label
  - `printingSpoolCardUserArchived` — manual-archive chip label
  - `printingSpoolAutoArchivedSnackbar` — snackbar message (with placeholder for name)
- **D-18:** Three ARB files updated: `app_en.arb` (canonical), `app_ar.arb` (Arabic), `app_de.arb` (German).

### Testing
- **D-19:** Widget test for `printing_settings_screen_test` covering toggle persistence (mock PUT, verify controller state + cache invalidation).
- **D-20:** Repository test for `updateSettings` accepting `autoArchiveEmpty`.
- **D-21:** Spool card widget test verifying chip rendering for `{autoArchived: true, archived: false}` vs `{autoArchived: false, archived: true}`.

### Claude's Discretion
- Exact WS payload key names (will verify against `flutter-handoff-v1.3.md` § Phase 21 during research).
- Snackbar duration (use `Duration(seconds: 4)` as default for Material 3).
- Whether to add a small icon to the auto-archive chip (icons.archive_outlined vs icons.bolt_outlined).
- Filament manufacturer `emptySpoolWeight` cascade UI: only show field if `filament.manufacturer != null` (manufacturer-set weight takes precedence over user-entered; current form already shows the field unconditionally — keep that).

</decisions>

<specifics>
## Specific Ideas

- **Visual:** Auto-archive chip should look "passive" (outlined, smaller font weight) vs manual archive chip looking "active" (solid fill). This signals system vs user action at a glance.
- **No client cascade math:** Form fields are simply nullable. Omit-to-cascade is the contract — never guess the cascade value.
- **Snackbar tone:** Auto-archive snackbar is informational (green/positive), NOT error/red. The system is doing what the user configured.
- **Toggle default:** `autoArchiveEmpty` defaults to `true` (matches backend default and existing user behavior — no surprise breakage on rollout).

</specifics>

<canonical_refs>
## Canonical References

Downstream agents MUST read these before planning or implementing.

**Backend contract (authoritative for behavior):**
- `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 21 (auto-archive + cascade)
- `~/Other/Develope/Hoomi-Modules/printing/docs/spoolman-printing-gap-report.md` (context)

**Existing patterns to reuse (NOT rebuild):**
- `lib/features/printing/data/printing_settings_controller.dart` — settings controller, cache invalidation pattern
- `lib/features/printing/data/printing_repository.dart` — `fetchSettings` / `updateSettings` methods (lines 760-790)
- `lib/features/printing/ui/printing_settings_screen.dart` — settings screen layout
- `lib/features/printing/ui/widgets/printing_spool_card.dart` — spool card chip rendering
- `lib/features/printing/data/printing_spool_event_listener.dart` — WS event listener pattern
- `lib/features/printing/ui/printing_spool_create_screen.dart` — spool create form (cascade D-08/D-10)
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` — filament create/edit form (cascade D-09/D-10)

**Spec contract source:**
- ROADMAP.md § Phase 151 success criteria (10 criteria, ARCH-01..08)
- REQUIREMENTS.md ARCH-01..08 requirement definitions

</canonical_refs>

<open_questions>
## Deferred / Open Questions

None blocking. All decisions captured.

</open_questions>