# Phase 13: Item Form — Missing Fields and Parent/Child - Context

**Gathered:** 2026-05-14
**Status:** Ready for planning

<domain>
## Phase Boundary

Fill all gaps in the create/edit item form to reach web-frontend field parity: parent item picker, condition segmented button, archived toggle, assetId, purchase/insurance date pickers, sold details section, and functional custom fields editor. Does NOT include attachment management (Phase 14).

</domain>

<decisions>
## Implementation Decisions

### Parent Item & Sub-Item Flow
- Parent item picker uses a modal bottom sheet with a search field + item list — reuses the existing `LocationSingleSelectPicker` / `TaxonomyPickerField` pattern.
- When the form is opened with a pre-filled `parentId` (create sub-item flow from Phase 12 AppBar), the parent is locked — shown as a read-only banner/chip at the top of the form (consistent with Phase 12 D-04).
- "Sync child items locations" toggle is placed immediately below the parent picker and only visible when a parent is set.
- 409 duplicate conflict on save shows a snackbar with a "View existing item" action button.

### Condition Field
- Replace the free-text `condition` `TextFormField` with a `SegmentedButton<String>` offering four values: New, Good, Fair, Poor.
- Legacy items with non-standard condition strings are mapped to the nearest value on load; empty / unset remains a valid state (no segment selected).
- "Not set" / empty is a valid option — no default enforced.

### Advanced Section Additions
- Purchase date (`purchaseTime`) uses a tappable read-only field that calls `showDatePicker` — same pattern as warranty expiry date.
- Insurance start and end dates use the same tap-to-open `showDatePicker` pattern as two separate fields within the existing Insurance `ExpansionTile`.
- Sold details (soldTo, soldPrice, soldDate, soldNotes) live in a new "Sold Details" `ExpansionTile` added after the Insurance section — mirrors the Phase 12 detail screen layout.
- `assetId` field is placed in basic fields (after the name field).
- `archived` toggle lives in a new "Status" `ExpansionTile` at the top of the advanced sections.

### Custom Fields Editor
- Supported types: Text and Number only (web frontend parity).
- Add-field UI: inline "Add field" row at the bottom of the custom fields list with a "+" `TextButton`.
- Editing: in-place — tapping a field row expands key/value inputs inline within the list.
- Delete: swipe-to-dismiss with an undo snackbar.

### Claude's Discretion
- Exact l10n key naming for new fields.
- Arabic translation values.
- Whether `ItemFormArgs` gains a named constructor `createSubItem({required String parentId})` or receives `parentId` as an optional parameter.
- Internal state field names for `soldPrice` (String text field + num parse, matching existing pattern).
- How to wire `soldDate` — whether it maps to an existing backend field (check `soldTime` in `ItemDetailModel`).

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `TaxonomyPickerField` + `LocationSingleSelectPicker` — the exact modal-sheet picker pattern to reuse for parent item search.
- `showDatePicker` used for warranty expiry — date tap pattern to replicate for purchaseTime, insuranceStartDate, insuranceEndDate, soldDate.
- `SwitchListTile` used for `lifetimeWarranty` and subscription toggles — pattern for `archived` and `syncChildItemsLocations`.
- `SegmentedButton<T>` is a standard Flutter M3 widget — no custom component needed.
- `ItemCustomField` model (with key, value, type) already exists in `item_models.dart`.
- `ItemFormAdvancedSections` already has Purchase, Warranty, Insurance, Custom Fields, Notes/Attachments `ExpansionTile` sections.

### Established Patterns
- `ItemFormState.copyWith` with nullable bool flags (`setPurchaseTime`, `setInsuranceStartDate`) handles optional DateTime fields — same pattern needed for `setSoldDate`.
- `onChanged` callback on `ItemFormFields` and `ItemFormAdvancedSections` passes named params — extend both signatures.
- All fields go through `_buildUpdateRequest` in `ItemFormController` before API call.
- `condition` is currently a `String` in state — changing to enum-backed `String` with 4 valid values.

### Integration Points
- `item_form_controller.dart`: add `parentId`, `assetId`, `soldTo`, `soldPrice` (text), `soldDate`, `soldNotes` to `ItemFormState`; extend `_buildUpdateRequest` and `_stateFromDetail`.
- `item_form_fields.dart`: add parent picker, assetId field, condition segmented button.
- `item_form_advanced_sections.dart`: add purchase date picker, insurance date pickers, Status section (archived), Sold Details section, replace custom fields stub.
- `ItemFormArgs`: extend `create` constructor with optional `parentId` and `parentName` for sub-item flow.
- New widget: `ItemCustomFieldsEditor` (inline list with add row and swipe-to-dismiss).
- New widget: `ItemParentPicker` (modal sheet with search + item list using existing items repository).

</code_context>

<specifics>
## Specific Ideas

- Phase 12 D-04 already established the "parent name banner at top of form" — that banner is the visual indicator when `parentId` is pre-filled and locked.
- The sold details section in the form should match the same fields visible on the Phase 12 detail screen (soldTime/soldDate, soldTo, soldPrice, soldNotes).
- Custom fields editor replaces the `ListTile(title: Text(l10n.itemFormCustomFieldEditingSoon))` stub in `ItemFormAdvancedSections`.

</specifics>

<deferred>
## Deferred Ideas

- Full attachment management in the form (Phase 14 scope).
- Boolean and Date custom field types (beyond Text/Number).
- Bulk delete of custom fields.
- Parent item breadcrumb navigation from sub-item form.

</deferred>
