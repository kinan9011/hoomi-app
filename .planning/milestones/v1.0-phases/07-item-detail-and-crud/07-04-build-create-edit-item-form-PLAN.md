---
phase: 7
plan: 07-04-build-create-edit-item-form
type: execute
wave: 3
depends_on:
  - 07-02-add-item-detail-and-form-controllers
files_modified:
  - lib/features/items/ui/item_form_screen.dart
  - lib/features/items/ui/widgets/item_form_fields.dart
  - lib/features/items/ui/widgets/item_form_media_preview.dart
  - lib/features/items/ui/widgets/item_form_advanced_sections.dart
  - test/features/items/item_form_screen_test.dart
autonomous: true
requirements:
  - CRUD-03
  - INTG-02
must_haves:
  truths:
    - "CRUD-03: Create/edit item form supports item fields, location picker, tag selector, photo capture/gallery, and attachment upload."
    - "INTG-02: Item flows consume locations and tags through Phase 6 taxonomy pickers."
    - "D-05: Create/edit uses a single scrollable form rather than a multi-step wizard."
    - "D-06: New items require name, location, quantity, and value before saving."
    - "D-07: Advanced fields are grouped into collapsed sections: Purchase, Warranty, Insurance, Custom Fields, and Notes/Attachments."
    - "D-08: Media handling in the form is hybrid: primary photo/gallery preview appears inline; attachment management opens a focused sheet."
    - "D-17: After create or edit succeeds, open the saved item detail."
  artifacts:
    - path: "lib/features/items/ui/item_form_screen.dart"
      provides: "Create/edit single-scroll item form"
---

<objective>
Build the create/edit form UI using the form controller, Phase 6 taxonomy pickers, inline validation, inline media preview, advanced collapsed groups, and save success routing data.
</objective>

<requirements_addressed>
CRUD-03, INTG-02
</requirements_addressed>

<threat_model>
<assets>
- user-entered item fields
- selected location and tag IDs
- queued media drafts
- save mutation state
</assets>
<threats>
- T-07-10: HIGH data integrity risk if required fields are saved as blank or invalid values.
- T-07-11: MEDIUM usability risk if failed saves clear form values or queued media.
- T-07-12: MEDIUM integration risk if taxonomy picker selections submit labels instead of IDs.
</threats>
<mitigations>
- Widget and controller tests assert inline required-field errors and no repository call on invalid form.
- Preserve form values and queued media on create/edit failure.
- Use `LocationSingleSelectPicker` and `TagMultiSelectPicker` IDs directly in form payloads.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create single-scroll create/edit form screen</title>
<files>lib/features/items/ui/item_form_screen.dart, lib/features/items/ui/widgets/item_form_fields.dart, test/features/items/item_form_screen_test.dart</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- `lib/features/items/data/item_form_controller.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker_field.dart`
- `lib/features/items/ui/widgets/items_filter_sheet.dart`
- `lib/features/locations/ui/widgets/location_form_sheet.dart`
</read_first>
<action>
Create `ItemFormScreen` supporting create mode and edit mode. It must use a single vertical scroll on all breakpoints and must not introduce a wizard.

Add fields for item name, location, quantity, value, tags, condition, description/notes, serial number, model number, manufacturer, item type, and low-stock threshold. Use `LocationSingleSelectPicker` for location and `TagMultiSelectPicker` for tags through `TaxonomyPickerField`.

The top bar must show `Create Item` or `Edit Item` and a primary action `Create Item` or `Save Item Changes`. Submitting disables duplicate submission and keeps values visible.
</action>
<verify>
<automated>flutter test test/features/items/item_form_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/item_form_screen.dart` exits 0.
- `grep -q "ItemFormScreen" lib/features/items/ui/item_form_screen.dart` exits 0.
- `grep -q "LocationSingleSelectPicker" lib/features/items/ui -R` exits 0.
- `grep -q "TagMultiSelectPicker" lib/features/items/ui -R` exits 0.
- `grep -q "Create Item" lib/l10n/app_en.arb` exits 0.
- `grep -q "Save Item Changes" lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/item_form_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add inline validation and advanced collapsed sections</title>
<files>lib/features/items/ui/widgets/item_form_fields.dart, lib/features/items/ui/widgets/item_form_advanced_sections.dart, test/features/items/item_form_screen_test.dart</files>
<read_first>
- `lib/features/items/data/item_form_controller.dart`
- `lib/features/auth/ui/login_screen.dart`
- `lib/features/tags/ui/widgets/tag_inline_editor.dart`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Render inline validation errors for required name, location, quantity, and value near their fields. The exact localized English strings must match the UI-SPEC:
- `Enter an item name before saving.`
- `Choose a location before saving this item.`
- `Enter a quantity before saving this item.`
- `Enter a value before saving this item.`

Add collapsed advanced groups for Purchase, Warranty, Insurance, Custom Fields, and Notes/Attachments. The groups must default collapsed and remain accessible by keyboard on desktop.
</action>
<verify>
<automated>flutter test test/features/items/item_form_controller_test.dart test/features/items/item_form_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/item_form_advanced_sections.dart` exits 0.
- `grep -q "Enter an item name before saving" lib/l10n/app_en.arb` exits 0.
- `grep -q "Choose a location before saving this item" lib/l10n/app_en.arb` exits 0.
- `grep -q "Purchase" lib/features/items/ui/widgets/item_form_advanced_sections.dart` exits 0.
- `grep -q "Warranty" lib/features/items/ui/widgets/item_form_advanced_sections.dart` exits 0.
- `grep -q "Custom Fields" lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/item_form_controller_test.dart test/features/items/item_form_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add inline form media preview and queued-media feedback</title>
<files>lib/features/items/ui/widgets/item_form_media_preview.dart, lib/features/items/ui/item_form_screen.dart, test/features/items/item_form_screen_test.dart</files>
<read_first>
- `lib/features/items/data/item_form_controller.dart`
- `lib/features/items/models/item_models.dart`
- `pubspec.yaml`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Create an inline media preview shown near the top of the form. It must show selected primary photo, add/change photo action, gallery count, and queued upload warning `Save the item to upload queued media.` when media is waiting for a saved item ID.

Use `image_picker` as the dependency for user photo selection. Keep non-photo attachment management out of the main form body; it opens from the focused attachment sheet in plan 07-05.
</action>
<verify>
<automated>flutter test test/features/items/item_form_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/item_form_media_preview.dart` exits 0.
- `grep -q "image_picker" pubspec.yaml` exits 0.
- `grep -q "Save the item to upload queued media" lib/l10n/app_en.arb` exits 0.
- `grep -q "Add Item Photo" lib/features/items/ui/widgets/item_form_media_preview.dart lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/item_form_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/item_form_controller_test.dart test/features/items/item_form_screen_test.dart`
</verification>

<success_criteria>
- Create/edit form is single-scroll and validates required fields inline.
- Location and tag fields reuse Phase 6 taxonomy pickers.
- Advanced fields are collapsed by default.
- Save success exposes the saved item ID for detail navigation.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-04-SUMMARY.md`.
</output>
