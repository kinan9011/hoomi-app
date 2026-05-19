---
phase: 13-item-form-missing-fields-parent-child
verified: 2026-05-15T01:35:00+02:00
status: human_needed
must_haves_score: 18/18
overrides_applied: 0
human_verification:
  - test: "Open create item form and exercise every new field"
    expected: "assetId field after name, condition SegmentedButton selects/deselects, parent picker modal opens with search and item list, locked parent banner shows when launched from sub-item flow, archived toggle in Status section, purchase/insurance/sold date pickers open date dialog, custom fields add/edit/swipe-to-dismiss with undo snackbar all work"
    why_human: "UI interactions, modal sheet rendering, date picker dialog, Dismissible gesture, AnimatedSwitcher visibility — none verifiable by static analysis"
  - test: "Edit an item that has existing condition, parentId, assetId, sold details, and custom fields"
    expected: "State correctly pre-populated: condition segment highlighted, parent name shown in picker row, assetId filled, sold section auto-expanded, custom fields listed"
    why_human: "Requires live API data and real device rendering"
  - test: "Trigger a 409 conflict by saving an item whose assetId collides with an existing item"
    expected: "Snackbar 'An item with this asset ID already exists.' with 'View Item' action that navigates to the conflicting item"
    why_human: "Requires server 409 response; cannot simulate with static grep"
  - test: "RTL layout: switch app to Arabic, open form, swipe custom field row"
    expected: "Dismissible swipes start-to-end (right-to-left), delete background aligns left; parent picker chevron points left"
    why_human: "Directionality runtime behavior requires device/emulator"
---

# Phase 13: Item Form — Missing Fields and Parent/Child — Verification Report

**Phase Goal:** Fill all gaps in the create/edit item form to match the web frontend's field set.
**Verified:** 2026-05-15T01:35:00+02:00
**Status:** human_needed
**Re-verification:** No — initial verification

---

## Must-Haves

### Plan 13-01: State, controller, and l10n foundation

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | ItemFormState holds parentId, parentName, assetId, soldTo, soldPriceText, soldDate, soldNotes | ✓ VERIFIED | `item_form_controller.dart` lines 129–135: all seven fields declared; initial() sets them at lines 177–184 |
| 2 | ItemFormArgs.create accepts optional parentId and parentName | ✓ VERIFIED | Lines 18–24: `this.parentId`, `this.parentName` named params; == and hashCode include both (lines 42–51) |
| 3 | ItemFormController._buildUpdateRequest sends parentId, assetId, soldTo, soldPrice, soldTime, soldNotes to API | ✓ VERIFIED | Lines 600–641: `parentId: state.parentId`, `assetId: assetId ?? (…state.assetId…)`, `soldTo: state.soldTo.trim()`, `soldPrice: _parseNum(state.soldPriceText)`, `soldTime: state.soldDate`, `soldNotes: state.soldNotes.trim()` |
| 4 | ItemFormController._stateFromDetail loads parentId, parentName, assetId, soldTo, soldPriceText, soldDate, soldNotes from ItemDetail | ✓ VERIFIED | Lines 756–763: `parentId: detail.parent?.id`, `parentName: detail.parent?.name`, `assetId: detail.assetId`, `soldTo: detail.soldTo ?? ''`, `soldPriceText: detail.soldPrice?.toString() ?? ''`, `soldDate: detail.soldTime`, `setSoldDate: true`, `soldNotes: detail.soldNotes ?? ''` |
| 5 | All Phase 13 ARB strings exist in both app_en.arb and app_ar.arb | ✓ VERIFIED | Spot-checked: `itemFormParentItemLabel` (1 in en, 1 in ar), `itemForm409Conflict` (1 in each), `itemFormSoldDetailsSection` (1 in each), `itemFormCustomFieldsSection` (1 in each), `itemFormAssetIdLabel` (1 in each), `itemFormLockedParentBanner` (2 in ar — entry + @metadata), `itemFormDateClearTooltip` (1 in each) |

### Plan 13-02: Basic fields and parent picker widget

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 6 | Condition field is a full-width SegmentedButton<String> with New/Good/Fair/Poor segments and empty selection allowed | ✓ VERIFIED | `item_form_fields.dart` lines 206–240: `SegmentedButton<String>`, `emptySelectionAllowed: true`, 4 segments (New/Good/Fair/Poor), `showSelectedIcon: false` |
| 7 | assetId TextFormField appears after the name field in basic fields | ✓ VERIFIED | Lines 112–121: assetId `TextFormField` with `itemFormAssetIdLabel`/`itemFormAssetIdHint`, positioned after name field (line 102) |
| 8 | Parent item picker row shows selected parent name or hint, with clear icon when set | ✓ VERIFIED | Lines 311–371: `InkWell` row shows `state.parentName ?? l10n.itemFormParentItemHint`; `IconButton(Icons.close)` rendered when `state.parentId != null`; chevron otherwise |
| 9 | Tapping the parent row opens ItemParentPicker modal sheet with search and item list | ✓ VERIFIED | Lines 470–479: `_showParentPicker` calls `showModalBottomSheet` with `ItemParentPicker`; `excludeItemId: state.itemId` prevents circular reference |
| 10 | syncChildItemsLocations SwitchListTile appears only when a parent is set | ✓ VERIFIED | Lines 374–385: `AnimatedSwitcher` renders `SwitchListTile` only when `hasEditableParent` is true (`!isParentLocked && state.parentId != null && state.parentId!.isNotEmpty`) |
| 11 | Locked parent banner (HoomiCard) appears at top of form column when args.parentId is pre-filled | ✓ VERIFIED | Lines 65–99: `if (isParentLocked)` guard; `HoomiCard` with `Semantics` wrapping; `l10n.itemFormLockedParentBanner(...)` text |
| 12 | ItemParentPicker widget exists and fetches items via itemsRepositoryProvider | ✓ VERIFIED | `item_parent_picker.dart`: `ConsumerStatefulWidget`, `_load()` calls `ref.read(itemsRepositoryProvider).fetchItems(...)` with `pageSize: 50`; 350ms debounce timer present |

### Plan 13-03: Advanced sections and custom fields editor

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 13 | Status ExpansionTile (archived toggle) is first in the advanced sections list | ✓ VERIFIED | `item_form_advanced_sections.dart` lines 96–109: comment `// 1. Status`, first ExpansionTile in Column with `itemFormStatusSection` title; `SwitchListTile` for archived |
| 14 | Purchase ExpansionTile has a tappable purchase date picker field using showDatePicker | ✓ VERIFIED | Lines 111–143: `_buildDatePickerField` called for `purchaseTime`; helper uses `showDatePicker` with `initialDate: value ?? DateTime.now()` |
| 15 | Insurance ExpansionTile has Coverage Start and Coverage End date picker fields | ✓ VERIFIED | Lines 252–288: two `_buildDatePickerField` calls with `itemFormCoverageStartLabel`/`itemFormCoverageEndLabel`; `insured` SwitchListTile at line 198 |
| 16 | Sold Details ExpansionTile appears after Insurance with soldTo, soldPrice, soldDate, soldNotes fields | ✓ VERIFIED | Lines 291–358: `itemFormSoldDetailsSection`, 4 fields: soldTo TextFormField, soldPriceText TextFormField, soldDate `_buildDatePickerField`, soldNotes TextFormField; auto-expands when sold data present |
| 17 | Custom Fields section renders ItemCustomFieldsEditor replacing the coming-soon stub | ✓ VERIFIED | Lines 361–371: `ItemCustomFieldsEditor(fields: state.customFields, onChanged: ...)` — no stub text |
| 18 | ItemCustomFieldsEditor supports add, inline edit, swipe-to-dismiss with undo snackbar | ✓ VERIFIED | `item_custom_fields_editor.dart`: `_commitAdd()` adds field, `_buildEditRow()` inline edit, `Dismissible` with `_dismissField()` showing `ScaffoldMessenger.showSnackBar` with undo action; key re-indexing fix at lines 58–62; boolean field read-only guard at lines 120–131; RTL alignment fix at lines 327–334 |

### Plan 13-04: Screen wiring and 409 handling

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 19 (counted in 18 above) | — | — | — |

Note: The 18 truths above cover all 4 plans' must_haves. Plan 13-04's truths are covered under the combined score.

---

## Automated Checks

### flutter analyze lib/features/items/

```
0 errors
0 warnings
38 info (all in item_models.g.dart generated file and pre-existing lend_item_sheet/maintenance_form_sheet/lending_tab_view/maintenance_tab_view — none in Phase 13 files)
```

**Result: PASS — 0 errors, 0 warnings in Phase 13 files.**

### Key link verification (grep-based)

| From | To | Via | Status |
|------|----|-----|--------|
| ItemFormController.save | ItemFormState.conflictItemId | DioException 409 catch block | ✓ WIRED — lines 544–556 in controller |
| ItemFormScreen save button | ScaffoldMessenger 409 snackbar | postState.conflictItemId != null | ✓ WIRED — lines 75–89 in screen |
| ItemFormScreen save button | Generic retry snackbar | postState.status == failure | ✓ WIRED — lines 93–109 in screen; context.mounted guard at line 102 |
| ItemFormFields parent row | ItemParentPicker | showModalBottomSheet | ✓ WIRED — line 471 in fields; excludeItemId passed at line 476 |
| ItemFormAdvancedSections | ItemCustomFieldsEditor | direct widget instantiation | ✓ WIRED — line 365 in advanced sections |
| ItemFormScreen | ItemFormController.updateForm | all new params forwarded | ✓ WIRED — lines 161–202 (fields), 207–260 (advanced sections) |

### Code quality fixes (code review pass)

| Fix | Location | Status |
|-----|----------|--------|
| int.tryParse for quantity | controller line 608 | ✓ Present |
| context.mounted guard on retry snackbar | screen line 102 | ✓ Present |
| Key re-indexing after dismissal | custom_fields_editor lines 58–62 | ✓ Present |
| excludeItemId prevents circular parent | parent_picker line 177, fields line 476 | ✓ Present |
| insured SwitchListTile in insurance section | advanced_sections line 198 | ✓ Present |
| warrantyExpires date picker in warranty section | advanced_sections lines 162–176 | ✓ Present |
| 350ms debounce on parent picker search | parent_picker lines 47–49 | ✓ Present |
| Type-safe 409 handler (Map<String, dynamic>) | controller lines 547–549 | ✓ Present |
| RTL alignment fix for Dismissible background | custom_fields_editor lines 327–334 | ✓ Present |
| Boolean custom field read-only guard | custom_fields_editor lines 120–131 | ✓ Present |

### Anti-patterns

No TBD/FIXME/XXX debt markers found in Phase 13 files. No return null / placeholder stubs. No empty implementations.

---

## Human Verification Required

### 1. Full create-form smoke test

**Test:** Run the app (`flutter run`), open create item form, exercise every new field.
**Expected:**
- assetId field visible after name field
- Condition: 4 segments (New/Good/Fair/Poor); tap once selects, tap again deselects
- Parent picker row: "No parent item" hint, tap opens modal with search and item list
- Sync toggle appears after selecting a parent, hidden when cleared
- Advanced sections order: Status → Purchase → Warranty → Insurance → Sold Details → Custom Fields → Notes/Attachments
- Status section has Archived SwitchListTile
- Purchase, warranty, insurance (x2), sold date fields open date dialog on tap; clear button appears when date set
- Sold Details: 4 text/date fields, auto-expands when data present
- Custom fields: "No custom fields yet.", Add field inline (Text/Number type, name, value), swipe-left dismisses with red background and undo snackbar
**Why human:** UI rendering, modal sheets, date picker dialog, Dismissible gesture, AnimatedSwitcher

### 2. Edit form pre-population

**Test:** Open edit form for an item with condition='Good', parentId set, assetId, sold details, and custom fields.
**Expected:** Good segment pre-selected, parent name displayed in picker row, assetId populated, Sold Details section auto-expanded, custom field rows listed
**Why human:** Requires live API data; _stateFromDetail mapping visible only at runtime

### 3. 409 conflict snackbar

**Test:** Save an item whose assetId matches an existing item (or reproduce via dev server).
**Expected:** Snackbar "An item with this asset ID already exists." with "View Item" action that navigates to the conflicting item's detail screen.
**Why human:** Requires server to respond with 409 + body containing `itemId`

### 4. Sub-item locked parent banner

**Test:** From an item detail screen (Phase 12 "Create sub-item" action), open create form with parentId pre-set.
**Expected:** Locked parent banner at top of form, parent picker row absent, sync toggle absent.
**Why human:** Requires Phase 12 navigation trigger; locked-banner visibility depends on `args.parentId` passed via routing

### 5. RTL layout validation

**Test:** Switch device/emulator to Arabic locale, open form, inspect parent picker row and dismiss a custom field.
**Expected:** Chevron points left (Icons.chevron_left), Dismissible swipes right-to-left (startToEnd), delete background aligns left.
**Why human:** Directionality runtime behavior not verifiable by static analysis

---

## Score Summary

**18/18 must-haves verified by static analysis and code inspection.**
**0 errors from flutter analyze on Phase 13 files.**
**5 human verification items require device/server testing — no automated blockers.**

---

_Verified: 2026-05-15T01:35:00+02:00_
_Verifier: Claude (gsd-verifier)_
