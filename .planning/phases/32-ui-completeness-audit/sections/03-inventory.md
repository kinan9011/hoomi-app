# Section 03: Inventory Audit

**Handoff lines:** 177-466
**Audited:** 2026-05-17

---

## A. Items List `/items` (lines 178-210)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/items` | EXISTS | `lib/core/routing/app_router.dart:317` |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| A1 | Search input | EXISTS | - | `lib/features/items/ui/widgets/items_search_field.dart:7` | ItemsSearchField widget |
| A2 | Search button / submit | EXISTS | - | `lib/features/items/ui/items_list_screen.dart:177` | onSubmitted handler |
| A3 | Location filter multi-select | EXISTS | - | `lib/features/items/ui/widgets/items_filter_sheet.dart:74` | LocationIds picker |
| A4 | Tag filter multi-select | EXISTS | - | `lib/features/items/ui/widgets/items_filter_sheet.dart:86` | TagIds picker |
| A5 | Options: include archived | PARTIAL | Minor | `lib/features/items/ui/widgets/items_filter_sheet.dart:12` | Filter sheet exists but no explicit archived toggle found in filter UI |
| A6 | Options: custom field selector | MISSING | Minor | - | No custom field filter in items_filter_sheet.dart; only custom fields in edit form |
| A7 | Options: negate tags | MISSING | Minor | - | No negate tags toggle in filter sheet |
| A8 | Options: photo filters | EXISTS | - | `lib/features/items/ui/widgets/items_filter_sheet.dart:124` | PhotoFilter enum selection |
| A9 | Options: order by / sort | EXISTS | - | `lib/features/items/ui/items_list_screen.dart:174` | onSortSelected handler |
| A10 | Options: reset filters | EXISTS | - | `lib/features/items/ui/items_list_screen.dart:196` | onClearAll handler |
| A11 | Tips popover (query syntax) | EXISTS | - | `lib/features/items/ui/widgets/items_search_tips_sheet.dart:6` | ItemsSearchTipsSheet |
| A12 | Asset ID search (`#assetId`) | EXISTS | - | `lib/features/items/ui/widgets/tokenized_id_input.dart:6` | TokenizedIdInput widget |
| A13 | Card vs table view toggle | EXISTS | - | `lib/features/items/ui/items_list_screen.dart:470` | ItemsViewMode enum, persisted |
| A14 | Table columns | EXISTS | - | `lib/features/items/ui/widgets/items_table_view.dart:48` | 5 DataColumns |
| A15 | Pagination / page size | EXISTS | - | `lib/features/items/ui/widgets/items_pagination_footer.dart` | Pagination footer widget |
| A16 | Table row selection | EXISTS | - | `lib/features/items/ui/widgets/items_table_view.dart:80` | onSelectChanged handler |
| A17 | Table sort columns | EXISTS | - | `lib/features/items/ui/widgets/items_table_view.dart:24` | sortColumnIndex logic |
| A18 | Bulk actions: set location | EXISTS | - | `lib/features/items/ui/widgets/bulk_action_sheet.dart:21` | BulkEditAction.setLocation |
| A19 | Bulk actions: add/remove tags | EXISTS | - | `lib/features/items/ui/widgets/bulk_action_sheet.dart:13` | BulkActionSheet widget |
| A20 | Bulk actions: set field/quantity | EXISTS | - | `lib/features/items/ui/widgets/bulk_action_sheet.dart:106` | quantity controller |
| A21 | Bulk selection bar | EXISTS | - | `lib/features/items/ui/widgets/bulk_selection_bar.dart` | BulkSelectionBar widget |
| A22 | Active filter chips | EXISTS | - | `lib/features/items/ui/widgets/active_filter_chips.dart` | ActiveFilterChips widget |
| A23 | Per-item dropdown (open/edit/duplicate/delete) | MISSING | Major | - | item_card.dart has no PopupMenu/dropdown actions |
| A24 | Export CSV | EXISTS | - | `lib/features/items/ui/items_list_screen.dart:103` | _AppBarAction.exportCsv |
| A25 | Import CSV | EXISTS | - | `lib/features/items/ui/items_list_screen.dart:102` | _onImportCsv handler |
| A26 | Export JSON (per-item) | MISSING | Minor | - | No per-item JSON export found |
| A27 | Row expansion (table) | MISSING | Minor | - | DataTable rows not expandable |

**Sub-section A coverage: 21/27 (78%)**

---

## B. Item Create Modal (lines 212-231)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/items/new` | EXISTS | `lib/core/routing/app_router.dart:321` |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| B1 | Name field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:103` | name input |
| B2 | Quantity field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:26` | quantityText param |
| B3 | Location picker | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:25` | locationId via TaxonomyPicker |
| B4 | Parent item picker | EXISTS | - | `lib/features/items/ui/widgets/item_parent_picker.dart` | ItemParentPicker widget |
| B5 | Tags field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:28` | tagIds param |
| B6 | Template selector | MISSING | Major | - | No template selector in create form; templates exist on /templates but not wired to create modal. Fix: add template picker to ItemFormFields |
| B7 | Item type (durable/consumable) | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:27` | type param |
| B8 | Condition (new/good/fair/poor) | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:29` | condition param |
| B9 | Low stock threshold | MISSING | Minor | - | No threshold field in form; model may support it but UI absent |
| B10 | Photo upload/capture/rotate/delete/primary | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:227` | Photo queue + reorder + delete |
| B11 | Receipt OCR | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:63` | OCR success/failure listeners |
| B12 | QR scanner / barcode lookup | EXISTS | - | `lib/core/routing/app_router.dart:324` (initialBarcode query param) | Barcode passed from scanner |
| B13 | Duplicate detection dialog | EXISTS | - | `lib/features/items/ui/widgets/duplicate_item_dialog.dart:11` | DuplicateItemDialog |
| B14 | Create-and-close action | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:21` | ItemFormScreen save |
| B15 | Create-and-add-another | MISSING | Minor | - | No "add another" flow in form screen |
| B16 | Description field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:30` | description param |
| B17 | Serial/model/manufacturer | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:32-34` | All three fields |
| B18 | Asset ID field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:37` | assetId param |
| B19 | Barcode field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:31` | barcode param |

**Sub-section B coverage: 15/19 (79%)**

---

## C. Item Detail `/item/:id` (lines 233-270)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/items/:id` | EXISTS | `lib/core/routing/app_router.dart:333` |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| C1 | Item name display | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:67` | headlineSmall text |
| C2 | Tags display | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:91-97` | Tag chips |
| C3 | Condition chip | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:82` | Condition chip |
| C4 | Quantity chip | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:73` | itemQuantityChip |
| C5 | Location display | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:86` | location.name |
| C6 | Asset ID display | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:87-89` | assetId text |
| C7 | Edit action | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:52` | edit_outlined icon |
| C8 | Delete action | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:58` | delete_outline icon |
| C9 | Share action | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:46` | share_outlined icon |
| C10 | Back navigation | EXISTS | - | `lib/features/items/ui/widgets/item_detail_header.dart:40` | arrow_back icon |
| C11 | Create subitem action | EXISTS | - | `lib/features/items/ui/item_detail_screen.dart:111` | 'subitem' menu case |
| C12 | Duplicate action | EXISTS | - | `lib/features/items/ui/item_detail_screen.dart:105` | 'duplicate' menu case |
| C13 | Save as template action | EXISTS | - | `lib/features/items/ui/item_detail_screen.dart:120` | 'template' menu case |
| C14 | Breadcrumb path | MISSING | Minor | - | No breadcrumb widget in header; back button only |
| C15 | Asset label / QR label maker | MISSING | Minor | - | No label/QR generation UI in detail view |
| C16 | 6 tabs (details, maintenance, lending, activity, condition history) | PARTIAL | Minor | `lib/features/items/ui/item_detail_screen.dart:170-175` | 5 tabs present; "Moves" is a filter in Activity tab per D-12, not a separate tab. See Platform Adaptations |
| C17 | Details tab | EXISTS | - | `lib/features/items/ui/widgets/tabs/details_tab_view.dart:19` | DetailsTabView |
| C18 | Maintenance tab | EXISTS | - | `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` | MaintenanceTabView |
| C19 | Lending tab | EXISTS | - | `lib/features/items/ui/widgets/tabs/lending_tab_view.dart:14` | LendingTabView |
| C20 | Activity tab | EXISTS | - | `lib/features/items/ui/widgets/tabs/activity_tab_view.dart:12` | ActivityTabView |
| C21 | Condition history tab | EXISTS | - | `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart:10` | ConditionHistoryTabView |
| C22 | Photo gallery (details tab) | EXISTS | - | `lib/features/items/ui/widgets/item_photo_gallery.dart:8` | ItemPhotoGallery |
| C23 | Item detail sections | EXISTS | - | `lib/features/items/ui/widgets/item_detail_sections.dart:10` | ItemDetailSections |

**Sub-section C coverage: 20/23 (87%)**

---

## D. Item Edit `/item/:id/edit` (lines 271-320)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/items/:id/edit` | EXISTS | `lib/core/routing/app_router.dart:336` |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| D1 | Name field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:103` | Shared with create |
| D2 | Location picker | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:25` | locationId |
| D3 | Parent item picker | EXISTS | - | `lib/features/items/ui/widgets/item_parent_picker.dart` | ItemParentPicker |
| D4 | Tags picker | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:28` | tagIds |
| D5 | Type (durable/consumable) | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:27` | type param |
| D6 | Condition selector | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:29` | condition |
| D7 | Quantity field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:26` | quantityText |
| D8 | Description field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:30` | description |
| D9 | Serial/model/manufacturer | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:32-34` | All three |
| D10 | Notes field | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:271` (onChanged param) | notes in form |
| D11 | Insured checkbox | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:323` | insured param |
| D12 | Archived checkbox | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:328` | archived param |
| D13 | Asset ID field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:37` | assetId |
| D14 | Custom fields editor | EXISTS | - | `lib/features/items/ui/widgets/item_custom_fields_editor.dart:7` | Add/remove/edit name-value |
| D15 | Attachments section | EXISTS | - | `lib/features/items/ui/widgets/item_form_attachment_section.dart:37` | Drag, picker, camera, list |
| D16 | Attachment drag-drop reorder | EXISTS | - | `lib/features/items/ui/widgets/item_form_attachment_section.dart:154` | drag_handle icon |
| D17 | Attachment view/delete/rename | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:230-241` | onRenameSaved, onDeleteSaved |
| D18 | Purchase fields | EXISTS | - | `lib/features/items/ui/widgets/item_form_advanced_sections.dart:19-20` | purchaseFrom, purchaseTime |
| D19 | Receipt OCR | EXISTS | - | `lib/features/items/ui/item_form_screen.dart:63` | OCR listener |
| D20 | Warranty fields (lifetime/expiry/details) | EXISTS | - | `lib/features/items/ui/widgets/item_form_advanced_sections.dart:31-34` | lifetimeWarranty, warrantyExpires, warrantyDetails |
| D21 | Insurance fields | EXISTS | - | `lib/features/items/ui/widgets/item_form_advanced_sections.dart:22-29` | Full insurance section |
| D22 | Sold fields | EXISTS | - | `lib/features/items/ui/widgets/item_form_advanced_sections.dart:36-40` | soldTo, soldPrice, soldDate, soldNotes |
| D23 | Advanced-view switch | MISSING | Minor | - | No explicit advanced/simple toggle; all sections displayed via ExpansionTile |
| D24 | Duplicate warning banner | MISSING | Minor | - | DuplicateItemDialog exists for duplication action, but no pre-existing-duplicate warning banner in edit form |
| D25 | Barcode field | EXISTS | - | `lib/features/items/ui/widgets/item_form_fields.dart:31` | barcode param |

**Sub-section D coverage: 23/25 (92%)**

---

## E. Item Sub-tabs (lines 321-367)

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| E1 | Activity: paginated timeline | EXISTS | - | `lib/features/items/ui/widgets/tabs/activity_tab_view.dart:89` | Load-more footer |
| E2 | Activity: event type filters | EXISTS | - | `lib/features/items/ui/widgets/activity_filter_chip_row.dart:48-59` | All/Moves/FieldChange/ConditionChange chips |
| E3 | Activity: color-coded dots | EXISTS | - | `lib/features/items/ui/widgets/activity_event_tile.dart` | Event tile with styling |
| E4 | Activity: load more button | EXISTS | - | `lib/features/items/ui/widgets/tabs/activity_tab_view.dart:102` | D-13 explicit button |
| E5 | Moves: move history | PLATFORM ADAPTATION | - | - | Moves integrated as Activity filter per D-12 (see Platform Adaptations) |
| E6 | Condition history: timeline | EXISTS | - | `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart:78` | Read-only timeline |
| E7 | Condition history: color-coded dots | EXISTS | - | `lib/features/items/ui/widgets/condition_entry_tile.dart:13-21` | green=new, blue=good, yellow=fair, red=poor |
| E8 | Condition history: date/actor/notes | EXISTS | - | `lib/features/items/ui/widgets/condition_entry_tile.dart:40` | Entry data rendered |
| E9 | Lending: current loan banner | EXISTS | - | `lib/features/items/ui/widgets/tabs/lending_tab_view.dart:65-71` | Empty state + active loan display |
| E10 | Lending: lend dialog (borrower/dates/notes) | EXISTS | - | `lib/features/items/ui/widgets/lend_item_sheet.dart:19-31` | borrower, notes, date controllers |
| E11 | Lending: mark returned | EXISTS | - | `lib/features/items/ui/widgets/lending_record_tile.dart:71` | assignment_return icon |
| E12 | Lending: history table | EXISTS | - | `lib/features/items/ui/widgets/lending_record_tile.dart:7` | LendingRecordTile list |
| E13 | Lending: delete record | EXISTS | - | `lib/features/items/ui/widgets/lending_record_tile.dart:77` | delete_outlined icon |
| E14 | Maintenance tab: item maintenance list | EXISTS | - | `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` | MaintenanceTabView |
| E15 | Maintenance tab: create entry | EXISTS | - | `lib/features/items/ui/widgets/maintenance_form_sheet.dart` | MaintenanceFormSheet |

**Sub-section E coverage: 15/15 (100%)** (with E5 as platform adaptation)

---

## F. Locations (lines 372-399)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/locations` | EXISTS | `lib/core/routing/app_router.dart:344` |
| `/location/:id` | **MISSING** | - |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| F1 | Location tree with item counts | EXISTS | - | `lib/features/locations/ui/widgets/location_tree_row.dart:71` | recursiveItemCount |
| F2 | Expand/collapse all | EXISTS | - | `lib/features/locations/ui/locations_screen.dart:59-62` | expandAll/collapseAll actions |
| F3 | Show/hide items toggle | EXISTS | - | `lib/features/locations/ui/locations_screen.dart:14` | toggleShowItems menu action |
| F4 | Create-location action | EXISTS | - | `lib/features/locations/ui/widgets/location_form_sheet.dart:9` | LocationFormSheet |
| F5 | Nested nodes (children) | EXISTS | - | `lib/features/locations/ui/widgets/location_tree_row.dart:100` | childCount, children rendering |
| F6 | Location detail page (`/location/:id`) | **MISSING** | **Critical** | - | No `/location/:id` route in GoRouter. Fix: add route + LocationDetailScreen with header, items list, child locations, edit/delete |
| F7 | Location edit dialog (name/description/parent) | EXISTS | - | `lib/features/locations/ui/widgets/location_form_sheet.dart:30-42` | name, description, parentId controllers |
| F8 | Location delete dialog | EXISTS | - | `lib/features/locations/ui/widgets/location_delete_dialog.dart:3` | LocationDeleteDialog |
| F9 | Location parent picker | EXISTS | - | `lib/features/locations/ui/widgets/location_parent_picker.dart` | LocationParentPicker widget |

**Sub-section F coverage: 8/9 (89%)**

---

## G. Tags (lines 400-411)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/tag/:id` | **MISSING** | - |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| G1 | Tag detail page (`/tag/:id`) | **MISSING** | **Critical** | - | No `/tag/:id` route in GoRouter. Tags managed via inline editor on locations page. Fix: add route + TagDetailScreen |
| G2 | Tag edit (name/description/color) | EXISTS | - | `lib/features/tags/ui/widgets/tag_inline_editor.dart:24-40` | name, description, color controllers |
| G3 | Tag delete dialog | EXISTS | - | `lib/features/tags/ui/widgets/tag_delete_dialog.dart:3` | TagDeleteDialog |
| G4 | Tag items list | MISSING | Major | - | No tag-scoped item list; inline editor doesn't show items for a tag. Fix: add items list to tag detail page |
| G5 | Tag color display | EXISTS | - | `lib/features/tags/ui/widgets/tag_inline_editor.dart:39` | Color picker/display |
| G6 | Tag board section | EXISTS | - | `lib/features/tags/ui/widgets/tag_board_section.dart:14` | TagBoardSection with edit/delete |

**Sub-section G coverage: 4/6 (67%)**

---

## H. Templates (lines 412-438)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/templates` | EXISTS | `lib/core/routing/app_router.dart:297` |
| `/template/:id` | **MISSING** | - |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| H1 | Template cards grid | EXISTS | - | `lib/features/templates/ui/templates_screen.dart:134` | Grid of template cards |
| H2 | Create template action | EXISTS | - | `lib/features/templates/ui/widgets/template_form_sheet.dart:85` | createTemplate method |
| H3 | Empty state | EXISTS | - | `lib/features/templates/ui/templates_screen.dart:5` | EmptyStateView import |
| H4 | Template form: name/description | EXISTS | - | `lib/features/templates/ui/widgets/template_form_sheet.dart:50-61` | name, description controllers |
| H5 | Template form: custom fields | MISSING | Major | - | Template form only has name/description; no custom fields add/remove. Fix: add custom field section to TemplateFormSheet |
| H6 | Template card: edit action | EXISTS | - | `lib/features/templates/ui/widgets/template_card.dart:105` | _TemplateAction.edit |
| H7 | Template card: duplicate | EXISTS | - | `lib/features/templates/ui/widgets/template_card.dart:107-110` | duplicateTemplate |
| H8 | Template card: delete | EXISTS | - | `lib/features/templates/ui/widgets/template_card.dart:118` | _TemplateAction.delete |
| H9 | Template card: create item from template | EXISTS | - | `lib/features/templates/ui/widgets/template_card.dart:12` | _TemplateAction.createItem |
| H10 | Template detail page (`/template/:id`) | **MISSING** | **Critical** | - | No `/template/:id` route in GoRouter. Fix: add route + TemplateDetailScreen |
| H11 | Template default fields | MISSING | Minor | - | Form has name/description only; no default field values (location, condition, etc.) |
| H12 | Pagination | EXISTS | - | `lib/features/templates/ui/templates_screen.dart:134` | Pagination footer referenced |

**Sub-section H coverage: 8/12 (67%)**

---

## I. Maintenance `/maintenance` (lines 440-442)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/maintenance` | EXISTS | `lib/core/routing/app_router.dart:293` |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| I1 | Global maintenance list | EXISTS | - | `lib/features/maintenance/ui/maintenance_screen.dart:13` | MaintenanceScreen with tabs |
| I2 | Maintenance entry cards | EXISTS | - | `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:14` | Date, cost, status |
| I3 | Create maintenance entry | EXISTS | - | `lib/features/items/ui/widgets/maintenance_form_sheet.dart` | MaintenanceFormSheet |
| I4 | Mark complete action | EXISTS | - | `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart:141` | Mark complete for scheduled |

**Sub-section I coverage: 4/4 (100%)**

---

## J. Calendar `/calendar` (lines 444-454)

### Route Audit

| Route | Status | File:Line |
|-------|--------|-----------|
| `/calendar` | EXISTS | `lib/core/routing/app_router.dart:301` |

### Feature Audit

| # | Feature | Status | Severity | File:Line | Notes |
|---|---------|--------|----------|-----------|-------|
| J1 | Month view | EXISTS | - | `lib/features/calendar/ui/calendar_screen.dart:26` | CalendarFormat.month default |
| J2 | Week view | EXISTS | - | `lib/features/calendar/ui/calendar_screen.dart:83` | CalendarFormat.week toggle |
| J3 | Month/week toggle | EXISTS | - | `lib/features/calendar/ui/calendar_screen.dart:72-84` | Toggle button |
| J4 | Today navigation | EXISTS | - | `lib/features/calendar/ui/calendar_screen.dart:176` | todayDecoration |
| J5 | Event cards | EXISTS | - | `lib/features/calendar/ui/widgets/calendar_event_card.dart:8` | CalendarEventCard |
| J6 | Filters (all/maintenance/warranty) | MISSING | Major | - | No filter chips for event type; only maintenance events shown. Fix: add CalendarFilter enum + chip row |
| J7 | Overdue/urgent state styling | PARTIAL | Minor | `lib/features/calendar/ui/widgets/calendar_event_card.dart:104` | _StatusBadge exists but no explicit overdue/urgent differentiation found |

**Sub-section J coverage: 5/7 (71%)**

---

## Excluded Routes (per CONTEXT.md)

| Route | Reason |
|-------|--------|
| `/assets/:id` | URL alias redirect to `/item/:id` — excluded per CONTEXT.md |
| `/a/:id` | URL alias redirect to `/item/:id` — excluded per CONTEXT.md |
| `/label/:id` | Platform-adapted: QR handled via scanner module, not URL route |

---

## Platform Adaptations

| Adaptation | Handoff Expects | Flutter Implementation | Reference |
|-----------|----------------|----------------------|-----------|
| Item detail sub-routes as tabs | `/item/:id/activity`, `/item/:id/moves`, `/item/:id/history`, `/item/:id/lending`, `/item/:id/maintenance` as separate routes | TabBar within ItemDetailScreen (5 tabs: Details, Maintenance, Lending, Activity, Condition History) | `lib/features/items/ui/item_detail_screen.dart:158-192` |
| Moves as activity filter | `/item/:id/moves` as separate route | Moves is a filter chip in Activity tab per D-12 design decision | `lib/features/items/ui/widgets/activity_filter_chip_row.dart:50` |
| Tags management inline | `/tag/:id` as standalone page | Tags managed via TagBoardSection inline editor on locations page | `lib/features/tags/ui/widgets/tag_board_section.dart:14` |
| Label/QR generation | `/label/:id` URL route | QR handled via scanner module; no dedicated label route | Scanner module |

---

## Gap Summary

### Critical Gaps (3)

| ID | Gap | Sub-section | Fix Recommendation |
|----|-----|-------------|-------------------|
| F6 | `/location/:id` route missing | F. Locations | Add GoRoute + LocationDetailScreen with header, items list, child locations, edit/delete actions |
| G1 | `/tag/:id` route missing | G. Tags | Add GoRoute + TagDetailScreen with color/name header, edit dialog, items list |
| H10 | `/template/:id` route missing | H. Templates | Add GoRoute + TemplateDetailScreen with detail/edit view |

### Major Gaps (4)

| ID | Gap | Sub-section | Fix Recommendation |
|----|-----|-------------|-------------------|
| A23 | Per-item dropdown actions (open/edit/duplicate/delete) on card | A. Items List | Add PopupMenuButton to ItemCard widget |
| B6 | Template selector in create form | B. Create Modal | Add template picker dropdown to ItemFormFields that pre-fills fields |
| G4 | Tag-scoped items list | G. Tags | Add items list section to tag detail page |
| H5 | Template custom fields in form | H. Templates | Add custom fields editor section to TemplateFormSheet |
| J6 | Calendar event type filters | J. Calendar | Add CalendarFilter enum + filter chip row (all/maintenance/warranty) |

### Minor Gaps (10)

| ID | Gap | Sub-section |
|----|-----|-------------|
| A5 | Include archived toggle in filter | A. Items List |
| A6 | Custom field selector filter | A. Items List |
| A7 | Negate tags toggle | A. Items List |
| A26 | Per-item JSON export | A. Items List |
| A27 | Table row expansion | A. Items List |
| B9 | Low stock threshold field | B. Create Modal |
| B15 | Create-and-add-another flow | B. Create Modal |
| C14 | Breadcrumb path in detail header | C. Item Detail |
| C15 | Asset label / QR label maker | C. Item Detail |
| D23 | Advanced-view toggle switch | D. Item Edit |
| D24 | Duplicate warning banner in edit | D. Item Edit |
| H11 | Template default field values | H. Templates |
| J7 | Overdue/urgent state differentiation | J. Calendar |

---

## Coverage

| Sub-section | Exists | Total | Percentage |
|-------------|--------|-------|------------|
| A. Items List | 21 | 27 | 78% |
| B. Item Create Modal | 15 | 19 | 79% |
| C. Item Detail | 20 | 23 | 87% |
| D. Item Edit | 23 | 25 | 92% |
| E. Item Sub-tabs | 15 | 15 | 100% |
| F. Locations | 8 | 9 | 89% |
| G. Tags | 4 | 6 | 67% |
| H. Templates | 8 | 12 | 67% |
| I. Maintenance | 4 | 4 | 100% |
| J. Calendar | 5 | 7 | 71% |

**Coverage: 123/147 (84%)**
