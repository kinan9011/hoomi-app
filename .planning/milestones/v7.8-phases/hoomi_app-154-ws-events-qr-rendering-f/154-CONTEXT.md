# Phase 154: WS Events + QR Rendering (F) — Context

**Gathered:** 2026-07-21
**Status:** Ready for planning
**Mode:** yolo (auto-decided from phase instructions)

<domain>
## Phase Boundary

Phase 154 wires the backend v1.3 Phase 24 WS event contract into the Flutter
client and ships the `QRDisplayMode` rendering utility plus the host-Locations
integration that consumes `Spool.locationId`:

1. Extend `WsEvent` union in `lib/core/websocket/websocket_event.dart` with 16
   new event variants matching backend v1.3 § DOC-02 (filament, manufacturer,
   spool, spool.batch, printer, settings, label_preset CRUD topics), each
   marked `durable: true` in payload semantics.
2. Extend `printing_spool_event_listener.dart` (rename mental model: it now
   handles all printing.* topics, not just spool ones) so each topic
   invalidates the correct Riverpod provider (filaments, manufacturers,
   spools, printers, settings, label-presets) or triggers a per-id refetch.
3. Preserve the existing `printing.spool.low` and `printing.spool.empty`
   notification paths untouched (regression-tested).
4. `printing.spool.batch` payload `{action, ids}` triggers one aggregate
   invalidation covering all listed ids — not a fan-out per id.
5. Pure-Dart `QRDisplayMode` mapping utility that resolves
   `{mode, spoolId, baseUrl}` → `List<Uri>` (0/1/2 entries) per DOC-04.
6. `baseUrl` resolution via `currentBaseUrlProvider` with a graceful inline
   "Configure server URL in Settings" fallback when unset (no crash).
7. Spool create form lists host locations via `GET /locations`, persists
   `locationId` (existing `SpoolCreate.locationId` field is already wired).
8. Spool detail screen resolves `spool.locationId` → `LocationSummary.name`
   via a cached locations provider, with tap → `Routes.locationDetail_`.
9. New `app_en.arb` keys: `printingWS*` (3-5 snackbar strings) and
   `printingLocation*` (3 keys: picker title, picker empty, detail link).
   `printingLabelPresetQrMode*` already exist from Phase 153 — verify and
   reuse; add only the missing inline "Configure server URL" key.
10. Widget tests for event-driven refetch (mock `WsEvent` → providers
    invalidated) and an integration smoke for the full CRUD round-trip.

Out of scope:
- Phase 155: SpoolmanDB bulk-import + JSON preview (depends on this).
- A new QR-code rendering widget — the existing `printing_label_sheet.dart`
  fetches PNG from the host; Phase 154 only ships the pure mapping utility
  + a thin `QRDisplayWidget` that uses `qr_flutter` for the inline
  preview surfaces (admin / detail-screen chips). Phase 155/156 may swap
  the label sheet over to the local renderer; no work this milestone.
- Wiring the QR preview into the spool detail screen's UI. The mapping
  helper is enough; UI integration is opt-in per the QR-04 success criterion
  wording ("`QRDisplayMode` mapping table implemented in printing repo /
  model").
</domain>

<decisions>
## Implementation Decisions

### Data layer (WsEvent union)

- **EVT-01:** Add 16 new `@freezed` factories to `lib/core/websocket/websocket_event.dart`. All `durable: true` semantics live in the contract doc, not in Dart — the union carries only payload fields (id / id + name / id + filamentId + weightTotal / action + ids / etc.). Variant naming uses the same camelCase form as existing factories (`printingSpoolLow`, `printingSpoolEmpty`, `printingSpoolUpdated`):

  | Topic | Variant | Payload fields |
  |---|---|---|
  | `printing.filament.created` | `printingFilamentCreated` | `id`, `name`, `material`, `manufacturerId?` |
  | `printing.filament.updated` | `printingFilamentUpdated` | `id` |
  | `printing.filament.deleted` | `printingFilamentDeleted` | `id` |
  | `printing.manufacturer.created` | `printingManufacturerCreated` | `id`, `name` |
  | `printing.manufacturer.updated` | `printingManufacturerUpdated` | `id` |
  | `printing.manufacturer.deleted` | `printingManufacturerDeleted` | `id` |
  | `printing.spool.created` | `printingSpoolCreated` | `id`, `filamentId`, `weightTotal` |
  | `printing.spool.updated` | already exists (Phase 151) |
  | `printing.spool.deleted` | `printingSpoolDeleted` | `id` |
  | `printing.spool.batch` | `printingSpoolBatch` | `action` (create/archive/unarchive/delete), `ids: List<String>` |
  | `printing.printer.created` | `printingPrinterCreated` | `id`, `name`, `moonrakerUrl` |
  | `printing.printer.updated` | `printingPrinterUpdated` | `id` |
  | `printing.printer.deleted` | `printingPrinterDeleted` | `id` |
  | `printing.settings.updated` | `printingSettingsUpdated` | `groupId` |
  | `printing.label_preset.created` | `printingLabelPresetCreated` | `id`, `name` |
  | `printing.label_preset.updated` | `printingLabelPresetUpdated` | `id` |
  | `printing.label_preset.deleted` | `printingLabelPresetDeleted` | `id` |

- **EVT-02:** The topic discriminator on the wire is `runtimeType`. The existing `WsEvent.fromJson` factory already routes by `runtimeType` after the freezed-generated discriminator; adding new variants is automatic — no parsing glue needed. Round-trip tests assert each topic's JSON shape round-trips correctly.

- **EVT-03:** Existing variants `printingSpoolLow`, `printingSpoolEmpty`, `printingSpoolUpdated` keep their existing factories verbatim; their wire JSON shapes did not change. The only addition to the union that touches them is the listener map extension (decision EVT-04).

### Listener handler map

- **EVT-04:** Rename mental model in code: `PrintingSpoolEventListener` is the "printing.* topic listener" — it already handles 3 spool topics, Phase 154 extends it to 19. The class name stays for compatibility (it has a public provider already watched by `adaptive_shell.dart`), but a new doc comment explains the broader scope. New private handler methods (`_onFilamentCreated`, `_onSpoolBatch`, etc.) are added; `_onEvent`'s `event.mapOrNull(...)` block is extended to dispatch all 19.

- **EVT-05:** Each handler maps to one of three refetch verbs on Riverpod providers:

  - **Invalidate list** (`ref.invalidate(provider)`) — used for created/updated topics that affect the list shape (filaments, manufacturers, spools, printers, label-presets).
  - **Invalidate family id** (`ref.invalidate(spoolDetailProvider(id))`) — used for single-id updates when the cached per-id state is stale.
  - **Spool batch** — one `ref.invalidate(printingSpoolDetailControllerProvider(id))` call per id, all fired in a single `Future.wait`; the printer `printing.spool.batch` payload's `action` field is logged but not branching — the providers invalidate the same way regardless.

  Settings events invalidate `printingSettingsControllerProvider`.

- **EVT-06:** The `_onSpoolLow` / `_onSpoolEmpty` / `_onSpoolUpdated` paths are byte-for-byte preserved (no signature change, no new fields read); regression test in Plan 154-01 emits both events and asserts the notification plugin was called.

- **EVT-07:** Listener must tolerate `filament == null` in `printingSpoolUpdated` — the existing factory allows it via `@Default(false)`. New code does the same.

- **EVT-08:** `PrintingSpoolEventListener` constructor change: now also holds references to the new providers' invalidation callbacks. Existing `_ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, ...)` is the single source of truth for events — the listener does NOT also call `ref.read(printingRepositoryProvider)` to refetch; it only invalidates. Controllers handle the actual network refetch on their next read.

### QR rendering

- **QR-01:** Pure-Dart utility in `lib/features/printing/data/printing_qr_renderer.dart`:

  ```dart
  /// Resolves [QRDisplayMode] + [spoolId] + [baseUrl] to a list of URI strings
  /// to encode as QR codes. Empty list means "do not render a QR".
  ///
  /// baseUrl is intentionally nullable — when null and the mode requires a URL
  /// URI, the function throws [MissingBaseUrlException] so the caller can
  /// show the "configure server URL" inline message instead of encoding a
  /// broken URL.
  List<String> qrPayloadsFor({
    required QRDisplayMode mode,
    required String spoolId,
    String? baseUrl,
  });
  ```

  - `webscheme` → `['WEB+HOOMI:S-{id}']`
  - `url` → `['{normalizedBaseUrl}/printing/spools/{id}']` (throws if baseUrl null/empty)
  - `both` → both URIs (throws if baseUrl null/empty)
  - `none` → `[]`

- **QR-02:** `baseUrl` is normalized: trailing `/` stripped before joining the path. The function accepts `String?` and only the `url` and `both` modes require it.

- **QR-03:** Tiny `PrintingQrBadge` widget in `lib/features/printing/ui/widgets/printing_qr_badge.dart` that renders 0/1/2 `QrImageView`s (from `qr_flutter`) for the `qrPayloadsFor(...)` output. Used by the new spool detail screen location chip and the label-preset preview (both opt-in per the success-criteria language). Reusable in Phase 155/156 admin surfaces.

- **QR-04:** `MissingBaseUrlException` is a top-level Dart error thrown by `qrPayloadsFor` when the mode requires a URL but baseUrl is null/empty. Callers catch and render the inline "Configure server URL in Settings" message (a new l10n key `printingQrMissingBaseUrl`).

- **QR-05:** No changes to `printing_label_sheet.dart` (which fetches the host's PNG). The local renderer is a parallel path for in-app previews; the label sheet keeps its existing server-side rendering contract.

### Locations integration

- **LOC-01:** New controller `printingLocationsControllerProvider` (StateNotifier) in `lib/features/printing/data/printing_locations_controller.dart` that wraps `LocationsRepository.fetchLocations()` and exposes `locations: List<LocationSummary>` + `loading/error`. Eager-load on first read.

- **LOC-02:** Existing `PrintingSpoolCreateScreen` already accepts a `_selectedLocationId` state and submits `SpoolCreate(locationId: _selectedLocationId)`. Phase 154 replaces the disabled `InputDecorator` (line 290-301) with a real picker — tap opens a `showModalBottomSheet` listing locations from the new provider; each row shows `name` + parent breadcrumb if present; selecting one dismisses the sheet and stores the id. A "Clear" entry removes the selection.

- **LOC-03:** Existing `PrintingSpoolDetailScreen._DetailGrid` shows `spool.locationId` raw (line 496). Phase 154 wraps that cell in a tap-able widget that:
  - Resolves `spool.locationId` → `LocationSummary` via the cached provider (no extra fetch if already loaded).
  - Shows the location `name` (or "—" when null) using the existing `printingSpoolLocation` l10n key as the label.
  - On tap, navigates `context.push(Routes.locationDetail_(id: locationId))` — reuses the existing standalone route registered in `manifest.dart` and the `LocationsScreen` factory.
  - A11y: `Semantics(button: true, label: 'Open location {name}')`.

- **LOC-04:** The cached locations provider lives alongside the printing feature (`lib/features/printing/data/printing_locations_controller.dart`) — Phase 155/156 may promote it to a host module, but the current scope is feature-scoped.

### Localization

- **LOC-05:** New `app_en.arb` / `app_ar.arb` / `app_de.arb` keys (mirror the English text in Arabic + German via the same translator used in phases 149-153):

  | Key | English |
  |---|---|
  | `printingWSRefreshed` | "Updated." |
  | `printingWSFilamentCreated` | "Filament added." |
  | `printingWSManufacturerCreated` | "Manufacturer added." |
  | `printingWSPrinterCreated` | "Printer added." |
  | `printingWSSpoolCreated` | "Spool added." |
  | `printingWSLabelPresetCreated` | "Label preset added." |
  | `printingLocationPickerTitle` | "Pick a location" |
  | `printingLocationPickerEmpty` | "No locations yet" |
  | `printingLocationPickerClear` | "Clear location" |
  | `printingQrMissingBaseUrl` | "Configure server URL in Settings to render this QR." |

  10 keys total: 6 WS snackbar strings + 3 location picker + 1 QR fallback.

- **LOC-06:** Existing `printingLabelPresetQrMode*` keys (added in Phase 153) cover the QR-mode selector UI; Phase 154 only adds the inline-fallback key above. The "configure server URL" wording intentionally references the existing `serverUrlStubCaption` / `Routes.settings_` path — no new navigation route is added; the message shows inline.

### Routing

- **EVT-09:** No new routes. The location picker uses a bottom sheet (consistent with the filament picker); the spool detail location cell uses `Routes.locationDetail_` (already registered).

### Testing

- **EVT-10:** Pure-function tests for `qrPayloadsFor` covering all four `QRDisplayMode` values × 3 baseUrl states (set, empty, null) = 12 cases. Throws `MissingBaseUrlException` exactly when the mode requires a URL and baseUrl is unusable.

- **EVT-11:** Controller-invalidation tests for the listener: each of the 16 new event topics is emitted into `wsEventStreamProvider` (via a fake `WsEvent` constructed in-test), and the test asserts the matching provider was invalidated (via a `ref.read(provider.future)` after a controlled refresh, or by spying on `ref.invalidate` calls).

- **EVT-12:** Regression tests for `printing.spool.low` and `printing.spool.empty` — exactly the existing test pattern from Phase 92, asserting `FlutterLocalNotificationsPlugin.show` was called with the right title + body.

- **EVT-13:** Widget tests:
  - Picker: tap location cell in spool create form → bottom sheet opens → tap "Garage" → bottom sheet closes, `_selectedLocationId == 'garage-id'`.
  - Detail: render detail screen for a spool whose `locationId == 'kitchen-id'` and cached provider returns `LocationSummary(name: 'Kitchen')`; assert the location cell shows "Kitchen"; tap it; assert `Routes.locationDetail_` was pushed.
  - QR fallback: render `PrintingQrBadge` with `QRDisplayMode.url` + null baseUrl; assert the inline "Configure server URL" message renders (no QR drawn).

- **EVT-14:** Integration smoke test: `printing_repository_test.dart` round-trip — start with empty list → POST a filament → assert `printingFilamentsControllerProvider` reflects it after the (mocked) WS event fires. Single test, all CRUD verbs, sufficient evidence for the milestone audit.

### Claude's Discretion

- Whether to split `printing_spool_event_listener.dart` into a top-level "printing events" listener + the existing low/empty notification helper. Phases 152/153 already paid the rename cost in comments; defer the rename to Phase 156 if it stays unwieldy.
- Exact wire field naming for new variants (snake_case JSON via `runtimeType` vs camelCase freezed factory) — follow existing pattern (camelCase factory + snake_case JSON via `@JsonKey` where needed; no override needed because the discriminator is `runtimeType`, not a custom field).
- Whether to add `flutter_secure_storage` or `shared_preferences` caching for locations — YAGNI; the controller in-memory cache is sufficient for the spool-form + detail-screen usage.
</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project scope and acceptance
- `.planning/ROADMAP.md` § Phase 154 — phase goal, requirements (EVT-01..13, QR-01..06, LOC-01..02), and success criteria.
- `.planning/PROJECT.md` — v7.8 Phase F scope, the locked locations-as-host-owned decision.
- `.planning/STATE.md` — current milestone position.
- `.planning/phases/hoomi_app-153-label-presets-crud-e/153-CONTEXT.md` — UI / controller / route conventions carried forward from Phase 153 (E).

### Backend contract
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § DOC-02 (lines 604-628) — WS event catalog with topic, payload, and trigger; declares all 16 new topics `Durable: true`.
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § DOC-04 (lines 696-731) — `QRDisplayMode` URI mapping table (`webscheme`/`url`/`both`/`none`) and baseUrl fallback rule.
- `/home/kinan/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § DOC-05 (lines 732-767) — Locations as host-owned; `Spool.locationId` is a UUID FK; no printing-owned location CRUD.

### Existing implementation patterns
- `lib/core/websocket/websocket_event.dart` — current 7-variant union; the freezed `WsEvent.fromJson` factory and `runtimeType` discriminator.
- `lib/core/websocket/websocket_service.dart` (lines 126-136) — how the service feeds `WsEvent.fromJson` decoded objects into the broadcast stream.
- `lib/core/websocket/websocket_provider.dart` — `wsEventStreamProvider` (StreamProvider) that the listener watches.
- `lib/features/printing/data/printing_spool_event_listener.dart` — current 3-variant handler map; `_onEvent` → `event.mapOrNull(...)` pattern; `_show(...)` local-notification helper.
- `lib/features/printing/data/printing_repository.dart` — `_guard`, `_parseListOrEnvelope`, list-method patterns.
- `lib/features/printing/models/printing_models.dart` lines 232-411 — `SpoolCreate`, `SpoolBatchCreate`, `SpoolUpdate`, `SpoolOut` (all already carry `locationId`).
- `lib/features/printing/models/printing_models.dart` lines 1380-1480 — `LabelPreset*` trio + `QRDisplayMode` enum (added in Phase 153).
- `lib/features/printing/data/printing_label_presets_controller.dart` lines 86-102 — `applyCreated`/`applyUpdated`/`applyDeleted` precedent for label-preset invalidation.
- `lib/features/printing/data/printing_spools_controller.dart` lines 96-289 — `printingSpoolsControllerProvider` + `refresh()` + `load()` pattern; how the listener's invalidation triggers the next read.
- `lib/features/printing/ui/printing_spool_create_screen.dart` lines 290-301 — current disabled location cell to be replaced.
- `lib/features/printing/ui/printing_spool_detail_screen.dart` lines 481-497 — current detail-grid location row (raw UUID) to be wrapped.
- `lib/features/locations/data/locations_repository.dart` — `fetchLocations({filterChildren: false})` returns `List<LocationSummary>`; the existing host-owned endpoint.
- `lib/features/locations/models/location_models.dart` — `LocationSummary` (id, name, parent, children, itemCount).
- `lib/features/_shared/providers.dart` (if used) — locations integration patterns; or import `locationsRepositoryProvider` directly.
- `lib/core/api/server_config_provider.dart` lines 88-95 — `currentBaseUrlProvider` — baseUrl resolution; falls back to `Env.defaultBaseUrl` so it's never null, but the saved URL may be empty.
- `lib/core/routing/generated/manifest.dart` line 33 — `Routes.locationDetail_(id: ...)` for tap-to-location-detail navigation.
- `lib/core/api/dio_provider.dart` lines 26-33 — `Dio` uses `currentBaseUrlProvider` as its baseUrl, so all REST calls route through the same server config.
- `lib/l10n/app_en.arb` lines 449 / 2417 / 386 / 8228-8232 — existing `printingLocationsTitle`, `printingLocationFieldLabel`, `printingSpoolLocation`, `printingLabelPresetQrMode*` keys; verify they cover the picker / selector copy before adding new ones.
- `test/core/websocket/websocket_service_test.dart` — existing WebSocket test patterns; mirror `WsConnectionState` group style.

### Integration points
- `lib/core/websocket/websocket_event.dart` (extend with 16 new factories; regen `.freezed.dart` + `.g.dart`).
- `lib/features/printing/data/printing_spool_event_listener.dart` (extend `_onEvent`'s map + add per-topic handlers).
- `lib/features/printing/data/printing_qr_renderer.dart` (new file: pure mapping function).
- `lib/features/printing/ui/widgets/printing_qr_badge.dart` (new file: qr_flutter renderer).
- `lib/features/printing/data/printing_locations_controller.dart` (new file: cached locations provider).
- `lib/features/printing/ui/printing_spool_create_screen.dart` (replace disabled location cell with picker sheet trigger).
- `lib/features/printing/ui/printing_spool_detail_screen.dart` (wrap location cell as tap-able chip that resolves to name).
- `lib/l10n/app_en.arb` + `app_ar.arb` + `app_de.arb` + regenerated `app_localizations_*.dart` (10 new keys).
- `test/features/printing/data/printing_qr_renderer_test.dart` (new file).
- `test/features/printing/data/printing_spool_event_listener_test.dart` (new file — extend existing if one exists).
- `test/features/printing/ui/printing_spool_create_screen_location_test.dart` (new file).
- `test/features/printing/ui/printing_spool_detail_location_test.dart` (new file).
- Preserve known v7.7 baseline failures; report only new failures.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- The existing `printing_spool_event_listener.dart` already owns a `ref` field and a `ProviderSubscription<AsyncValue<WsEvent>>` — extending the map is a localized change.
- `WsEvent.fromJson` already round-trips any factory whose discriminator is the freezed `runtimeType` — adding new variants needs zero parsing glue; the only work is `@freezed` + regen.
- The 6 existing printing controllers (`PrintingFilamentsController`, `PrintingManufacturersController`, `PrintingSpoolsController`, `PrintingPrintersController`, `PrintingSettingsController`, `PrintingLabelPresetsController`) all expose `refresh()` / `load()`; the listener invalidates them via `ref.invalidate(provider)` and the controllers' own auto-load (`..load()` in the provider factory, see `printing_filaments_controller.dart` line 62) handle the refetch.
- The 3 detail controllers (`printingSpoolDetailControllerProvider(id)` is `StateNotifierProvider.autoDispose.family`; `printingPrinterDetailControllerProvider(id)` likely similar) need invalidation by id — listener iterates `ids` and calls `ref.invalidate(family(id))` for each.
- `qr_flutter: ^4.1.0` is already in `pubspec.yaml` — no new dependency.
- `LocationsRepository.fetchLocations()` returns `List<LocationSummary>` (not the tree shape); suitable for the picker without filterChildren.
- `currentBaseUrlProvider` is the single source of truth for baseUrl — both `Dio` and `WebSocketService` watch it.

### Established Patterns
- Freezed + json_serializable trios (existing pattern: `LabelPreset*`, `Manufacturer*`, `Filament*`).
- Listener as a side-effecting `StateNotifierProvider` that stays alive as long as `adaptive_shell.dart` watches it.
- Controller auto-load on first read (`..load()` chained in the provider factory).
- Bottom-sheet picker pattern (`PrintingFilamentPickerSheet` — mirror it for locations).
- Tap-able detail cell that navigates via `Routes.locationDetail_` (existing standalone route).
- Repository error mapping via `_guard` → `ValidationException` / `NotFoundException` (no new error types needed).
- 166-baseline `flutter analyze lib` budget held — new code must not introduce new warnings/errors.

### Integration Points
- The listener's `_onEvent` map will need to dispatch by ~16 more topics; group handlers by feature (filament/manufacturer/spool/printer/settings/label_preset) inside the file for readability.
- `printing_qr_renderer.dart` must be pure (no Riverpod, no BuildContext) — testable as a unit without mocks.
- The new location picker is a `showModalBottomSheet` consumer of `printingLocationsControllerProvider` — same surface as `PrintingFilamentPickerSheet`.
- The spool detail's location chip resolves the id → name via the cached provider; it does NOT call `LocationsRepository.getLocation(id)` per render — YAGNI.

</code_context>

<specifics>
## Specific Ideas

- The WS event listener already triggers on `fireImmediately: true` (line 52 of `printing_spool_event_listener.dart`), so a startup burst of `printing.spool.batch` events will fire before any UI is mounted — invalidation is harmless then because the providers haven't been read yet (refetch on next read).
- `printing.spool.batch` carries `action` (create|archive|unarchive|delete) and `ids`. The action matters for the local cache diff (`create`/`archive` are pure list-shape mutations, `delete` is removal, `unarchive` flips state) — but since all 4 actions invalidate both the list provider AND each detail provider, the simplest correct thing is: one list invalidation + N detail-family invalidations, ignoring `action`. Document this in the listener code.
- The QR renderer is a pure function — the test grid is 4 modes × 3 baseUrl states = 12 cases, runs in milliseconds.
- The inline "Configure server URL" message is intentionally a plain `Text` inside the badge; no tap-to-settings navigation is wired (Phase 156 ship gate may add it). The message is shown via the badge widget itself when `qrPayloadsFor` throws — the widget catches and renders the fallback string.
- Locations are loaded eagerly by the controller's first read. The spool create form's `_doSubmit` already calls `ref.read(printingSpoolsControllerProvider.notifier).createSpool(request)` which goes through the existing repo; the only new wiring is the picker UI and submitting `locationId` (already in `SpoolCreate`).
- The existing `printing_spool_create_screen.dart` has a hard-coded "—" disabled cell for location — replace with a real picker that calls `setState(() => _selectedLocationId = id)`. The `SpoolCreate` already accepts `locationId` (line 124); no model changes.

## Deferred Ideas

- Phase 155: WS handler refetch on `printing.filament.created` after bulk-import (already covered by this phase's generic handler — no new topic).
- Phase 156: rename `PrintingSpoolEventListener` → `PrintingEventListener` once the class has >5 handler groups.
- Later: per-printer default label-preset + auto-pick in label sheet.
- Later: navigate to settings when user taps the "Configure server URL" fallback (Phase 156 ship gate may add this).

</deferred>

---

*Phase: 154-WS Events + QR Rendering (F)*
*Context gathered: 2026-07-21*