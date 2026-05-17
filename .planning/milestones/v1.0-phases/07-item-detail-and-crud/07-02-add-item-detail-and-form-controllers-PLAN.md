---
phase: 7
plan: 07-02-add-item-detail-and-form-controllers
type: execute
wave: 2
depends_on:
  - 07-01-add-full-item-models-and-repository
files_modified:
  - lib/features/items/data/item_detail_controller.dart
  - lib/features/items/data/item_form_controller.dart
  - lib/features/items/data/items_controller.dart
  - test/features/items/item_detail_controller_test.dart
  - test/features/items/item_form_controller_test.dart
autonomous: true
requirements:
  - CRUD-02
  - CRUD-03
  - CRUD-04
  - INTG-03
must_haves:
  truths:
    - "D-06: New items require name, location, quantity, and value before saving."
    - "D-09: On create, save the item first, then upload selected media against the returned item ID."
    - "D-11: The first uploaded photo becomes the primary photo unless the user changes it."
    - "D-15: Delete requires confirmation, then returns to the items list and refreshes previous list/dashboard surfaces."
    - "INTG-03: Taxonomy/location count surfaces must be refreshable after item mutations can affect item counts."
  artifacts:
    - path: "lib/features/items/data/item_detail_controller.dart"
      provides: "Detail load, refresh, delete, and media mutation state"
    - path: "lib/features/items/data/item_form_controller.dart"
      provides: "Create/edit form validation, save, and media upload sequencing"
---

<objective>
Add dedicated item detail and item form controllers that load full detail data, preserve useful state during refresh and failures, validate create/edit required fields, sequence save-before-media uploads, and expose mutation results for UI and cross-surface refreshes.
</objective>

<requirements_addressed>
CRUD-02, CRUD-03, CRUD-04, INTG-03
</requirements_addressed>

<threat_model>
<assets>
- loaded full item details
- create/edit form values
- queued media drafts
- delete and media mutation state
- taxonomy count freshness
</assets>
<threats>
- T-07-04: MEDIUM availability risk if refresh or media errors wipe useful loaded detail content.
- T-07-05: HIGH integrity risk if create media uploads run before a backend item ID exists.
- T-07-06: MEDIUM stale-data risk if item mutations do not trigger list/dashboard/taxonomy refresh pathways.
</threats>
<mitigations>
- Controller tests assert previous detail remains visible during refresh failures and partial media failures.
- Form controller tests assert create calls `createItem` first and uploads queued media against the returned ID.
- Expose success events or return values that routing/UI can use to refresh `ItemsController`, dashboard, and taxonomy providers in later plans.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add item detail controller</title>
<files>lib/features/items/data/item_detail_controller.dart, test/features/items/item_detail_controller_test.dart</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-RESEARCH.md`
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/data/items_repository.dart`
- `lib/features/items/models/item_models.dart`
- `test/features/items/items_controller_test.dart`
</read_first>
<action>
Create `itemDetailControllerProvider` as a family keyed by item ID. Add `ItemDetailStatus` values for `initial`, `loading`, `loaded`, `notFound`, and `failure`, plus explicit booleans or enum state for `isRefreshing`, `deleteStatus`, and `mediaMutationStatus`.

The controller must:
- load `fetchItem`, `fetchItemPath`, and `fetchItemMaintenance` for the item ID;
- expose loaded `ItemDetail`, `List<ItemPathEntry>`, and `List<MaintenanceEntrySummary>`;
- treat typed not-found exceptions as `notFound`;
- preserve previous loaded detail during refresh failure;
- provide `refresh`, `retry`, `deleteItem`, `uploadPhoto`, `updateAttachment`, and `deleteAttachment` methods;
- keep partial media failures visible without clearing saved item detail.
</action>
<verify>
<automated>flutter test test/features/items/item_detail_controller_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/data/item_detail_controller.dart` exits 0.
- `grep -q "itemDetailControllerProvider" lib/features/items/data/item_detail_controller.dart` exits 0.
- `grep -q "fetchItemPath" lib/features/items/data/item_detail_controller.dart` exits 0.
- `grep -q "fetchItemMaintenance" lib/features/items/data/item_detail_controller.dart` exits 0.
- `grep -q "deleteItem" lib/features/items/data/item_detail_controller.dart` exits 0.
- `grep -q "preserve" test/features/items/item_detail_controller_test.dart` exits 0.
- `flutter test test/features/items/item_detail_controller_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add item create/edit form controller</title>
<files>lib/features/items/data/item_form_controller.dart, test/features/items/item_form_controller_test.dart</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- `lib/features/items/data/items_repository.dart`
- `lib/features/items/models/item_models.dart`
- `lib/features/locations/data/taxonomy_controller.dart`
</read_first>
<action>
Create an item form controller that supports create and edit modes. It must store form values for name, location ID, quantity, value, tags, condition, description/notes, purchase, warranty, insurance, custom fields, and queued media drafts.

Add validation that blocks save when name is blank, location ID is missing, quantity is absent or invalid, or value is absent or invalid. Expose field-level validation messages through a state object instead of snackbar-only feedback.

For create mode, save the item with `createItem`, then upload queued photo/media drafts to the returned item ID. The first queued photo must be uploaded with `primary=true` unless the user marked a different photo primary. After create/edit success, expose the saved item ID for routing to `/items/:id`.

For edit mode, call `updateItem` for full form saves and keep user-entered values visible when the save fails.
</action>
<verify>
<automated>flutter test test/features/items/item_form_controller_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/data/item_form_controller.dart` exits 0.
- `grep -q "itemFormControllerProvider" lib/features/items/data/item_form_controller.dart` exits 0.
- `grep -q "validate" lib/features/items/data/item_form_controller.dart` exits 0.
- `grep -q "createItem" lib/features/items/data/item_form_controller.dart` exits 0.
- `grep -q "uploadAttachment" lib/features/items/data/item_form_controller.dart` exits 0.
- `grep -q "primary" test/features/items/item_form_controller_test.dart` exits 0.
- `flutter test test/features/items/item_form_controller_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add list refresh hook for external item mutations</title>
<files>lib/features/items/data/items_controller.dart, test/features/items/items_controller_test.dart</files>
<read_first>
- `lib/features/items/data/items_controller.dart`
- `test/features/items/items_controller_test.dart`
- `.planning/phases/05-items-list-and-search/05-SUMMARY.md`
- `.planning/phases/06-locations-and-tags/06-SUMMARY.md`
</read_first>
<action>
Add a public method to `ItemsController` for external mutation refreshes, such as `refreshAfterItemMutation()`. It must reload page 1 with the current query, preserve useful previous items during failure, and clear selection if selected item IDs are no longer present after delete.

Do not change `ItemsQuery.toQueryParameters`, bulk edit value formats, search debounce, or load-more behavior.
</action>
<verify>
<automated>flutter test test/features/items/items_controller_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "refreshAfterItemMutation" lib/features/items/data/items_controller.dart` exits 0.
- `grep -q "refreshAfterItemMutation" test/features/items/items_controller_test.dart` exits 0.
- `flutter test test/features/items/items_controller_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/item_detail_controller_test.dart test/features/items/item_form_controller_test.dart test/features/items/items_controller_test.dart`
</verification>

<success_criteria>
- Item detail state supports load, refresh, not-found, error, delete, and media mutation states.
- Create/edit form state validates required fields and sequences media after item save.
- Item list can be refreshed after Phase 7 mutations without breaking Phase 5 semantics.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-02-SUMMARY.md`.
</output>
