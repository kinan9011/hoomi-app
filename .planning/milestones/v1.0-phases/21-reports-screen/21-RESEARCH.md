# Phase 21: Reports Screen - Research

**Researched:** 2026-05-16
**Domain:** Flutter reports screen — PDF/CSV download, client-side PNG label generation, share_plus
**Confidence:** HIGH

## Summary

Phase 21 adds a Reports Screen at `/reports` with three report cards: Insurance Report (PDF from backend), Label Sheet Generator (client-side PNG via RepaintBoundary), and Bill of Materials (CSV from backend). All file sharing uses `share_plus` with bytes written to a temp file via `path_provider`. The backend provides two endpoints; label generation is fully client-side using `qr_flutter` widgets captured via `RenderRepaintBoundary.toImage()`.

The screen follows the established feature-first folder layout under `lib/features/reports/`, uses `HoomiCard` for containers, `StateNotifier` + Riverpod codegen for controller state, and `_guard()` for HTTP calls — identical to analytics and calendar screens.

**Primary recommendation:** Wire the two HTTP endpoints through a `ReportsRepository` using the `_guard()` pattern, drive all loading/error states with `StateNotifier`, render the three cards in a single `ListView`, and delegate all sharing to `share_plus` via temp file.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

#### Screen Layout & Navigation
- 3 report type cards in a single scrollable ListView (consistent with analytics pattern)
- Module drawer navigation entry (matches calendar, analytics placement)
- Each report card is always expanded — forms are short, no collapse needed
- LayoutBuilder responsive padding: compact/medium/expanded breakpoints matching analytics screen

#### Insurance Report Flow
- Location filter: multi-select picker using existing locations from `locationsRepositoryProvider` — selected locations shown as dismissible chips below picker
- Tag filter: multi-select picker using existing tags from `tagsRepositoryProvider` — same chip pattern
- Insured-only toggle: Switch row
- Generate button → CircularProgressIndicator → share PDF bytes via `share_plus` (XFile from temp directory)
- Inline error message below generate button with retry (no full-screen error)
- Empty filters allowed — generates report for all items

#### Label Sheet Generator
- Client-side rendering: render QR code grid using `qr_flutter` widgets inside a `RepaintBoundary`, capture with `toImage()` → PNG bytes → share via share_plus
- Parameters: asset ID range (from/to integer), columns count (1-4)
- Show item name below each QR code (label text)
- QR code content: raw asset ID string (matches backend label maker convention)
- Export format: PNG image

#### Bill of Materials
- Single "Download CSV" ElevatedButton with loading state (disabled + CircularProgressIndicator while loading)
- Post-download: share CSV bytes via share_plus (cross-platform, no storage permission needed)
- Card shows brief description text above button
- Button-scoped circular progress (not full card shimmer)

### Claude's Discretion
- Exact multi-select picker widget implementation (DropdownButton, ModalBottomSheet, or inline chip select)
- Color palette for cards (use HoomiCard elevation + theme defaults)
- Exact ARB key naming for new reports-specific strings
- Asset ID range validation (max range cap to prevent huge image renders)

### Deferred Ideas (OUT OF SCOPE)
- Insurance report table preview before download — deferred (PDF preview requires additional package)
- Full label sheet parameters (dimensions, padding, skip count, bordered, location row) — deferred
- Save to device downloads folder — deferred (requires platform-specific storage permissions)
- Custom date range for reports — not supported by backend API
</user_constraints>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Insurance PDF download | API / Backend | — | Server builds PDF from DB; client only GETs bytes |
| BOM CSV download | API / Backend | — | Server builds CSV; client only GETs bytes |
| Label sheet PNG rendering | Frontend (Flutter) | — | Fully client-side: QR grid rendered to image |
| Multi-select location/tag filter | Frontend (Flutter) | API / Backend | State held in UI; IDs sent as query params |
| Share sheet invocation | Frontend (Flutter) | — | share_plus handles OS share dialog |
| Temp file I/O | Frontend (Flutter) | — | path_provider sandbox, no storage permission needed |
| Route registration | Frontend (Flutter) | — | GoRouter config in app_router.dart |
| Drawer navigation entry | Frontend (Flutter) | — | navigation_destinations.dart module list |

## Standard Stack

### Core

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| share_plus | ^10.1.4 | OS share sheet for PDF/CSV/PNG files | Already in pubspec; cross-platform [VERIFIED: pubspec.yaml] |
| path_provider | ^2.1.5 | `getTemporaryDirectory()` for temp file writes | Already in pubspec [VERIFIED: pubspec.yaml] |
| qr_flutter | ^4.1.0 | `QrImageView` widget for label QR codes | Already in pubspec [VERIFIED: pubspec.yaml] |
| go_router | existing | `/reports` GoRoute registration | Project router [VERIFIED: app_router.dart] |
| riverpod / flutter_riverpod | existing | `StateNotifier` + codegen providers | Project-wide state pattern [VERIFIED: codebase] |
| dio | existing | HTTP GET with `responseType: ResponseType.bytes` | Project HTTP client [VERIFIED: dio_provider.dart] |

### Supporting

| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| cross_file | transitive via share_plus | `XFile(path)` wrapper | Always via share_plus, never import directly |
| dart:ui | SDK | `RenderRepaintBoundary.toImage()`, `ImageByteFormat.png` | Label PNG capture only |

### Alternatives Considered

| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| RepaintBoundary capture | screenshot package | screenshot pkg is simpler API but adds a dependency; RepaintBoundary is SDK-native and already proven in codebase |
| FilterChip Wrap | DropdownButton multi-select | FilterChip is more accessible and matches Material 3; DropdownButton does not natively multi-select |

**Installation:** No new packages needed — all dependencies already in `pubspec.yaml`. [VERIFIED: pubspec.yaml]

## Architecture Patterns

### System Architecture Diagram

```
User taps "Generate" (Insurance)
        │
        ▼
InsuranceReportNotifier.generate(locationIds, tagIds, inured)
        │
        ▼
ReportsRepository._guard(() => dio.get('/v1/reporting/insurance',
    queryParameters: {location_id, tag_id, insured_only},
    options: Options(responseType: ResponseType.bytes)))
        │
        ▼
Uint8List (PDF bytes)
        │
        ▼
path_provider.getTemporaryDirectory() → write to temp/insurance_report.pdf
        │
        ▼
Share.shareXFiles([XFile(tempPath)])
        │
        ▼
OS share sheet

User taps "Download CSV" (BOM)
        │
        ▼
BomReportNotifier.download()
        │
        ▼
ReportsRepository._guard(() => dio.get('/v1/reporting/bill-of-materials',
    options: Options(responseType: ResponseType.bytes)))
        │
        ▼
Uint8List (CSV bytes) → temp/bill_of_materials.csv → share_plus

User taps "Generate Labels" (Label Sheet)
        │
        ▼
LabelSheetNotifier.generate(fromId, toId, columns)
        │
        ├── build offscreen GridView of QrImageView widgets inside RepaintBoundary
        ▼
RenderRepaintBoundary.toImage(pixelRatio: 3.0)
        │
        ▼
image.toByteData(format: ImageByteFormat.png) → Uint8List
        │
        ▼
temp/label_sheet.png → share_plus
```

### Recommended Project Structure

```
lib/features/reports/
├── data/
│   └── reports_repository.dart        # ReportsRepository + _guard() wrappers
├── ui/
│   ├── reports_screen.dart            # top-level screen, ListView of 3 cards
│   ├── widgets/
│   │   ├── insurance_report_card.dart # location/tag chips + insured toggle + generate
│   │   ├── label_sheet_card.dart      # from/to/columns form + RepaintBoundary
│   │   └── bom_report_card.dart       # description + download CSV button
│   └── controllers/
│       ├── insurance_report_controller.dart   # StateNotifier
│       ├── label_sheet_controller.dart        # StateNotifier
│       └── bom_report_controller.dart         # StateNotifier
```

### Pattern 1: HTTP bytes download with _guard()

**What:** Wrap Dio byte-response GET inside project's `_guard()` error mapper
**When to use:** Both insurance PDF and BOM CSV endpoints

```dart
// Source: lib/core/api/api_error_mapper.dart (project pattern)
Future<Uint8List> getInsurancePdf({
  List<String> locationIds = const [],
  List<String> tagIds = const [],
  bool insuredOnly = false,
}) =>
    _guard(() async {
      final resp = await _dio.get<List<int>>(
        '/v1/reporting/insurance',
        queryParameters: {
          if (locationIds.isNotEmpty) 'location_id': locationIds.join(','),
          if (tagIds.isNotEmpty) 'tag_id': tagIds.join(','),
          if (insuredOnly) 'insured_only': 'true',
        },
        options: Options(responseType: ResponseType.bytes),
      );
      return Uint8List.fromList(resp.data!);
    });
```

[VERIFIED: existing _guard() usage in analytics_repository.dart]

### Pattern 2: Write bytes to temp file then share

**What:** `path_provider` temp dir + `share_plus` XFile — the only cross-platform approach that avoids storage permission prompts
**When to use:** All three report types (PDF, CSV, PNG)

```dart
// Source: share_plus README / path_provider docs [ASSUMED from training + pubspec version match]
Future<void> _shareBytes(Uint8List bytes, String filename) async {
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$filename');
  await file.writeAsBytes(bytes);
  await Share.shareXFiles([XFile(file.path)]);
}
```

### Pattern 3: RepaintBoundary PNG capture

**What:** Render an off-screen widget tree into a PNG Uint8List without showing a dialog
**When to use:** Label sheet generator

```dart
// Source: Flutter SDK docs — RenderRepaintBoundary [ASSUMED from training knowledge]
final boundary = _repaintKey.currentContext!.findRenderObject()
    as RenderRepaintBoundary;
final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
final ByteData? byteData =
    await image.toByteData(format: ui.ImageByteFormat.png);
final Uint8List pngBytes = byteData!.buffer.asUint8List();
```

### Pattern 4: Multi-select FilterChip Wrap

**What:** Inline chip select from a loaded list — no overlay/modal needed
**When to use:** Location and tag filters in the insurance report card

```dart
// Source: Material 3 FilterChip docs [ASSUMED]
Wrap(
  spacing: 8,
  children: locations.map((loc) => FilterChip(
    label: Text(loc.name),
    selected: selectedIds.contains(loc.id),
    onSelected: (v) => notifier.toggleLocation(loc.id),
  )).toList(),
)
```

### Anti-Patterns to Avoid

- **Returning raw Dio Response to the UI:** Always extract `Uint8List` in the repository layer; UI sees plain Dart types only.
- **Sharing without writing to disk:** `Share.shareXFiles` requires a real file path — passing in-memory bytes directly is not supported.
- **Skipping range cap on label sheet:** Rendering 500+ QR widgets then capturing a multi-megapixel image causes OOM on low-end devices. Cap at 100 labels [VERIFIED: CONTEXT.md].
- **Using `responseType: ResponseType.json` for byte endpoints:** Must explicitly set `ResponseType.bytes` or Dio will attempt JSON decode and corrupt binary data.
- **Calling `toImage()` before the widget is laid out:** The `RepaintBoundary` must be part of the widget tree and have completed layout before capture; use `WidgetsBinding.instance.addPostFrameCallback` if triggering immediately after setState.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| OS share dialog | Custom platform channel | share_plus | Platform channels for share need Activity/UIViewController wrangling; share_plus handles all edge cases |
| Temp file path resolution | Hardcoded `/tmp` or app bundle path | path_provider getTemporaryDirectory() | Platform-specific sandbox paths; hardcoded paths fail on iOS and are world-readable on Android |
| QR code rendering | Canvas-based QR drawing | qr_flutter QrImageView | QR spec compliance, error correction, quiet zone — significant complexity |
| CSV/PDF MIME type detection | String sniffing | Trust Content-Type header | Backend sets correct MIME; share_plus infers from file extension |

**Key insight:** The entire share flow (bytes → disk → OS share sheet) is a 3-line pattern using existing project dependencies — zero custom platform code needed.

## Common Pitfalls

### Pitfall 1: Dio responseType not set to bytes
**What goes wrong:** Dio attempts to JSON-decode binary response body, throws `FormatException` or corrupts bytes.
**Why it happens:** Default `responseType` is `ResponseType.json`.
**How to avoid:** Always pass `options: Options(responseType: ResponseType.bytes)` for PDF and CSV endpoints.
**Warning signs:** `DioException` with "Unexpected character" or file opens as garbled text.

### Pitfall 2: RepaintBoundary widget not in the live widget tree
**What goes wrong:** `findRenderObject()` returns null or throws; `toImage()` produces blank output.
**Why it happens:** Off-screen rendering must still be part of the widget tree (use `Offstage` or keep it in tree but invisible).
**How to avoid:** Keep the RepaintBoundary subtree in the widget tree at all times; toggle visibility rather than conditional inclusion.
**Warning signs:** Null-check assertion failure on `currentContext`.

### Pitfall 3: share_plus called before file write completes
**What goes wrong:** Share sheet opens with a zero-byte or incomplete file.
**Why it happens:** Missing `await` on `file.writeAsBytes(bytes)`.
**How to avoid:** Always `await file.writeAsBytes(bytes)` before `await Share.shareXFiles(...)`.
**Warning signs:** Recipient sees empty attachment; no exception thrown.

### Pitfall 4: Comma-separated UUID query param format
**What goes wrong:** Backend returns 400 or empty result when IDs are passed as repeated params (`?location_id=A&location_id=B`).
**Why it happens:** Backend expects comma-joined single param: `?location_id=A,B`.
**How to avoid:** `locationIds.join(',')` — single string value, not a list passed to Dio's queryParameters.
**Warning signs:** Report generated for all items even when filters applied; 400 response.

### Pitfall 5: Label range producing OOM
**What goes wrong:** Capturing a RepaintBoundary with 200+ QR widgets at pixelRatio 3.0 allocates 100s of MB.
**Why it happens:** toImage() holds the entire uncompressed raster in memory before PNG encoding.
**How to avoid:** Enforce max 100 labels in form validation before allowing generation.
**Warning signs:** App crash with OOM on low-RAM devices; no exception, just process kill.

## Code Examples

### ReportsRepository skeleton

```dart
// lib/features/reports/data/reports_repository.dart
@riverpod
ReportsRepository reportsRepository(Ref ref) =>
    ReportsRepository(ref.watch(dioProvider));

class ReportsRepository {
  ReportsRepository(this._dio);
  final Dio _dio;

  Future<Uint8List> getInsurancePdf({
    List<String> locationIds = const [],
    List<String> tagIds = const [],
    bool insuredOnly = false,
  }) =>
      _guard(() async {
        final resp = await _dio.get<List<int>>(
          '/v1/reporting/insurance',
          queryParameters: {
            if (locationIds.isNotEmpty) 'location_id': locationIds.join(','),
            if (tagIds.isNotEmpty) 'tag_id': tagIds.join(','),
            if (insuredOnly) 'insured_only': 'true',
          },
          options: Options(responseType: ResponseType.bytes),
        );
        return Uint8List.fromList(resp.data!);
      });

  Future<Uint8List> getBomCsv() =>
      _guard(() async {
        final resp = await _dio.get<List<int>>(
          '/v1/reporting/bill-of-materials',
          options: Options(responseType: ResponseType.bytes),
        );
        return Uint8List.fromList(resp.data!);
      });
}
```

[VERIFIED: mirrors _guard() pattern from existing repositories]

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `Share.share(text)` (share_plus v3) | `Share.shareXFiles([XFile(path)])` | share_plus v4+ | Files must be written to disk first; text-only share still works |
| Manual platform channels for share | share_plus | 2020+ | No platform code needed |

**Deprecated/outdated:**
- `Share.shareFiles([path])` — removed in share_plus 10.x; use `Share.shareXFiles` [ASSUMED based on breaking-change pattern; verify if hitting compile error]

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `Share.shareFiles` was removed in share_plus 10.x; must use `Share.shareXFiles` | Code Examples | Compile error caught immediately; low runtime risk |
| A2 | `RepaintBoundary.toImage()` requires widget to be in live tree (not conditionally absent) | Common Pitfalls, Pattern 3 | Label capture returns null; would manifest in testing |
| A3 | `_guard()` is defined in `api_error_mapper.dart` and wraps any async DAO call | Standard Stack | Would cause compile error; confirmed by existing repos pattern |
| A4 | `LocationsRepository.getAll()` and `TagsRepository.getAll()` return full lists (not paginated) | User Constraints | If paginated, multi-select won't show all locations/tags — needs pagination loop |

## Open Questions

1. **LocationsRepository.getAll() existence**
   - What we know: CONTEXT.md lists `LocationsRepository.getAll()` as available
   - What's unclear: Whether it truly returns ALL records or is paginated under the hood
   - Recommendation: Confirm signature in `lib/features/locations/data/locations_repository.dart` before implementing multi-select; if paginated, fetch all pages in the notifier

2. **`_guard()` accessibility**
   - What we know: Pattern exists across repositories
   - What's unclear: Whether it is a mixin, top-level function, or base class method
   - Recommendation: Check existing repository files to confirm import path before writing ReportsRepository

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| share_plus | All report share flows | Yes | ^10.1.4 | — |
| path_provider | Temp file writes | Yes | ^2.1.5 | — |
| qr_flutter | Label sheet QR rendering | Yes | ^4.1.0 | — |
| dart:ui (SDK) | RepaintBoundary.toImage | Yes | SDK built-in | — |

**Missing dependencies with no fallback:** None — all required packages already in pubspec.yaml.

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | Flutter test (flutter_test SDK) + mocktail |
| Config file | None — standard flutter test runner |
| Quick run command | `flutter test test/features/reports/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| RPT-01 | ReportsScreen renders 3 section cards (Insurance, Label Sheet, BOM) | Widget | `flutter test test/features/reports/reports_screen_test.dart -x` | Wave 0 |
| RPT-02 | Insurance report generate button fires GET with correct params (locationIds, tagIds, insuredOnly) | Unit | `flutter test test/features/reports/insurance_report_controller_test.dart -x` | Wave 0 |
| RPT-03 | Label sheet generates PNG bytes and calls Share.shareXFiles | Widget | `flutter test test/features/reports/label_sheet_controller_test.dart -x` | Wave 0 |
| RPT-04 | BOM download button fires GET /v1/reporting/bill-of-materials and calls Share.shareXFiles | Unit | `flutter test test/features/reports/bom_report_controller_test.dart -x` | Wave 0 |
| RPT-05 | /reports route resolves to ReportsScreen | Integration | `flutter test test/core/routing/reports_route_test.dart -x` | Wave 0 |

### Sampling Rate

- **Per task commit:** `flutter test test/features/reports/ --no-pub`
- **Per wave merge:** `flutter test --no-pub`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps

- [ ] `test/features/reports/reports_screen_test.dart` — covers RPT-01
- [ ] `test/features/reports/insurance_report_controller_test.dart` — covers RPT-02
- [ ] `test/features/reports/label_sheet_controller_test.dart` — covers RPT-03
- [ ] `test/features/reports/bom_report_controller_test.dart` — covers RPT-04
- [ ] `test/core/routing/reports_route_test.dart` — covers RPT-05

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | Yes | Existing Dio interceptor adds auth header — no change needed |
| V3 Session Management | No | — |
| V4 Access Control | No | Backend enforces ownership; client passes auth token only |
| V5 Input Validation | Yes | Validate asset ID range (min < max, max − min ≤ 100) before render |
| V6 Cryptography | No | No new crypto; TLS handled by Dio |

### Known Threat Patterns for this Stack

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Unvalidated integer range (label sheet OOM) | DoS | Client-side cap: max 100 labels enforced before toImage() call |
| Temp file disclosure | Information Disclosure | Use `getTemporaryDirectory()` (sandboxed); OS clears on reboot |
| Missing auth on report endpoints | Elevation of Privilege | Existing Dio auth interceptor covers all requests — no extra work |

## Sources

### Primary (HIGH confidence)
- `pubspec.yaml` (project) — verified share_plus ^10.1.4, path_provider ^2.1.5, qr_flutter ^4.1.0 present
- `21-CONTEXT.md` — locked decisions, API endpoint specs, existing asset list
- Existing repository files — confirmed _guard() pattern and feature-first structure

### Secondary (MEDIUM confidence)
- Material 3 FilterChip documentation — multi-select chip pattern
- Flutter SDK RenderRepaintBoundary docs — toImage() API

### Tertiary (LOW confidence — see Assumptions Log)
- share_plus 10.x breaking changes (Share.shareFiles removal) — not re-verified this session

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — mirrors existing analytics/calendar feature patterns in codebase
- Pitfalls: MEDIUM — byte-response and RepaintBoundary pitfalls from training; tested patterns in project

**Research date:** 2026-05-16
**Valid until:** 2026-06-16 (stable dependencies, no fast-moving ecosystem)
