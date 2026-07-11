# Phase 96: Missing repository methods — Plan

**Goal:** Add the `ExtraFieldDef*` Freezed models + 4 CRUD repository methods, 2 cross-module label methods (`fetchItemLabel`, `fetchAssetLabel`), and convert spool label print from POST to GET `?print=true`.

**Approach:** TDD red-green. Add models first (red tests for round-trip), then repository methods (red tests for HTTP behavior).

## Sub-plan 96-01 — Extra-field-defs models + repository

### Files
- `lib/features/printing/models/printing_models.dart` — append `ExtraFieldDefOut`, `ExtraFieldDefCreate`, `ExtraFieldDefUpdate`
- `lib/features/printing/data/printing_repository.dart` — add 4 methods
- `test/features/printing/models/printing_models_extra_field_defs_test.dart` — round-trip tests
- `test/features/printing/data/printing_repository_extra_field_defs_test.dart` — HTTP behavior tests

### Models (from `repo_extra_field_defs.go`)

```dart
@freezed
class ExtraFieldDefOut with _$ExtraFieldDefOut {
  const factory ExtraFieldDefOut({
    required String id,
    @JsonKey(name: 'entityType') required String entityType, // 'manufacturer'|'filament'|'spool'
    required String name,
    @JsonKey(name: 'fieldType') required String fieldType,   // 'text'|'number'|'select'|'multiselect'|'date'|'boolean'
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    @Default(<String>[]) List<String> choices, // backend stores as JSON string; decoded
    @Default(false) bool multiChoice,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ExtraFieldDefOut;
  factory ExtraFieldDefOut.fromJson(Map<String, dynamic> json) => _$ExtraFieldDefOutFromJson(json);
}

@freezed
class ExtraFieldDefCreate with _$ExtraFieldDefCreate {
  const factory ExtraFieldDefCreate({
    @JsonKey(name: 'entityType') required String entityType, // validated by backend
    required String name,        // max=100
    @JsonKey(name: 'fieldType') required String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    @Default(<String>[]) List<String> choices,
    @Default(false) bool multiChoice,
    @Default(0) int sortOrder,
  }) = _ExtraFieldDefCreate;
  factory ExtraFieldDefCreate.fromJson(Map<String, dynamic> json) => _$ExtraFieldDefCreateFromJson(json);
}

@freezed
class ExtraFieldDefUpdate with _$ExtraFieldDefUpdate {
  const factory ExtraFieldDefUpdate({
    required String name,        // max=100
    @JsonKey(name: 'fieldType') required String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    @Default(<String>[]) List<String> choices,
    @Default(false) bool multiChoice,
    @Default(0) int sortOrder,
  }) = _ExtraFieldDefUpdate;
  factory ExtraFieldDefUpdate.fromJson(Map<String, dynamic> json) => _$ExtraFieldDefUpdateFromJson(json);
}
```

Notes:
- `choices` is stored in DB as JSON-string but returned in response as a `[]string`. Per divergence #22, server treats `"null"`, `""`, `"[]"` as same as empty array — reparse defensively.
- Entity types: only 3 values per backend validator.

### Repository methods

```dart
Future<List<ExtraFieldDefOut>> fetchExtraFieldDefs({
  String? entity,  // 'manufacturer'|'filament'|'spool'
  CancelToken? cancelToken,
});
Future<ExtraFieldDefOut> createExtraFieldDef(ExtraFieldDefCreate request, {CancelToken? cancelToken});
Future<ExtraFieldDefOut> updateExtraFieldDef(String id, ExtraFieldDefUpdate request, {CancelToken? cancelToken});
Future<void> deleteExtraFieldDef(String id, {CancelToken? cancelToken});
```

Use envelope parser for the list (handles both `{items}` and `[]`).

### Tests

For models:
- Round-trip Out, Create, Update with all fields
- Choices empty list decodes to []
- Missing choices field decodes to [] (default)
- entityType/fieldType preserved strings

For repository:
- `fetchExtraFieldDefs()` — calls `/api/v1/printing/extra-field-defs` with no params, parses envelope
- `fetchExtraFieldDefs(entity: 'spool')` — appends `?entity=spool`
- `createExtraFieldDef(req)` — POST with body
- `updateExtraFieldDef(id, req)` — PUT `/extra-field-defs/$id` with body
- `deleteExtraFieldDef(id)` — DELETE `/extra-field-defs/$id`

Use mocktail for Dio response mocking.

## Sub-plan 96-02 — Cross-module labels + spool label GET-vs-POST fix

### Files
- `lib/features/printing/data/printing_repository.dart` — add `fetchItemLabel(id)`, `fetchAssetLabel(id)`, change printSpoolLabel to GET
- `lib/features/printing/ui/widgets/printing_label_sheet.dart` — update caller if needed
- `test/features/printing/data/printing_repository_labels_test.dart`

### Methods

```dart
/// Returns PNG bytes for a spool label.
Future<Uint8List> fetchSpoolLabel(String id, {bool print = false, CancelToken? cancelToken});
/// Returns PNG bytes for an item label (cross-module).
Future<Uint8List> fetchItemLabel(String id, {CancelToken? cancelToken});
/// Returns PNG bytes for an asset label (cross-module).
Future<Uint8List> fetchAssetLabel(String id, {CancelToken? cancelToken});
```

`fetchSpoolLabel(print: true)` uses `?print=true` query param. The existing `printSpoolLabel(...)` POST method is **deleted** — its single caller (`printing_label_sheet.dart`) switches to `fetchSpoolLabel(print: true)`.

### Tests

- `fetchSpoolLabel(id)` calls `?id=` (no `print` param)
- `fetchSpoolLabel(id, print: true)` includes `?print=true`
- `fetchItemLabel(id)` calls `/api/v1/labelmaker/item/$id`
- `fetchAssetLabel(id)` calls `/api/v1/labelmaker/asset/$id`
- Each returns correct Uint8List bytes
- 401 propagates as AppException

## Verification

1. After each sub-plan: `flutter test test/features/printing/data test/features/printing/models` green.
2. After both sub-plans: `flutter analyze` clean (info-level generated-code lints only).
3. Final: `flutter test test/features/printing/` no regressions.

Atomic commit per sub-plan: `feat(96-01): ...` and `feat(96-02): ...`.

## Out of scope
- Extra-field-defs UI (phase 98)
- Item/asset label UI surfaces in items/asset screens (phase 98)
- Generic label-sharing intent for spool label (out of scope; current `printing_label_sheet.dart` Save handler can call `fetchSpoolLabel(print: true)` if/when needed)
