# Phase 10: Scanner and Barcode - Pattern Map

**Mapped:** 2026-05-14
**Files analyzed:** 22 (14 new + 8 modified)
**Analogs found:** 20 / 22

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/scanner/data/scanner_controller.dart` | controller/state | event-driven | `lib/features/items/data/item_detail_controller.dart` | role-match |
| `lib/features/scanner/models/scan_result.dart` | model | transform | `lib/features/items/models/item_models.dart` (sealed enums) | role-match |
| `lib/features/scanner/ui/scanner_screen.dart` | screen (StatefulWidget) | event-driven | `lib/features/items/ui/item_detail_screen.dart` | role-match |
| `lib/features/scanner/ui/widgets/scan_overlay.dart` | widget | request-response | `lib/features/items/ui/widgets/item_photo_gallery.dart` | partial |
| `lib/features/scanner/ui/widgets/torch_button.dart` | widget | event-driven | `lib/features/items/ui/widgets/bulk_selection_bar.dart` | partial |
| `lib/features/scanner/ui/widgets/scan_not_found_sheet.dart` | widget/sheet | request-response | `lib/features/items/ui/widgets/item_attachment_sheet.dart` | exact |
| `lib/features/scanner/ui/widgets/desktop_scanner_fallback.dart` | widget | request-response | `lib/features/items/ui/widgets/items_search_field.dart` | role-match |
| `lib/features/scanner/ui/widgets/camera_permission_view.dart` | widget | request-response | `lib/core/widgets/feature_placeholder_view.dart` | role-match |
| `lib/features/scanner/ui/qr_label/qr_label_sheet.dart` | widget/sheet | request-response | `lib/features/items/ui/widgets/item_attachment_sheet.dart` | exact |
| `lib/features/scanner/ui/qr_label/qr_label_exporter.dart` | utility | file-I/O | `lib/features/payments/data/payment_repository.dart` (async service) | partial |
| `test/features/scanner/ui/scanner_screen_test.dart` | test/widget | — | `test/features/items/item_detail_screen_test.dart` | exact |
| `test/features/scanner/data/scanner_controller_test.dart` | test/unit | — | `test/features/items/item_detail_controller_test.dart` | exact |
| `test/features/scanner/data/qr_label_exporter_test.dart` | test/unit | — | `test/features/items/item_form_controller_test.dart` | role-match |
| `test/features/scanner/ui/qr_label_sheet_test.dart` | test/widget | — | `test/features/items/item_detail_screen_test.dart` | exact |
| `lib/features/items/models/item_models.dart` (modify) | model | CRUD | self | — |
| `lib/features/items/ui/item_detail_screen.dart` (modify) | screen | request-response | self | — |
| `lib/core/routing/app_router.dart` (modify) | config/routing | request-response | self (L209-212) | — |
| `lib/l10n/app_en.arb` (modify) | l10n | — | self | — |
| `lib/l10n/app_ar.arb` (modify) | l10n | — | self | — |
| `pubspec.yaml` (modify) | config | — | self | — |
| `android/app/src/main/AndroidManifest.xml` (modify) | config | — | self | — |
| `ios/Runner/Info.plist` (modify) | config | — | self | — |

---

## Pattern Assignments

### `lib/features/scanner/data/scanner_controller.dart` (controller, event-driven)

**Analog:** `lib/features/items/data/item_detail_controller.dart`

**Imports pattern** (item_detail_controller.dart lines 1-6):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../models/item_models.dart';
import 'items_repository.dart';
```
Scanner controller mirrors this; substitute `scan_result.dart` and `items_repository.dart`.

**State class pattern** (item_detail_controller.dart lines 13-87):
```dart
class ItemDetailState {
  const ItemDetailState({...});

  const ItemDetailState.initial(String itemId)
    : itemId = itemId,
      status = ItemDetailStatus.initial,
      // all fields initialized inline in const constructor
      ...;

  final String itemId;
  final ItemDetailStatus status;
  final Object? error;

  ItemDetailState copyWith({
    ItemDetailStatus? status,
    Object? error,
    bool clearError = false,
    ...
  }) {
    return ItemDetailState(
      error: clearError ? null : (error ?? this.error),
      ...
    );
  }
}
```
`ScannerState` follows this shape: named `initial` const constructor, `copyWith` with `clearError` bool pattern.

**Provider pattern** (item_detail_controller.dart lines 89-95):
```dart
final itemDetailControllerProvider = StateNotifierProvider.family
    <ItemDetailController, ItemDetailState, String>((ref, itemId) {
      return ItemDetailController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
      )..load();
    });
```
Scanner uses a simple (non-family) `StateNotifierProvider` since it has no per-instance key:
```dart
final scannerControllerProvider =
    StateNotifierProvider<ScannerController, ScannerState>((ref) {
      return ScannerController(repository: ref.read(itemsRepositoryProvider));
    });
```

**Error handling pattern** (item_detail_controller.dart lines 195-215):
```dart
try {
  final detail = await _repository.fetchItem(state.itemId);
  state = state.copyWith(status: ItemDetailStatus.loaded, detail: detail, clearError: true);
} catch (error) {
  if (error is NotFoundException) {
    state = state.copyWith(status: ItemDetailStatus.notFound, ...);
    return;
  }
  state = state.copyWith(status: ItemDetailStatus.failure, error: error);
}
```
Scanner controller uses same try/catch with `NotFoundException` check for "item not found after barcode lookup" → triggers not-found state.

---

### `lib/features/scanner/models/scan_result.dart` (model, transform)

**Analog:** `lib/features/items/models/item_models.dart` (enum + sealed pattern)

**Enum pattern** (item_models.dart lines 311-316):
```dart
enum ItemPathEntryType {
  @JsonValue('location')
  location,
  @JsonValue('item')
  item,
}
```

**Sealed class pattern** — project uses plain Dart classes (no `sealed` keyword, but discriminated via enum). Use plain enum + result classes matching the project style:
```dart
enum ScanResultType { hoomiMatch, barcodeMatch, notFound, unknown }

class ScanResult {
  const ScanResult.hoomiMatch(this.itemId)
      : type = ScanResultType.hoomiMatch,
        rawValue = null;
  const ScanResult.barcodeMatch(this.itemId, this.rawValue)
      : type = ScanResultType.barcodeMatch;
  const ScanResult.notFound(this.rawValue)
      : type = ScanResultType.notFound,
        itemId = null;
  const ScanResult.unknown()
      : type = ScanResultType.unknown,
        itemId = null,
        rawValue = null;

  final ScanResultType type;
  final String? itemId;
  final String? rawValue;
}
```
No `@freezed` needed — this is a pure in-memory discriminated type, not serialized.

---

### `lib/features/scanner/ui/scanner_screen.dart` (screen, StatefulWidget + WidgetsBindingObserver)

**Analog:** `lib/features/items/ui/item_detail_screen.dart` (ConsumerWidget pattern) — but scanner must be `StatefulWidget` due to `MobileScannerController` lifecycle.

**Existing placeholder** (`lib/features/scanner/ui/scanner_screen.dart` lines 1-20):
```dart
import 'package:flutter/material.dart';
import '../../../core/widgets/feature_placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});
  // ... placeholder body
}
```
Replace entirely. Keep same class name `ScannerScreen`, same file path. Switch to `StatefulWidget`.

**Imports to use** (modeled on item_detail_screen.dart lines 1-20 + scanner additions):
```dart
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../data/scanner_controller.dart';
import 'widgets/scan_not_found_sheet.dart';
import 'widgets/scan_overlay.dart';
import 'widgets/torch_button.dart';
import 'widgets/desktop_scanner_fallback.dart';
import 'widgets/camera_permission_view.dart';
```

**StatefulWidget + WidgetsBindingObserver lifecycle** (from RESEARCH.md Pattern 1, verified via Context7):
```dart
class _ScannerScreenState extends State<ScannerScreen>
    with WidgetsBindingObserver {

  final MobileScannerController controller = MobileScannerController(
    autoStart: false,
  );
  StreamSubscription<BarcodeCapture>? _subscription;
  bool _processing = false;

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

**Platform guard pattern** (from RESEARCH.md Pattern 6, verified in payments feature):
```dart
import 'dart:io' show Platform;

bool get _isDesktop =>
    Platform.isLinux || Platform.isMacOS || Platform.isWindows;
```
Check `_isDesktop` **before** instantiating `MobileScannerController` — gate the entire `_MobileScannerView` widget.

**GoRouter navigation** (app_router.dart lines 215-217 pattern):
```dart
// Scan-to-find:
if (!mounted) return;
context.push(AppRoutes.itemDetail(uuid));

// Scan-to-add:
if (!mounted) return;
context.push('/items/new?barcode=${Uri.encodeComponent(rawValue)}');
```

**Snackbar for unknown** (consistent with project):
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(l10n.scanUnknownCode)),
);
```

---

### `lib/features/scanner/ui/widgets/scan_overlay.dart` (widget, LayoutBuilder + scanWindow)

**Analog:** `lib/features/items/ui/widgets/item_photo_gallery.dart` (LayoutBuilder usage)

**ScanWindowOverlay pattern** (RESEARCH.md Pattern 2):
```dart
LayoutBuilder(
  builder: (context, constraints) {
    final scanWindow = Rect.fromCenter(
      center: constraints.biggest.center(Offset.zero),
      width: 280, height: 280,
    );
    return Stack(
      children: [
        MobileScanner(
          controller: controller,
          scanWindow: scanWindow,
          fit: BoxFit.cover,
          onDetect: onDetect,
        ),
        ScanWindowOverlay(
          controller: controller,
          scanWindow: scanWindow,
          borderColor: Colors.white,
          borderWidth: 3.0,
          color: const Color(0xAA000000),
        ),
      ],
    );
  },
)
```

**Widget signature** (follow item widgets pattern — named params, required controller):
```dart
class ScanOverlay extends StatelessWidget {
  const ScanOverlay({
    super.key,
    required this.controller,
    required this.onDetect,
  });

  final MobileScannerController controller;
  final void Function(BarcodeCapture) onDetect;
```

---

### `lib/features/scanner/ui/widgets/torch_button.dart` (widget, ValueListenableBuilder)

**Analog:** No direct analog — new pattern. Use RESEARCH.md Pattern 3.

**ValueListenableBuilder pattern** (RESEARCH.md Pattern 3):
```dart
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

**Widget signature:**
```dart
class TorchButton extends StatelessWidget {
  const TorchButton({super.key, required this.controller});
  final MobileScannerController controller;
```

---

### `lib/features/scanner/ui/widgets/scan_not_found_sheet.dart` (widget/sheet, request-response)

**Analog:** `lib/features/items/ui/widgets/item_attachment_sheet.dart` (exact)

**Bottom sheet structure** (item_attachment_sheet.dart lines 1-82):
```dart
class ItemAttachmentSheet extends StatelessWidget {
  const ItemAttachmentSheet({
    super.key,
    required this.attachments,
    this.onPreview,
    ...
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              IconButton(
                tooltip: l10n.closeAttachments,
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          // content...
        ],
      ),
    );
  }
}
```

**`ScanNotFoundSheet` signature:**
```dart
class ScanNotFoundSheet extends StatelessWidget {
  const ScanNotFoundSheet({
    super.key,
    required this.scannedValue,
    required this.onAddItem,
  });

  final String scannedValue;
  final VoidCallback onAddItem;
```

**How to show it** (from item_detail_screen.dart `showModalBottomSheet` pattern):
```dart
showModalBottomSheet<void>(
  context: context,
  builder: (context) => ScanNotFoundSheet(
    scannedValue: rawValue,
    onAddItem: () {
      Navigator.of(context).pop();
      context.push('/items/new?barcode=${Uri.encodeComponent(rawValue)}');
    },
  ),
);
```

---

### `lib/features/scanner/ui/widgets/desktop_scanner_fallback.dart` (widget, request-response)

**Analog:** `lib/features/items/ui/widgets/items_search_field.dart` (text field widget pattern)

**Widget structure** — plain `StatefulWidget` with a `TextEditingController`:
```dart
class DesktopScannerFallback extends StatefulWidget {
  const DesktopScannerFallback({super.key, required this.onLookup});
  final ValueChanged<String> onLookup;
  ...
}
```
`onLookup` fires the same `_handleBarcode`-equivalent logic in the parent screen.

---

### `lib/features/scanner/ui/widgets/camera_permission_view.dart` (widget, request-response)

**Analog:** `lib/core/widgets/feature_placeholder_view.dart`

**FeaturePlaceholderView usage** (scanner_screen.dart lines 12-18 — current placeholder):
```dart
return FeaturePlaceholderView(
  icon: Icons.qr_code_scanner_outlined,
  title: l10n.scannerPlaceholderTitle,
  body: l10n.scannerPlaceholderBody,
  actionLabel: l10n.comingSoon,
);
```
`CameraPermissionView` uses the same widget or the same layout pattern (`EmptyStateView`) with a "Grant Permission" button wired to `controller.start()` or `openAppSettings()`.

---

### `lib/features/scanner/ui/qr_label/qr_label_sheet.dart` (widget/sheet, request-response)

**Analog:** `lib/features/items/ui/widgets/item_attachment_sheet.dart` (exact)

Sheet structure is identical to `ScanNotFoundSheet` above: `Padding > Column(mainAxisSize: min)` with title row + close button + content.

**Content layout** (from RESEARCH.md Pattern 5 — RepaintBoundary for composite export):
```dart
RepaintBoundary(
  key: _boundaryKey,
  child: Container(
    color: Colors.white,
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        QrImageView(
          data: 'hoomi://item/${widget.itemId}',
          size: 200,
          backgroundColor: Colors.white,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Text(widget.itemName, style: Theme.of(context).textTheme.bodyMedium),
      ],
    ),
  ),
)
```

**Export buttons:**
```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    FilledButton.icon(
      onPressed: _saveToGallery,
      icon: const Icon(Icons.save_alt),
      label: Text(l10n.qrLabelSaveToGallery),
    ),
    OutlinedButton.icon(
      onPressed: _share,
      icon: const Icon(Icons.share),
      label: Text(l10n.qrLabelShare),
    ),
  ],
)
```

**Widget signature:**
```dart
class QrLabelSheet extends StatefulWidget {
  const QrLabelSheet({
    super.key,
    required this.itemId,
    required this.itemName,
  });

  final String itemId;
  final String itemName;
```

---

### `lib/features/scanner/ui/qr_label/qr_label_exporter.dart` (utility, file-I/O)

**Analog:** `lib/features/payments/data/payment_repository.dart` (async service methods pattern)

**Async utility class pattern** (payment_repository.dart lines 22-50):
```dart
class PaymentRepository {
  const PaymentRepository(this._dio);
  final Dio _dio;

  Future<ProductDetailsResponse> loadProducts(Set<String> ids) async {
    final available = await InAppPurchase.instance.isAvailable();
    if (!available) {
      throw const ServerException(message: 'In-app purchases unavailable.');
    }
    return InAppPurchase.instance.queryProductDetails(ids);
  }
}
```

**QrLabelExporter pattern** (RESEARCH.md Patterns 4+5 + gallery/share):
```dart
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class QrLabelExporter {
  const QrLabelExporter();

  Future<void> saveToGallery(GlobalKey boundaryKey) async {
    final bytes = await _captureLabel(boundaryKey);
    await Gal.putImageBytes(bytes);
  }

  Future<void> share(GlobalKey boundaryKey, String itemName) async {
    final bytes = await _captureLabel(boundaryKey);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/hoomi-label-$itemName.png');
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        title: 'Hoomi QR Label: $itemName',
      ),
    );
  }

  Future<Uint8List> _captureLabel(GlobalKey key) async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }
}
```

---

### `test/features/scanner/ui/scanner_screen_test.dart` (widget test)

**Analog:** `test/features/items/item_detail_screen_test.dart` (exact)

**Test scaffolding pattern** (item_detail_screen_test.dart lines 1-80):
```dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

// 1. Fake repository subclass to stub network
class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

// 2. Test controller that accepts pre-set state (no async load)
class _TestItemDetailController extends ItemDetailController {
  _TestItemDetailController({required this.initialState})
    : super(itemId: initialState.itemId, repository: _FakeItemsRepository()) {
    state = initialState;
  }
  final ItemDetailState initialState;

  @override Future<void> load() async {}
  @override Future<void> refresh() async {}
  @override Future<void> retry() async {}
}

// 3. pumpWidget helper
Future<void> pumpDetail(WidgetTester tester, {required ItemDetailState state, Size size = const Size(390, 844)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final controller = _TestItemDetailController(initialState: state);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        itemDetailControllerProvider(state.itemId).overrideWith((ref) => controller),
      ],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ItemDetailScreen(itemId: 'item-1'),
      ),
    ),
  );
}
```

Apply same pattern to `scanner_screen_test.dart`:
- `_FakeScannerController` overrides `StateNotifier` with preset state
- `pumpScanner()` helper wraps in `ProviderScope` + `MaterialApp` with l10n
- Mock `MobileScannerController` via constructor injection or platform stub

---

### `test/features/scanner/data/scanner_controller_test.dart` (unit test)

**Analog:** `test/features/items/item_detail_controller_test.dart` (exact)

**Mock + setUp pattern** (item_detail_controller_test.dart lines 1-46):
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late ItemDetailController controller;

  setUpAll(() {
    registerFallbackValue(/* model instances */);
  });

  setUp(() {
    repository = _MockItemsRepository();
    controller = ItemDetailController(itemId: 'item-1', repository: repository);
  });

  test('load fetches item ...', () async {
    when(() => repository.fetchItem('item-1')).thenAnswer((_) async => detail);
    await controller.load();
    expect(controller.state.status, ItemDetailStatus.loaded);
  });

  test('typed not found becomes notFound state', () async {
    when(() => repository.fetchItem('item-1'))
        .thenThrow(const NotFoundException(message: 'missing'));
    ...
  });
}
```

---

### `test/features/scanner/data/qr_label_exporter_test.dart` (unit test)

**Analog:** `test/features/items/item_form_controller_test.dart` (unit test structure)

**Pattern:**
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/scanner/ui/qr_label/qr_label_exporter.dart';

void main() {
  test('QrPainter.toImageData returns non-null PNG bytes', () async {
    // Use QrPainter directly (no widget needed)
    ...
    expect(bytes, isNotNull);
    expect(bytes!.lengthInBytes, greaterThan(0));
  });
}
```

---

### `test/features/scanner/ui/qr_label_sheet_test.dart` (widget test)

**Analog:** `test/features/items/item_detail_screen_test.dart` (same pumpWidget + l10n scaffold)

---

## Modified Files — What to Change

### `lib/features/items/models/item_models.dart`

**Where to add** — append `String? barcode` to three models. Follow the existing nullable field pattern:

In `ItemSummary` (after `warrantyExpires`, before `}) = _ItemSummary`):
```dart
String? barcode,
```

In `ItemDetail` (after `soldNotes`, before `}) = _ItemDetail`):
```dart
String? barcode,
```

In `ItemCreateRequest` (after `skipDuplicateCheck`, before `}) = _ItemCreateRequest`):
```dart
@JsonKey(includeIfNull: false) String? barcode,
```

In `ItemUpdateRequest` (after existing fields, before `}) = _ItemUpdateRequest`):
```dart
@Default('') String barcode,
```

**Codegen required after changes:**
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

### `lib/features/items/ui/item_detail_screen.dart`

**Where to add** — add "Generate QR Label" button alongside existing action buttons. Current action region is in `ItemDetailHeader` widget. Add to the actions section or as a `FilledButton` below the header:

```dart
FilledButton.icon(
  onPressed: () => showModalBottomSheet<void>(
    context: context,
    builder: (_) => QrLabelSheet(
      itemId: detail.id,
      itemName: detail.name,
    ),
  ),
  icon: const Icon(Icons.qr_code),
  label: Text(l10n.generateQrLabel),
),
```

---

### `lib/core/routing/app_router.dart`

**Current** (lines 209-212):
```dart
GoRoute(
  path: 'new',
  builder: (context, state) =>
      const ItemFormScreen(args: ItemFormArgs.create()),
),
```

**Updated** (read `barcode` query param):
```dart
GoRoute(
  path: 'new',
  builder: (context, state) => ItemFormScreen(
    args: ItemFormArgs.create(
      initialBarcode: state.uri.queryParameters['barcode'],
    ),
  ),
),
```

The `from` redirect param pattern (line 48) shows `state.uri.queryParameters['from']` — identical approach.

---

### `lib/l10n/app_en.arb` / `lib/l10n/app_ar.arb`

Keys to add (follow existing `camelCase` key convention):
```json
"scanTitle": "Scan",
"scanUnknownCode": "Unknown code — not a Hoomi item",
"scanNotFoundTitle": "Item not found",
"scanNotFoundBody": "No item matched this code.",
"scanAddItemButton": "Add Item",
"generateQrLabel": "Generate QR Label",
"qrLabelTitle": "QR Label",
"qrLabelSaveToGallery": "Save to Gallery",
"qrLabelShare": "Share"
```

---

### `pubspec.yaml`

Add under `dependencies:`:
```yaml
gal: ^2.3.2
share_plus: ^10.1.4
```

---

### `android/app/src/main/AndroidManifest.xml`

Add before `<application>` tag:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"
                 android:maxSdkVersion="29" />
```

---

### `ios/Runner/Info.plist`

Add (neither key currently present — verified):
```xml
<key>NSCameraUsageDescription</key>
<string>Hoomi uses your camera to scan barcodes and QR codes.</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Hoomi saves QR label images to your photo library.</string>
```

---

## Shared Patterns

### StateNotifier + State class structure
**Source:** `lib/features/items/data/item_detail_controller.dart` lines 13-95
**Apply to:** `scanner_controller.dart`
- State class with named `const XState.initial(...)` constructor
- All optional fields nullable with `= null` default
- `copyWith` with `clearX = false` bool parameters for nullable fields
- Provider with `..load()` or `..init()` call on construction

### Bottom sheet widget structure
**Source:** `lib/features/items/ui/widgets/item_attachment_sheet.dart` lines 1-82
**Apply to:** `scan_not_found_sheet.dart`, `qr_label_sheet.dart`
```dart
Padding(
  padding: const EdgeInsets.all(HoomiSpacing.md),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(children: [Text(title, ...), Spacer(), CloseButton(...)]),
      const SizedBox(height: HoomiSpacing.md),
      // content
    ],
  ),
)
```

### GoRouter navigation from screen
**Source:** `lib/features/items/ui/item_detail_screen.dart` lines 88-91
**Apply to:** `scanner_screen.dart`
```dart
context.go(AppRoutes.itemEdit(itemId));   // replace with:
context.push('/items/${uuid}');           // scan-to-find
context.push('/items/new?barcode=...');   // scan-to-add
```
Always check `if (!mounted) return;` before `context.push()` in async handlers.

### Freezed nullable field addition
**Source:** `lib/features/items/models/item_models.dart` lines 32-62 (`ItemSummary`)
**Apply to:** All four model additions in `item_models.dart`
- Nullable without default: `String? barcode,`
- Nullable excluded from JSON when null: `@JsonKey(includeIfNull: false) String? barcode,`
- Non-nullable with empty default for update requests: `@Default('') String barcode,`

### Widget test scaffold
**Source:** `test/features/items/item_detail_screen_test.dart` lines 1-80
**Apply to:** `scanner_screen_test.dart`, `qr_label_sheet_test.dart`
- Fake repository subclass (constructor takes `Dio()`)
- Test controller subclass that sets `state` directly, overrides async methods to no-op
- `pumpWidget` helper with `tester.view.physicalSize` + `addTearDown`
- `ProviderScope(overrides: [...])` wrapping `MaterialApp` with l10n delegates

### Unit test mock structure
**Source:** `test/features/items/item_detail_controller_test.dart` lines 1-46
**Apply to:** `scanner_controller_test.dart`
- `class _MockXRepository extends Mock implements XRepository {}`
- `setUpAll` registers fallback values for all model types used in `any()`
- `setUp` creates fresh mock + controller instances
- `when(() => repo.method(arg)).thenAnswer((_) async => value)`

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `lib/features/scanner/ui/widgets/torch_button.dart` | widget | event-driven | No `ValueListenableBuilder<MobileScannerState>` pattern exists in codebase; use RESEARCH.md Pattern 3 verbatim |
| `lib/features/scanner/ui/widgets/scan_overlay.dart` | widget | event-driven | No `LayoutBuilder + MobileScanner + ScanWindowOverlay` stack exists; use RESEARCH.md Pattern 2 verbatim |

---

## Metadata

**Analog search scope:** `lib/features/`, `test/features/`, `lib/core/`
**Files scanned:** 18 source files read
**Pattern extraction date:** 2026-05-14
