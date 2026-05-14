---
phase: 13-item-form-missing-fields-parent-child
reviewed: 2026-05-14T21:29:00Z
depth: standard
files_reviewed: 8
files_reviewed_list:
  - lib/features/items/data/item_form_controller.dart
  - lib/features/items/ui/item_form_screen.dart
  - lib/features/items/ui/widgets/item_custom_fields_editor.dart
  - lib/features/items/ui/widgets/item_form_advanced_sections.dart
  - lib/features/items/ui/widgets/item_form_fields.dart
  - lib/features/items/ui/widgets/item_parent_picker.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
findings:
  critical: 4
  warning: 7
  info: 3
  total: 14
status: issues_found
---

# Phase 13: Code Review Report

**Reviewed:** 2026-05-14T21:29:00Z
**Depth:** standard
**Files Reviewed:** 8
**Status:** issues_found

## Summary

Phase 13 added condition segmented button, parent/child picker, sold details section, date pickers for purchase/insurance/sold, and a custom fields editor. The core state management pattern is solid and the create-then-update two-step save is intentional. However, four blockers exist: an unguarded `int.parse` crash on save, a stale-controller memory leak that crashes the retry snackbar on a disposed widget, a controller key collision in the custom fields editor that corrupts field order after any deletion, and the parent picker silently exposing the current item itself as a selectable parent (circular hierarchy). Seven warnings cover missing `insured` toggle wiring, a missing `warrantyExpires` date picker in the UI, unconstrained search debounce, unsafe cast in 409 handler, a hard-coded `tap to choose` semantic string, background container misalignment in RTL, and the `booleanValue` field on `ItemCustomField` being silently discarded. Three info items cover stale ARB keys, magic constant `pageSize: 50`, and a `leadingIcon` missing from some `ExpansionTile` entries breaking visual consistency.

---

## Critical Issues

### CR-01: `int.parse` crash when quantity field is empty or non-numeric

**File:** `lib/features/items/data/item_form_controller.dart:564`

**Issue:** `_createThenUpload` calls `int.parse(state.quantityText.trim())` directly without guarding. The `_validate()` method only checks `_parseInt` returning `null`, but between validation passing and `_createThenUpload` executing the state is not re-validated. More critically, `_buildUpdateRequest` at line 609 also calls `int.parse(state.quantityText.trim())` directly. If the text happens to be empty or non-integer (e.g., user types a decimal like `"1.5"` — `_parseInt` returns null so validation blocks, but that same path means `_createThenUpload` would never reach the parse — however `_buildUpdateRequest` is also called from `_updateThenUpload` which has no pre-validation gate of its own). The real crash risk is that `_validate` uses `_parseInt` (safe), but `_buildUpdateRequest` uses raw `int.parse` (throws `FormatException`). Any state desync (e.g., a race where `updateForm` is called mid-save) produces an unhandled exception that is not caught by the outer try/catch in `save()` because `_buildUpdateRequest` is synchronous and its exception propagates — actually it is caught. The remaining blocker is the path where `_parseNum(state.valueText)` in `_validate` returns null only if empty; but `_buildUpdateRequest` at line 629 passes `_parseNum(state.valueText)` which returns null safely. The definitive blocker: `int.parse` at line 564 and 609 will throw `FormatException` if `quantityText` passes `_parseInt` validation (non-null int) but the text was later modified to be non-int through a concurrent `updateForm` before the async gap resolves. While this window is narrow in practice, the pattern is wrong and `int.tryParse` with a fallback should be used.

**Fix:**
```dart
// In _createThenUpload (line 564) and _buildUpdateRequest (line 609):
quantity: int.tryParse(state.quantityText.trim()) ?? 0,
```

---

### CR-02: Retry snackbar action calls `controller.save()` after widget may be disposed

**File:** `lib/features/items/ui/item_form_screen.dart:101-104`

**Issue:** The generic failure snackbar's retry action (lines 99–104) captures `controller` in a closure and calls `controller.save()` from a `SnackBarAction.onPressed`. The snackbar has a 6-second duration. If the user navigates away from the form screen in those 6 seconds (e.g., presses back), the `ItemFormScreen` widget is disposed and the provider family instance may be disposed with it. Calling `controller.save()` on a disposed `StateNotifier` will throw `StateError: Cannot use a notifier after it was disposed`. There is no `context.mounted` guard here (unlike the primary save handler which correctly checks `context.mounted`), and `SnackBarAction.onPressed` does not receive a context, so there is no built-in guard.

**Fix:**
```dart
action: SnackBarAction(
  label: l10n.itemFormSaveRetry,
  onPressed: () async {
    // Guard: check that the controller's state is still accessible.
    // Use a local ref captured before the async gap, not controller.
    if (context.mounted) {
      await ref.read(itemFormControllerProvider(args).notifier).save();
    }
  },
),
```
Replace `controller.save()` with `ref.read(itemFormControllerProvider(args).notifier).save()` inside a `context.mounted` check. Since `ref` is from the enclosing `build` scope this is still a closure-captured value, but `ref.read` will throw a more informative `ProviderException` instead of `StateError`, and wrapping in `context.mounted` prevents the call entirely if the route is gone.

---

### CR-03: Custom fields editor key collision corrupts field list after deletion

**File:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart:305`

**Issue:** The `Dismissible` key is:
```dart
key: ValueKey('cf_${field.id ?? field.name}_$index'),
```
When a field is deleted via `_dismissField(index)`, the list shrinks but `_keyControllers` and `_valueControllers` are keyed by the old integer index (e.g., removing index 0 leaves controllers for indices 1, 2 still mapped as 1, 2, but now the surviving fields are rendered at indices 0, 1). On the next build, `_ensureController` is called for the new index 0 and finds no controller (correct, so a new one is created), but if the user then edits that field, the controller created reflects the NEW field at index 0, not the original field. Meanwhile the stale controller for old-index-1 (now index 0) is leaked — it is removed from the map by `_dismissField` only for the exact removed index, leaving unremoved controllers for all higher indices.

More directly: after removing index 0 from a 3-item list, `_keyControllers` still has entries for keys 1 and 2. Those entries are never disposed and are never re-used because the surviving fields are now rendered at indices 0 and 1. The `dispose()` method clears all of them at widget destruction, but during the session there is a memory leak and the `_editingIndex` pointing to the old index can target the wrong field.

Additionally, the `Dismissible` background (red container at line 309–318) is only positioned for LTR (`alignment: Alignment.centerRight`). For RTL the container slides from the opposite direction but the background still shows on the right side, so the delete icon appears on the wrong edge.

**Fix:**
Use a `LinkedHashMap` or stable unique IDs as controller keys instead of mutable integer indices. After every deletion, rebuild the controller map from scratch using field identity:

```dart
// Key controllers by field.id ?? field.name (stable identity), not by index.
final Map<String, TextEditingController> _keyControllers = {};
final Map<String, TextEditingController> _valueControllers = {};

String _fieldKey(ItemCustomField f) => f.id ?? f.name;

void _dismissField(int index) {
  final removedField = _fields[index];
  final key = _fieldKey(removedField);
  setState(() {
    _fields.removeAt(index);
    _keyControllers.remove(key)?.dispose();
    _valueControllers.remove(key)?.dispose();
    if (_editingIndex == index) _editingIndex = null;
    else if (_editingIndex != null && _editingIndex! > index) _editingIndex = _editingIndex! - 1;
  });
  _notify();
  // ... snackbar with undo ...
}
```

---

### CR-04: Parent picker allows selecting the item being edited as its own parent

**File:** `lib/features/items/ui/widgets/item_parent_picker.dart:161-176`

**Issue:** The `_load` method fetches items with `fetchItems(ItemsQuery(search: query, pageSize: 50))`. This returns all items including the item currently being edited. In edit mode, a user can scroll the list and select the current item as its own parent, creating a circular parent reference. The picker receives `currentParentId` (used only for highlighting the currently-selected parent, line 169), but there is no mechanism to exclude the item being edited from the list.

The `ItemFormFields` widget passes `currentParentId: state.parentId` to `ItemParentPicker` (line 474–476), but it does not pass `state.itemId` (the ID of the item being edited) to allow the picker to filter it out.

**Fix:**
Add an `excludeItemId` parameter to `ItemParentPicker`:

```dart
class ItemParentPicker extends ConsumerStatefulWidget {
  const ItemParentPicker({
    super.key,
    required this.onSelect,
    this.currentParentId,
    this.excludeItemId, // ID of the item being edited
  });

  final String? excludeItemId;
  // ...
}

// In _buildContent, filter the list:
return ListView.builder(
  controller: scrollController,
  itemCount: _items.length,
  itemBuilder: (context, index) {
    final item = _items[index];
    if (item.id == widget.excludeItemId) return const SizedBox.shrink();
    // ...
  },
);
```

And in `ItemFormFields._showParentPicker`:
```dart
builder: (context) => ItemParentPicker(
  currentParentId: state.parentId,
  excludeItemId: state.itemId, // pass the edit-mode item ID
  onSelect: (id, name) => onChanged(parentId: id, parentName: name),
),
```

---

## Warnings

### WR-01: `insured` boolean toggle is absent from the UI

**File:** `lib/features/items/ui/widgets/item_form_advanced_sections.dart:167-258`

**Issue:** `ItemFormState` has an `insured` boolean field (controller line 205) and `ItemUpdateRequest` sends `insured: state.insured` (controller line 610). However the Insurance `ExpansionTile` contains no `SwitchListTile` for the `insured` toggle. The field can only be set to `true` via `_stateFromDetail` when loading an existing item with `insured == true`, but the user has no way to toggle it in the form. The `onChanged` callback signature in `ItemFormAdvancedSections` also lacks an `insured` parameter. This means:
- Create mode: always saves `insured: false`.
- Edit mode: loads the existing value but user cannot change it.

**Fix:** Add a `SwitchListTile` for `insured` at the top of the Insurance section, add `bool? insured` to the `onChanged` typedef and the `ItemFormScreen` callback, and wire through `controller.updateForm(insured: insured)`.

---

### WR-02: `warrantyExpires` date picker is missing from the Warranty section UI

**File:** `lib/features/items/ui/widgets/item_form_advanced_sections.dart:143-165`

**Issue:** The Warranty `ExpansionTile` renders only a `lifetimeWarranty` toggle and a `warrantyDetails` text field. There is no date picker for `warrantyExpires`, despite the field being present in `ItemFormState` (line 212), populated from `detail.warrantyExpires` in `_stateFromDetail` (line 747), and sent to the API in `_buildUpdateRequest` (line 625). The `onChanged` callback typedef also lacks `warrantyExpires` / `setWarrantyExpires` parameters in `ItemFormAdvancedSections`, making this impossible to wire without a signature change. Users can load an existing expiry date but cannot set or clear it.

**Fix:** Add `DateTime? warrantyExpires` and `bool setWarrantyExpires` to the `onChanged` typedef, then add `_buildDatePickerField` for warranty expiry in the Warranty section (conditionally hidden when `state.lifetimeWarranty == true`).

---

### WR-03: Search in parent picker fires a network request on every keystroke with no debounce

**File:** `lib/features/items/ui/widgets/item_parent_picker.dart:114`

**Issue:**
```dart
onChanged: (v) => _load(v),
```
Every character typed fires `_load`, which calls `fetchItems` immediately. On a slow connection this can trigger tens of simultaneous in-flight requests. There is also no cancellation of the previous request — results from an earlier slower request can overwrite results from a later faster request (classic race condition). For example: user types "ch" (request A), then "cha" (request B). If B resolves first, the list shows results for "cha". Then A resolves and overwrites with results for "ch".

**Fix:** Add a debounce timer:
```dart
Timer? _debounce;

void _onSearchChanged(String v) {
  _debounce?.cancel();
  _debounce = Timer(const Duration(milliseconds: 350), () => _load(v));
}
// dispose: _debounce?.cancel();
// onChanged: _onSearchChanged,
```

---

### WR-04: Unsafe cast in 409 conflict handler can throw `TypeError`

**File:** `lib/features/items/data/item_form_controller.dart:546-550`

**Issue:**
```dart
conflictId =
    (error.response?.data as Map<String, dynamic>?)?['itemId']
        as String?;
conflictId ??=
    (error.response?.data as Map<String, dynamic>?)?['id'] as String?;
```
If `error.response?.data` is not a `Map<String, dynamic>` (e.g., the server returns a plain string body or a `List` on a 409), the `as Map<String, dynamic>?` cast throws a `TypeError` at runtime, bypassing the `catch` block (since this code IS in the catch block, an exception here is unhandled and propagates to the `StateNotifier` destroying the notifier). The trailing `as String?` on each value has the same risk if the map contains a non-string value for that key.

**Fix:**
```dart
final data = error.response?.data;
if (data is Map<String, dynamic>) {
  final rawId = data['itemId'] ?? data['id'];
  conflictId = rawId is String ? rawId : null;
}
```

---

### WR-05: Hardcoded English string in semantics label

**File:** `lib/features/items/ui/widgets/item_form_fields.dart:315`

**Issue:**
```dart
label:
    '${l10n.itemFormParentItemLabel}, '
    '${state.parentName ?? l10n.itemFormParentItemHint}, '
    'tap to choose',
```
The string `'tap to choose'` is a hardcoded English literal. This will be read by screen readers in Arabic locale as English, which is an accessibility defect.

**Fix:** Add a new ARB key `itemFormParentItemTapHint: "tap to choose"` / `"انقر للاختيار"` and use `l10n.itemFormParentItemTapHint` in the semantic label.

---

### WR-06: Dismissible delete background misaligned in RTL locale

**File:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart:309-318`

**Issue:** The delete background container always uses `alignment: Alignment.centerRight`. In RTL mode the swipe direction is correctly set to `DismissDirection.startToEnd` (which is right-to-left for RTL), but the background icon is still positioned on the right edge. The icon should follow the swipe direction.

**Fix:**
```dart
background: Container(
  alignment: Directionality.of(context) == TextDirection.rtl
      ? Alignment.centerLeft
      : Alignment.centerRight,
  // ...
),
```

---

### WR-07: `booleanValue` on `ItemCustomField` silently discarded in editor

**File:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart:91-98`

**Issue:** `ItemCustomField` has three value fields: `textValue`, `numberValue`, `booleanValue`. The editor only handles `'text'` and `'number'` types. If an item loaded from the API has a custom field of `type == 'boolean'`, the editor:
1. Renders it in the idle row as `field.textValue` (empty string), losing the boolean display.
2. When edited and saved via `_commitAdd`/done button, sets `textValue` and `numberValue` but never `booleanValue`, permanently overwriting the boolean value with defaults.

This is data loss for existing boolean custom fields.

**Fix:** Either add a `'boolean'` segment and `Checkbox`/`Switch` editor row, or at minimum guard against editing boolean fields (render them read-only with a lock icon) to prevent silent data corruption.

---

## Info

### IN-01: Stale ARB key `itemFormCustomFieldsSection` present but never used in code

**File:** `lib/l10n/app_en.arb:771`, `lib/l10n/app_ar.arb:768`

**Issue:** The key `itemFormCustomFieldsSection` exists in both ARB files but the section header in `item_form_advanced_sections.dart` (line 332) uses `l10n.customFieldsSection` instead. The stale key is dead localization weight.

**Fix:** Remove `itemFormCustomFieldsSection` from both ARB files, or switch the widget to use it (whichever naming convention is preferred).

---

### IN-02: Magic constant `pageSize: 50` in parent picker

**File:** `lib/features/items/ui/widgets/item_parent_picker.dart:50`

**Issue:** `fetchItems(ItemsQuery(search: query, pageSize: 50))` uses a magic number. If a user has more than 50 items and their target parent doesn't appear in the first 50 results, the picker provides no pagination or "load more" affordance. The user is also not informed that results are capped.

**Fix:** Define a named constant (e.g., `const _kParentPickerPageSize = 50;`) and add a note in the empty-result body or a "showing top N results" caption when `_items.length == _kParentPickerPageSize`.

---

### IN-03: `itemFormCustomFieldEditingSoon` ARB key is obsolete dead code

**File:** `lib/l10n/app_en.arb:459`, `lib/l10n/app_ar.arb:456`

**Issue:** `itemFormCustomFieldEditingSoon` ("Custom field editing will appear here.") was the Phase 12 placeholder text. Phase 13 replaced it with the real editor. The key remains in both ARB files but is no longer referenced anywhere in the codebase.

**Fix:** Remove `itemFormCustomFieldEditingSoon` from both ARB files.

---

_Reviewed: 2026-05-14T21:29:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
