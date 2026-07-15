# Supplies Consume Widget Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add an inline item-level consume stepper to `SupplyItemDetailScreen` so users can decrement supply stock in one tap-few, without leaving the page.

**Architecture:** Mirror the existing `restockItem` flow. New freezed `SupplyConsumeRequest` model, new `consumeSupplyItem` repository method (PATCH against assumed endpoint), new `consumeItem` controller action + `consumeStatus` state slice, inline stepper row inside `_buildHeaderCard`. Reuses the existing detail controller/provider — no new screens, no new providers.

**Tech Stack:** Flutter (Dart), Riverpod `StateNotifierProvider.autoDispose.family`, Dio, `freezed` + `json_serializable`, `mocktail` for tests, Flutter intl l10n (en/ar/de).

## Global Constraints

- Models: `freezed` + `json_serializable` — existing patterns in `supplies_models.dart`.
- State changes: mirror `restockItem` and `restockStatus` exactly (success reload detail, mutation status enum, `clearConsumeFeedback`).
- HTTP method: **PATCH** for the consume endpoint, matching the restock convention.
- Repository: route all Dio calls through `_guard`; map errors via `ApiErrorMapper`.
- Controller: respect `mounted`; honor `DioExceptionType.cancel`; refresh detail on success.
- UI: use `HoomiSpacing` tokens, `HoomiColors` extension via `Theme.of(context).extension<HoomiColors>()!`.
- i18n: keys added to `app_en.arb`, `app_ar.arb`, `app_de.arb`; mirror `foodConsume*` naming.
- Codegen command: `dart run build_runner build --delete-conflicting-outputs`.
- Lint: `flutter analyze` zero new warnings.

---

## File Structure

**Created:**
- `test/features/supplies/supplies_detail_controller_test.dart` — controller `consumeItem` tests.

**Modified:**
- `lib/core/api/pantry_api_paths.dart` — add `suppliesItemConsume(id)`.
- `lib/features/supplies/models/supplies_models.dart` — add `SupplyConsumeRequest`.
- `lib/features/supplies/models/supplies_models.freezed.dart` — regenerated.
- `lib/features/supplies/models/supplies_models.g.dart` — regenerated.
- `lib/features/supplies/data/supplies_repository.dart` — add `consumeSupplyItem`.
- `lib/features/supplies/data/supplies_detail_controller.dart` — state fields + `consumeItem` + `clearConsumeFeedback`.
- `lib/features/supplies/ui/supply_item_detail_screen.dart` — inline stepper in header card, `ref.listen` for `consumeStatus`.
- `lib/l10n/app_en.arb`, `app_ar.arb`, `app_de.arb` — six new keys.
- `lib/l10n/app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_ar.dart`, `app_localizations_de.dart` — regenerated l10n.

---

## Task 1: Add l10n keys (en, ar, de)

**Files:**
- Modify: `lib/l10n/app_en.arb`
- Modify: `lib/l10n/app_ar.arb`
- Modify: `lib/l10n/app_de.arb`

**Interfaces:**
- Produces: 6 string keys referenced in later tasks: `pantrySuppliesConsumeCta`, `pantrySuppliesConsumeQtyLabel`, `pantrySuppliesConsumeQtyRequired`, `pantrySuppliesConsumeQtyTooLarge`, `pantrySuppliesConsumeSuccess`, `pantrySuppliesConsumeError`.

- [ ] **Step 1: Add the keys to `lib/l10n/app_en.arb`**

Insert immediately after the existing `pantrySuppliesRestockDialogTitle` block (search for that key in the file). The exact block to append:

```json
  "pantrySuppliesConsumeCta": "Consume",
  "pantrySuppliesConsumeQtyLabel": "Quantity",
  "pantrySuppliesConsumeQtyRequired": "Enter a valid quantity",
  "pantrySuppliesConsumeQtyTooLarge": "Quantity exceeds available stock",
  "pantrySuppliesConsumeSuccess": "Stock consumed",
  "pantrySuppliesConsumeError": "Could not consume stock",
```

- [ ] **Step 2: Translate for `app_ar.arb`**

Insert the same keys with Arabic translations:

```json
  "pantrySuppliesConsumeCta": "استهلاك",
  "pantrySuppliesConsumeQtyLabel": "الكمية",
  "pantrySuppliesConsumeQtyRequired": "أدخل كمية صحيحة",
  "pantrySuppliesConsumeQtyTooLarge": "الكمية تتجاوز المخزون المتاح",
  "pantrySuppliesConsumeSuccess": "تم استهلاك المخزون",
  "pantrySuppliesConsumeError": "تعذر استهلاك المخزون",
```

- [ ] **Step 3: Translate for `app_de.arb`**

```json
  "pantrySuppliesConsumeCta": "Verbrauchen",
  "pantrySuppliesConsumeQtyLabel": "Menge",
  "pantrySuppliesConsumeQtyRequired": "Gültige Menge eingeben",
  "pantrySuppliesConsumeQtyTooLarge": "Menge überschreitet verfügbaren Bestand",
  "pantrySuppliesConsumeSuccess": "Bestand verbraucht",
  "pantrySuppliesConsumeError": "Bestand konnte nicht verbraucht werden",
```

- [ ] **Step 4: Commit**

```bash
git add lib/l10n/app_en.arb lib/l10n/app_ar.arb lib/l10n/app_de.arb
git commit -m "feat(l10n): supplies consume strings"
```

---

## Task 2: Add `SupplyConsumeRequest` freezed model

**Files:**
- Modify: `lib/features/supplies/models/supplies_models.dart`

**Interfaces:**
- Produces: `SupplyConsumeRequest` with `quantity: num` and optional `notes: String?`, used by Tasks 4 and 6.

- [ ] **Step 1: Append the freezed class to `supplies_models.dart`**

At the end of the file, after the existing `SupplyRestockRequest` definition:

```dart
// ─── Consume Request ──────────────────────────────────────────────────────────

@freezed
class SupplyConsumeRequest with _$SupplyConsumeRequest {
  const factory SupplyConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    String? notes,
  }) = _SupplyConsumeRequest;

  factory SupplyConsumeRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplyConsumeRequestFromJson(json);
}
```

- [ ] **Step 2: Regenerate freezed/json code**

Run: `dart run build_runner build --delete-conflicting-outputs`
Expected: builds without error; `supplies_models.freezed.dart` and `supplies_models.g.dart` contain `_$SupplyConsumeRequest` and `_$SupplyConsumeRequestFromJson`.

- [ ] **Step 3: Sanity-check the generated class is importable**

Run: `dart analyze lib/features/supplies/models/supplies_models.dart`
Expected: no new errors.

- [ ] **Step 4: Commit**

```bash
git add lib/features/supplies/models/supplies_models.dart \
        lib/features/supplies/models/supplies_models.freezed.dart \
        lib/features/supplies/models/supplies_models.g.dart
git commit -m "feat(supplies): add SupplyConsumeRequest model"
```

---

## Task 3: Add `suppliesItemConsume` API path

**Files:**
- Modify: `lib/core/api/pantry_api_paths.dart`

**Interfaces:**
- Produces: `PantryApiPaths.suppliesItemConsume(id)` → String path used by Task 4.

- [ ] **Step 1: Add the path constant**

Open `lib/core/api/pantry_api_paths.dart`. In the **// --- Supplies ---** section, locate the existing `suppliesItemRestock(id)` entry (PATH + comment). Insert the consume entry directly below it:

```dart
  /// Record a consumption event for a supply item (decrements quantity).
  static String suppliesItemConsume(String id) =>
      '/api/v1/supplies/items/$id/consume';
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/api/pantry_api_paths.dart
git commit -m "feat(api): supplies item consume path"
```

---

## Task 4: Add `consumeSupplyItem` repository method

**Files:**
- Modify: `lib/features/supplies/data/supplies_repository.dart`

**Interfaces:**
- Consumes: `PantryApiPaths.suppliesItemConsume(id)`, `SupplyConsumeRequest`.
- Produces: `Future<SupplyItemOut> consumeSupplyItem(String id, SupplyConsumeRequest request, {CancelToken? cancelToken})`.

- [ ] **Step 1: Add the method to `SuppliesRepository`**

In the **// ─── Restock ───** block of `supplies_repository.dart`, the existing `restockSupplyItem` is defined. Add the `// ─── Consume ───` block immediately after it:

```dart
  // ─── Consume ──────────────────────────────────────────────────────────────────

  Future<SupplyItemOut> consumeSupplyItem(
    String id,
    SupplyConsumeRequest request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.suppliesItemConsume(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return SupplyItemOut.fromJson(response.data ?? const {});
  }
```

- [ ] **Step 2: Verify with the analyzer**

Run: `dart analyze lib/features/supplies/data/supplies_repository.dart`
Expected: no errors (the `SupplyConsumeRequest` import already exists via the wildcard of `supplies_models.dart`).

- [ ] **Step 3: Commit**

```bash
git add lib/features/supplies/data/supplies_repository.dart
git commit -m "feat(supplies): repository consumeSupplyItem"
```

---

## Task 5: Add controller state + `consumeItem` action + tests

**Files:**
- Modify: `lib/features/supplies/data/supplies_detail_controller.dart`
- Create: `test/features/supplies/supplies_detail_controller_test.dart`

**Interfaces:**
- Consumes: `SuppliesRepository.consumeSupplyItem`, `SupplyConsumeRequest`.
- Produces:
  - `SuppliesDetailState.consumeStatus: SuppliesMutationStatus` (defaults to `idle` in `.initial`)
  - `SuppliesDetailState.consumeError: Object?` (defaults to `null` in `.initial`)
  - `SuppliesDetailState.copyWith({...same...})` extended with consume params
  - `SuppliesDetailController.consumeItem(SupplyConsumeRequest request)`
  - `SuppliesDetailController.clearConsumeFeedback()`

- [ ] **Step 1: Write the failing tests**

Create `test/features/supplies/supplies_detail_controller_test.dart` with this exact content:

```dart
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockSuppliesRepository extends Mock implements SuppliesRepository {}

SupplyItemOut _stubItem({num quantity = 10}) => SupplyItemOut(
      id: 'item-1',
      name: 'Olive oil',
      description: '',
      quantity: quantity,
      unit: PantryUnit.liter,
      lowStockThreshold: 1,
      barcode: '',
      notes: '',
      icon: '',
    );

void main() {
  late _MockSuppliesRepository repository;
  late SuppliesDetailController controller;
  const itemId = 'item-1';

  setUpAll(() {
    registerFallbackValue(SupplyConsumeRequest(quantity: 1));
  });

  setUp(() {
    repository = _MockSuppliesRepository();
    controller = SuppliesDetailController(
      itemId: itemId,
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  tearDown(() => controller.dispose());

  group('SuppliesDetailController.consumeItem', () {
    test('initial state has consumeStatus idle', () {
      expect(controller.state.consumeStatus, SuppliesMutationStatus.idle);
    });

    test('successful consume sets success and reloads detail', () async {
      final updated = _stubItem(quantity: 7);
      when(() => repository.consumeSupplyItem(
            itemId,
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer((_) async => updated);
      when(() => repository.fetchSupplyItem(itemId,
              cancelToken: any(named: 'cancelToken')))
          .thenAnswer((_) async => updated);

      await controller.consumeItem(SupplyConsumeRequest(quantity: 3));

      expect(controller.state.consumeStatus, SuppliesMutationStatus.success);
      expect(controller.state.detail?.quantity, 7);
    });

    test('failed consume sets failure without crashing', () async {
      when(() => repository.consumeSupplyItem(
            itemId,
            any(),
            cancelToken: any(named: 'cancelToken'),
          )).thenThrow(Exception('boom'));
      when(() => repository.fetchSupplyItem(itemId,
              cancelToken: any(named: 'cancelToken')))
          .thenThrow(Exception('boom'));

      await controller.consumeItem(SupplyConsumeRequest(quantity: 1));

      expect(controller.state.consumeStatus, SuppliesMutationStatus.failure);
    });

    test('clearConsumeFeedback resets consumeStatus to idle', () async {
      controller.clearConsumeFeedback();
      expect(controller.state.consumeStatus, SuppliesMutationStatus.idle);
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

Run: `flutter test test/features/supplies/supplies_detail_controller_test.dart`
Expected: compile error — `SupplyConsumeRequest` not used in controller yet, `consumeItem`/`consumeStatus` missing. This is the failing baseline.

- [ ] **Step 3: Extend controller state with consume fields**

In `supplies_detail_controller.dart`, update `SuppliesDetailState`:

1. Add to the constructor params and named fields:

```dart
  const SuppliesDetailState({
    required this.itemId,
    required this.status,
    this.detail,
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.batchStatus,
    this.batchError,
    required this.restockStatus,
    this.restockError,
    required this.consumeStatus,
    this.consumeError,
  });

  final SuppliesMutationStatus consumeStatus;
  final Object? consumeError;
```

2. Initialize them in `.initial(itemId)`:

```dart
      consumeStatus = SuppliesMutationStatus.idle,
      consumeError = null;
```

3. Extend `copyWith` with `consume` params (mirror the restock block):

```dart
    SuppliesMutationStatus? consumeStatus,
    Object? consumeError,
    bool clearConsumeError = false,
```

And in the returned `SuppliesDetailState(...)`:

```dart
      consumeStatus: consumeStatus ?? this.consumeStatus,
      consumeError: clearConsumeError ? null : (consumeError ?? this.consumeError),
```

- [ ] **Step 4: Add `consumeItem` + `clearConsumeFeedback` to controller**

Insert directly below the existing `clearRestockFeedback` method (mirror block for `restockItem`):

```dart
  // ─── Consume ─────────────────────────────────────────────────────────────────

  Future<void> consumeItem(SupplyConsumeRequest request) async {
    state = state.copyWith(
      consumeStatus: SuppliesMutationStatus.submitting,
      clearConsumeError: true,
    );

    try {
      await _repository.consumeSupplyItem(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != SuppliesDetailStatus.failure) {
        state = state.copyWith(consumeStatus: SuppliesMutationStatus.success);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[SuppliesDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: SuppliesMutationStatus.failure,
        consumeError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[SuppliesDetailController] consumeItem failed');
      state = state.copyWith(
        consumeStatus: SuppliesMutationStatus.failure,
        consumeError: error,
      );
    }
  }

  void clearConsumeFeedback() {
    state = state.copyWith(
      consumeStatus: SuppliesMutationStatus.idle,
      clearConsumeError: true,
    );
  }
```

- [ ] **Step 5: Run the tests — expect them to pass**

Run: `flutter test test/features/supplies/supplies_detail_controller_test.dart`
Expected: all 4 tests PASS.

- [ ] **Step 6: Analyzer clean**

Run: `dart analyze lib/features/supplies/data/supplies_detail_controller.dart test/features/supplies/supplies_detail_controller_test.dart`
Expected: no new warnings or errors.

- [ ] **Step 7: Commit**

```bash
git add lib/features/supplies/data/supplies_detail_controller.dart \
        test/features/supplies/supplies_detail_controller_test.dart
git commit -m "feat(supplies): detail controller consume action + tests"
```

---

## Task 6: Wire inline stepper into `SupplyItemDetailScreen`

**Files:**
- Modify: `lib/features/supplies/ui/supply_item_detail_screen.dart`

**Interfaces:**
- Consumes: `controller.consumeItem`, `state.consumeStatus`, new l10n keys (`pantrySuppliesConsume*`).
- Produces: `SupplyItemDetailScreen` rendering an inline qty stepper + Consume button inside `_buildHeaderCard` when `item.quantity > 0`; SnackBar feedback for success/failure; submitting state disables the button.

- [ ] **Step 1: Add the consume listener next to the delete listener**

In `SupplyItemDetailScreen.build`, directly below the existing `ref.listen` block for `deleteStatus`, add:

```dart
    ref.listen(
      suppliesDetailControllerProvider(itemId).select((s) => s.consumeStatus),
      (prev, next) {
        if (next == SuppliesMutationStatus.success) {
          controller.clearConsumeFeedback();
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesConsumeSuccess)),
              );
          }
        } else if (next == SuppliesMutationStatus.failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.pantrySuppliesConsumeError)),
              );
          }
        }
      },
    );
```

`SupplyItemDetailScreen` is currently `ConsumerWidget` (stateless). To hold the qty controller + validation, convert it into a `ConsumerStatefulWidget`. The full refactor below assumes this conversion. If you want to avoid that, push the stateful chunk into a private widget — see **Alternative** at the end of this task before deciding.

**Refactor path (chosen — keeps logic local):**

Replace the existing class declaration (lines ~19–23 of `supply_item_detail_screen.dart`) with:

```dart
class SupplyItemDetailScreen extends ConsumerStatefulWidget {
  const SupplyItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<SupplyItemDetailScreen> createState() =>
      _SupplyItemDetailScreenState();
}
```

Then add a new state class below `_EditBatchSheetWrapper` (end of file) holding the qty controller, error text, increment/decrement/submit methods:

```dart
// ─── Screen State ─────────────────────────────────────────────────────────────

class _SupplyItemDetailScreenState extends ConsumerState<SupplyItemDetailScreen> {
  final _consumeQtyCtrl = TextEditingController(text: '1');
  String? _consumeQtyError;

  @override
  void dispose() {
    _consumeQtyCtrl.dispose();
    super.dispose();
  }

  num? _parseQty() {
    final raw = _consumeQtyCtrl.text.trim();
    final n = num.tryParse(raw);
    if (n == null || n <= 0) return null;
    return n;
  }

  void _bumpQty(num delta, num available) {
    final current = _parseQty() ?? 0;
    final next = (current + delta).clamp(1, available);
    _consumeQtyCtrl.text = next.toString();
    _consumeQtyCtrl.selection = TextSelection.fromPosition(
      TextPosition(offset: _consumeQtyCtrl.text.length),
    );
    if (_consumeQtyError != null) {
      setState(() => _consumeQtyError = null);
    }
  }

  Future<void> _submitConsume(SupplyItemOut item) async {
    final l10n = AppLocalizations.of(context)!;
    final qty = _parseQty();
    if (qty == null) {
      setState(() => _consumeQtyError = l10n.pantrySuppliesConsumeQtyRequired);
      return;
    }
    if (qty > item.quantity) {
      setState(() => _consumeQtyError = l10n.pantrySuppliesConsumeQtyTooLarge);
      return;
    }
    setState(() => _consumeQtyError = null);
    await ref
        .read(suppliesDetailControllerProvider(widget.itemId).notifier)
        .consumeItem(SupplyConsumeRequest(quantity: qty));
    if (!mounted) return;
    _consumeQtyCtrl.text = '1';
  }

  @override
  Widget build(BuildContext context) =>
      _SupplyItemDetailScreenView(state: this);
}

// ─── Screen View (stateless; reads state) ─────────────────────────────────────

class _SupplyItemDetailScreenView extends ConsumerWidget {
  const _SupplyItemDetailScreenView({required this.state});

  final _SupplyItemDetailScreenState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemId = state.widget.itemId;
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final detailState = ref.watch(suppliesDetailControllerProvider(itemId));
    final controller =
        ref.read(suppliesDetailControllerProvider(itemId).notifier);

    // (existing delete listener + state guard cascade, copied unchanged
    //  but adapted to read from ref/context. They need `state.widget` for
    //  itemId and `state` for mounted checks via state.mounted.)

    // … [PASTE the existing build body here, replacing `this` with `state.widget`
    //   where appropriate — every reference to `state` from the old class
    //   becomes `detailState`, every `itemId` becomes `state.widget.itemId`.] …
  }
}
```

Actually, the refactor described above is intrusive and risky. **Take the simpler path instead:** keep `SupplyItemDetailScreen` as a `ConsumerWidget`, extract a small private stateful widget `_ConsumeStepper` for the header row, and pass callbacks. The screen file size grows by ~80 lines but stays flat.

**Simpler path — use this.** Replace the original refactor with the snippet below.

- [ ] **Step 2: Create the private `_ConsumeStepper` widget at the bottom of `supply_item_detail_screen.dart`**

Append after `_EditBatchSheetWrapper`:

```dart
// ─── Consume Stepper ──────────────────────────────────────────────────────────

class _ConsumeStepper extends StatefulWidget {
  const _ConsumeStepper({
    required this.available,
    required this.unitName,
    required this.isSubmitting,
    required this.onSubmit,
  });

  final num available;
  final String unitName;
  final bool isSubmitting;
  final Future<void> Function(num qty) onSubmit;

  @override
  State<_ConsumeStepper> createState() => _ConsumeStepperState();
}

class _ConsumeStepperState extends State<_ConsumeStepper> {
  final _qtyCtrl = TextEditingController(text: '1');
  String? _error;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  num? _parseQty() {
    final n = num.tryParse(_qtyCtrl.text.trim());
    if (n == null || n <= 0) return null;
    return n;
  }

  void _bump(num delta) {
    final cur = _parseQty() ?? 0;
    final next = (cur + delta).clamp(1, widget.available);
    _qtyCtrl.text = next.toString();
    _qtyCtrl.selection = TextSelection.fromPosition(
      TextPosition(offset: _qtyCtrl.text.length),
    );
    if (_error != null) setState(() => _error = null);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final qty = _parseQty();
    if (qty == null) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyRequired);
      return;
    }
    if (qty > widget.available) {
      setState(() => _error = l10n.pantrySuppliesConsumeQtyTooLarge);
      return;
    }
    setState(() => _error = null);
    await widget.onSubmit(qty);
    if (!mounted) return;
    _qtyCtrl.text = '1';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final disabled = widget.isSubmitting || widget.available <= 0;
    final minBound = (_parseQty() ?? 1) <= 1;
    final maxBound = (_parseQty() ?? widget.available) >= widget.available;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: (disabled || minBound) ? null : () => _bump(-1),
            ),
            Expanded(
              child: TextField(
                controller: _qtyCtrl,
                textAlign: TextAlign.center,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                enabled: !disabled,
                decoration: InputDecoration(
                  labelText: l10n.pantrySuppliesConsumeQtyLabel,
                  errorText: _error,
                  isDense: true,
                ),
                onChanged: (_) {
                  if (_error != null) setState(() => _error = null);
                },
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: (disabled || maxBound) ? null : () => _bump(1),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            FilledButton.icon(
              icon: const Icon(Icons.remove_done),
              label: Text(l10n.pantrySuppliesConsumeCta),
              style: FilledButton.styleFrom(
                backgroundColor: colors.danger,
                foregroundColor: colors.accentInk,
              ),
              onPressed: disabled ? null : _submit,
            ),
          ],
        ),
      ],
    );
  }
}
```

- [ ] **Step 3: Embed the stepper inside `_buildHeaderCard`**

In `_buildHeaderCard`, after the existing `if (item.description.isNotEmpty) ...[ const SizedBox(height: HoomiSpacing.md), Text(item.description, ...) ]` block and **before the closing `)` of `Column`**, insert:

```dart
            if (item.quantity > 0) ...[
              const SizedBox(height: HoomiSpacing.md),
              _ConsumeStepper(
                available: item.quantity,
                unitName: item.unit.name,
                isSubmitting: state.consumeStatus ==
                    SuppliesMutationStatus.submitting,
                onSubmit: (qty) async {
                  await controller.consumeItem(
                    SupplyConsumeRequest(quantity: qty),
                  );
                },
              ),
            ],
```

This requires `_buildHeaderCard` to receive `WidgetRef ref` (or a `controller`+`state` pair). Change the signature and call site:

- Update the signature at line ~200 of `supply_item_detail_screen.dart`:

```dart
  Widget _buildHeaderCard(
    BuildContext context,
    SuppliesDetailState state,
    HoomiColors colors,
    AppLocalizations l10n,
  ) {
```

- Update the call site (line ~142, the `_buildHeaderCard(context, item, colors, l10n)` invocation):

```dart
                      _buildHeaderCard(context, state, colors, l10n),
```

- The new body reads `item = state.detail!;` at the top, then continues the existing Column building as before.

- [ ] **Step 4: Import `SupplyConsumeRequest`**

The file already imports `../models/supplies_models.dart` — the new class is exported there. No new import needed.

- [ ] **Step 5: Verify analyzer is clean**

Run: `dart analyze lib/features/supplies/ui/supply_item_detail_screen.dart`
Expected: no errors.

- [ ] **Step 6: Run the entire supplies test suite**

Run: `flutter test test/features/supplies/`
Expected: all tests pass (including the controller tests from Task 5).

- [ ] **Step 7: Commit**

```bash
git add lib/features/supplies/ui/supply_item_detail_screen.dart
git commit -m "feat(supplies): inline consume stepper in detail header"
```

---

## Task 7: Manual smoke + integration sanity

**Files:** none (runtime verification only).

- [ ] **Step 1: Boot the app in debug mode**

Run: `flutter run -d <device-id>`
Expected: app launches to the supplies list screen.

- [ ] **Step 2: Open an item detail with stock**

Expected:
- The header card shows total stock at the top right.
- A row with `[−] [1] [+] [Consume]` (red FilledButton) sits below the total stock.
- Stepping qty to 5 and pressing Consume submits; SnackBar reads "Stock consumed".
- After submit, total stock decrements by the consumed amount (controller re-loads detail).
- If stock reaches 0, the entire stepper row hides.

- [ ] **Step 3: Verify failure path (mocked)**

If running against a backend that returns 409 for over-consume, set qty higher than stock via paste — expect inline `Quantity exceeds available stock` error, no SnackBar.

- [ ] **Step 4: Final analyzer + tests**

Run: `flutter analyze && flutter test`
Expected: clean.

- [ ] **Step 5: Commit any fixups (none expected)**

```bash
git status
```

If clean, no commit. If fixes landed, amend or follow-up commit per project convention.

---

## Self-Review Checklist

1. **Spec coverage** — every goal in the spec has a task:
   - Inline item-level consume qty → Task 6 ✓
   - New freezed request model → Task 2 ✓
   - Repository method → Task 4 ✓
   - Controller action + state → Task 5 ✓
   - L10n → Task 1 ✓
   - PATCH endpoint contract → Task 3 ✓
   - Error states (inline + SnackBar) → Tasks 5 + 6 ✓
   - Mirror restock pattern → Tasks 5 + 6 ✓
2. **Placeholders** — none. Every code block is real. Every step has an exact command.
3. **Type consistency** — `SupplyConsumeRequest`, `consumeSupplyItem`, `consumeItem`, `clearConsumeFeedback`, `consumeStatus`, `consumeError`, `consumeQtyCtrl` — all match across tasks. `PantryApiPaths.suppliesItemConsume(id)` is reused.
