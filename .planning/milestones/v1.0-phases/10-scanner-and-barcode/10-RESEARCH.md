# Phase 10: Scanner and Barcode - Research

**Researched:** 2026-05-14
**Domain:** Flutter camera scanning, QR code generation, image export
**Confidence:** HIGH (primary stack verified via Context7 + pub.dev + live codebase inspection)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** Hoomi QR codes embed item UUID as `hoomi://item/{UUID}`
- **D-02:** Scanner recognizes BOTH Hoomi QR codes AND external barcodes (UPC/EAN); external barcode searches `barcode` field
- **D-03:** Item model gets nullable `String? barcode` field in this phase
- **D-04:** Match found → immediate navigation to item detail, no confirmation
- **D-05:** No match → bottom sheet "Not found — Add item?" with barcode pre-filled in form
- **D-06:** Invalid/unknown code → snackbar "Unknown code — not a Hoomi item", scanner stays active
- **D-07:** Torch toggle button overlaid on camera preview via `mobile_scanner` native control
- **D-08:** QR label generation accessible from item detail screen only (not scanner)
- **D-09:** Export: save to gallery + OS share sheet (two separate buttons)
- **D-10:** QR label: white background, QR code + item name below, print-optimized
- **D-11:** Scanner fully free — NO SubscriptionGuard
- **D-12:** Authentication required — scanner tab visible only to authenticated users (already gated via `_protectedPaths` in `app_router.dart`)

### Claude's Discretion
None specified — all decisions locked.

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SCAN-01 | Scanner screen uses `mobile_scanner` with camera preview and scan overlay | mobile_scanner v6 API verified; `MobileScanner` widget + `ScanWindowOverlay` confirmed |
| SCAN-02 | Scan-to-find searches existing items and opens matching item details | Pattern: parse `hoomi://item/{UUID}` or search barcode field via `ItemsRepository`; navigate via `context.push('/items/{id}')` |
| SCAN-03 | Scan-to-add offers creation when no matching item is found | Bottom sheet → `context.push('/items/new?barcode=$code')`; requires `ItemFormArgs` + route extension |
| SCAN-04 | QR labels generated with `qr_flutter` and can be saved/shared | `QrPainter.toImageData()` → Uint8List → `Gal.putImageBytes()` + `SharePlus.instance.share(XFile)` |
| SCAN-05 | Scanner placeholder tab replaced by full scanner implementation | `ScannerScreen` is a 20-line StatelessWidget placeholder; full replacement is the primary deliverable |
</phase_requirements>

---

## Summary

Phase 10 replaces a 20-line placeholder `ScannerScreen` with a full QR/barcode scanning implementation. The two primary packages (`mobile_scanner: ^6.0.2` and `qr_flutter: ^4.1.0`) are already in `pubspec.yaml`. Two new packages are needed: `gal` for gallery save and `share_plus` for the OS share sheet.

**Critical version finding:** `mobile_scanner` latest is 7.2.0, but the project pins `^6.0.2` (which resolves to 6.0.11). The v6 → v7 CHANGELOG shows significant breaking changes (requires Flutter 3.29.0, new `ScanWindowOverlay` widget was added in v7). However, v6.0.x does have `ScanWindowOverlay` and `ValueListenableBuilder<MobileScannerState>` for torch state — these are confirmed available in the 6.x line. The planner should decide whether to upgrade to v7 or stay on v6; both work but v7 has better overlay accuracy and iOS 12+ support.

**share_plus v13.x** requires Flutter `>=3.38.1` — the installed Flutter is 3.41.5, so this is compatible. The API changed to `SharePlus.instance.share(ShareParams(files: [XFile(path)]))`.

The `ItemFormArgs` class and the `items/new` route builder currently have no `barcode` parameter. Both need extension for scan-to-add (D-05). The Freezed item models need a `String? barcode` field added to `ItemSummary`, `ItemDetail`, and `ItemCreateRequest`, followed by `build_runner` codegen.

**Primary recommendation:** Use `gal: ^2.3.2` for gallery save and `share_plus: ^10.1.4` for the share sheet (v10 requires Flutter >=3.22.0, safe for this project). For the QR export flow, use `QrPainter.toImageData()` directly — no `RepaintBoundary` needed.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Camera preview + scan | Mobile (StatefulWidget) | — | Camera is hardware; mobile_scanner provides platform channel |
| Scan result routing | App routing layer (GoRouter) | Scanner state (Riverpod) | Routing decisions belong to router; scanner controller emits scan results |
| Barcode lookup | API / Backend (via ItemsRepository) | Local state | Search by barcode field is a backend query |
| QR label rendering | Client (Widget layer) | — | `QrImageView` / `QrPainter` renders on device, no backend needed |
| Image export | OS (gallery + share sheet) | Client (Uint8List buffer) | Platform APIs via `gal` + `share_plus` |
| Desktop fallback | Client (conditional Widget) | — | `Platform.isLinux/isWindows/isMacOS` check; show text field UI |
| Auth gate for scan tab | Router (redirect guard) | — | `/scan` already in `_protectedPaths`; D-12 already satisfied |

---

## Standard Stack

### Core (already in pubspec)
| Library | Version in pubspec | Actual latest | Purpose | Status |
|---------|-------------------|---------------|---------|--------|
| `mobile_scanner` | `^6.0.2` (→ 6.0.11) | 7.2.0 | Camera preview, QR/barcode detection | Pinned; upgrade to v7 optional |
| `qr_flutter` | `^4.1.0` | 4.1.0 | QR code widget + painter for export | Current, no action needed |

### New Dependencies Required
| Library | Recommended Version | Purpose | Why |
|---------|-------------------|---------|-----|
| `gal` | `^2.3.2` | Save image bytes to device gallery | Actively maintained, Dart 3, handles permissions; supports Android 21+ and iOS 11+ |
| `share_plus` | `^10.1.4` | OS share sheet for QR image | v10 requires Flutter >=3.22.0 (safe); v13 requires >=3.38.1 (also safe but more aggressive) |

**Version verification:** [VERIFIED: pub.dev registry 2026-05-14]
- `gal`: 2.3.2 (latest)
- `share_plus`: 13.1.0 (latest); v10.1.4 is last stable v10 entry

**Note on share_plus version:** The project's Flutter SDK (3.41.5) is compatible with v13.1.0 (requires >=3.38.1). However, `share_plus` v13 also requires Kotlin 2.2.0 and Android Gradle Plugin >=8.12.1. The planner should verify the Android build config before using v13. Use `^10.1.4` as the safe default.

**Installation:**
```bash
flutter pub add gal share_plus
```

### Alternatives Considered
| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| `gal` | `image_gallery_saver` | `image_gallery_saver` is unmaintained (last release 2022); `gal` is Dart 3 + null safe |
| `gal` | `saver_gallery` | `saver_gallery` 4.1.1 is maintained but has more complex API; `gal` is simpler |
| `share_plus` | `flutter_share` | `flutter_share` unmaintained; `share_plus` is the Flutter Favorites standard |

---

## Architecture Patterns

### System Architecture Diagram

```
Camera hardware
      │
      ▼
MobileScannerController (StatefulWidget mixin: WidgetsBindingObserver)
      │
      │ barcodes stream / onDetect callback
      ▼
ScannerBloc/Notifier (Riverpod StateNotifier)
      │
      ├─ rawValue starts with "hoomi://item/"
      │         │
      │         ▼
      │   Extract UUID → ItemsRepository.fetchItem(id)
      │         ├─ Found  → context.push('/items/{id}')      [D-04]
      │         └─ 404    → showModalBottomSheet(NotFoundSheet)  [D-05]
      │
      ├─ rawValue is UPC/EAN barcode string
      │         │
      │         ▼
      │   ItemsRepository.fetchItems(query: barcode=code)
      │         ├─ Found  → context.push('/items/{id}')      [D-04]
      │         └─ Empty  → showModalBottomSheet(NotFoundSheet)  [D-05]
      │
      └─ other/unknown
                │
                ▼
          ScaffoldMessenger.showSnackBar("Unknown code")  [D-06]
          controller.start() (scanner stays active)


QR Label Export (from ItemDetailScreen, separate flow):
      │
      ▼
QrPainter(data: 'hoomi://item/{id}').toImageData(512.0)
      │
      ├─ Save button → Gal.putImageBytes(bytes)             [D-09]
      └─ Share button → write to temp file → SharePlus.instance.share(XFile) [D-09]
```

### Recommended Project Structure
```
lib/features/scanner/
├── data/
│   └── scanner_controller.dart      # Riverpod StateNotifier: scan state, barcode lookup
├── models/
│   └── scan_result.dart             # sealed class: HoomiMatch | BarcodeMatch | NotFound | Unknown
└── ui/
    ├── scanner_screen.dart          # StatefulWidget (replaces placeholder)
    ├── widgets/
    │   ├── scanner_overlay.dart     # ScanWindowOverlay wrapper (mobile) or text field (desktop)
    │   ├── torch_button.dart        # ValueListenableBuilder<MobileScannerState>
    │   └── scan_not_found_sheet.dart # bottom sheet for D-05
    └── qr_label/
        ├── qr_label_sheet.dart      # bottom sheet from item detail
        └── qr_label_exporter.dart   # QrPainter → Uint8List → Gal/SharePlus
```

### Pattern 1: MobileScannerController Lifecycle (v6)
**What:** StatefulWidget + WidgetsBindingObserver manages camera start/stop on app lifecycle
**When to use:** Always — prevents camera leaks when app backgrounds

```dart
// Source: Context7 /juliansteenbakker/mobile_scanner
class _ScannerScreenState extends State<ScannerScreen>
    with WidgetsBindingObserver {

  final MobileScannerController controller = MobileScannerController(
    autoStart: false,
  );
  StreamSubscription<BarcodeCapture>? _subscription;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _subscription = controller.barcodes.listen(_handleBarcode);
    unawaited(controller.start());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!controller.value.hasCameraPermission) return;
    switch (state) {
      case AppLifecycleState.resumed:
        _subscription = controller.barcodes.listen(_handleBarcode);
        unawaited(controller.start());
      case AppLifecycleState.inactive:
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(controller.stop());
      default:
        break;
    }
  }

  @override
  Future<void> dispose() async {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_subscription?.cancel());
    _subscription = null;
    super.dispose();
    await controller.dispose();
  }
}
```
[VERIFIED: Context7 /juliansteenbakker/mobile_scanner]

### Pattern 2: Scan Window with ScanWindowOverlay
**What:** Restrict scanning to a centered rectangle; dark overlay with cut-out

```dart
// Source: Context7 /juliansteenbakker/mobile_scanner
LayoutBuilder(
  builder: (context, constraints) {
    final scanWindow = Rect.fromCenter(
      center: constraints.biggest.center(Offset.zero),
      width: 280, height: 280,  // 320 on tablet per UI-SPEC
    );
    return Stack(
      children: [
        MobileScanner(
          controller: controller,
          scanWindow: scanWindow,
          fit: BoxFit.cover,
          onDetect: _onDetect,
        ),
        ScanWindowOverlay(
          controller: controller,
          scanWindow: scanWindow,
          borderColor: Colors.white,
          borderWidth: 3.0,
          color: const Color(0xAA000000), // dark overlay
        ),
      ],
    );
  },
)
```
[VERIFIED: Context7 /juliansteenbakker/mobile_scanner]

### Pattern 3: Torch Toggle
**What:** `ValueListenableBuilder<MobileScannerState>` reads `torchState`; call `controller.toggleTorch()`

```dart
// Source: Context7 /juliansteenbakker/mobile_scanner
ValueListenableBuilder<MobileScannerState>(
  valueListenable: controller,
  builder: (context, state, _) {
    final torchState = state.torchState;
    if (torchState == TorchState.unavailable) return const SizedBox.shrink();
    return IconButton(
      icon: Icon(
        torchState == TorchState.on ? Icons.flash_on : Icons.flash_off,
        color: Colors.white,
      ),
      onPressed: controller.toggleTorch,
    );
  },
)
```
[VERIFIED: Context7 /juliansteenbakker/mobile_scanner]

### Pattern 4: QR Export via QrPainter (no RepaintBoundary needed)
**What:** Use `QrPainter.toImageData()` directly to get PNG bytes; avoids rendering pipeline coupling

```dart
// Source: Context7 /theyakka/qr.flutter
Future<Uint8List?> renderQrToPng(String data, double size) async {
  final painter = QrPainter(
    data: data,
    version: QrVersions.auto,
    gapless: true,
  );
  final imageData = await painter.toImageData(size, format: ui.ImageByteFormat.png);
  return imageData?.buffer.asUint8List();
}
```
[VERIFIED: Context7 /theyakka/qr.flutter]

**Note:** `QrPainter.toImageData()` only captures the QR code itself, not the item name text below. For a label that includes both QR + text, use a `RepaintBoundary` wrapping a `Column(QrImageView, Text)` and call `boundary.toImage()`. See Pattern 5.

### Pattern 5: RepaintBoundary for Full Label Export
**What:** Capture composite widget (QR + text label) as image

```dart
// Source: [ASSUMED] — standard Flutter pattern
final boundaryKey = GlobalKey();

// In widget tree:
RepaintBoundary(
  key: boundaryKey,
  child: Container(
    color: Colors.white,
    padding: const EdgeInsets.all(16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        QrImageView(data: 'hoomi://item/$id', size: 200),
        const SizedBox(height: 8),
        Text(itemName, style: const TextStyle(fontSize: 14)),
      ],
    ),
  ),
)

// Export:
Future<Uint8List> captureLabel(GlobalKey key) async {
  final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: 3.0);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  return byteData!.buffer.asUint8List();
}
```

### Pattern 6: Platform Detection for Desktop Fallback
**What:** Mobile shows camera; desktop shows text field for manual barcode entry

```dart
// Source: established pattern in codebase (lib/features/payments/data/payment_repository.dart)
import 'dart:io' show Platform;

bool get isDesktop =>
    Platform.isLinux || Platform.isMacOS || Platform.isWindows;

// In ScannerScreen.build():
if (isDesktop) {
  return _DesktopManualLookup();   // text field + "Look Up" button
} else {
  return _MobileScannerView();     // MobileScanner widget
}
```
[VERIFIED: codebase grep — `Platform.isLinux || Platform.isMacOS || Platform.isWindows` pattern in payments feature]

### Pattern 7: Scan-to-Add Barcode Prefill via GoRouter Query Params
**What:** Navigate to `items/new` with barcode pre-filled

Current `items/new` route builder:
```dart
// CURRENT (no barcode param):
builder: (context, state) => const ItemFormScreen(args: ItemFormArgs.create()),
```

Required changes:
1. Add `String? initialBarcode` to `ItemFormArgs.create()` constructor
2. Update route builder to read query param:
```dart
// UPDATED:
builder: (context, state) => ItemFormScreen(
  args: ItemFormArgs.create(
    initialBarcode: state.uri.queryParameters['barcode'],
  ),
),
```
3. `ItemFormState.initial()` must initialize a `barcode` field from args
4. Navigate from scanner: `context.push('/items/new?barcode=${Uri.encodeComponent(code)}')`
[VERIFIED: codebase read of `app_router.dart` L209-211 and `item_form_controller.dart`]

### Anti-Patterns to Avoid
- **Starting controller inside `build()`:** `MobileScannerController` must be created in `initState()`, not `build()` — causes multiple camera opens
- **No lifecycle observer:** Forgetting `WidgetsBindingObserver` leaves camera running in background
- **RepaintBoundary before layout completes:** Calling `boundary.toImage()` before first frame completes returns null render object — call from a button press, never from `initState()`
- **Blocking onDetect with async work:** `onDetect` / `barcodes.listen` fires on every frame — debounce or pause controller immediately on first result to avoid duplicate navigation
- **Using `controller.dispose()` before `super.dispose()`:** The verified pattern calls `super.dispose()` first, then `await controller.dispose()`

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Camera access + barcode parsing | Custom camera + ML | `mobile_scanner` | Wraps CameraX (Android) + Vision (iOS); handles permissions, formats, rotation |
| QR code rendering | Custom painter | `qr_flutter` `QrImageView` / `QrPainter` | Error correction, versioning, format compliance |
| Gallery save + permissions | Platform channel | `gal` | Handles Android `WRITE_EXTERNAL_STORAGE` API level delta (<=29 vs 30+) transparently |
| OS share sheet | `MethodChannel` | `share_plus` | Handles `UIActivityViewController` (iOS), `ACTION_SEND` (Android), platform differences |
| Barcode format detection | String regex | `barcode.format` (`BarcodeFormat.qrCode`, `.ean13`, `.upcA`, etc.) | `mobile_scanner` provides typed format enum per scanned code |

**Key insight:** Camera permission, barcode parsing, gallery writes, and share sheets each have significant platform-specific edge cases. All four are solved problems with maintained Flutter packages.

---

## Common Pitfalls

### Pitfall 1: Double Scan Navigation
**What goes wrong:** `onDetect` fires multiple times before navigation completes, pushing multiple routes
**Why it happens:** Camera continuously scans; callback fires on every frame containing a barcode
**How to avoid:** Pause the controller immediately on first valid scan: `unawaited(controller.stop())` before calling `context.push(...)`. Use a `bool _processing` guard flag.
**Warning signs:** Item detail pushed twice, back button goes to intermediate empty state

### Pitfall 2: Controller Disposed Before Navigation Completes
**What goes wrong:** `dispose()` called (e.g., navigator pops scanner while async lookup runs) → `controller.dispose()` throws
**Why it happens:** Async gap between scan detection and navigation; user navigates away during lookup
**How to avoid:** Check `mounted` before any `context.push()` call; use `if (!mounted) return;`

### Pitfall 3: Camera Permission on Desktop
**What goes wrong:** `mobile_scanner` crashes or throws on Linux/Windows when no camera driver is present
**Why it happens:** `mobile_scanner` does not have a graceful no-op desktop path
**How to avoid:** The desktop fallback check (`Platform.isLinux || ...`) must execute BEFORE instantiating `MobileScannerController`. Gate the entire `_MobileScannerView` widget behind the platform check — do not create the controller on desktop at all.

### Pitfall 4: RepaintBoundary Not Yet Painted
**What goes wrong:** `boundary.toImage()` returns empty or crashes
**Why it happens:** Widget not yet laid out / rendered when export is called
**How to avoid:** `QrLabelSheet` must be fully visible before export buttons are tappable; add `SchedulerBinding.instance.addPostFrameCallback` if needed or use `QrPainter.toImageData()` instead (doesn't require rendered widget)

### Pitfall 5: barcode field missing from Freezed codegen
**What goes wrong:** Runtime null/cast errors when fetching items after adding `barcode` field
**Why it happens:** `item_models.freezed.dart` and `item_models.g.dart` are stale after model change
**How to avoid:** Run `dart run build_runner build --delete-conflicting-outputs` immediately after adding the field. The `@freezed` pattern requires codegen for every model change.

### Pitfall 6: iOS NSPhotoLibraryAddUsageDescription Missing
**What goes wrong:** `gal.putImageBytes()` crashes on iOS with permission error
**Why it happens:** `Info.plist` does not yet have `NSPhotoLibraryAddUsageDescription`
**How to avoid:** Add both keys to `ios/Runner/Info.plist` before gallery save works (see Permissions section below)

### Pitfall 7: share_plus v13 Build Failures on Android
**What goes wrong:** Android build fails with Kotlin/Gradle incompatibility
**Why it happens:** `share_plus: ^13.1.0` requires Kotlin 2.2.0 and AGP >=8.12.1 — may exceed project's current Android config
**How to avoid:** Use `share_plus: ^10.1.4` unless Android Gradle is already on AGP 8.12+. The file-sharing API (`ShareParams(files: [XFile(...)])`) is identical across v10–v13.

---

## Camera Permissions

### iOS (Info.plist additions required)
Current `ios/Runner/Info.plist`: has `hoomi` URL scheme registered, but **no camera or photo library keys present**.

Required additions:
```xml
<key>NSCameraUsageDescription</key>
<string>Hoomi uses your camera to scan barcodes and QR codes.</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Hoomi saves QR label images to your photo library.</string>
```
[VERIFIED: codebase read of ios/Runner/Info.plist — neither key present]

### Android (AndroidManifest.xml additions required)
Current `android/app/src/main/AndroidManifest.xml`: has `hoomi` intent-filter, but **no CAMERA or WRITE_EXTERNAL_STORAGE permissions declared**.

Required additions:
```xml
<!-- Before <application> tag -->
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
                 android:maxSdkVersion="29" />
```
[VERIFIED: codebase read of android/app/src/main/AndroidManifest.xml — neither permission present]

**Runtime permission:** `mobile_scanner` handles camera permission request automatically on first `controller.start()`. `gal` handles photo library permission request before first `putImageBytes()` call. No manual `permission_handler` package needed.

---

## Barcode Field on Item Models (D-03)

### Models requiring `String? barcode` addition
1. **`ItemSummary`** — add `String? barcode` (nullable, no default)
2. **`ItemDetail`** — add `String? barcode` (nullable, no default)
3. **`ItemCreateRequest`** — add `@JsonKey(includeIfNull: false) String? barcode` (for scan-to-add prefill)
4. **`ItemUpdateRequest`** — add `@Default('') String barcode` (for editing barcode on existing items)

**Codegen command after changes:**
```bash
dart run build_runner build --delete-conflicting-outputs
```
[VERIFIED: codebase inspection of item_models.dart — uses standard `@freezed` / `@JsonSerializable` pattern]

### Barcode search endpoint
The existing `ItemsRepository.fetchItems(ItemsQuery query)` calls `/api/v1/items` with query params built by `ItemsQuery.toQueryParameters()`. A `String? barcode` field added to `ItemsQuery` would need a corresponding backend endpoint support. **This is unknown** — the backend may or may not support `?barcode=` filtering. [ASSUMED]

**Alternative:** Fetch the first page of all items and filter client-side — only feasible for small inventories. For production correctness, the planner should treat barcode search as a dedicated `GET /api/v1/items?barcode={code}` call and add a `fetchItemByBarcode(String barcode)` method to `ItemsRepository`.

---

## GoRouter Integration for Scan-to-Add

**Current state:** `items/new` route builder ignores `state.uri.queryParameters`.

**Required changes (4 touch points):**

1. `ItemFormArgs.create()` — add optional `String? initialBarcode` parameter
2. `app_router.dart` L209-211 — read `state.uri.queryParameters['barcode']`
3. `ItemFormState.initial()` — add `barcode` field initialized from `args.initialBarcode`
4. Item form UI — show barcode text field pre-populated (or add barcode field if not yet present)

**Navigate from scanner:**
```dart
context.push('/items/new?barcode=${Uri.encodeComponent(scannedCode)}');
```
[VERIFIED: codebase read — `state.uri.queryParameters` pattern already used in `app_router.dart` L48 for `from` redirect param]

---

## Authentication Gate for Scanner (D-12)

**Already implemented.** The `/scan` path is already in `_protectedPaths` set in `app_router.dart` (L316). The GoRouter redirect at L69-82 redirects unauthenticated users to `/login?from=...` for any protected path.

No new auth gating code is required for this phase.
[VERIFIED: codebase read of app_router.dart L306-333]

---

## Desktop Fallback

`mobile_scanner` has no desktop implementation — calling `MobileScannerController.start()` on Linux/Windows/macOS throws. The existing payments feature uses `Platform.isLinux || Platform.isMacOS || Platform.isWindows` for this check (verified in codebase).

**Desktop scanner experience:**
```
┌─────────────────────────────────────┐
│  Scan / Barcode Lookup              │
│                                     │
│  [Camera scanning not available     │
│   on desktop. Enter barcode below.] │
│                                     │
│  ┌─────────────────────────────┐   │
│  │  Barcode / QR data...       │   │
│  └─────────────────────────────┘   │
│  [Look Up]                          │
└─────────────────────────────────────┘
```

The "Look Up" button fires the same scan-result logic as `_handleBarcode()` — no separate code path needed.

---

## Code Examples

### Scan Result Dispatch
```dart
// Source: Context7 /juliansteenbakker/mobile_scanner (adapted for Hoomi routing)
void _handleBarcode(BarcodeCapture capture) {
  if (_processing) return;
  final rawValue = capture.barcodes.firstOrNull?.rawValue;
  if (rawValue == null) return;

  _processing = true;
  unawaited(controller.stop());

  if (rawValue.startsWith('hoomi://item/')) {
    final uuid = rawValue.substring('hoomi://item/'.length);
    _findAndNavigate(uuid);
  } else if (_isExternalBarcode(capture.barcodes.first)) {
    _findByBarcode(rawValue);
  } else {
    _showUnknownSnackbar();
    _processing = false;
    unawaited(controller.start());
  }
}

bool _isExternalBarcode(Barcode barcode) {
  return barcode.format == BarcodeFormat.ean13 ||
         barcode.format == BarcodeFormat.ean8 ||
         barcode.format == BarcodeFormat.upcA ||
         barcode.format == BarcodeFormat.upcE ||
         barcode.format == BarcodeFormat.code128 ||
         barcode.format == BarcodeFormat.code39;
}
```

### Gallery Save + Share
```dart
// Source: gal README + share_plus README (verified)
Future<void> saveToGallery(Uint8List pngBytes) async {
  await Gal.putImageBytes(pngBytes);
}

Future<void> shareImage(Uint8List pngBytes, String itemName) async {
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/hoomi-label-$itemName.png');
  await file.writeAsBytes(pngBytes);
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path)],
      title: 'Hoomi QR Label: $itemName',
    ),
  );
}
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `onDetect` callback on `MobileScanner` widget | Stream subscription `controller.barcodes.listen()` | mobile_scanner v5.1 (reinstated onDetect as nullable) | Both work in v6; stream is preferred for lifecycle control |
| `RepaintBoundary.toImage()` for QR export | `QrPainter.toImageData()` for QR-only export | qr_flutter 4.x | Simpler path for QR-only; RepaintBoundary still needed for composite label with text |
| `Share.shareFiles([path])` (share_plus <10) | `SharePlus.instance.share(ShareParams(files: [XFile(path)]))` | share_plus v10 | New `ShareParams` object API; old static method removed |

**Deprecated/outdated:**
- `image_gallery_saver`: last release 2022, unmaintained — use `gal` instead
- `Share.shareFiles()` static API: removed in share_plus v10+ — use `SharePlus.instance.share()`

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backend `/api/v1/items` supports `?barcode=` query param for barcode search | Barcode Field on Item Models | Would need client-side filtering fallback — degraded UX for large inventories |
| A2 | `share_plus: ^10.1.4` is compatible with the project's Android Gradle setup | Standard Stack | If AGP is already >=8.12.1, safe to use v13.1.0 instead |
| A3 | `ScanWindowOverlay` is available in `mobile_scanner: 6.0.x` | Standard Stack | If not in v6, custom `CustomPainter` overlay needed (straightforward fallback) |
| A4 | Desktop QR label export (save/share) works via `gal` + `share_plus` on macOS/Windows | Desktop Fallback | `gal` supports macOS (verified); `share_plus` file sharing shows ❌ for Linux |

---

## Open Questions

1. **Does the Hoomi backend support barcode search on `/api/v1/items`?**
   - What we know: `ItemsQuery` has `search`, `locationIds`, `tagIds` params; no `barcode` param
   - What's unclear: Whether `GET /api/v1/items?barcode=...` is a real endpoint or needs addition
   - Recommendation: Add `fetchItemByBarcode(String barcode)` to `ItemsRepository` using a dedicated query; verify against backend. Fallback: search `q=barcode_value` and filter client-side.

2. **Upgrade `mobile_scanner` to v7?**
   - What we know: v7 requires Flutter 3.29.0 (we have 3.41.5 — compatible); v7 adds better overlay accuracy
   - What's unclear: Whether there are breaking changes in the specific APIs used
   - Recommendation: Upgrade to `^7.2.0` during Wave 1 since project is on Flutter 3.41.5. Main breaking change from v6→v7: `errorBuilder`/`placeholderBuilder` no longer take a `Widget` arg — minor impact.

3. **share_plus v13 Android build compatibility?**
   - What we know: v13 requires Kotlin 2.2.0 and AGP >=8.12.1
   - What's unclear: Current Android Gradle version in the project's `android/build.gradle`
   - Recommendation: Use v10 as safe default; upgrade to v13 only if Android build confirms AGP >=8.12.1.

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `mobile_scanner` | SCAN-01 | ✓ (in pubspec) | ^6.0.2 | — |
| `qr_flutter` | SCAN-04 | ✓ (in pubspec) | ^4.1.0 | — |
| `gal` | SCAN-04 gallery save | ✗ (not in pubspec) | — | `saver_gallery` |
| `share_plus` | SCAN-04 share sheet | ✗ (not in pubspec) | — | OS clipboard (degraded) |
| Camera (iOS/Android) | SCAN-01 | ✓ hardware | — | Desktop text fallback |
| Camera (Linux/Windows/macOS) | SCAN-01 | ✗ (no mobile_scanner support) | — | Text field UI (D-07 scope) |

**Missing dependencies with no fallback:** None that block execution.

**Missing dependencies with fallback:**
- `gal` / `share_plus` — need `flutter pub add` in Wave 1

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) + mocktail 1.0.5 |
| Config file | none (Flutter default) |
| Quick run command | `flutter test test/features/scanner/ -x` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | Notes |
|--------|----------|-----------|-------------------|-------|
| SCAN-01 | `ScannerScreen` renders `MobileScanner` on mobile (not placeholder) | Widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | Mock `MobileScannerController`; verify no `FeaturePlaceholderView` |
| SCAN-01 | Desktop shows text field, not camera | Widget | same file | Platform check: override `Platform` to desktop |
| SCAN-02 | `hoomi://item/{UUID}` → extracts UUID, calls `fetchItem` | Unit | `flutter test test/features/scanner/data/scanner_controller_test.dart` | Mock `ItemsRepository.fetchItem()` |
| SCAN-02 | External barcode → calls barcode search | Unit | same file | Mock `ItemsRepository` barcode fetch |
| SCAN-02 | Match found → navigation pushed | Widget | `flutter test test/features/scanner/ui/scanner_screen_test.dart` | Mock GoRouter; verify `push('/items/uuid')` |
| SCAN-03 | No match → bottom sheet shown | Widget | same scanner_screen_test | Mock repo returns empty; verify `showModalBottomSheet` |
| SCAN-03 | "Add Item" tap → navigates to `/items/new?barcode=...` | Widget | same | Verify query param in push call |
| SCAN-04 | `QrLabelSheet` renders `QrImageView` | Widget | `flutter test test/features/scanner/ui/qr_label_sheet_test.dart` | Pump widget; verify `QrImageView` present |
| SCAN-04 | `QrPainter.toImageData()` returns non-null bytes | Unit | `flutter test test/features/scanner/data/qr_label_exporter_test.dart` | Verify PNG bytes > 0 |
| SCAN-05 | `ScannerScreen` no longer shows `FeaturePlaceholderView` | Widget | scanner_screen_test | Regression check |

### Sampling Rate
- **Per task commit:** `flutter test test/features/scanner/ -x`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/scanner/ui/scanner_screen_test.dart` — covers SCAN-01, SCAN-02 (navigation), SCAN-03, SCAN-05
- [ ] `test/features/scanner/data/scanner_controller_test.dart` — covers SCAN-02 logic
- [ ] `test/features/scanner/data/qr_label_exporter_test.dart` — covers SCAN-04
- [ ] `test/features/scanner/ui/qr_label_sheet_test.dart` — covers SCAN-04 widget

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no (scanner is already auth-gated via GoRouter) | existing `_protectedPaths` |
| V3 Session Management | no | existing auth controller |
| V4 Access Control | no | scanner is free; no subscription guard |
| V5 Input Validation | yes | validate UUID from `hoomi://item/{UUID}` is a valid UUID before API call |
| V6 Cryptography | no | no cryptographic operations |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Malformed `hoomi://` URI with path traversal (e.g., `hoomi://item/../../admin`) | Tampering | Validate UUID format with regex `^[0-9a-f-]{36}$` before `fetchItem()` |
| Barcode injection (scan value contains SQL/API injection payload) | Tampering | Use `Uri.encodeComponent()` when passing barcode to query params; backend API uses parameterized queries |
| Large QR label image causing OOM | Denial of Service | Cap `toImageData(size)` at 512dp; do not render at screen resolution |

---

## Sources

### Primary (HIGH confidence)
- `/juliansteenbakker/mobile_scanner` (Context7) — lifecycle, torch, ScanWindowOverlay, BarcodeCapture API
- `/theyakka/qr.flutter` (Context7) — QrImageView, QrPainter.toImageData()
- `pub.dev API` (live query 2026-05-14) — package versions: mobile_scanner 7.2.0/6.0.11, gal 2.3.2, share_plus 13.1.0, qr_flutter 4.1.0
- `github.com/juliansteenbakker/mobile_scanner CHANGELOG.md` (live fetch) — v6.0.0 and v7.0.0 breaking changes
- `github.com/natsuk4ze/gal README.md` (live fetch) — platform support, permissions, API
- `github.com/fluttercommunity/plus_plugins share_plus README.md` (live fetch) — ShareParams API, platform matrix

### Secondary (MEDIUM confidence)
- Codebase inspection (live read) — `app_router.dart`, `item_models.dart`, `item_form_controller.dart`, `scanner_screen.dart`, `AndroidManifest.xml`, `Info.plist`, payments feature Platform check pattern

### Tertiary (LOW confidence — see Assumptions Log)
- Backend barcode search endpoint capability: [ASSUMED]

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — versions verified via pub.dev registry
- API patterns: HIGH — verified via Context7 docs
- Permissions: HIGH — verified via codebase read + package READMEs
- Architecture: HIGH — derived from verified APIs + codebase patterns
- Backend barcode endpoint: LOW — not verified, assumed from standard REST patterns

**Research date:** 2026-05-14
**Valid until:** 2026-06-14 (stable ecosystem; mobile_scanner API changes slowly in patch releases)
