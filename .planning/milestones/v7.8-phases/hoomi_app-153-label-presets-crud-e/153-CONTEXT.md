# Phase 153: Label Presets CRUD (E) - Context

**Gathered:** 2026-07-21
**Status:** Ready for planning
**Mode:** yolo (auto-decided, no user prompts)

<domain>
## Phase Boundary

Phase 153 delivers the Flutter client for the backend v1.3 Phase 23 label-preset surface:

1. Five new endpoints (`GET`/`POST`/`GET`/`PUT`/`DELETE` against `/v1/printing/label-presets`) wired through the existing `PrintingRepository` (`_guard` + envelope parsing).
2. Three Freezed model trios — `LabelPreset`, `LabelPresetCreate`, `LabelPresetUpdate` — with two enums (`PaperSize`, `QRDisplayMode`).
3. Full CRUD UI: list screen with FAB + per-row delete, modal form dialog for create/edit with all 15 fields, destructive delete confirmation.
4. Settings navigation entry ("Label presets") in the printing settings screen.
5. Localization keys for all CRUD state copy; widget tests for list + form + validation paths; repository mock tests for 422 (custom missing dims, duplicate name), 404, and 204.

Out of scope:
- Phase 154: WebSocket event refetch + QR `qrDisplayMode` rendering modes (consumes the enum this phase introduces).
- Render/PDF endpoint (LBL-04 deferred — depends on host labelmaker module).
- Bulk preset operations; soft-delete.
</domain>

<decisions>
## Implementation Decisions

### Data layer
- **LBL-01:** Add three Freezed/json-serializable classes to `lib/features/printing/models/printing_models.dart`: `LabelPreset` (full 15-field DTO), `LabelPresetCreate` (omits `id`, `createdAt`, `updatedAt`), `LabelPresetUpdate` (same as Create; `widthMm`/`heightMm` remain `double?` — nullable to permit clearing in PUT full-replacement semantics). Field names match the backend JSON exactly.
- **LBL-02:** Two enums at the top of the same file: `PaperSize { a4, letter, mm62, custom }` and `QRDisplayMode { url, webscheme, both, none }`. Wire values use the backend's lowercase strings (`"a4"`, `"letter"`, `"62mm"`, `"custom"`, `"url"`, `"webscheme"`, `"both"`, `"none"`).
- **LBL-03:** Five new methods on `PrintingRepository` (`fetchLabelPresets`, `fetchLabelPreset`, `createLabelPreset`, `updateLabelPreset`, `deleteLabelPreset`) using the existing `_guard` helper. `fetchLabelPresets` accepts `{int page = 1, int limit = 50}` (matching other list endpoints) and tolerates both bare list and `{items:[...]}` envelope shapes via the existing `_parseListOrEnvelope`. PUT body uses the auto-generated `LabelPresetUpdate.toJson()` — no triple-state serialization is needed because `widthMm`/`heightMm` nullable already represents "clear".
- **LBL-04:** Two new constants in `printing_api_paths.dart`: `static const String labelPresets = '/api/v1/printing/label-presets';` and `static String labelPresetById(String id) => '/api/v1/printing/label-presets/$id';`. Reuses the `/api/v1` prefix convention used everywhere else.

### UI — list screen
- **LBL-05:** New `PrintingLabelPresetsScreen` (ConsumerStatefulWidget) with an AppBar titled from the new `printingLabelPresetsTitle` key, a body that handles loading / empty / error / loaded states via the existing `LoadingView` / `EmptyStateView` / `ErrorView` primitives, and a `FloatingActionButton.extended` (`Icons.add`, label "New preset") that opens the form dialog in create mode.
- **LBL-06:** List rows show `name`, paper-size chip (e.g. "A4", "62mm", "Custom 70×50mm"), and template. Trailing popup menu (`Icons.more_vert`) offers "Edit" + "Delete". Tap on the row body opens edit mode (pop-up menu "Edit" is redundant for discoverability; both routes converge to the same dialog).
- **LBL-07:** Pull-to-refresh wired through a `printingLabelPresetsControllerProvider` (StateNotifier). State carries `presets`, `status` (initial / loading / refreshing / loaded / empty / failure), and `error`. Single-instance provider; auto-dispose via `ref.onDispose`.

### UI — form dialog
- **LBL-08:** New `PrintingLabelPresetFormDialog` (ConsumerStatefulWidget, `AlertDialog` shape) accepting optional `existing: LabelPreset?`. Local form state for all 15 fields; uses `Form` + `GlobalKey<FormState>` for built-in validators.
- **LBL-09:** Fields: name (`TextFormField`, required), `paperSize` (`SegmentedButton<PaperSize>` 4-option), conditional `widthMm`/`heightMm` `TextFormField`s (numeric, **disabled** when `paperSize != custom` but visible so the layout is stable; required when enabled), `columns` + `rows` (numeric, ≥1), `marginTopMm`/`marginRightMm`/`marginBottomMm`/`marginLeftMm` (numeric, ≥0), `perItemCopies` (numeric, ≥1), `template` (single-line text, `maxLength: 50`, required but `default` is acceptable), `qrDisplayMode` (`SegmentedButton<QRDisplayMode>` 4-option).
- **LBL-10:** Validation runs client-side before submit: name required; `paperSize = custom` requires both `widthMm` and `heightMm` (positive); margins ≥ 0; template ≤ 50 chars (enforced by `maxLength`); numeric fields parse as `double` / `int` per type. Submit button is disabled while submitting; duplicate-tap guard via `_submitting` flag.
- **LBL-11:** On submit success (create or update), close the dialog and trigger the controller's refresh. Failure surfaces inline error banner above the form footer (preserves entered values); 422 from `paperSize=custom` with missing dims is treated as a form-level error rather than a network snackbar. 422 duplicate name shows the backend message inline.

### Delete confirmation
- **LBL-12:** Delete uses `showDialog<bool>` with a destructive-styled confirm — title "Delete preset?", body "This preset will be removed for everyone in this group. This can't be undone.", cancel + primary "Delete preset" button (red). Only on confirm does the dialog return `true` and the screen call `deleteLabelPreset` + refresh.

### Navigation
- **LBL-13:** Add a single `OutlinedButton.icon` tile to `PrintingSettingsScreen` mirroring the existing "Extra field definitions" entry (line 167) — icon `Icons.label_outline`, label "Label presets", navigate to `Routes.printingLabelPresets_`. No new drawer or module entry — settings is the lowest-friction path and the feature is settings-adjacent.

### Routing
- **LBL-14:** New route `printingLabelPresets` at path `/3d-printing/label-presets`, parent `printingRoot`, `show_in_drawer: false`, `show_drawer: true` (gets the back-button chrome from the printing shell), `show_back_button: true`. Add to `lib/core/routing/generated/manifest.yaml` + regenerate `manifest.dart` + register factory in `screen_factories.dart`.

### Localization
- **LBL-15:** Add ~25 new keys to `app_en.arb` (`printingLabelPresetsTitle`, `printingLabelPresetNew`, `printingLabelPresetEdit`, `printingLabelPresetNameLabel`, `printingLabelPresetNameRequired`, `printingLabelPresetPaperSizeLabel`, `printingLabelPresetPaperSizeA4`, `printingLabelPresetPaperSizeLetter`, `printingLabelPresetPaperSize62mm`, `printingLabelPresetPaperSizeCustom`, `printingLabelPresetWidthMm`, `printingLabelPresetHeightMm`, `printingLabelPresetCustomDimsRequired`, `printingLabelPresetColumns`, `printingLabelPresetRows`, `printingLabelPresetMarginTop`, `printingLabelPresetMarginRight`, `printingLabelPresetMarginBottom`, `printingLabelPresetMarginLeft`, `printingLabelPresetMarginRequired`, `printingLabelPresetPerItemCopies`, `printingLabelPresetTemplate`, `printingLabelPresetTemplateTooLong`, `printingLabelPresetQrModeLabel`, `printingLabelPresetQrModeUrl`, `printingLabelPresetQrModeWebscheme`, `printingLabelPresetQrModeBoth`, `printingLabelPresetQrModeNone`, `printingLabelPresetDeleteTitle`, `printingLabelPresetDeleteBody`, `printingLabelPresetDeleteCta`, `printingLabelPresetSaveError`, `printingLabelPresetListEmpty`, `printingLabelPresetListError`, `printingLabelPresetSettingsLink` — Arabic + German translations follow the existing patterns from `printingSettings*` and `printingManufacturers*` keys).

### Testing
- **LBL-16:** Repository mock tests covering: list envelope parse (bare list + `{items}` shape), single get, create, update, delete. Error paths: 422 `paperSize=custom` missing dims → `ValidationException`; 422 duplicate name → `ValidationException` with backend message; 404 on get/update/delete → `NotFoundException`.
- **LBL-17:** Controller tests for list/refresh/create/update/delete transitions; pull-to-refresh works while preserving data.
- **LBL-18:** Widget tests for: list empty / loading / error states; row tap opens edit dialog; FAB opens create dialog; submit success closes dialog and refreshes; delete popup → confirm dialog → controller call; `paperSize = custom` enables width/height fields; submitting `custom` without dims shows form-level error.

### Claude's Discretion
- Exact Riverpod state field names and status enum members (consistent with `PrintingCatalogStatus` / `PrintingSettingsStatus` siblings).
- Whether the controller exposes single `refresh()` or split `load()` / `refresh()` (mirror `printingFilamentsController`).
- Tap-vs-popup-menu entry to edit (use tap for the lower-friction path; popup menu holds Delete only).
- Whether the list row shows createdAt / updatedAt or omits them (omit — they add noise and the row already shows the meaningful fields).
- Layout for the 15-field form (use the established `HoomiSpacing` tokens; 2-column numeric grid for margins/columns/rows to keep the dialog height bounded).
</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project scope and acceptance
- `.planning/ROADMAP.md` § Phase 153 — phase goal, requirements, and success criteria.
- `.planning/PROJECT.md` — v7.8 Phase E scope, architecture, constraints, and downstream boundaries (Phase F consumes `QRDisplayMode`).
- `.planning/STATE.md` — current milestone position and prior-phase completion state.
- `.planning/phases/hoomi_app-152-external-catalog-browse-import-qr-scanner-d/152-CONTEXT.md` — UI/routing/controller conventions carried forward from Phase 152 (D).

### Backend contract
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 23 — endpoint table, JSON shape (`LabelPresetOut`), field-by-field semantics, `paperSize=custom` validation rule, duplicate-name rule, and group-scoped authorization.
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § DOC-01 consolidated catalog — line 583 confirms `LabelPreset*` row in the endpoint table.

### Existing implementation patterns
- `lib/features/printing/models/printing_models.dart` — Freezed model conventions, enum patterns (`MultiColorDirection`, `Finish`, `Pattern`), nullable numeric / date semantics, trio (Create / Update / Out) precedents (`FilamentCreate`/`FilamentUpdate`/`FilamentOut`, `ManufacturerCreate`/`ManufacturerUpdate`/`ManufacturerOut`).
- `lib/features/printing/data/printing_repository.dart` — `_guard` (statusMap pattern), `_parseListOrEnvelope`, list methods with `page/limit`, single-id GET, PUT (full replace), DELETE conventions.
- `lib/core/api/printing_api_paths.dart` — `/api/v1/printing/*` prefix style and `static String X(String id) => '/api/v1/printing/X/$id'` builder pattern.
- `lib/features/printing/data/printing_filaments_controller.dart` and `printing_manufacturers_controller.dart` — StateNotifier + provider + `refresh`/`createX`/`updateX`/`deleteX` precedent.
- `lib/features/printing/ui/widgets/printing_manufacturer_form_dialog.dart` and `printing_filament_form_dialog.dart` — AlertDialog form pattern with `Form` + controllers + `_submitting` + inline error banner.
- `lib/features/printing/ui/printing_settings_screen.dart` — OutlinedButton.icon navigation tile pattern (lines 165-171, "Extra field definitions").
- `lib/features/printing/ui/printing_materials_screen.dart` and `printing_manufacturers_screen.dart` — list screen + AppBar + FAB pattern.
- `lib/core/widgets/{loading_view,error_view,empty_state_view,hoomi_card}.dart` — list state primitives.
- `lib/core/routing/generated/manifest.yaml` — single source of truth for route metadata; edit YAML, regenerate Dart.
- `lib/core/routing/screen_factories.dart` — manifest screen-factory registration.
- `lib/core/routing/standalone_routes.dart` and `app_router.dart` — root-level route ownership.
- `lib/core/api/app_exception.dart` — `ValidationException` and `NotFoundException`.
- `lib/l10n/app_en.arb` — printing* key conventions (settings / manufacturers / catalog precedents).

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `PrintingRepository._guard` and `_parseListOrEnvelope` normalize Dio errors and mixed list/envelope responses; the new label-preset methods must reuse them rather than introduce a second HTTP layer.
- `PrintingFilamentsController` / `PrintingManufacturersController` are the closest precedents for the label-presets controller — same shape (list + refresh + create + update + delete), same provider family, same error handling.
- `PrintingManufacturerFormDialog` and `PrintingFilamentFormDialog` already implement the AlertDialog form pattern with `_formKey`, per-field controllers, `_submitting` flag, and inline error banner; the label-preset form extends the same pattern with conditional fields and segmented controls.
- `LoadingView`, `ErrorView`, `EmptyStateView`, `HoomiCard`, `HoomiSpacing`, `HoomiColors` cover all list and form UI primitives; no new widget primitives needed.
- `lib/core/routing/generated/manifest.yaml` + generator (or documented generator-equivalent patch) for route metadata.

### Established Patterns
- Feature-first clean architecture: models in `features/printing/models`, Dio repository/controller in `features/printing/data`, screens/widgets in `features/printing/ui`, paths in `core/api`.
- Riverpod `StateNotifier` providers for printing lists; `ref.onDispose` cancels any per-controller work.
- Route metadata is generated from `manifest.yaml`; the generated `manifest.dart` is read-only.
- Settings-screen navigation tiles are `OutlinedButton.icon` with a `key:` for testability (e.g. `ValueKey('extraFieldDefsLink')`).
- API errors are mapped to `ValidationException` and `NotFoundException`; repository methods throw rather than silently returning fallback data.

### Integration Points
- `printing_models.dart` (extend with three DTOs and two enums) and `printing_models.g.dart` / `.freezed.dart` (regenerated).
- `printing_api_paths.dart` (extend with two constants).
- `printing_repository.dart` (extend with five methods).
- `manifest.yaml` + `screen_factories.dart` for `/3d-printing/label-presets`; `standalone_routes.dart` only if it needs root-level registration (it does not — the route is a child of `printingRoot`).
- `printing_settings_screen.dart` for the navigation tile.
- `app_en.arb` + `app_ar.arb` + `app_de.arb` + regenerated `app_localizations_*.dart`.
- Repository mock tests, controller unit tests, widget tests for list/form/delete.
- Preserve known v7.7 baseline failures; report only new failures.

</code_context>

<specifics>
## Specific Ideas

- The list is the lowest-friction entry point; no bulk-import, no server-side pagination UI (default 50 covers the realistic per-group preset count).
- Group-scoping is purely server-side; the client does not send a `groupId` — it relies on the bearer token. The client UI only needs to surface the 404 / 422 messages from the existing exception mapping.
- The form's `template` field is a free-form string today (max 50 chars). Phase 154 will eventually validate against a known template list when the host labelmaker module ships; the field stays a plain `TextFormField` in this phase.
- Delete is destructive and group-wide; the confirm copy must make that clear so users understand they're removing the preset for everyone in their group.
- The list and form must work offline-tolerant: when the network call fails, the screen surfaces the existing error primitives; the form keeps entered values so the user can retry.

</specifics>

<deferred>
## Deferred Ideas

- Phase 154: WebSocket event refetch on `printing.label_preset.created`/`updated`/`deleted`; QR rendering using `QRDisplayMode` (the enum this phase introduces).
- Phase 154 / later: bulk preset operations, preset import/export, soft-delete, `template` validation against the labelmaker host's known template list.
- Later milestone: preset preview (PDF / image render); preset duplication; per-printer default preset.

</deferred>

---

*Phase: 153-Label Presets CRUD (E)*
*Context gathered: 2026-07-21*