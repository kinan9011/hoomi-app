---
phase: 5
plan: 05-06-add-bulk-selection-and-actions
type: execute
wave: 6
depends_on:
  - 05-05-build-item-cards-grid-and-pagination
files_modified:
  - lib/features/items/ui/items_list_screen.dart
  - lib/features/items/ui/widgets/item_card.dart
  - lib/features/items/ui/widgets/bulk_selection_bar.dart
  - lib/features/items/ui/widgets/bulk_action_sheet.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
  - test/features/items/items_list_screen_test.dart
autonomous: true
requirements:
  - ITEM-05
must_haves:
  truths:
    - "ITEM-05: Items screen supports long-press bulk selection and bulk actions."
    - "D-15: Bulk actions are limited to set location, add tags, remove tags, and set custom field."
    - "D-16: Long-press enters selection mode; tapping cards toggles selection while active."
    - "D-17: Bulk values use tokenized/manual inputs until Phase 6 pickers exist."
    - "D-18: Partial bulk-edit success shows updated count plus backend errors."
    - "D-19: Successful bulk edit exits selection, clears IDs, and refreshes current query."
  artifacts:
    - path: "lib/features/items/ui/widgets/bulk_selection_bar.dart"
      provides: "Selection mode toolbar"
    - path: "lib/features/items/ui/widgets/bulk_action_sheet.dart"
      provides: "Supported bulk action input and submission UI"
  key_links:
    - from: "ItemCard"
      to: "ItemsController.enterSelection/toggleSelection"
      via: "long press and selection tap callbacks"
      pattern: "enterSelection"
    - from: "BulkActionSheet"
      to: "ItemsController.applyBulkEdit"
      via: "submit callback"
      pattern: "applyBulkEdit"
---

<objective>
Add the Phase 5 bulk selection UI and supported bulk edit action sheet, wired to controller selection and bulk edit state.
</objective>

<requirements_addressed>
ITEM-05
</requirements_addressed>

<threat_model>
<assets>
- selected item IDs
- bulk action values
- backend bulk edit result
</assets>
<threats>
- T-05-14: MEDIUM tampering risk if unsupported bulk actions are exposed.
- T-05-15: MEDIUM integrity risk if users submit malformed UUIDs or unsupported custom fields.
- T-05-16: LOW usability risk if partial success hides backend errors.
</threats>
<mitigations>
- Render only the four supported action choices.
- Reuse tokenized/manual validation for location/tag values and constrain set-field to quantity.
- Surface updated count and backend errors after partial success.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute" tdd="true">
<title>Wire card selection mode and selection bar</title>
<files>lib/features/items/ui/items_list_screen.dart, lib/features/items/ui/widgets/item_card.dart, lib/features/items/ui/widgets/bulk_selection_bar.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/ui/widgets/item_card.dart`
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
</read_first>
<behavior>
- Long-pressing a card enters selection mode and selects that item.
- In selection mode, tapping cards toggles selection.
- Selection bar shows `{count} items selected`, clear selection, and bulk action menu entry.
- Selection state is visible by border/checkmark and semantic selected state.
- Cards still do not navigate to item details.
</behavior>
<action>
Create `BulkSelectionBar` and wire `ItemCard` callbacks:
- `onLongPress` calls `controller.enterSelection(item.id)`;
- when `state.isSelectionMode`, card tap calls `controller.toggleSelection(item.id)`;
- when not in selection mode, card tap is null and does not navigate.

`BulkSelectionBar` must show selected count, `Clear Item Selection`, and `Choose Bulk Edit Action`.

Add localized selected-count plural, clear selection, and bulk action menu strings in English and Arabic.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/bulk_selection_bar.dart` exits 0.
- `grep -q "onLongPress" lib/features/items/ui/widgets/item_card.dart lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "BulkSelectionBar" lib/features/items/ui/items_list_screen.dart` exits 0.
- `grep -q "itemsSelectedCount" lib/l10n/app_en.arb` exits 0.
- `! grep -q "goNamed" lib/features/items/ui/widgets/item_card.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute" tdd="true">
<title>Build supported bulk action sheet</title>
<files>lib/features/items/ui/widgets/bulk_action_sheet.dart, lib/features/items/ui/widgets/tokenized_id_input.dart, lib/features/items/ui/items_list_screen.dart, lib/l10n/app_en.arb, lib/l10n/app_ar.arb, test/features/items/items_list_screen_test.dart</files>
<read_first>
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/models/item_models.dart`
- `lib/features/items/ui/widgets/tokenized_id_input.dart`
- `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go`
</read_first>
<behavior>
- Sheet offers only Set Item Location, Add Tags to Items, Remove Tags from Items, and Set Custom Field.
- Set location accepts one valid location UUID.
- Add/remove tags accept one or more valid tag UUID chips.
- Set custom field accepts only `quantity` and a numeric value, then submits `quantity:value`.
- Full success, partial success, and total failure copy render from controller state.
</behavior>
<action>
Create `BulkActionSheet` and wire it from `BulkSelectionBar`.

UI actions:
- Set Item Location: one `TokenizedIdInput` chip; submit `BulkEditAction.setLocation` with the UUID string.
- Add Tags to Items: `TokenizedIdInput` chips; submit `BulkEditAction.addTags` with comma-separated UUIDs.
- Remove Tags from Items: `TokenizedIdInput` chips; submit `BulkEditAction.removeTags` with comma-separated UUIDs.
- Set Custom Field: show field name fixed to `quantity` and numeric value input; submit `BulkEditAction.setField` with `quantity:{value}`.

Render progress while `bulkEditStatus=submitting`, disable duplicate submission, and show localized success/partial/failure messages.

Per D-15 and Phase 5 research, do not expose delete, export, share, item detail, create/edit, attachment, scanner, or arbitrary custom-field actions.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart test/features/items/items_repository_test.dart test/features/items/items_list_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/bulk_action_sheet.dart` exits 0.
- `grep -q "Set Item Location" lib/l10n/app_en.arb` exits 0.
- `grep -q "Add Tags to Items" lib/l10n/app_en.arb` exits 0.
- `grep -q "Remove Tags from Items" lib/l10n/app_en.arb` exits 0.
- `grep -q "Set Custom Field" lib/l10n/app_en.arb` exits 0.
- `grep -q "quantity" lib/features/items/ui/widgets/bulk_action_sheet.dart` exits 0.
- `! grep -qi "delete" lib/features/items/ui/widgets/bulk_action_sheet.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart test/features/items/items_repository_test.dart test/features/items/items_list_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/items_controller_test.dart test/features/items/items_repository_test.dart test/features/items/items_list_screen_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Long-press selection and tap-toggle behavior work.
- Only backend-supported bulk edits are exposed.
- Success, partial success, and failure states are visible and recoverable.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-06-SUMMARY.md`.
</output>
