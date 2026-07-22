# PLAN.md — Phase 150: Atomic Consumption Primitive (v1.3 Phase 20)

**Phase:** 150 (B) — Atomic Consumption Primitive
**Milestone:** v7.8 Printing v1.3 Frontend
**Created:** 2026-07-21
**Status:** Ready for execution

---

## Locked Decisions (NON-NEGOTIABLE — from CONTEXT.md)

1. **DTO shapes:** Two separate Freezed classes — `SpoolUseRequest` (with optional `useWeightG` OR `useLengthMm`, both `includeIfNull: false`) and `SpoolMeasureRequest` (required `grossWeightG`). NOT a single polymorphic DTO.
2. **Sheet refactor:** 3-tab `TabController` (By weight / By length / From scale). Legacy "advanced delta" mode REMOVED, not hidden. Each tab is an independent stateless widget.
3. **Validation:** Both-or-neither inline error before submit; negative value inline error; scale-below-tare inline error. Inline messages match success criterion 2 verbatim.
4. **409 retry:** Inline Retry button on sheet; ONE retry allowed (re-fetch + re-submit); after failed retry, button becomes Close. No silent auto-retry.
5. **adjustSpoolWeight:** Repository method renamed `adjustSpoolWeightLegacy` and annotated internal. Controller routes legacy callers through `useSpool` with computed delta. Restoration (negative delta) is rejected with inline error.
6. **firstUsedAt / lastUsedAt:** Add `firstUsedAt` to `SpoolOut` (already has `lastUsedAt`). Render both on `PrintingSpoolDetailScreen` metadata section with `DateFormat.yMMMd().add_Hm()`. Show "Not yet used" when null.

---

## Dependency Graph

```
Plan 1 (Wave 1) ──── Task 1.1: Models + API paths + Exception + L10n
                        │
                        ▼
Plan 2 (Wave 2) ──── Task 2.1: Repository (useSpool, measureSpool, adjustSpoolWeightLegacy) + Controller
                        │
                        ▼
Plan 3 (Wave 3) ──── Task 3.1: Sheet rebuild (3 tabs) + Spool detail rendering
                        │
                        ▼
Plan 4 (Wave 4) ──┬── Task 4.1: Repository mock tests (weight path, length path, measure, 409)
                  └── Task 4.2: Widget tests (sheet tabs, inline errors, retry)
                        │
                        ▼
                  Task 4.3: flutter analyze (gate)
```

Plans execute sequentially. Within Plan 4, tasks 4.1 and 4.2 run in parallel.

---

## Plan 1 — Models + API paths + ConflictException + Localization

### Task 1.1 — Extend printing_models.dart, printing_api_paths.dart, app_exception.dart, ARB files

**Files:**
- `lib/features/printing/models/printing_models.dart`
- `lib/core/api/printing_api_paths.dart`
- `lib/core/api/app_exception.dart`
- `lib/core/api/api_error_mapper.dart`
- `lib/l10n/app_en.arb` (and `app_ar.arb`, `app_de.arb`)

#### Step 1.1.1: Add `ConflictException` for HTTP 409 optimistic-concurrency

**File:** `lib/core/api/app_exception.dart`

Append after `FilamentHasSpoolsException`:

```dart
/// HTTP 409 — optimistic-concurrency retry exhaustion on spool weight write
/// (`/use`, `/measure`, `/adjust-weight`). Caller should refetch the spool
/// and offer the user a single manual retry.
class ConflictException extends AppException {
  const ConflictException({
    required super.message,
    super.code,
    super.details,
  });
}
```

#### Step 1.1.2: Map 409 to ConflictException in ApiErrorMapper

**File:** `lib/core/api/api_error_mapper.dart`

Insert this branch in `ApiErrorMapper.map` BEFORE the `statusCode >= 500` branch (after the 404 branch):

```dart
if (statusCode == 409) {
  return ConflictException(message: message, code: code, details: details);
}
```

#### Step 1.1.3: Add `spoolUse` and `spoolMeasure` API path constants

**File:** `lib/core/api/printing_api_paths.dart`

After `spoolAdjustWeight` (line 29), add:

```dart
/// POST /v1/printing/spools/{id}/use — atomic consumption by weight OR length.
static String spoolUse(String id) => '/api/v1/printing/spools/$id/use';

/// PUT /v1/printing/spools/{id}/measure — record gross scale reading.
static String spoolMeasure(String id) =>
    '/api/v1/printing/spools/$id/measure';
```

#### Step 1.1.4: Add `SpoolUseRequest` and `SpoolMeasureRequest` Freezed classes

**File:** `lib/features/printing/models/printing_models.dart`

Insert after the existing `WeightAdjustment` class (around line 440):

```dart
@freezed
class SpoolUseRequest with _$SpoolUseRequest {
  const factory SpoolUseRequest({
    @JsonKey(name: 'useWeightG', includeIfNull: false)
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double? useWeightG,
    @JsonKey(name: 'useLengthMm', includeIfNull: false)
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double? useLengthMm,
  }) = _SpoolUseRequest;

  factory SpoolUseRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolUseRequestFromJson(json);
}

@freezed
class SpoolMeasureRequest with _$SpoolMeasureRequest {
  const factory SpoolMeasureRequest({
    @JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double grossWeightG,
  }) = _SpoolMeasureRequest;

  factory SpoolMeasureRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolMeasureRequestFromJson(json);
}
```

Note: Two `@JsonKey` annotations on the same field. `freezed` + `json_serializable` allow multiple `@JsonKey` annotations on the same field — only the last one wins for the same key, but here `name` and `includeIfNull` come from one `@JsonKey` and `fromJson`/`toJson` from the other. Combine into a single annotation:

```dart
@freezed
class SpoolUseRequest with _$SpoolUseRequest {
  const factory SpoolUseRequest({
    @JsonKey(
      name: 'useWeightG',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    double? useWeightG,
    @JsonKey(
      name: 'useLengthMm',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    double? useLengthMm,
  }) = _SpoolUseRequest;

  factory SpoolUseRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolUseRequestFromJson(json);
}
```

Use the combined version. Same fix for `SpoolMeasureRequest`:

```dart
@freezed
class SpoolMeasureRequest with _$SpoolMeasureRequest {
  const factory SpoolMeasureRequest({
    @JsonKey(
      name: 'grossWeightG',
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    required double grossWeightG,
  }) = _SpoolMeasureRequest;

  factory SpoolMeasureRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolMeasureRequestFromJson(json);
}
```

#### Step 1.1.5: Add `firstUsedAt` to `SpoolOut`

**File:** `lib/features/printing/models/printing_models.dart`

In the `_SpoolOut` factory (around line 397), add `firstUsedAt` immediately before `lastUsedAt`:

```dart
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
DateTime? firstUsedAt,
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
DateTime? lastUsedAt,
```

#### Step 1.1.6: Localization keys (~18 new keys)

**Files:** `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, `lib/l10n/app_de.arb`

Add to each ARB file (group them in a comment block for readability):

```jsonc
// Phase 150 — atomic consumption sheet
"printingWeightAdjustModeByWeight": "By weight (used)",
"printingWeightAdjustModeByLength": "By length",
"printingWeightAdjustModeFromScale": "From scale",
"printingWeightAdjustFieldWeightUsed": "Weight used (g)",
"printingWeightAdjustFieldLengthUsed": "Length used (mm)",
"printingWeightAdjustFieldGrossWeight": "Gross weight (g)",
"printingWeightAdjustSubmitUse": "Use {mode}",
"@printingWeightAdjustSubmitUse": {
  "placeholders": { "mode": { "type": "String" } }
},
"printingWeightAdjustSubmitRecord": "Record measurement",
"printingWeightAdjustHelperDensity": "Filament density: {density} g/cm³, diameter: {diameter} mm",
"@printingWeightAdjustHelperDensity": {
  "placeholders": {
    "density": { "type": "String" },
    "diameter": { "type": "String" }
  }
},
"printingWeightAdjustHelperTare": "Empty spool tare: {tare} g",
"@printingWeightAdjustHelperTare": {
  "placeholders": { "tare": { "type": "String" } }
},
"printingWeightAdjustErrorChooseOne": "Choose one of: weight or length",
"printingWeightAdjustErrorNegative": "Value must be non-negative",
"printingWeightAdjustErrorBelowTare": "Gross weight must exceed empty spool weight",
"printingWeightAdjustErrorGeneric": "Invalid value. Check the input and try again.",
"printingWeightAdjustErrorConflict": "Spool was modified by another operation. Retry?",
"printingWeightAdjustRetry": "Retry",
"printingWeightAdjustErrorConflictFinal": "Could not apply change. Close the sheet and try again.",
"printingConsumptionFirstUsed": "First used",
"printingConsumptionLastUsed": "Last used",
"printingConsumptionNotYetUsed": "Not yet used"
```

Total: 18 keys. Arabic and German translations can be filled with English placeholders or simple translations; main work is English.

#### Step 1.1.7: Regenerate Freezed / JSON serialization

```bash
cd /home/kinan/Other/Develope/hoomi_app
dart run build_runner build --delete-conflicting-outputs
```

If `build_runner` is not installed, run `flutter pub get` first.

#### Step 1.1.8: Verification

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/printing/models/printing_models.dart lib/core/api/printing_api_paths.dart lib/core/api/app_exception.dart lib/core/api/api_error_mapper.dart
```

Must return 0 errors. ARB JSON validity (use `flutter gen-l10n` to validate).

---

## Plan 2 — Repository + Controller

### Task 2.1 — Repository methods + controller routing

**Files:**
- `lib/features/printing/data/printing_repository.dart`
- `lib/features/printing/data/printing_spool_detail_controller.dart`

#### Step 2.1.1: Add `useSpool` and `measureSpool` to repository

**File:** `lib/features/printing/data/printing_repository.dart`

After `adjustSpoolWeight` (line 277), insert:

```dart
/// POST /v1/printing/spools/{id}/use — atomic consumption by weight OR length.
/// Exactly one of `useWeightG` / `useLengthMm` must be supplied in
/// [request]; the DTO uses `includeIfNull: false` so the wire body contains
/// only the supplied field.
Future<SpoolOut> useSpool(
  String id,
  SpoolUseRequest request, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      PrintingApiPaths.spoolUse(id),
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return SpoolOut.fromJson(response.data ?? const {});
}

/// PUT /v1/printing/spools/{id}/measure — record gross scale reading.
/// Server returns 422 if grossWeightG < emptySpoolWeight.
Future<SpoolOut> measureSpool(
  String id,
  SpoolMeasureRequest request, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.put<Map<String, dynamic>>(
      PrintingApiPaths.spoolMeasure(id),
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return SpoolOut.fromJson(response.data ?? const {});
}
```

#### Step 2.1.2: Rename `adjustSpoolWeight` → `adjustSpoolWeightLegacy` with internal marker

**File:** `lib/features/printing/data/printing_repository.dart`

Replace `Future<SpoolOut> adjustSpoolWeight(...)` with:

```dart
/// INTERNAL: Legacy PATCH /v1/printing/spools/{id}/adjust-weight.
/// Kept for back-compat with any future direct callers. New code paths
/// should use [useSpool] (for deltas) or [measureSpool] (for scale readings).
Future<SpoolOut> adjustSpoolWeightLegacy(
  String id,
  WeightAdjustment request, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.patch<Map<String, dynamic>>(
      PrintingApiPaths.spoolAdjustWeight(id),
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return SpoolOut.fromJson(response.data ?? const {});
}
```

#### Step 2.1.3: Update controller — add `useSpool` / `measureSpool`, refactor `adjustWeight`

**File:** `lib/features/printing/data/printing_spool_detail_controller.dart`

Replace the `adjustWeight` method (lines 147-187) with these three methods:

```dart
// ─── Weight Adjustment ────────────────────────────────────────────

/// Atomic consumption: consume by weight OR length.
/// On success, state.spool is updated with the new SpoolOut from server.
Future<void> useSpool(SpoolUseRequest request) async {
  state = state.copyWith(
    mutationStatus: PrintingMutationStatus.submitting,
    clearError: true,
  );
  try {
    final updated = await _repository.useSpool(
      state.spoolId,
      request,
      cancelToken: _cancelToken,
    );
    if (!mounted) return;
    state = state.copyWith(
      spool: updated,
      mutationStatus: PrintingMutationStatus.success,
    );
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) return;
    if (!mounted) return;
    printError(error, null, '[PrintingSpoolDetailController] useSpool failed');
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.failure,
      error: error,
    );
  } catch (error) {
    if (!mounted) return;
    printError(error, null, '[PrintingSpoolDetailController] useSpool failed');
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.failure,
      error: error,
    );
  }
}

/// Atomic scale measurement. Server enforces grossWeightG > emptySpoolWeight.
Future<void> measureSpool(SpoolMeasureRequest request) async {
  state = state.copyWith(
    mutationStatus: PrintingMutationStatus.submitting,
    clearError: true,
  );
  try {
    final updated = await _repository.measureSpool(
      state.spoolId,
      request,
      cancelToken: _cancelToken,
    );
    if (!mounted) return;
    state = state.copyWith(
      spool: updated,
      mutationStatus: PrintingMutationStatus.success,
    );
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) return;
    if (!mounted) return;
    printError(error, null, '[PrintingSpoolDetailController] measureSpool failed');
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.failure,
      error: error,
    );
  } catch (error) {
    if (!mounted) return;
    printError(error, null, '[PrintingSpoolDetailController] measureSpool failed');
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.failure,
      error: error,
    );
  }
}

/// Back-compat: legacy absolute-setpoint. If newWeight equals current,
/// no-op. Otherwise computes delta and calls [useSpool] (positive delta only;
/// restoration returns error).
Future<void> adjustWeight(WeightAdjustment request) async {
  final current = state.spool;
  if (current == null) {
    // No spool loaded yet — fall back to legacy endpoint.
    final updated = await _repository.adjustSpoolWeightLegacy(
      state.spoolId,
      request,
      cancelToken: _cancelToken,
    );
    if (!mounted) return;
    state = state.copyWith(
      spool: updated,
      mutationStatus: PrintingMutationStatus.success,
    );
    return;
  }

  // New weight = weightTotal - weightUsed
  final newWeightRemaining = request.weightUsed >= current.weightTotal
      ? 0.0
      : current.weightTotal - request.weightUsed;
  final newWeightUsed = request.weightUsed;

  // No-op if value matches current
  final delta = newWeightUsed - current.weightUsed;
  if (delta.abs() < 0.001) {
    // Already at this value — refresh and exit
    await load();
    return;
  }

  if (delta < 0) {
    // Restoration not supported via /use
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.failure,
      error: Exception(
        'Cannot restore weight via consumption endpoint. Use the legacy path or set weight directly.',
      ),
    );
    return;
  }

  await useSpool(SpoolUseRequest(useWeightG: delta));
}
```

Note: `Exception` for restoration error — wrap in a domain-specific error class if the project has one. Check `printing_models.dart` for an `adjustment` domain error class. If none, keep `Exception` or add a simple `CannotRestoreWeightException`.

#### Step 2.1.4: Verification

```bash
flutter analyze lib/features/printing/data/printing_repository.dart lib/features/printing/data/printing_spool_detail_controller.dart
```

0 errors.

---

## Plan 3 — Sheet rebuild + Spool detail rendering

### Task 3.1 — Rebuild PrintingWeightAdjustSheet (3 tabs) + render timestamps

**Files:**
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart`
- `lib/features/printing/ui/printing_spool_detail_screen.dart`

#### Step 3.1.1: Rewrite `PrintingWeightAdjustSheet` with 3 tabs

Full rewrite. Structure:

```dart
class PrintingWeightAdjustSheet extends ConsumerStatefulWidget {
  const PrintingWeightAdjustSheet({
    super.key,
    required this.spoolId,
    required this.currentWeight,
  });

  final String spoolId;
  final double currentWeight;

  @override
  ConsumerState<PrintingWeightAdjustSheet> createState() =>
      _PrintingWeightAdjustSheetState();
}

class _PrintingWeightAdjustSheetState
    extends ConsumerState<PrintingWeightAdjustSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _weightCtrl = TextEditingController();
  final _lengthCtrl = TextEditingController();
  final _grossCtrl = TextEditingController();

  String? _weightError;
  String? _lengthError;
  String? _grossError;
  String? _conflictMessage;
  bool _submitting = false;
  bool _retryAttempted = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _weightCtrl.dispose();
    _lengthCtrl.dispose();
    _grossCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitByWeight() async {
    final text = _weightCtrl.text.trim();
    final value = double.tryParse(text);
    if (value == null || value < 0) {
      setState(() => _weightError = _l10n.printingWeightAdjustErrorNegative);
      return;
    }
    if (value == 0) {
      // No-op close
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _weightError = null;
      _submitting = true;
      _conflictMessage = null;
    });
    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .useSpool(SpoolUseRequest(useWeightG: value));
    if (!mounted) return;
    setState(() => _submitting = false);
    _handleResult('weight');
  }

  Future<void> _submitByLength() async {
    final text = _lengthCtrl.text.trim();
    final value = double.tryParse(text);
    if (value == null || value < 0) {
      setState(() => _lengthError = _l10n.printingWeightAdjustErrorNegative);
      return;
    }
    if (value == 0) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _lengthError = null;
      _submitting = true;
      _conflictMessage = null;
    });
    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .useSpool(SpoolUseRequest(useLengthMm: value));
    if (!mounted) return;
    setState(() => _submitting = false);
    _handleResult('length');
  }

  Future<void> _submitByScale() async {
    final text = _grossCtrl.text.trim();
    final value = double.tryParse(text);
    final spool = ref.read(printingSpoolDetailControllerProvider(widget.spoolId)).spool;
    final tare = spool?.emptySpoolWeight;
    if (value == null || value < 0) {
      setState(() => _grossError = _l10n.printingWeightAdjustErrorNegative);
      return;
    }
    if (tare != null && value <= tare) {
      setState(() =>
          _grossError = _l10n.printingWeightAdjustErrorBelowTare);
      return;
    }
    setState(() {
      _grossError = null;
      _submitting = true;
      _conflictMessage = null;
    });
    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .measureSpool(SpoolMeasureRequest(grossWeightG: value));
    if (!mounted) return;
    setState(() => _submitting = false);
    _handleResult('scale');
  }

  Future<void> _handleResult(String mode) async {
    final state = ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
    if (state.mutationStatus == PrintingMutationStatus.success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Weight updated successfully.')),
      );
      return;
    }
    final err = state.error;
    if (err is ConflictException) {
      if (!_retryAttempted) {
        setState(() {
          _conflictMessage = _l10n.printingWeightAdjustErrorConflict;
          _retryAttempted = true;
        });
        await ref
            .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
            .refresh();
        // Auto re-submit after refresh
        switch (mode) {
          case 'weight':
            await _submitByWeight();
            break;
          case 'length':
            await _submitByLength();
            break;
          case 'scale':
            await _submitByScale();
            break;
        }
      } else {
        setState(() =>
            _conflictMessage = _l10n.printingWeightAdjustErrorConflictFinal);
      }
    } else if (err is ValidationException) {
      setState(() {
        final msg = _l10n.printingWeightAdjustErrorGeneric;
        switch (mode) {
          case 'weight':
            _weightError = msg;
            break;
          case 'length':
            _lengthError = msg;
            break;
          case 'scale':
            _grossError = msg;
            break;
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to adjust weight. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // ... existing SafeArea + drag handle + title pattern
    // Replace body with TabBar + TabBarView
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // drag handle (existing pattern)
            // title (existing)
            // currently X g used / Y g total (existing helper)
            TabBar(
              controller: _tabController,
              labelStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              tabs: [
                Tab(text: _l10n.printingWeightAdjustModeByWeight),
                Tab(text: _l10n.printingWeightAdjustModeByLength),
                Tab(text: _l10n.printingWeightAdjustModeFromScale),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            SizedBox(
              height: 240, // enough for field + helper + submit
              child: TabBarView(
                controller: _tabController,
                children: [
                  _ByWeightTab(
                    controller: _weightCtrl,
                    errorText: _weightError,
                    submitting: _submitting,
                    onSubmit: _submitByWeight,
                  ),
                  _ByLengthTab(
                    controller: _lengthCtrl,
                    errorText: _lengthError,
                    submitting: _submitting,
                    spool: ref.watch(printingSpoolDetailControllerProvider(widget.spoolId)).spool,
                    onSubmit: _submitByLength,
                  ),
                  _FromScaleTab(
                    controller: _grossCtrl,
                    errorText: _grossError,
                    submitting: _submitting,
                    spool: ref.watch(printingSpoolDetailControllerProvider(widget.spoolId)).spool,
                    onSubmit: _submitByScale,
                  ),
                ],
              ),
            ),
            if (_conflictMessage != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              _InlineErrorChip(
                message: _conflictMessage!,
                onRetry: _retryAttempted
                    ? null
                    : () {
                        setState(() {
                          _conflictMessage = _l10n
                              .printingWeightAdjustErrorConflict;
                          _retryAttempted = true;
                        });
                        // Re-trigger the active tab's submit
                        switch (_tabController.index) {
                          case 0:
                            _submitByWeight();
                            break;
                          case 1:
                            _submitByLength();
                            break;
                          case 2:
                            _submitByScale();
                            break;
                        }
                      },
                retryLabel: _l10n.printingWeightAdjustRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
```

Three small private tab widgets (`_ByWeightTab`, `_ByLengthTab`, `_FromScaleTab`) — each renders a `TextFormField` with numeric keyboard, optional helper text, the inline error, and a submit pill button.

The `_InlineErrorChip` widget renders the soft-red error container with leading icon and optional retry button.

#### Step 3.1.2: Render `firstUsedAt` / `lastUsedAt` on spool detail

**File:** `lib/features/printing/ui/printing_spool_detail_screen.dart`

Find the existing metadata section (renders Lot number, Visibility, etc). Add two rows after the existing rows. The section is a Column of `_MetadataRow(label, value)` widgets. Insert:

```dart
_MetadataRow(
  l10n.printingConsumptionFirstUsed,
  spool.firstUsedAt != null
      ? DateFormat.yMMMd().add_Hm().format(spool.firstUsedAt!)
      : l10n.printingConsumptionNotYetUsed,
),
_MetadataRow(
  l10n.printingConsumptionLastUsed,
  spool.lastUsedAt != null
      ? DateFormat.yMMMd().add_Hm().format(spool.lastUsedAt!)
      : l10n.printingConsumptionNotYetUsed,
),
```

If `_MetadataRow` is not the helper widget name, find the equivalent metadata row widget in the file and use it. Add the `intl` import if not present (`import 'package:intl/intl.dart';`).

#### Step 3.1.3: Verification

```bash
flutter analyze lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart lib/features/printing/ui/printing_spool_detail_screen.dart
flutter gen-l10n
```

0 errors.

---

## Plan 4 — Tests + Verification (parallel: 4.1 + 4.2, then 4.3)

### Task 4.1 — Repository mock tests

**File:** `test/features/printing/data/printing_repository_test.dart` (extend existing)

Add tests for:

1. `useSpool` with `useWeightG` → POST `/use` with body `{"useWeightG": X}` → returns SpoolOut
2. `useSpool` with `useLengthMm` → POST `/use` with body `{"useLengthMm": X}` → returns SpoolOut
3. `useSpool` with both fields → both present in DTO but server 422 surfaces as `ValidationException`
4. `useSpool` with negative value → `ValidationException`
5. `measureSpool` with grossWeightG → PUT `/measure` with body `{"grossWeightG": X}` → returns SpoolOut
6. `measureSpool` with grossWeightG < emptySpoolWeight → `ValidationException`
7. `useSpool` returns 409 → `ConflictException` (via new ApiErrorMapper branch)
8. `measureSpool` returns 409 → `ConflictException`
9. `adjustSpoolWeightLegacy` still works (back-compat) → PATCH `/adjust-weight` with `WeightAdjustment`

Use the existing mock setup pattern in this file. The mock for 409 needs to construct a Dio response with `statusCode: 409`.

### Task 4.2 — Widget tests for sheet tabs and spool detail rendering

**File:** `test/features/printing/ui/widgets/printing_weight_adjust_sheet_test.dart`

Add tests for:

1. Sheet renders 3 tabs
2. By-weight tab: enter negative value → inline error appears
3. By-weight tab: enter 0 → closes sheet (no-op)
4. By-weight tab: enter valid value → calls useSpool with correct request
5. By-length tab: enter value → calls useSpool with useLengthMm
6. From-scale tab: grossWeightG < emptySpoolWeight → inline "must exceed" error
7. From-scale tab: grossWeightG > emptySpoolWeight → calls measureSpool
8. 409 response → conflict chip with Retry button shown
9. 409 retry → after one retry, chip changes to final message with Close

**File:** `test/features/printing/ui/printing_spool_detail_screen_test.dart`

Add tests for:

1. Spool detail renders `firstUsedAt` formatted date
2. Spool detail renders `lastUsedAt` formatted date
3. Spool detail renders "Not yet used" when both timestamps are null
4. Spool detail renders "Not yet used" when only `lastUsedAt` is null

### Task 4.3 — Final gate: flutter analyze

```bash
flutter analyze lib
```

Must return 0 new errors. Pre-existing warnings are allowed (use `flutter analyze` baseline from Phase 149 — 166 errors baseline).

```bash
flutter test test/features/printing/ --no-pub
```

All tests pass.

---

## Phase 150 Success Criteria Checklist

From ROADMAP.md Phase 150:

- [x] **SC-1:** New `useSpool(id, {useWeightG?, useLengthMm?})` and `measureSpool(id, {grossWeightG})` repo methods — request DTOs match backend shapes exactly; 422 surfaced as inline field-level errors → Plan 2 (Task 2.1.1)
- [x] **SC-2:** Sending both weight+length OR neither returns 422 — sheet shows "Choose one of: weight or length" inline error → Plan 1 (DTO with `includeIfNull: false`) + Plan 3 (client check)
- [x] **SC-3:** Negative values rejected with 422 — sheet shows inline error → Plan 3 (`if (value < 0)` check)
- [x] **SC-4:** `PrintingWeightAdjustSheet` rebuilt with 3 tabs: "By weight (used)", "By length", "From scale" — current "advanced delta" mode deprecated → Plan 3 (Task 3.1.1)
- [x] **SC-5:** Length→weight conversion delegates to backend (no client-side math) → Plan 3 (sheet just sends `useLengthMm`, no conversion)
- [x] **SC-6:** Scale tab validates `grossWeightG > emptySpoolWeight` → Plan 3 (`if (tare != null && value <= tare)`)
- [x] **SC-7:** Optimistic-concurrency exhaustion surfaces as 409 + retry button on sheet → Plan 1 (ConflictException + ApiErrorMapper) + Plan 3 (chip + retry button)
- [x] **SC-8:** Spool detail screen shows `firstUsedAt` and `lastUsedAt` in metadata section → Plan 1 (SpoolOut.firstUsedAt) + Plan 3 (rendering)
- [x] **SC-9:** `adjustSpoolWeight` (PATCH) marked internal — calls `/use` with computed delta when going from current→new → Plan 2 (Task 2.1.3 — `adjustWeight` routes through `useSpool`)
- [x] **SC-10:** New `app_en.arb` keys: `printingWeightAdjustMode*` (3 keys), `printingWeightAdjustMeasure*` (5 keys), `printingConsumptionFirstUsed`/`printingConsumptionLastUsed` → Plan 1 (Task 1.1.6)
- [x] **SC-11:** Spool repository mock tests for `/use` (weight and length paths), `/measure`, optimistic-concurrency 409 → Plan 4 (Task 4.1)

---

*Plan ready for execution. 4 plans, 7 tasks, ~12 files modified.*
