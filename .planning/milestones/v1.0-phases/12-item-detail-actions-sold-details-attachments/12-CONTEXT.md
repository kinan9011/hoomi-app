# Phase 12: Item Detail — Actions, Sold Details, Attachments - Context

**Gathered:** 2026-05-14
**Status:** Ready for planning

<domain>
## Phase Boundary

Extend the existing item detail screen (established in Phases 7 and 11) with: (1) contextual action buttons for duplicate, create sub-item, and save-as-template; (2) sold details section and missing financial field displays; (3) attachment categorization with section headers; (4) primary photo flag with tap-to-set; and (5) a show/hide empty fields toggle. Scope is the Details tab of `ItemDetailScreen` and the associated data layer for duplicate/template API calls. No new routes are added except navigation to newly created items.

**In scope:**
- AppBar `PopupMenuButton` with 3 actions: Duplicate item, Create sub-item, Save as template
- Duplicate item: `AlertDialog` with checkboxes → `POST /items/{id}/duplicate` → navigate to new item
- Create sub-item: push item create screen with `parentId` pre-filled
- Save as template: `POST /templates` with current item data
- Add `soldTo`, `soldPrice`, `soldDate`, `soldNotes` nullable fields to `ItemDetail` model
- New "Sold" collapsible section in Details tab — visible only when `soldDate` is non-null
- Ensure `insuranceStartDate`/`insuranceEndDate` rows rendered in existing Insurance section
- Ensure `purchaseTime` row rendered in existing Purchase section
- Attachment categorization in Details tab: section headers per type (Photos, Warranty, Manuals, Receipts, Other)
- Primary photo: star icon overlay on gallery photos, tap → `PUT /items/{id}/attachments/{aid}` with `primary:true`
- Show/hide empty fields: eye icon in AppBar, `StateProvider<bool>`, default=show-all, resets on nav

**Out of scope:**
- Global templates screen (Phase 18)
- Attachment upload/delete (already in Phase 7)
- Item form missing fields (Phase 13)
- Any new top-level routes

</domain>

<decisions>
## Implementation Decisions

### Action Menu Placement
- **D-01:** Actions surfaced via `PopupMenuButton<String>` in AppBar (more-vert icon) — consistent with `items_search_field.dart` `PopupMenuButton<ItemsSort>` pattern.
- **D-02:** Duplicate item shows `AlertDialog` with 3 checkboxes: copy maintenance records, copy attachments, copy custom fields. User confirms before API call.
- **D-03:** Post-duplicate navigation: push to newly created item's detail screen. On failure: snackbar error with retry action.
- **D-04:** Create sub-item: push item create screen (`ItemFormScreen` or equivalent) with `parentId` pre-filled; parent item name shown as read-only banner at top of form.

### Sold Details & Financial Sections
- **D-05:** Add `soldTo` (String?), `soldPrice` (num? with `@JsonKey` nullable converters), `soldDate` (DateTime? with nullable date converter), `soldNotes` (String?) to `ItemDetail` freezed factory.
- **D-06:** New "Sold" collapsible section in the Details tab — conditional: only rendered when `detail.soldDate != null`. Same collapsible `ExpansionTile`/card pattern as existing advanced sections.
- **D-07:** Ensure `purchaseTime` is rendered as a "Purchase date" row in the existing Purchase collapsed section (add if not already present).
- **D-08:** Ensure `insuranceStartDate` and `insuranceEndDate` are rendered as rows in the existing Insurance collapsed section (add if not already present).

### Attachment Categorization
- **D-09:** Group attachments in Details tab by type using section headers: Photos, Warranty, Manuals, Receipts, Other. Each section only rendered when it has ≥1 attachment. Type mapping: `photo`→Photos, `warranty`→Warranty, `manual`→Manuals, `receipt`→Receipts, all others→Other.
- **D-10:** Primary photo: star icon (`Icons.star` / `Icons.star_border`) overlaid on each photo card in the Photos section. Tapping star calls `PUT /items/{id}/attachments/{aid}` with `primary: true`. Optimistic UI update — immediately re-render with new primary; revert on API error.
- **D-11:** Attachment API errors (primary photo, duplicate, template): snackbar with dismiss/retry — no full-screen error for secondary actions. Uses existing `AppException` pattern.

### Show/Hide Empty Fields Toggle
- **D-12:** Eye icon (`Icons.visibility` / `Icons.visibility_off`) as a secondary AppBar action alongside the more-vert menu.
- **D-13:** "Empty" definition: fields where value is `null` or empty string; entire sections hidden when all their constituent fields are empty.
- **D-14:** Default state: show all fields (eye-on). User taps to hide empty.
- **D-15:** State: `StateProvider<bool>` (or simple local `ValueNotifier`) — resets to show-all on every navigation. No cross-session persistence needed at this stage.

### Claude's Discretion
- Exact widget structure for attachment section headers (e.g., `ListTile` with subtitle style, `Padding`+`Text` divider style) — standard approach.
- Whether duplicate/template API calls use a dedicated repository method or extend `ItemDetailController` — implementer decides based on complexity.
- ARB key naming for new localization strings — follow existing snake_case pattern in `app_en.arb`/`app_ar.arb`.

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `PopupMenuButton<T>` — `lib/features/items/ui/widgets/items_search_field.dart` (pattern for AppBar action menus)
- `ItemAttachment` model with `primary` bool and `isPhoto` getter — `lib/features/items/models/item_models.dart`
- `ItemDetail` model with insurance/purchase fields already present — extend for sold fields
- `showModalBottomSheet` — established in `item_delete_dialog.dart` for confirmation sheets
- `HoomiCard`, `LoadingView`, `ErrorView`, `EmptyStateView` — `lib/core/widgets/`
- Tab widgets: `DetailsTabView`, `MaintenanceTabView`, etc. — `lib/features/items/ui/widgets/tabs/`
- `itemDetailControllerProvider(itemId)` — `lib/features/items/data/item_detail_controller.dart`

### Established Patterns
- `freezed` + `json_serializable` + `@JsonKey` nullable converters for all model fields
- `ConsumerWidget` + `ref.watch(itemDetailControllerProvider(itemId))` for state
- Collapsible `ExpansionTile` or card sections for advanced item detail fields (Phase 7 D-07)
- `AppException` → snackbar error flow for API calls
- ARB localization: all copy in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`
- `StateProvider` / `StateNotifierProvider` for local UI state

### Integration Points
- `ItemDetailScreen` AppBar `actions:` — add eye icon + `PopupMenuButton` here
- `DetailsTabView` — restructure attachment list into categorized sections; add sold/insurance/purchase field rows
- `ItemDetail` model — add 4 sold fields; run `dart run build_runner build --delete-conflicting-outputs`
- `ItemDetailController` (or new `ItemActionsController`) — add `duplicate()`, `saveAsTemplate()`, `setPrimaryPhoto(attachmentId)` methods
- Router — push to `/items/:newId` after duplicate; push to item create with parentId param

</code_context>

<specifics>
## Specific Ideas

- Attachment section headers should only appear when the type has items — no empty headers
- Sold section conditional on `soldDate != null` mirrors how Phase 7 advanced sections are conditionally prominent
- Duplicate dialog checkboxes default to all checked (user opt-out model)
- Primary photo star icon: use filled star (`Icons.star`, amber color) for primary, outline star (`Icons.star_border`) for non-primary photos in gallery

</specifics>

<deferred>
## Deferred Ideas

- None — discussion stayed within phase scope

</deferred>
