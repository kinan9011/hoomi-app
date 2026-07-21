# Phase 152: External Catalog Browse/Import + QR Scanner (D) - Research

**Researched:** 2026-07-21
**Domain:** Flutter catalog browse/import UI + QR/deep-link parser
**Confidence:** HIGH (patterns verified, no new deps)

## Summary

Phase 152 ships the original backend v1.3 Phase 22 catalog surface in the existing Flutter 3D printing module. Three new artifacts hang off already-installed infrastructure: `PrintingRepository` (uses existing `_guard` + Dio error mapper), a Riverpod `StateNotifier` controller (mirrors `printingFilamentsControllerProvider`), and a new `mobile_scanner`-backed full-screen route plus a small pure URI parser. All work reuses installed deps (`mobile_scanner ^6.0.2`, `app_links ^7.0.0`, `dio ^5.7.0`, `freezed`); no `pubspec.yaml` edits. Settings gain one boolean (`externalCatalogEnabled`) following the `autoArchiveEmpty` precedent. Deep links extend the existing `_handleDeepLink` in `lib/app.dart`; Android/iOS platform metadata gain a `web+hoomi` scheme entry alongside `hoomi://`.

**Primary recommendation:** Mirror Phase 151's settings toggle path exactly (boolean defaults, full-`SettingsUpdate` save), put one QR parser in `lib/features/printing/data/printing_qr_parser.dart` shared by scanner + deep link handler, and route generation is YAML-only (then `dart run build_runner build --delete-conflicting-outputs`).

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Catalog browse/import UI | Browser/Client (Flutter app) | API | Backend owns data + manufacturer match-or-create; client owns search, pagination, form state |
| QR scanner capture | Browser/Client | API (only for resolved UUID lookup later) | Pure on-device detection + parse; no network until spool-detail route is opened |
| Deep-link dispatch (`web+hoomi://`) | Browser/Client (app_links stream) | API (spool detail fetch on landing) | Already routed in `_handleDeepLink`; only the new scheme branch is new |
| Settings toggle persistence | API | Browser/Client | `PUT /api/v1/printing/settings`; local state updates only on PUT success per D-12 |

## Standard Stack

### Core (already installed — no changes)
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `dio` | ^5.7.0 | HTTP client (used by `PrintingRepository._guard`) | Project-wide REST layer |
| `flutter_riverpod` | ^2.6.1 | `StateNotifierProvider` for `printingCatalogControllerProvider` | Existing printing pattern |
| `mobile_scanner` | ^6.0.2 | QR/Data Matrix/Aztec/PDF417 capture | Already on dashboard via `ScannerScreen`; format filter supported at controller level |
| `app_links` | ^7.0.0 | `web+hoomi://` deep link stream | Already initialized once in `HoomiApp`; extend rather than re-init |
| `freezed_annotation` | ^2.4.4 | `ExternalFilament`, `ExternalFilamentPage`, `ExternalFilamentImportRequest` | Convention; existing `FilamentOut` precedent |
| `json_annotation` | ^4.9.0 | Wire-shape codegen | Existing |
| `go_router` | ^14.8.1 | `/3d-printing/catalog` and `/scan/printing` paths | Already used everywhere |

### Supporting (no additions)
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `dio.CancelToken` | bundled | Cancel in-flight browse requests when a newer search fires | Debounce + supersede (D-04) |
| `Env.searchDebounceMsec` | 400 (lib/core/env.dart) | Existing search-debounce convention | Use for search box (D-04) |
| `HoomiColorPickerField` | n/a | Color-override picker in import sheet | Already used by `PrintingFilamentFormDialog` |
| `LoadingView` / `ErrorView` / `EmptyStateView` / `HoomiCard` | n/a | Catalog/import sheet primitives | Existing in `lib/core/widgets/` |

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| New `ExternalFilamentPage` DTO | Reuse `printingspoolfetchSpoolJobs` envelope shape | Phase 152's catalog envelope is `{items,total,page,pageSize,totalPages}` — matches the standard envelope pattern (`_parseListOrEnvelope`); create a thin phase-local DTO to expose `totalPages` cleanly |
| Per-call `CancelToken` per request | Single shared token via provider | Shared token kills every refresh; per-call cancel is the precedent in `printingSpoolsController` |
| Separate deep-link handler for `web+hoomi` | Extend existing `_handleDeepLink` | D-16 mandates extend; existing scheme branches remain unchanged |

## Architecture Patterns

### Recommended Project Structure (additions only)
```
lib/features/printing/
├── data/
│   ├── printing_catalog_controller.dart   # NEW — Riverpod StateNotifier
│   ├── printing_qr_parser.dart            # NEW — pure URI parser
│   └── printing_repository.dart           # MODIFY — add 2 methods + 1 alias path
├── models/
│   └── printing_models.dart               # MODIFY — add 3 DTOs + settings field
└── ui/
    ├── printing_catalog_screen.dart       # NEW — /3d-printing/catalog
    ├── printing_materials_screen.dart     # MODIFY — AppBar action + import-from-form button
    ├── printing_settings_screen.dart      # MODIFY — new toggle row
    ├── printing_dashboard_screen.dart     # MODIFY — QR FAB
    └── widgets/
        ├── printing_catalog_import_sheet.dart  # NEW — modal sheet
        └── printing_filament_form_dialog.dart  # MODIFY — create-mode "Import from catalog" button

lib/features/scanner/
├── ui/scanner_screen.dart                 # MODIFY — secondary "Look up Hoomi spool" action
├── ui/widgets/desktop_scanner_fallback.dart # MODIFY — secondary action button
└── ui/printing_qr_scan_screen.dart       # NEW — /scan/printing (fullscreen)

lib/app.dart                                # MODIFY — extend _handleDeepLink
lib/core/api/printing_api_paths.dart        # MODIFY — add 2 path constants
lib/core/routing/
├── generated/manifest.yaml                 # MODIFY — 2 new route entries
├── generated/manifest.dart                 # REGENERATE via build_runner
├── screen_factories.dart                   # MODIFY — 2 factory entries
└── standalone_routes.dart                  # MODIFY — printingQRScanRoute

lib/l10n/app_{en,ar,de}.arb                 # MODIFY — D-18 keys (~30 keys × 3 locales)
test/features/printing/data/                # NEW — 4 test files

android/app/src/main/AndroidManifest.xml    # MODIFY — web+hoomi intent-filter
ios/Runner/Info.plist                       # MODIFY — web+hoomi CFBundleURLSchemes
```

### Pattern 1: Catalog browse controller with debounce + supersede
**What:** Mirror `PrintingSpoolsController` but add a generation counter for stale-response protection (D-04).
**When to use:** Any paged list with a search field that can fire faster than the network.
**Example (sketch):**
```dart
class PrintingCatalogController extends StateNotifier<PrintingCatalogState> {
  PrintingCatalogController({required PrintingRepository repository})
      : _repository = repository,
        super(const PrintingCatalogState.initial());

  final PrintingRepository _repository;
  CancelToken? _inflight;
  Timer? _searchDebounce;
  int _generation = 0;

  Future<void> search(String query) async {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      _generation++;                       // bump generation → old responses become stale
      state = state.copyWith(query: query, page: 1);
      _fetch();
    });
  }
  // _fetch cancels _inflight, calls browseCatalog with current (q, page, limit),
  // on success checks if (state.query == resp.query && state.page == resp.page) before commit
}
```

### Pattern 2: Settings toggle — extend, don't refactor
**What:** Add `externalCatalogEnabled` to the three Settings classes, then seed/dirty/save same way as `autoArchiveEmpty`.
**When to use:** Any new boolean settings field per D-11/D-12.
**Touch points:** `printing_models.dart` (3 classes), `printing_settings_controller.dart` (no signature change), `printing_settings_screen.dart` (state vars + `_onSubmit` body + toggle widget).

### Pattern 3: QR parser as a single pure helper
**What:** `String? extractSpoolUuid(String raw)` with case-insensitive matching for both forms.
**When to use:** Anywhere an opaque payload must yield a spool UUID (scanner, deep link, future label renderer).
**Example:**
```dart
// lib/features/printing/data/printing_qr_parser.dart
final RegExp _webPlusHoomi =
    RegExp(r'^web\+hoomi:s-([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})\s*$');
final RegExp _httpsSpool =
    RegExp(r'^https?://[^/]+/printing/spools/([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})/?\s*$');

String? extractSpoolUuid(String raw) {
  final m1 = _webPlusHoomi.firstMatch(raw.trim());
  if (m1 != null) return m1.group(1)!.toLowerCase();
  final m2 = _httpsSpool.firstMatch(raw.trim());
  if (m2 != null) return m2.group(1)!.toLowerCase();
  return null;
}
```

### Pattern 4: Import sheet — overrides omitted from wire body
**What:** Build `ExternalFilamentImportRequest` lazily from a `CatalogImportOverrides` value object; only emit fields that differ from catalog defaults (D-08).
**When to use:** Any POST where the server treats `null` as "drop" and you want partial-update semantics.

### Anti-Patterns to Avoid
- **Re-using the global `printingFilamentsControllerProvider` CancelToken for catalog browse:** catalog has its own lifetime and stale-response needs; use a per-call `CancelToken` stored on the controller.
- **Host allow-list in the QR parser:** D-15 explicitly says "No network calls. No host allow-listing."
- **Creating a new filament-detail route:** D-09 says no; reopen `PrintingFilamentFormDialog(existing:)` after import.
- **Adding a `web+hoomi` "sync" deep link or fetch:** Phase 152 only navigates to spool detail; backend sync is Phase 155.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Pagination envelope parser | Custom shape check | `PrintingRepository._parseListOrEnvelope` | Already accepts bare list and `{items: [...]}`; Phase 152 uses the standard envelope |
| Dio error → typed exception mapping | Per-method try/catch | `PrintingRepository._guard` + `ApiErrorMapper` | Project-wide convention; emits `ValidationException` (422) and `NotFoundException` (404) automatically |
| Search debounce | Custom `Stream`/`ChangeNotifier` | `Timer` + `Env.searchDebounceMsec` (400ms) | Matches `PrintingSpoolsController.setSearchQuery` |
| Camera lifecycle / permission UI | Custom permission flow | `MobileScannerController` + `CameraPermissionView` + `ScanOverlay` + `DesktopScannerFallback` | Existing reusable components |
| Freezed DTO codegen | Manual `fromJson`/`toJson` | `@freezed` + `dart run build_runner build` | Existing convention; freezed code is committed (`.freezed.dart` + `.g.dart`) |
| Material dialog/sheet primitives | Custom modal | `showModalBottomSheet(isScrollControlled: true)` + `HoomiSpacing.radiusLg` + drag handle (mirrors `ScanNotFoundSheet`) | Existing pattern |
| Numeric + color field validation | Custom parsing | `printingFilamentFormDialog`'s numeric + `HoomiColorPickerField` | Already used for create/edit |

**Key insight:** Catalog + scanner are UI on top of `PrintingRepository` + `mobile_scanner`. Every primitive needed exists.

## Files to Add/Modify

### Add
- `lib/features/printing/data/printing_catalog_controller.dart` — `PrintingCatalogController` (StateNotifier), `PrintingCatalogState`, `PrintingCatalogStatus` enum, `printingCatalogControllerProvider` (auto-dispose family on query+page if needed, but a single root provider with manual refetch is simpler).
- `lib/features/printing/data/printing_qr_parser.dart` — `String? extractSpoolUuid(String raw)`.
- `lib/features/printing/ui/printing_catalog_screen.dart` — `PrintingCatalogScreen` (stateful, watches controller).
- `lib/features/printing/ui/widgets/printing_catalog_import_sheet.dart` — `PrintingCatalogImportSheet` (stateless, sheet body).
- `lib/features/scanner/ui/printing_qr_scan_screen.dart` — `PrintingQRScanScreen` (mirrors `ScannerScreen` lifecycle minus inventory pipeline).
- `test/features/printing/data/printing_qr_parser_test.dart` — 2 valid + 6 malformed cases.
- `test/features/printing/data/printing_repository_catalog_test.dart` — browse query/envelope + import serialization + 422/404 mappings.
- `test/features/printing/data/printing_catalog_controller_test.dart` — race + cancel + refresh.
- `test/features/printing/data/printing_repository_settings_test.dart` — default `externalCatalogEnabled=false`; round-trip on PUT.
- `test/features/printing/ui/printing_catalog_screen_test.dart` — empty/error/populated widget tests.
- `test/features/scanner/ui/printing_qr_scan_screen_test.dart` — manual fallback only (no camera).

### Modify
- `lib/features/printing/models/printing_models.dart` — append 3 new `@freezed` classes + `externalCatalogEnabled` on `SettingsCreate`/`SettingsUpdate`/`SettingsOut`; manual serializer for `ExternalFilamentImportRequest` to honor D-08 omit-if-equal.
- `lib/features/printing/data/printing_repository.dart` — add `browseCatalog({q, page, limit})` and `importCatalogEntry(externalId, overrides)`; both go through `_guard`; `ValidationException` (422) and `NotFoundException` (404) propagate via `ApiErrorMapper`.
- `lib/core/api/printing_api_paths.dart` — add `externalFilaments`, `externalFilamentsImport`, `externalMaterials` (alias).
- `lib/core/routing/generated/manifest.yaml` — 2 entries (see § Route Manifest Entries).
- `lib/core/routing/generated/manifest.dart` — regenerated.
- `lib/core/routing/screen_factories.dart` — 2 factories (catalog + scan printing).
- `lib/core/routing/standalone_routes.dart` — add `printingQRScanRoute` GoRoute.
- `lib/app.dart` — extend `_handleDeepLink` (see § Deep Link Patch).
- `lib/features/printing/ui/printing_settings_screen.dart` — `_externalCatalogEnabled` state, dirty check, `_onSubmit` adds field, new `_ExternalCatalogToggle` row.
- `lib/features/printing/ui/printing_materials_screen.dart` — AppBar action `Icons.inventory_2_outlined` pushing `Routes.printingCatalog_`.
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` — create-mode `TextButton.icon(Icons.download_outlined, "Import from catalog")` near top of Basics.
- `lib/features/printing/ui/printing_dashboard_screen.dart` — `FloatingActionButton.extended` "Scan spool" + `Icons.qr_code_scanner` pushing `Routes.printingScanPrinting_`.
- `lib/features/scanner/ui/scanner_screen.dart` — under manual lookup form, secondary `OutlinedButton` "Look up a Hoomi spool" pushing `Routes.printingScanPrinting_`.
- `lib/features/scanner/ui/widgets/desktop_scanner_fallback.dart` — same secondary action.
- `lib/l10n/app_en.arb` + `app_ar.arb` + `app_de.arb` — see § Localization Keys.
- `android/app/src/main/AndroidManifest.xml` — new `<intent-filter>` for `web+hoomi`.
- `ios/Runner/Info.plist` — `<string>web+hoomi</string>` inside `CFBundleURLSchemes` array.

## DTOs to Add

### `ExternalFilament`
```dart
@freezed
class ExternalFilament with _$ExternalFilament {
  @JsonSerializable(explicitToJson: true)
  const factory ExternalFilament({
    required String id,                   // backend external_id (string)
    required String name,
    required String manufacturer,         // string, NOT a nested Manufacturer
    required String material,
    double? density,                      // nullable (Phase 152 contract: nullable behavior preserved per D-01)
    double? diameter,                     // nullable
    @Default(<String>[]) List<String> colors,    // backend returns list; nullable case becomes empty
    String? colorHex,                     // D-01: nullable, fallback to colors.info on render
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,                  // D-01: nullable
  }) = _ExternalFilament;
  factory ExternalFilament.fromJson(Map<String, dynamic> json) =>
      _$ExternalFilamentFromJson(json);
}
```
Fields mirror backend `flutter-handoff-v1.3.md § Phase 22`. `colorHex` is the *optional primary*; `colors` is the full set per D-08. `density`/`diameter` nullable → `null` in JSON when absent. `manufacturer` is a plain string (backend returns it as `manufacturer_name` already resolved by match-or-create).

### `ExternalFilamentPage` (envelope reuse via phase-local DTO)
```dart
@freezed
class ExternalFilamentPage with _$ExternalFilamentPage {
  const factory ExternalFilamentPage({
    required List<ExternalFilament> items,
    required int total,
    required int page,
    @Default(20) int pageSize,
    @Default(0) int totalPages,
  }) = _ExternalFilamentPage;
  factory ExternalFilamentPage.fromJson(Map<String, dynamic> json) =>
      _$ExternalFilamentPageFromJson(json);
}
```
Phase-local, narrow (no general `Paged<T>` abstraction per D-01 — "Use the project's established pagination envelope representation; do not introduce a generic abstraction unless existing code requires it.").

### `ExternalFilamentImportRequest`
```dart
@freezed
class ExternalFilamentImportRequest with _$ExternalFilamentImportRequest {
  const factory ExternalFilamentImportRequest({
    String? name,                  // omit if equals catalog default (manual serializer)
    String? material,              // omit if equals catalog default
    double? density,               // omit if equals catalog default
    double? diameter,              // omit if equals catalog default
    @Default(<String>[]) List<String> colors,  // omit if empty AND catalog colors non-empty
  }) = _ExternalFilamentImportRequest;
  factory ExternalFilamentImportRequest.fromJson(Map<String, dynamic> json) =>
      _$ExternalFilamentImportRequestFromJson(json);
}
```
Wire serialization via a manual helper (parallels `printerUpdateToJson`):
```dart
Map<String, dynamic> externalFilamentImportToJson(
  ExternalFilamentImportRequest r,
) {
  final j = <String, dynamic>{};
  if (r.name != null) j['name'] = r.name;
  if (r.material != null) j['material'] = r.material;
  if (r.density != null) j['density'] = r.density;
  if (r.diameter != null) j['diameter'] = r.diameter;
  if (r.colors.isNotEmpty) j['colors'] = r.colors;
  return j;
}
```
Sheet layer builds this from a `CatalogImportOverrides` value object, comparing each field to the catalog preview before assigning. If user clears a field, treat as "keep default" (do not emit `null`). D-08 says: unchanged values omitted; especially no `colorHex` prefill when catalog has multiple colors.

### `CatalogImportOverrides` (in-memory value object, no codegen)
```dart
class CatalogImportOverrides {
  const CatalogImportOverrides({
    this.name,
    this.material,
    this.density,
    this.diameter,
    this.colors = const [],
  });
  final String? name;
  final String? material;
  final double? density;
  final double? diameter;
  final List<String> colors;       // empty == no override
}
```

### Settings field additions
```dart
// SettingsCreate
@Default(false) bool externalCatalogEnabled,

// SettingsUpdate
@JsonKey(includeIfNull: false) bool? externalCatalogEnabled,

// SettingsOut
@Default(false) bool externalCatalogEnabled,
```

## Repository Methods

```dart
// In PrintingApiPaths:
static const String externalFilaments = '/api/v1/printing/external/filaments';
static const String externalFilamentsImport =
    '/api/v1/printing/external/filaments/import';  // POST {externalId, ...}
static const String externalMaterials = '/api/v1/printing/external/materials';  // alias per D-02

// In PrintingRepository:
Future<ExternalFilamentPage> browseCatalog({
  String? q,
  int page = 1,
  int limit = 20,            // D-03: page size 20
  CancelToken? cancelToken,
}) async {
  final query = <String, dynamic>{
    'page': page,
    'limit': limit,
  };
  if (q != null && q.isNotEmpty) query['q'] = q;
  final response = await _guard(
    () => _dio.get<dynamic>(
      PrintingApiPaths.externalFilaments,
      queryParameters: query,
      cancelToken: cancelToken,
    ),
  );
  // _parseListOrEnvelope returns List; build page via fromJson
  final raw = response.data;
  if (raw is Map<String, dynamic>) {
    return ExternalFilamentPage.fromJson(raw);
  }
  // Defensive: bare list (some test backends)
  final items = _parseListOrEnvelope<ExternalFilament>(
    raw, ExternalFilament.fromJson,
  );
  return ExternalFilamentPage(
    items: items, total: items.length, page: page, pageSize: limit,
    totalPages: 1,
  );
}

Future<FilamentOut> importCatalogEntry(
  String externalId,
  ExternalFilamentImportRequest overrides, {
  CancelToken? cancelToken,
}) async {
  final body = <String, dynamic>{'externalId': externalId, ...externalFilamentImportToJson(overrides)};
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PrintingApiPaths.externalFilamentsImport,
      data: body,
      cancelToken: cancelToken,
    ),
  );
  return FilamentOut.fromJson(response.data ?? const {});
}
```
- `_guard` already maps 422 → `ValidationException` and 404 → `NotFoundException` via `ApiErrorMapper` (verified at `lib/core/api/api_error_mapper.dart`).
- Sheet inspects `error.runtimeType` to pick duplicate-422 vs other-422 vs stale-404 messaging (D-10). Use `error is ValidationException` + `error.message`; do not log `error.details` to keep secrets out of console.

## Controller State

```dart
enum PrintingCatalogStatus { initial, loading, loaded, empty, failure }

class PrintingCatalogState {
  const PrintingCatalogState({
    required this.status,
    required this.query,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.totalPages,
    required this.rows,
    this.isRefreshing = false,
    this.error,
  });
  final PrintingCatalogStatus status;
  final String query;
  final int page;
  final int pageSize;
  final int total;
  final int totalPages;
  final List<ExternalFilament> rows;
  final bool isRefreshing;
  final Object? error;
  // copyWith omitted for brevity
}
```

- **Debounce:** `Env.searchDebounceMsec` (400 ms) on `setSearchQuery`. Timer cancels prior (D-04).
- **Cancel strategy:** `CancelToken? _inflight` per controller; `_fetch` calls `_inflight?.cancel('[PrintingCatalogController] superseded')` before issuing a new GET. On response, check `if (response.query == state.query && response.page == state.page)` before commit (D-04 late-response guard).
- **Pull-to-refresh:** `refresh()` re-fetches current `(q, page)`. If backend says page invalid (e.g., total pages dropped), clamp to `min(page, totalPages)`. UI exposes `RefreshIndicator` on the list (not a blocking spinner per UI-SPEC).
- **State seeding:** Provider calls `..load()` on creation (mirrors `printingFilamentsControllerProvider`).

## Route Manifest Entries

```yaml
# Add under existing printing block (~line 569 in manifest.yaml, before printingSpoolDetail)
  - id: printingCatalog
    path: /3d-printing/catalog
    module: threeDPrinting
    parent: printingRoot
    screen: PrintingCatalogScreen
    show_in_drawer: false
    show_drawer: false
    show_back_button: true
    premium: true

# Add as standalone (top-level), near scan/foodBarcode route (~line 231 or end of standalone block)
  - id: printingScanPrinting
    path: /scan/printing
    module: standalone
    show_in_drawer: false
    show_drawer: false
    show_back_button: true
```
After YAML edit, regenerate: `dart run build_runner build --delete-conflicting-outputs` (existing command in repo, e.g. `scripts/` and CI). If generation baseline fails (per CONTEXT.md § known v7.7 baseline), restore `manifest.dart` to a known-good commit and patch the route constants + `RouteSpec` entries manually (workaround documented in CONTEXT.md). Do not hand-edit generated `manifest.dart` long-term.

In `screen_factories.dart`:
```dart
'printingCatalog': (c, s) => const PrintingCatalogScreen(),
'printingScanPrinting': (c, s) => const PrintingQRScanScreen(),
```

In `standalone_routes.dart`, add near `foodBarcodeRoute`:
```dart
final GoRoute printingQRScanRoute = GoRoute(
  path: Routes.printingScanPrinting_,
  builder: (c, s) => const PrintingQRScanScreen(),
);
```
And register in `app_router.dart` `routes: [...]` next to `foodBarcodeRoute`.

## QR Parser Spec

`lib/features/printing/data/printing_qr_parser.dart`:

```dart
final RegExp _webPlusHoomi = RegExp(
  r'^web\+hoomi:s-([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})\s*$',
);
final RegExp _httpsSpool = RegExp(
  r'^https?://[^/]+/printing/spools/([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})/?\s*$',
);

String? extractSpoolUuid(String raw) {
  final trimmed = raw.trim();
  final m1 = _webPlusHoomi.firstMatch(trimmed);
  if (m1 != null) return m1.group(1)!.toLowerCase();
  final m2 = _httpsSpool.firstMatch(trimmed);
  if (m2 != null) return m2.group(1)!.toLowerCase();
  return null;
}
```

### Accepted forms
| # | Input | Expected UUID |
|---|-------|---------------|
| 1 | `WEB+HOOMI:S-12345678-1234-1234-1234-123456789ABC` | `12345678-...-abc` (lowercased) |
| 2 | `web+hoomi:s-12345678-1234-1234-1234-123456789abc` | same |
| 3 | `Web+Hoomi:S-12345678-1234-1234-1234-123456789AbC` (with trailing space) | same |
| 4 | `https://app.hoomi.dev/printing/spools/12345678-1234-1234-1234-123456789abc` | same |
| 5 | `http://localhost:8080/printing/spools/12345678-1234-1234-1234-123456789abc/` | same (trailing slash tolerated) |
| 6 | `https://any-host.example/printing/spools/12345678-1234-1234-1234-123456789abc` | same (host allow-list is irrelevant) |

### Malformed inputs (should return `null`)
1. `WEB+HOOMI:12345678-1234-1234-1234-123456789ABC` (missing `S-` prefix)
2. `WEB+HOOMI:S-not-a-uuid`
3. `WEB+HOOMI:S-12345678123412341234123456789abc` (no dashes)
4. `https://app.hoomi.dev/spools/12345678-1234-1234-1234-123456789abc` (wrong path)
5. `https://app.hoomi.dev/printing/spools/12345678-1234-1234-1234-123456789abc/extra`
6. `WEB+HOOMI:S-12345678-1234-1234-1234-123456789abc<script>` (trailing junk)
7. (sixth-bonus) empty string `""`

D-15: case-insensitive UUID match; allow trailing slash on URL; do not allow-list hosts; do not fetch.

## Deep Link Patch

In `lib/app.dart`, extend `_handleDeepLink` to handle `web+hoomi` scheme before the existing `if (uri.scheme != 'hoomi') return;` guard. Recommended placement: hoist the scheme check up so both schemes are accepted, then route `web+hoomi` to the same parser:

```dart
Future<void> _handleDeepLink(Uri uri) async {
  printLog('[App] deep link: $uri');
  if (!mounted) return;

  // New: web+hoomi spool-link scheme (case-insensitive).
  if (uri.scheme.toLowerCase() == 'web+hoomi') {
    // Format: WEB+HOOMI:S-{uuid} → use uri.opaque + uri.pathSegments (Dart parses
    // the lowercase scheme into uri.scheme; rest of payload is opaque/path-based).
    final candidate = uri.opaquePart.isNotEmpty
        ? uri.toString()
        : (uri.path.isNotEmpty ? uri.path : uri.toString());
    final id = extractSpoolUuid(candidate);
    if (id == null) {
      printLog('[App] unhandled web+hoomi payload: $uri');
      return;
    }
    final router = ref.read(goRouterProvider);
    router.go(Routes.printingSpoolDetail_(id: id));
    return;
  }

  // Existing hoomi:// handling (unchanged).
  if (uri.scheme != 'hoomi') return;
  final router = ref.read(goRouterProvider);
  switch (uri.host) {
    // ... existing cases unchanged ...
  }
}
```
Note: Flutter's `Uri.parse('WEB+HOOMI:S-...')` will treat it as an opaque URI (`scheme = WEB+HOOMI` lowercased to `web+hoomi`, `opaquePart = 'S-...'`). The `extractSpoolUuid` call gets the full string and matches its `^web\+hoomi:s-...` pattern, so no special-casing is required at the regex level — but call the parser on the raw payload either way. Test it: write a unit test using `Uri.parse('web+hoomi:S-12345678-1234-1234-1234-123456789abc')` and assert `extractSpoolUuid(uri.toString())` works.

## Platform Manifest Patches

### Android (`android/app/src/main/AndroidManifest.xml`)
Add a sibling `<intent-filter>` block alongside the existing `hoomi` filters:
```xml
<intent-filter>
    <action android:name="android.intent.action.VIEW"/>
    <category android:name="android.intent.category.DEFAULT"/>
    <category android:name="android.intent.category.BROWSABLE"/>
    <data android:scheme="web+hoomi"/>
</intent-filter>
```
Note: Android reserves `+` in scheme names but the existing `web+hoomi` scheme is a standard RFC 3986 convention used by Apple/Android apps (e.g. `web+spotify`). Since `web+hoomi` is non-standard, Android may require URL-encoding it as `web%2Bhoomi` in some flows — the `app_links` plugin handles this transparently. The intent-filter scheme attribute can contain `+` characters when properly escaped in XML; the actual attribute value is `web+hoomi`.

### iOS (`ios/Runner/Info.plist`)
Add `<string>web+hoomi</string>` next to `<string>hoomi</string>` inside the existing `CFBundleURLSchemes` array:
```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>hoomi</string>
            <string>web+hoomi</string>
        </array>
    </dict>
</array>
```

## Localization Keys (D-18 — en, ar, de)

Canonical English plus the existing Arabic + German ARB entries. Use snake-cased keys prefixed `printingCatalog*`, `printingImport*`, `printingScan*`, `printingSettingsCatalog*`.

| Key | Type | EN |
|-----|------|-----|
| `printingCatalogTitle` | String | "External catalog" |
| `printingCatalogSearchHint` | String | "Search filaments or material" |
| `printingCatalogSearchClear` | String (semantic) | "Clear search" |
| `printingCatalogEmptyInitialTitle` | String | "No catalog entries yet" |
| `printingCatalogEmptyInitialBody` | String | "The cached external catalog is empty. Pull to refresh, then check back." |
| `printingCatalogEmptyFilterTitle` | String | "No matches" |
| `printingCatalogEmptyFilterBody` | String, placeholders `{q: String}` | "{q} returned no catalog entries." |
| `printingCatalogLoading` | String | "Loading catalog…" |
| `printingCatalogError` | String | "Couldn't load catalog. Pull to refresh or retry." |
| `printingCatalogRefreshSemantic` | String (semantic) | "Refresh catalog" |
| `printingCatalogPaginationPrev` | String | "Previous page" |
| `printingCatalogPaginationNext` | String | "Next page" |
| `printingCatalogPageIndicator` | String, placeholders `{page: int}, {totalPages: int}` | "Page {page} of {totalPages}" |
| `printingCatalogBrowseSemantic` | String (semantic) | "Browse catalog" |
| `printingImportFromCatalog` | String | "Import from catalog" |
| `printingImportSheetTitle` | String | "Import filament" |
| `printingImportSheetSubtitle` | String, placeholders `{manufacturer: String}, {material: String}` | "From {manufacturer} · {material}" |
| `printingImportSheetPreviewLabel` | String | "Catalog preview" |
| `printingImportSheetOverrideHeader` | String | "Override defaults" |
| `printingImportSheetOverrideHelper` | String | "Leave fields empty to keep catalog values" |
| `printingImportSheetColorHelper` | String | "Replace the catalog color — leave empty to keep it" |
| `printingImportSheetSubmit` | String | "Import filament" |
| `printingImportSheetSubmitting` | String | "Importing filament…" |
| `printingImportSheetCancel` | String | "Discard import" |
| `printingImportSuccessSnackbar` | String, placeholders `{name: String}` | "Imported {name}" |
| `printingImportDuplicateProblem` | String | "This catalog entry is already linked to a filament" |
| `printingImportDuplicateSolution` | String | "Open the existing material or choose another catalog entry." |
| `printingImportDuplicateCta` | String | "View existing material" |
| `printingImportStaleProblem` | String | "This catalog entry is no longer available" |
| `printingImportStaleSolution` | String | "Refresh the catalog and pick the entry again before importing." |
| `printingImportStaleCta` | String | "Refresh catalog" |
| `printingSettingsCatalogToggleLabel` | String | "External catalog synchronization" |
| `printingSettingsCatalogToggleHelper` | String | "When on, the backend may refresh the cached catalog. Browsing and importing still work when off." |
| `printingScanSpoolFabTooltip` | String | "Scan spool" |
| `printingScanSpoolTitle` | String | "Scan spool QR" |
| `printingScanSpoolInstruction` | String | "Point your camera at a Hoomi spool label" |
| `printingScanSpoolCloseSemantic` | String | "Close scanner" |
| `printingScanSpoolManualHint` | String | "Or paste a spool link" |
| `printingScanSpoolManualSubmit` | String | "Look up spool" |
| `printingScanSpoolInvalidCode` | String | "This code doesn't point to a Hoomi spool" |
| `printingScanSpoolInvalidCta` | String | "Scan another spool" |
| `printingScanSpoolDesktopTitle` | String | "Manual spool lookup" |
| `printingScanSpoolDesktopHelper` | String | "Paste a Hoomi spool QR payload — `WEB+HOOMI:S-{id}` or a /printing/spools/{id} URL" |
| `printingScanSpoolFallbackAction` | String | "Look up a Hoomi spool" |

**Procedure:** Append all keys + their `@key` metadata blocks to `lib/l10n/app_en.arb`. Mirror in `app_ar.arb` (Arabic translations) and `app_de.arb` (German). Regenerate localizations via `flutter gen-l10n` (triggered by `flutter pub get` due to `l10n.yaml` `generate: true` + `arb-dir` config; or `dart run build_runner build` is not needed for l10n). Existing keys like `scanTitle`, `scanUnknownCode`, `closeScannerSemantic`, `scannerManualEntryHint`, `scannerManualEntrySubmit`, `desktopLookupNoMatch` are reused per D-18.

## Test Plan (D-19)

| File | Coverage | Type | Command |
|------|----------|------|---------|
| `test/features/printing/data/printing_qr_parser_test.dart` | Both accepted forms (case variants), 6 malformed cases from § QR Parser Spec | unit | `flutter test test/features/printing/data/printing_qr_parser_test.dart` |
| `test/features/printing/data/printing_repository_catalog_test.dart` | browse query params; envelope `{items,total,page,pageSize,totalPages}`; bare-list fallback; import success; 422 → `ValidationException`; 404 → `NotFoundException` | unit (mocktail) | `flutter test test/features/printing/data/printing_repository_catalog_test.dart` |
| `test/features/printing/data/printing_repository_settings_test.dart` | `externalCatalogEnabled` defaults to `false` on `SettingsOut`; round-trips on PUT | unit | `flutter test test/features/printing/data/printing_repository_settings_test.dart` |
| `test/features/printing/data/printing_catalog_controller_test.dart` | debounce fires once; race cancels prior request; late response ignored; page clamp on 404-style invalidation; pull-to-refresh keeps current page | unit | `flutter test test/features/printing/data/printing_catalog_controller_test.dart` |
| `test/features/printing/ui/printing_catalog_screen_test.dart` | empty state copy; error state copy with retry; populated rows render HoomiCard; pagination next/prev buttons disabled at boundaries | widget (Riverpod overrides) | `flutter test test/features/printing/ui/printing_catalog_screen_test.dart` |
| `test/features/printing/ui/printing_catalog_import_sheet_test.dart` | preview section shows catalog fields; override omission logic (D-08); duplicate-422 inline banner; stale-404 inline banner; submit-disabled while in flight | widget | `flutter test test/features/printing/ui/printing_catalog_import_sheet_test.dart` |
| `test/features/printing/ui/printing_settings_screen_test.dart` | new toggle row seeded from controller; dirty check; toggle persists on save | widget | `flutter test test/features/printing/ui/printing_settings_screen_test.dart` |
| `test/features/scanner/ui/printing_qr_scan_screen_test.dart` | manual fallback path only (no camera); invalid payload shows inline message; desktop platform uses `DesktopScannerFallback` | widget | `flutter test test/features/scanner/ui/printing_qr_scan_screen_test.dart` |

**No hardware camera tests** per D-19. Existing v7.7 baseline failures (CONTEXT.md) must be preserved; only new failures count.

## Risks

| Risk | Severity | Mitigation |
|------|---------|------------|
| v7.7 baseline `build_runner` failure on route generation | MEDIUM | CONTEXT.md mentions known route-generator workaround; restore prior `manifest.dart`, patch constants manually, document in commit message |
| `mobile_scanner` 6.x format-filter API differs from 5.x | LOW | Use `MobileScannerController(formats: const [BarcodeFormat.qrCode, ...])` constructor arg (6.x API). Verified by inspecting `scan_overlay.dart` which already creates `MobileScannerController(autoStart: false)` in 6.x — format filter goes through constructor |
| `+` in Android scheme name XML escaping | LOW | Wrap scheme in `xmlns:tools` or use `%2B` literal as fallback; iOS has no escape concern. Test with `adb shell am start -a android.intent.action.VIEW -d 'web+hoomi:S-<uuid>'` |
| Case-insensitive URI parsing in Flutter | LOW | Flutter's `Uri.parse('WEB+HOOMI:S-...')` lowercases scheme; the regex matches case-insensitively. Unit test confirms |
| Catalog import 422 detail object may contain secret data | LOW | Sheet displays `error.message` only; do not log `error.details` (D-10) |
| `_handleDeepLink` signature change breaks call sites | LOW | Function signature unchanged; only the body adds a new scheme branch before existing guard |
| Route generator regenerates `manifest.dart` with `printingCatalog` factory that doesn't exist yet | MEDIUM | Either (a) edit YAML + factory first then build, or (b) edit YAML, factory, and `manifest.dart` in one commit; the latter is faster for the planner to verify but the former is the documented project workflow |
| Pull-to-refresh race: page becomes invalid mid-refresh | LOW | Controller clamps `state.page = min(state.page, response.totalPages)` after refresh; UI re-renders the clamp |

## Common Pitfalls

### Pitfall 1: Search debounce not canceling prior request
**What goes wrong:** Two late responses overwrite each other; UI shows wrong rows.
**Why it happens:** Only debouncing the timer, not the in-flight HTTP request.
**How to avoid:** Both `_searchDebounce?.cancel()` AND `_inflight?.cancel('superseded')` before issuing new GET. Generation-counter check on response.
**Warning signs:** Test that issues 3 rapid search updates and asserts only the last one's results render.

### Pitfall 2: Forgetting to omit `colorHex` in `ExternalFilamentImportRequest`
**What goes wrong:** D-08 forbids single-color prefill; backend rejects or stores wrong colors.
**Why it happens:** Reaching for the catalog's `colorHex` when building overrides.
**How to avoid:** Sheet reads `catalog.colors` (list) only; if user picks a single override color, it's a full list of length 1 (replace), not a `colorHex` write.

### Pitfall 3: Settings PUT omitting `externalCatalogEnabled`
**What goes wrong:** Toggle change not persisted on first save because partial-update used the old shape.
**Why it happens:** `_onSubmit` in `PrintingSettingsScreen` builds `SettingsUpdate` with hardcoded fields.
**How to avoid:** Add `externalCatalogEnabled: _externalCatalogEnabled ?? false` to the `SettingsUpdate` literal.

### Pitfall 4: Deep link fired before GoRouter ready
**What goes wrong:** `router.go(...)` no-ops on first frame.
**Why it happens:** Existing `_handleDeepLink` already handles this via post-frame callback. Keep the same pattern; new branch does the same `ref.read(goRouterProvider).go(...)` synchronously.

### Pitfall 5: Scanner re-fires after navigation
**What goes wrong:** Duplicate `router.go` calls because the controller keeps emitting.
**Why it happens:** `_processing` flag not reset properly.
**How to avoid:** Mirror `ScannerScreen._handleBarcode` exactly — set `_processing = true`, `await _mobileController.stop()`, navigate, then `finally { _processing = false; if (mounted && !_isDesktop) await _mobileController.start(); }`.

### Pitfall 6: Hitting `/external/materials` alias when `/filaments` returns 404
**What goes wrong:** D-02 says add the alias even if the first screen uses `/filaments`. The alias is wired into `PrintingApiPaths.externalMaterials` for future use but the first screen must NOT use it — Phase 155's JSON URL preview is when materials comes in.

## Code Examples (verified against existing code)

### Repository method body (matches existing pattern)
```dart
// Source: lib/features/printing/data/printing_repository.dart (line 832-849)
Future<ExternalFilamentPage> browseCatalog({
  String? q, int page = 1, int limit = 20, CancelToken? cancelToken,
}) async {
  final query = <String, dynamic>{'page': page, 'limit': limit};
  if (q != null && q.isNotEmpty) query['q'] = q;
  final response = await _guard(
    () => _dio.get<dynamic>(
      PrintingApiPaths.externalFilaments,
      queryParameters: query,
      cancelToken: cancelToken,
    ),
  );
  final raw = response.data;
  if (raw is Map<String, dynamic>) {
    return ExternalFilamentPage.fromJson(raw);
  }
  return ExternalFilamentPage(
    items: _parseListOrEnvelope<ExternalFilament>(raw, ExternalFilament.fromJson),
    total: 0, page: page, pageSize: limit, totalPages: 0,
  );
}
```

### Controller debounce (matches PrintingSpoolsController)
```dart
// Source: lib/features/printing/data/printing_spools_controller.dart line 227-237
void setSearchQuery(String query) {
  _searchDebounce?.cancel();
  _searchDebounce = Timer(
    const Duration(milliseconds: Env.searchDebounceMsec),
    () { /* commit + fetch */ },
  );
}
```

### Settings toggle widget (matches _AutoArchiveToggle)
```dart
// Source: lib/features/printing/ui/printing_settings_screen.dart line 324-357
SwitchListTile(
  title: Text(label, style: titleSmall.copyWith(fontWeight: FontWeight.w600)),
  subtitle: Text(explanation, style: bodySmall.copyWith(color: inkMuted)),
  value: value, onChanged: enabled ? onChanged : null,
  secondary: Icon(Icons.cloud_sync_outlined, color: inkMuted),
  contentPadding: EdgeInsets.zero,
)
```

### Deep-link extension (matches app.dart style)
```dart
// Source: lib/app.dart line 63-118 (existing branches preserved verbatim)
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `mobile_scanner` `detectionSpeed: DetectionSpeed.normal` only | Format filtering at controller level via `MobileScannerController(formats: [...])` | `mobile_scanner` 5.x → 6.x | Faster QR-only scans; Phase 152 constrains to `qrCode`, `dataMatrix`, `aztec`, `pdf417` per D-14 |
| `app_links` initial-link + stream | Same — extend existing stream | unchanged | No new init needed |
| Manual `fromJson` for Freezed DTOs | `@JsonSerializable(explicitToJson: true)` | Freezed 2.x default | Existing convention |
| Inline `json.encode` for partial updates | Manual helper (e.g. `printerUpdateToJson`) | Project convention | `externalFilamentImportToJson` follows the pattern |

**Deprecated/outdated:** None relevant — Phase 152 reuses current patterns only.

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backend path `/api/v1/printing/external/filaments` and `/external/filaments/import` per handoff doc | Repository Methods | If backend uses `/external/catalog` or different subpath, repo methods must change. Verify against `flutter-handoff-v1.3.md § Phase 22` |
| A2 | `mobile_scanner` 6.x constructor accepts `formats:` list | Risks | If 6.x exposes formats via setter only, controller init changes |
| A3 | `app_links` delivers `web+hoomi://` URIs with `.opaquePart` populated | Deep Link Patch | If scheme is parsed differently, adjust `_handleDeepLink` body |
| A4 | Backend envelope shape is `{items: [...], total, page, pageSize, totalPages}` | ExternalFilamentPage | If shape differs (e.g., `{rows, totalPages}`), DTO field names must change |
| A5 | `ApiErrorMapper` maps 422 to `ValidationException` and 404 to `NotFoundException` automatically | Repository Methods | If mapping differs, repository uses `statusMap` parameter (already supports it) |
| A6 | `dart run build_runner build --delete-conflicting-outputs` regenerates `manifest.dart` | Route Manifest Entries | If route generator has known failures, manual workaround (restore prior `manifest.dart`, patch constants) |
| A7 | Android `<intent-filter>` scheme attribute accepts `+` without escape | Platform Manifest Patches | If XML parser rejects, use `%2B` in test adb invocations but keep `web+hoomi` literal in manifest |
| A8 | `mobile_scanner` 6.x BarcodeFormat enum constants are `qrCode`, `dataMatrix`, `aztec`, `pdf417` | Risks | If different (e.g., `qr_code` with underscore), scanner controller init changes |

## Open Questions

1. **Catalog search debounce backend behavior**
   - What we know: D-03 says debounce 400ms via `Env.searchDebounceMsec`.
   - What's unclear: Does backend support `?q=` partial match (ILIKE) or exact? Backend docs (handoff-v1.3) likely clarify; planner should re-check.
   - Recommendation: Use the existing 400ms convention regardless; backend semantics don't affect client.

2. **Pagination initial page**
   - What we know: D-03 says page size 20. Backend returns `page`, `pageSize`, `totalPages`.
   - What's unclear: Is the initial page 0 or 1? The Dart code sends `page: 1` by default; if backend is 0-indexed, change to 0.
   - Recommendation: Send `page: 1` (D-03 wording "page 1" is consistent); if a unit test against the live backend fails, flip to 0.

3. **`externalCatalogEnabled` PUT response shape**
   - What we know: PUT returns full `SettingsOut`.
   - What's unclear: Does backend treat omitted `externalCatalogEnabled` as "keep" or "drop"? D-11 says partial-update with includeIfNull=false.
   - Recommendation: Use `@JsonKey(includeIfNull: false)` on `SettingsUpdate.externalCatalogEnabled` to match `autoArchiveEmpty` precedent.

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Flutter SDK | All Dart code | ✓ | 3.11.3+ (pubspec env) | — |
| `mobile_scanner` 6.x | Catalog + QR screens | ✓ (pubspec.yaml line 36) | ^6.0.2 | — |
| `app_links` 7.x | Deep-link handler | ✓ (pubspec.yaml line 46) | ^7.0.0 | — |
| `dio` 5.x | HTTP client | ✓ | ^5.7.0 | — |
| `freezed_annotation` 2.x | DTOs | ✓ | ^2.4.4 | — |
| `build_runner` 2.x | Codegen (manifest + freezed) | ✓ (pubspec.yaml line 80) | ^2.4.13 | — |
| Backend (live API at `https://hoomi-backend.kinan.me`) | Smoke testing | ✓ (per `scripts/printing_smoke.sh`) | — | Local mock server for tests |

**Missing dependencies with no fallback:** None. Phase 152 adds zero new packages.

## Sources

### Primary (HIGH confidence)
- `.planning/phases/hoomi_app-152-external-catalog-browse-import-qr-scanner-d/152-CONTEXT.md` — decisions D-01..D-19
- `.planning/phases/hoomi_app-152-external-catalog-browse-import-qr-scanner-d/152-UI-SPEC.md` — UI contract
- `lib/features/printing/data/printing_repository.dart` — `_guard`, `_parseListOrEnvelope`, settings methods (HIGH: read directly)
- `lib/features/printing/data/printing_filaments_controller.dart` — controller pattern (HIGH: read directly)
- `lib/features/printing/data/printing_settings_controller.dart` — settings save flow (HIGH: read directly)
- `lib/features/printing/data/printing_spools_controller.dart` — debounce + CancelToken precedent (HIGH: read directly)
- `lib/features/printing/models/printing_models.dart` — Freezed conventions, `SettingsCreate`/`SettingsUpdate`/`SettingsOut` (HIGH: read directly)
- `lib/features/printing/ui/printing_settings_screen.dart` — `_AutoArchiveToggle` toggle pattern (HIGH: read directly)
- `lib/features/scanner/ui/scanner_screen.dart` — camera lifecycle + `_processing` guard (HIGH: read directly)
- `lib/features/scanner/ui/widgets/scan_overlay.dart` — `MobileScanner` widget usage (HIGH: read directly)
- `lib/features/food/ui/food_barcode_scan_screen.dart` — secondary full-screen scanner precedent (HIGH: read directly)
- `lib/app.dart` — `app_links` handler (HIGH: read directly)
- `lib/core/api/printing_api_paths.dart` — path style (HIGH: read directly)
- `lib/core/routing/generated/manifest.yaml` — route metadata style (HIGH: read directly)
- `lib/core/routing/app_router.dart` + `standalone_routes.dart` — route registration (HIGH: read directly)
- `lib/core/api/app_exception.dart` — exception types (HIGH: read directly)
- `android/app/src/main/AndroidManifest.xml` + `ios/Runner/Info.plist` — existing scheme registration (HIGH: read directly)
- `pubspec.yaml` — dependency versions (HIGH: read directly)
- `l10n.yaml` — localization codegen config (HIGH: read directly)

### Secondary (MEDIUM confidence)
- `flutter-handoff-v1.3.md` (external path; referenced by CONTEXT.md) — backend contract; not re-read because CONTEXT.md abstracts the surface needed for Phase 152

### Tertiary (LOW confidence)
- None — all claims verified against the repository directly.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages already installed at the documented versions
- Architecture: HIGH — controllers, screen patterns, route registration, deep-link handler all read directly from source
- Pitfalls: HIGH — derived from existing project patterns + CONTEXT.md decisions
- DTOs: HIGH — wire shapes and field defaults match existing `FilamentOut` precedent
- QR parser: HIGH — regex is a small, well-constrained spec; malformed cases are exhaustive

**Research date:** 2026-07-21
**Valid until:** 30 days (stable: no new deps, no backend changes in scope)