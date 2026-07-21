# Phase 152: External Catalog Browse/Import + QR Scanner (D) - Context

**Gathered:** 2026-07-21
**Status:** Ready for planning
**Mode:** yolo (auto-decided, no user prompts)

<domain>
## Phase Boundary

Phase 152 delivers the Flutter client for the original backend v1.3 Phase 22 catalog surface and the printing QR lookup flow:

1. Browse the cached, global external filament catalog with search, page/limit query parameters, pagination, pull-to-refresh, loading, empty, and retry states.
2. Import one catalog entry into the current group with optional name/material/density/diameter/colors overrides. The backend owns manufacturer match-or-create and external-id uniqueness.
3. Expose the existing per-group `externalCatalogEnabled` setting without making browse depend on it. The toggle controls backend sync eligibility; Phase 152 does not invent an immediate sync endpoint.
4. Add a printing-specific QR scanner that accepts the custom `WEB+HOOMI:S-{uuid}` payload and the HTTPS `/printing/spools/{uuid}` fallback URL, then opens the existing spool detail route.
5. Register catalog and scanner navigation, dashboard/material entry points, localization, and repository/model tests.

Phase 155 owns the later amendment: on-demand sync, arbitrary JSON URL preview, multi-select, cross-page selection, bulk import, and result dialog. Phase 154 owns durable WebSocket refetching and QR label rendering modes.

</domain>

<decisions>
## Implementation Decisions

### Catalog data and navigation
- **D-01:** Add Freezed/json-serializable external catalog DTOs following the existing `printing_models.dart` conventions. Preserve backend field names and nullable `colorHex`/date behavior. Use the project's established pagination envelope representation; do not introduce a generic abstraction unless existing code requires it.
- **D-02:** Add `browseCatalog({q, page, limit})` and `importCatalogEntry(externalId, {overrides})` to `PrintingRepository`, using `PrintingRepository._guard` and the existing Dio/error mapper. Send `q`, `page`, and `limit` as query parameters; use the canonical `/api/v1/printing/external/filaments` path. Add the `/external/materials` alias and import-path builder even if the first screen uses the filaments path.
- **D-03:** Own catalog screen state in a dedicated Riverpod controller/provider rather than widget-local futures. State includes current query, page, page size, total, rows, loading/refreshing/error status, and stale-request protection. Use page size 20 to match the handoff response and explicit page navigation rather than infinite scrolling.
- **D-04:** Search is debounced and resets to page 1. A new request cancels or supersedes the prior request; a late response must not replace newer query results. Pull-to-refresh keeps the current query/page unless the backend response makes that page invalid, in which case the controller clamps to the last available page.
- **D-05:** Use the app's existing printing route prefix. The manifest path is `/3d-printing/catalog` (the roadmap shorthand `/printing/catalog` is not a second route). The catalog route is a non-primary child of `printingRoot`, with back-button chrome and no drawer entry.
- **D-06:** The Materials screen gets an AppBar/catalog action and the create-material form gets an `Import from catalog` action. The action is available for create flow; editing an existing internal filament does not offer a catalog import that could silently replace stored metadata. Close the material dialog before pushing the catalog route to avoid stacked modal navigation.

### Import review and result behavior
- **D-07:** Tapping a catalog row opens `PrintingCatalogImportSheet`, using the existing responsive modal-sheet/dialog patterns and `isScrollControlled` behavior. Show the catalog preview first: name, manufacturer, material, density, diameter, and color. Keep the import CTA disabled while submitting and prevent duplicate taps.
- **D-08:** Optional override fields are editable, but unchanged values are omitted from `ExternalFilamentImportRequest`. This preserves catalog defaults and the full catalog color set; especially do not prefill a single-color override from `colorHex` when the catalog response contains multiple colors. Reuse existing numeric parsing and color-picker conventions.
- **D-09:** A successful import closes the sheet, refreshes/invalidates the materials controller, shows the standard success snackbar, and opens the imported `FilamentOut` in the existing material form/edit surface. The app has no standalone filament-detail route; do not create one solely for this phase. If the current navigation needs a route handoff, return to `/3d-printing/materials` and open the existing edit dialog with the returned object.
- **D-10:** HTTP 422 (`ValidationException`) is shown inline in the sheet, retaining entered values for correction. Duplicate external-id errors use the backend message when safe, otherwise the localized duplicate-import message. HTTP 404 (`NotFoundException`) is shown inline with a `Sync catalog`/recovery CTA; because Phase 152 has no immediate sync endpoint, the CTA routes to the existing catalog/settings refresh path rather than adding a speculative request. Do not swallow or log secrets from error details.

### External catalog setting
- **D-11:** Extend `SettingsCreate`, `SettingsUpdate`, and `SettingsOut` with `externalCatalogEnabled`, default `false`, and include it in the existing settings screen's seeded state, dirty check, and full partial-update request. Keep `browseCatalog` and `importCatalogEntry` usable when the setting is false; the backend contract explicitly says the cache remains browseable.
- **D-12:** Reuse the Phase 151 settings controller/save flow and existing toggle visual pattern. No optimistic persistence: update local state only after the PUT returns. Explain that enabling permits backend catalog synchronization; do not claim Phase 152 performs an immediate sync.

### QR scanner and deep links
- **D-13:** Add a dedicated fullscreen `/scan/printing` route and `PrintingQRScanScreen`. Keep it outside `/3d-printing/:id` to avoid dynamic-route collisions, matching the existing root-level food scanner pattern. Add a dashboard QR scanner FAB/action and a route/action from the generic scanner fallback/menu so users can reach printing lookup without changing inventory barcode behavior.
- **D-14:** Reuse installed `mobile_scanner` and existing camera lifecycle, permission, torch, overlay, and desktop manual-entry widgets where practical. Configure scanner formats to exactly `qr_code`, `data_matrix`, `aztec`, and `pdf417`. Do not add a scanner dependency or a second camera abstraction.
- **D-15:** Put URI decoding in one small pure helper used by the printing scanner and AppLinks handler. Accept case-insensitively only UUID-bearing forms: `WEB+HOOMI:S-{uuid}` and an HTTP/HTTPS URL whose path is `/printing/spools/{uuid}` (allow a trailing slash). Extract the UUID and navigate locally; never fetch or trust arbitrary scanned hosts. Invalid values show the localized unsupported/unknown-code state and leave the scanner usable.
- **D-16:** Extend the existing `app_links` deep-link handling rather than adding another stream. Handle the custom `web+hoomi` scheme case-insensitively and route its spool id to `Routes.printingSpoolDetail_`. Keep existing `hoomi://` links unchanged. Register the custom scheme in Android/iOS platform metadata as needed by the existing app-links setup; HTTP fallback remains a browser-safe payload and is only locally interpreted when delivered to the app.
- **D-17:** The scanner stops on a valid match before navigation, guards repeated detections, and resumes only when the route remains mounted. Desktop manual entry uses the same parser and displays an actionable invalid-code message rather than opening a generic item lookup.

### Localization and testing
- **D-18:** Add canonical English plus existing Arabic and German ARB entries for catalog title/search/loading/empty/error/import/override/duplicate/stale states, external-catalog setting label/help, scanner title/instruction/invalid state, and navigation tooltips. Regenerate generated localization files using the repository's established command.
- **D-19:** Cover repository browse query/envelope parsing and import request serialization, including success, 422, and 404 mappings. Cover settings serialization/defaults, controller query/page race behavior, import success/error transitions, and the pure QR parser for both accepted forms and malformed/non-UUID inputs. Add focused widget/route tests for catalog empty/error/import states, settings toggle, and scanner manual fallback; do not attempt hardware camera tests.

### Claude's Discretion
- Exact controller class/provider names and whether pagination is represented by a phase-local `ExternalFilamentPage` or a narrowly reusable existing page DTO.
- Exact debounce duration (use the app's existing search debounce convention) and whether cancellation uses Dio `CancelToken` or request-generation checks.
- Sheet breakpoint treatment, row/card visual details, color-swatch styling, and snackbar duration, provided touch targets, semantics, and text scaling remain consistent with the Hoomi design system.
- Whether the scanner's fallback/menu entry is an AppBar action, desktop fallback button, or equivalent accessible action, as long as both dashboard and generic scanner paths are reachable.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project scope and acceptance
- `.planning/ROADMAP.md` § Phase 152 — phase goal, requirements, and success criteria.
- `.planning/PROJECT.md` — v7.8 Phase D scope, architecture, constraints, and Phase G boundary.
- `.planning/STATE.md` — current milestone position and prior-phase completion state.
- `.planning/phases/hoomi_app-151-auto-archive-weight-cascade-c/151-CONTEXT.md` — settings/controller and printing UI decisions carried forward from Phase 151.

### Backend contract
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 22 — catalog endpoints, DTOs, setting semantics, manufacturer match-or-create, and 404/422 behavior.
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § QR label URI scheme (DOC-04) — accepted custom and HTTPS payload forms.
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Approved Design — External Catalog JSON + Bulk Import — amendment explicitly deferred to Phase 155 for this phase.
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/spoolman-printing-gap-report.md` § Gap B and Gap E — scanner UX and catalog intent/background.

### Existing implementation patterns
- `lib/features/printing/models/printing_models.dart` — Freezed model, enum, nullable numeric/date, and settings patterns.
- `lib/features/printing/data/printing_repository.dart` — `_guard`, envelope parsing, settings methods, and repository error conventions.
- `lib/core/api/printing_api_paths.dart` — canonical printing endpoint path style.
- `lib/features/printing/data/printing_filaments_controller.dart` — material refresh/mutation provider behavior.
- `lib/features/printing/data/printing_settings_controller.dart` — persisted settings state and save flow.
- `lib/features/printing/ui/printing_materials_screen.dart` — materials entry points and existing material edit surface.
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` — create/edit form and color/numeric field patterns.
- `lib/features/printing/ui/printing_settings_screen.dart` — Phase 151 toggle and partial settings form.
- `lib/features/scanner/ui/scanner_screen.dart` — camera lifecycle, manual fallback, and detection guard.
- `lib/features/scanner/ui/widgets/scan_overlay.dart` — scanner overlay and format-independent camera widget.
- `lib/features/scanner/ui/widgets/desktop_scanner_fallback.dart` — desktop manual lookup pattern.
- `lib/app.dart` — existing `app_links` stream and deep-link dispatch; extend rather than duplicate.
- `lib/core/routing/generated/manifest.yaml` — single source of truth for route metadata; edit YAML, regenerate Dart.
- `lib/core/routing/standalone_routes.dart` — root-level fullscreen scanner route pattern.
- `lib/core/routing/screen_factories.dart` — manifest screen-factory registration.
- `android/app/src/main/AndroidManifest.xml` and `ios/Runner/Info.plist` — existing custom scheme registration.
- `pubspec.yaml` — installed `mobile_scanner` and `app_links`; no new dependency needed.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `PrintingRepository._guard` and `_parseListOrEnvelope` normalize Dio errors and mixed list/envelope responses; external catalog methods should use them instead of a second HTTP layer.
- `printingFilamentsControllerProvider` owns current materials and exposes refresh/mutation behavior; successful catalog import should invalidate or refresh it.
- `printingSettingsControllerProvider` and `PrintingSettingsScreen` already persist `autoArchiveEmpty`; extend the same seeded/dirty/full-request path for the new boolean.
- `HoomiColorPickerField`, existing numeric `TextFormField`s, `LoadingView`, `ErrorView`, `EmptyStateView`, and Hoomi spacing/theme tokens cover the import and catalog UI primitives.
- `ScannerScreen`, `ScanOverlay`, `DesktopScannerFallback`, `TorchButton`, and `CameraPermissionView` provide camera lifecycle and accessibility patterns.
- `app_links` is already initialized once in `HoomiApp`; the same handler can dispatch printing spool deep links.

### Established Patterns
- Feature-first clean architecture: models in `features/printing/models`, Dio repository/controller in `features/printing/data`, screens/widgets in `features/printing/ui`, paths in `core/api`.
- Riverpod `StateNotifier` providers are used for printing lists/settings; family providers are auto-disposed where route-scoped.
- Route metadata is generated from `lib/core/routing/generated/manifest.yaml`; generated `manifest.dart` is read-only and must not be hand-edited.
- Root-level camera routes use `/scan/...` to avoid collisions with dynamic module routes. The adaptive shell supplies chrome based on manifest metadata.
- API errors are mapped to `ValidationException` and `NotFoundException`; repository methods throw rather than silently returning fallback data.
- `mobile_scanner` is already a dependency at 6.x and supports controller-level format filtering.

### Integration Points
- `printing_models.dart`, generated Freezed files, and settings UI/controller for external catalog setting and DTOs.
- `printing_api_paths.dart` and `printing_repository.dart` for catalog browse/import endpoints.
- New catalog controller/screen/sheet, connected from `PrintingMaterialsScreen` and `PrintingFilamentFormDialog`.
- `manifest.yaml`, `screen_factories.dart`, and `standalone_routes.dart` for `/3d-printing/catalog` and `/scan/printing`; generated route metadata must be regenerated or restored using the known route-generator workaround if baseline failure recurs.
- `PrintingDashboardScreen`, generic scanner fallback/menu, and `app.dart` for QR entry points and deep-link dispatch.
- Android/iOS URL-scheme declarations for `web+hoomi`, plus ARB/generated localization files.
- Repository, controller, route, parser, and focused widget tests; preserve known v7.7 baseline failures and report only new failures.

</code_context>

<specifics>
## Specific Ideas

- Catalog is an opt-in backend synchronization surface, not a gate: cached rows remain browseable when the toggle is off.
- The import review should make catalog provenance visible and avoid destructive override semantics; unchanged colors must remain intact.
- QR payloads are raw strings, not JSON. Scanner must extract a validated spool UUID and navigate directly to the existing spool detail screen.
- Printing QR scan is intentionally separate from inventory barcode lookup so unknown catalog/asset codes cannot accidentally open item creation.

</specifics>

<deferred>
## Deferred Ideas

- Phase 155: `POST /external/sync`, arbitrary public HTTPS JSON preview, normalized candidate model, cross-page persistent multi-select, 100-item cap, partial-success bulk import, and result dialog.
- Phase 154: 16 durable printing WebSocket event handlers, catalog refetch on events, and QR label `qrDisplayMode` rendering.
- Later milestone: refresh an already-imported filament from a changed catalog row, catalog cache backup/export behavior, and universal-link/browser handoff beyond the custom scheme.

</deferred>

---

*Phase: 152-External Catalog Browse/Import + QR Scanner (D)*
*Context gathered: 2026-07-21*
