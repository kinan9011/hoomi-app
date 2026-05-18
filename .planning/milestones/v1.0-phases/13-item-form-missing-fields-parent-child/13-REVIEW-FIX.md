---
phase: 13-item-form-missing-fields-parent-child
fixed_at: 2026-05-15T01:22:00+02:00
review_path: .planning/phases/13-item-form-missing-fields-parent-child/13-REVIEW.md
iteration: 1
findings_in_scope: 11
fixed: 11
skipped: 0
status: all_fixed
---

# Phase 13: Code Review Fix Report

**Fixed at:** 2026-05-15T01:22:00+02:00
**Source review:** `.planning/phases/13-item-form-missing-fields-parent-child/13-REVIEW.md`
**Iteration:** 1

**Summary:**
- Findings in scope: 11 (4 Critical + 7 Warning)
- Fixed: 11
- Skipped: 0

---

## Fixed Issues

### CR-01: `int.parse` crash when quantity field is empty or non-numeric

**Files modified:** `lib/features/items/data/item_form_controller.dart`
**Commit:** `0fb3c75`
**Applied fix:** Replaced both `int.parse(state.quantityText.trim())` calls — one in `_createThenUpload` (line 564) and one in `_buildUpdateRequest` (line 609) — with `int.tryParse(state.quantityText.trim()) ?? 0`.

---

### CR-02: Retry snackbar action calls `controller.save()` after widget may be disposed

**Files modified:** `lib/features/items/ui/item_form_screen.dart`
**Commit:** `4e3f06a`
**Applied fix:** Wrapped the `SnackBarAction.onPressed` body with `if (context.mounted)` and replaced the captured `controller.save()` closure with `ref.read(itemFormControllerProvider(args).notifier).save()` to avoid calling into a potentially disposed notifier.

---

### CR-03: Custom fields editor key collision corrupts field list after deletion

**Files modified:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart`
**Commit:** `b221bd6`
**Applied fix:** Changed `_keyControllers` and `_valueControllers` from `Map<int, TextEditingController>` to `Map<String, TextEditingController>` keyed by `field.id ?? field.name`. Added `_fieldKey()` helper. Rewrote `_dismissField` to dispose by stable key and correctly track `_editingIndex` shifts. Updated `_ensureController`, `_buildIdleRow`, and `_buildEditRow` to use the stable string key. WR-06 (RTL background alignment) and WR-07 (boolean field guard) were also applied in the same commit since they touched the same file.

---

### CR-04: Parent picker allows selecting the item being edited as its own parent

**Files modified:** `lib/features/items/ui/widgets/item_parent_picker.dart`, `lib/features/items/ui/widgets/item_form_fields.dart`
**Commit:** `191b0c3`
**Applied fix:** Added `excludeItemId` parameter to `ItemParentPicker`. In `_buildContent`'s `ListView.builder`, items whose `id == widget.excludeItemId` return `SizedBox.shrink()`. In `ItemFormFields._showParentPicker`, passed `excludeItemId: state.itemId` to the picker.

---

### WR-01: `insured` boolean toggle absent from Insurance section UI

**Files modified:** `lib/features/items/ui/widgets/item_form_advanced_sections.dart`, `lib/features/items/ui/item_form_screen.dart`, `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`
**Commit:** `43b37a4`
**Applied fix:** Added `bool? insured` to the `onChanged` typedef in `ItemFormAdvancedSections`. Added a `SwitchListTile` for `itemFormInsuredLabel` at the top of the Insurance `ExpansionTile`. Added `"itemFormInsuredLabel"` key to both ARB files ("Insured" / "مؤمَّن"). Updated the `item_form_screen.dart` callback to pass `insured` through to `controller.updateForm`. WR-02 was included in the same commit.

---

### WR-02: `warrantyExpires` date picker missing from Warranty section UI

**Files modified:** `lib/features/items/ui/widgets/item_form_advanced_sections.dart`, `lib/features/items/ui/item_form_screen.dart`, `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`
**Commit:** `43b37a4`
**Applied fix:** Added `DateTime? warrantyExpires` and `bool setWarrantyExpires` to the `onChanged` typedef. Added a `_buildDatePickerField` for warranty expiry inside the Warranty `ExpansionTile`, conditionally hidden when `state.lifetimeWarranty == true`. Added ARB keys `itemFormWarrantyExpiresLabel` and `itemFormWarrantyExpiresHint` to both locales. Updated the screen callback to pass through to `controller.updateForm`.

---

### WR-03: No debounce in parent picker search

**Files modified:** `lib/features/items/ui/widgets/item_parent_picker.dart`
**Commit:** `913a0f9`
**Applied fix:** Added `import 'dart:async'`. Added `Timer? _debounce` field. Added `_onSearchChanged` method that cancels the previous timer and fires `_load` after 350ms. Updated `TextField.onChanged` to `_onSearchChanged`. Added `_debounce?.cancel()` in `dispose()`.

---

### WR-04: Unsafe cast in 409 conflict handler can throw `TypeError`

**Files modified:** `lib/features/items/data/item_form_controller.dart`
**Commit:** `e344acf`
**Applied fix:** Replaced double `as Map<String, dynamic>?` + `as String?` cast chain with a type-safe `if (data is Map<String, dynamic>)` check, then `rawId is String ? rawId : null` to extract the conflict ID.

---

### WR-05: Hardcoded English string in semantics label

**Files modified:** `lib/features/items/ui/widgets/item_form_fields.dart`, `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`
**Commit:** `637ac48`
**Applied fix:** Added ARB key `"itemFormParentItemTapHint"` ("tap to choose" / "انقر للاختيار") to both locale files. Replaced the hardcoded `'tap to choose'` string literal in `item_form_fields.dart` line ~317 with `l10n.itemFormParentItemTapHint`.

---

### WR-06: Dismissible delete background misaligned in RTL locale

**Files modified:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart`
**Commit:** `b221bd6` (batched with CR-03 and WR-07)
**Applied fix:** Changed the Dismissible `background` container's `alignment` from the hardcoded `Alignment.centerRight` to `Directionality.of(context) == TextDirection.rtl ? Alignment.centerLeft : Alignment.centerRight`.

---

### WR-07: `booleanValue` on `ItemCustomField` silently discarded in editor

**Files modified:** `lib/features/items/ui/widgets/item_custom_fields_editor.dart`
**Commit:** `b221bd6` (batched with CR-03 and WR-06)
**Applied fix:** Added a guard at the top of `_buildIdleRow`: if `field.type == 'boolean'`, render a read-only `ListTile` with a lock icon and display `field.booleanValue` as `'true'`/`'false'`. This prevents the edit button from appearing for boolean fields, stopping silent data loss.

---

## Skipped Issues

None — all 11 in-scope findings were fixed.

---

## Post-fix Verification

`flutter analyze lib/features/items/` after all fixes: **0 errors** (pre-existing info-level warnings in generated files and unrelated widgets only).

L10n regeneration: `flutter gen-l10n` run after ARB edits; `app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_ar.dart` updated and committed.

---

_Fixed: 2026-05-15T01:22:00+02:00_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
