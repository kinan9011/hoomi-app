# Phase 42: Item Detail Completeness - Context

**Gathered:** 2026-05-20
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous mode — no --interactive flag)

<domain>
## Phase Boundary

Item detail screen reaches full parity with web `/item/:id`. Specifically:
- Move History tab added (ITEM-01)
- Subitems section in Details tab (ITEM-02)
- Attachment grouping verified (ITEM-03)
- Purchase section gains lifetimeWarranty display (ITEM-04)
- Warranty section gains warrantyExpires (ITEM-05)
- Insurance section guarded by `insured` flag (ITEM-06)
- Sold section already present — verify (ITEM-07)
- QR/asset-ID card with print action (ITEM-08)
- Inline quantity +/- (ITEM-09)
- Duplicate dialog gains missing options: copyChildren, nameSuffix, quantityBehavior (ITEM-10)
- Save-as-template already wired — verify (ITEM-11)
- Create sub-item action already in popup — verify handler (ITEM-12)
- Show/hide toggle already wired — verify (ITEM-13)

</domain>

<decisions>
## Implementation Decisions

### ITEM-01: Move History Tab
- **D-01:** Add 6th tab to `ItemDetailScreen` (length: 5→6). Tab label: `l10n.tabMoveHistory` ("Moves"). Insert after ConditionHistory tab.
- **D-02:** New freezed model `ItemMoveEvent` in `item_models.dart`: `{required String id, ItemLocationSummary? fromLocation, required ItemLocationSummary toLocation, required DateTime movedAt}`.
- **D-03:** New paginated model `ItemMovesPage`: `{required List<ItemMoveEvent> items, String? nextCursor}`.
- **D-04:** New repository method `fetchMoveHistory(String itemId, {String? cursor, int limit = 25})` → `GET /api/v1/items/{id}/moves?cursor=...&limit=...`. Returns `ItemMovesPage`.
- **D-05:** New `ItemMoveHistoryNotifier` (StateNotifier) + `itemMoveHistoryProvider` family. State: `{status, items, nextCursor, isLoadingMore}`. Actions: `load()`, `loadMore()`.
- **D-06:** New `move_history_tab_view.dart` in `lib/features/items/ui/widgets/tabs/`. List of `ListTile` entries (from → to + timestamp). "Load more" button at bottom when nextCursor non-null. Loading indicator when `isLoadingMore`.
- **D-07:** Timestamp display: `DateFormat.yMd(locale).add_jm()` format. Show "Unknown location" when `fromLocation` is null (item was created at this location).

### ITEM-02: Subitems Section
- **D-08:** `ItemDetail` has no `children` field — fetch via `fetchItems(ItemsQuery(parentId: itemId, pageSize: 25))`. Add `parentId` filter to `ItemsQuery` if not already present (check `ItemsQuery.toQueryParameters()`).
- **D-09:** New `itemSubItemsProvider` (FutureProvider.family by itemId) — single-page fetch, no load-more.
- **D-10:** Add subitems `ExpansionTile` section to `ItemDetailSections`, rendered between Custom Fields and attachments. Each sub-item: `ListTile` with name, tap navigates to `ItemDetailScreen(itemId: subItem.id)`.
- **D-11:** Empty state: show `Text(l10n.noSubItems)` when list is empty. Only show section when parent has `parent == null` (top-level items only — avoid deeply nested subitem display).

### ITEM-03: Attachment Grouping
- **D-12:** Grouping logic already exists in `item_detail_sections.dart` (`attachmentOrder = ['warranty', 'manual', 'receipt', 'other']`). Verify each group renders a `SectionHeader` + list of `ItemAttachmentRow` when non-empty. Fix if any group is silently skipped.
- **D-13:** Groups should only render when non-empty. Add `if (grouped[key]!.isNotEmpty)` guard around each group's rendering block.

### ITEM-04: Purchase Details
- **D-14:** Purchase section exists. Add `lifetimeWarranty` display: when `item.lifetimeWarranty == true`, show a `Chip` or `_SectionText` with label `l10n.lifetimeWarrantyLabel` ("Lifetime Warranty ✓") at top of purchase children.
- **D-15:** No other purchase fields missing — price, purchaseFrom, purchaseTime already rendered.

### ITEM-05: Warranty Section
- **D-16:** Add `warrantyExpires` date display in warranty section: `'${l10n.warrantyExpiresLabel}: ${DateFormat.yMd(locale).format(item.warrantyExpires!)}'` when non-null.
- **D-17:** `warrantyDetails` already shown. No other gaps.

### ITEM-06: Insurance Section (conditional)
- **D-18:** Insurance `ExpansionTile` must be guarded: `if (item.insured) ExpansionTile(...)`. If currently always showing (unguarded), add the guard.

### ITEM-07: Sold/Disposed Section
- **D-19:** Already conditional on `soldTime != null`. Verify renders soldTo, soldPrice, soldNotes correctly. No changes needed if correct.

### ITEM-08: QR/Asset-ID Card
- **D-20:** Show `ItemQrCard` widget in Details tab when `item.assetId.isNotEmpty`. Place after location section in `ItemDetailSections`.
- **D-21:** `qr_flutter` already in pubspec (`qr_flutter: ^4.1.0`). Use `QrImageView(data: item.assetId, size: 150.0, backgroundColor: Colors.white)`.
- **D-22:** Print action: add `printing: ^5.13.0` and `pdf: ^3.11.0` to pubspec.yaml. Print button calls `Printing.layoutPdf(onLayout: (format) => makePdfWithQr(item.assetId, item.name, format))`.
- **D-23:** New `item_qr_card.dart` widget in `lib/features/items/ui/widgets/`. `HoomiCard` wrapping: QrImageView + asset ID text + FilledButton.tonal("Print") + name label.

### ITEM-09: Inline Quantity +/-
- **D-24:** Add `_QuantityControl` StatefulWidget within `ItemDetailSections` — render in the Information section after the main info rows.
- **D-25:** Row layout: `IconButton(Icons.remove_outlined)` — `Text('${item.quantity}', style: titleLarge)` — `IconButton(Icons.add_outlined)`. Centered horizontally.
- **D-26:** Disable minus `IconButton` when `item.quantity <= 1`.
- **D-27:** Tap calls controller method `patchQuantity(delta)` on `itemDetailControllerProvider(itemId)`. Controller: `repository.patchItem(id, ItemPatchRequest(quantity: detail.quantity + delta))`. Optimistic update: update local state immediately.
- **D-28:** `ItemPatchRequest` model — verify it has `quantity` field. If missing, add `@JsonKey(includeIfNull: false) int? quantity` and run build_runner.
- **D-29:** The `_QuantityControl` needs access to `WidgetRef` — make `ItemDetailSections` pass itemId down or lift it to a `Consumer` within the widget.

### ITEM-10: Duplicate Dialog — Missing Options
- **D-30:** `DuplicateItemDialog` already has `copyMaintenance`, `copyAttachments`, `copyCustomFields`. Missing: `copyChildren`, `nameSuffix`, `quantityBehavior`.
- **D-31:** Add to `_DuplicateItemDialogState`: `bool _copyChildren = false`, `String _nameSuffix = ' (Copy)'`, `String _quantityBehavior = 'keep'` (or `'reset'`).
- **D-32:** Add UI: `CheckboxListTile` for copyChildren. `TextFormField` for nameSuffix. `DropdownButtonFormField` for quantityBehavior (options: "Keep original" / "Set to 1").
- **D-33:** `ItemDuplicateRequest` model currently has 3 fields. Add: `@JsonKey(includeIfNull: false) bool? copyChildren`, `@JsonKey(includeIfNull: false) String? nameSuffix`, `@JsonKey(includeIfNull: false) String? quantityBehavior`. Run build_runner.

### ITEM-11: Save as Template
- **D-34:** Already fully wired in popup menu handler (line 120-139 of `item_detail_screen.dart`) with snackbar feedback. Verify `controller.saveAsTemplate()` returns `bool`. No implementation needed.

### ITEM-12: Create Sub-Item Action
- **D-35:** Popup has `createSubItemMenuLabel` (line 149). Verify the switch-case handler: look for `case 'createSubItem':`. If missing, add: `case 'createSubItem': context.push(AppRoutes.itemsNew, extra: {'parentId': itemId});` or equivalent via `ItemFormArgs.create(parentId: itemId)`.
- **D-36:** Verify `ItemFormArgs.create()` accepts `parentId` param. If not, add it. The `ItemCreateRequest` already has `parentId` field (line 376).

### ITEM-13: Show/Hide Toggle
- **D-37:** Already fully wired (`onPressed` at line 96-98 toggles `showAllFieldsProvider`). No implementation needed — verify it works end-to-end.

### Claude's Discretion
- ARB key naming: follow existing pattern (e.g., `tabMoveHistory`, `lifetimeWarrantyLabel`, `warrantyExpiresLabel`, `noSubItems`).
- Move History empty state: show `EmptyStateView` with appropriate icon and message.
- QR PDF layout: simple white page, centered QR code + item name + asset ID text. No logo/branding needed.
- `_QuantityControl` placement: directly below the `itemType`/`condition` rows in the Information card, above the attachment groupings.
- InsurancePolicyNumber and insuranceNotes fields: add to insurance section if not already present.
- Subitems section title: `l10n.subItemsSectionLabel` ("Sub-items").

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Item Detail Screen (primary file)
- `lib/features/items/ui/item_detail_screen.dart` — 5-tab screen, popup menu, showAll toggle, duplicate action
- `lib/features/items/ui/widgets/item_detail_sections.dart` — all Detail-tab sections (modify heavily)
- `lib/features/items/ui/widgets/item_detail_header.dart` — header widget
- `lib/features/items/ui/widgets/tabs/details_tab_view.dart` — Details tab wrapper

### Item Data Layer
- `lib/features/items/data/item_detail_controller.dart` — StateNotifier with duplicate, saveAsTemplate, patchItem actions
- `lib/features/items/data/items_repository.dart` — all API calls
- `lib/features/items/models/item_models.dart` — ItemDetail, ItemDuplicateRequest, ItemPatchRequest, ItemCreateRequest models (freezed — run build_runner after changes)

### Existing Tab Views (pattern reference)
- `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` — pagination + load-more pattern
- `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart` — simple list tab pattern
- `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` — tab with loading states

### Existing Action Widgets
- `lib/features/items/ui/widgets/duplicate_item_dialog.dart` — DuplicateItemDialog (extend with missing options)
- `lib/features/items/ui/item_form_screen.dart` — ItemFormScreen, ItemFormArgs (for create sub-item navigation)

### Design System
- `lib/core/theme/hoomi_colors.dart` — color tokens
- `lib/core/theme/hoomi_spacing.dart` — spacing constants
- `lib/core/widgets/hoomi_card.dart` — card wrapper
- `lib/core/widgets/section_header.dart` — section header widget
- `lib/core/widgets/empty_state_view.dart` — empty state display

### Routing
- `lib/core/routing/app_router.dart` — AppRoutes.itemsNew, itemDetail(id) routes

### Localizations
- `lib/l10n/app_en.arb` — ARB source (add new keys here)

### Requirements
- `.planning/REQUIREMENTS.md` §"ITEM — Item Detail Screen" — ITEM-01 through ITEM-13

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `ActivityTabView` — pattern for paginated tab: StateNotifier + initial load in `initState`, "Load more" FilledButton.tonal at bottom. Replicate for MoveHistoryTabView.
- `HoomiCard` — use for QR card wrapper; matches existing information/location card style.
- `ItemAttachmentRow` — already handles attachment display; used in grouped attachment rendering.
- `SectionHeader` — use for attachment group labels and subitems section.
- `EmptyStateView` — use for empty move history and empty subitems states.
- `QrImageView` (from `qr_flutter: ^4.1.0`) — already in pubspec, ready to use.

### Established Patterns
- All tabs use `ConsumerStatefulWidget` or `ConsumerWidget`; state via Riverpod `family` providers keyed by `itemId`.
- `ExpansionTile` is the standard for collapsible detail sections — do not deviate.
- Freezed models with `@JsonKey(includeIfNull: false)` for optional request fields. Must run `flutter pub run build_runner build --delete-conflicting-outputs` after model changes.
- AppBar popup menu: `PopupMenuButton<String>` with `switch (value)` handler. Follow existing `'duplicate'` / `'template'` cases.
- `ItemDetailSections` is a `ConsumerWidget` — can use `ref.watch()` for sub-providers.
- `showAllFieldsProvider` is `StateProvider.autoDispose<bool>` — already scoped to screen lifecycle.

### Integration Points
- `itemDetailControllerProvider(itemId)` — existing family provider; add `patchQuantity(int delta)` method here.
- `ItemsRepository` — add `fetchMoveHistory(itemId, {cursor, limit})` alongside existing item methods.
- `item_models.dart` — add `ItemMoveEvent`, `ItemMovesPage` models; extend `ItemDuplicateRequest` and `ItemPatchRequest`.
- `pubspec.yaml` — add `printing: ^5.13.0` and `pdf: ^3.11.0` for QR print action.
- Tab count: change `DefaultTabController(length: 5, ...)` to `length: 6` and add `Tab(text: l10n.tabMoveHistory)` + `MoveHistoryTabView(itemId: itemId)` in `TabBarView`.

### Known Gotchas
- `ItemDetail` has `parent` (ItemSummary?) but NO `children`/`subItems` list — must fetch separately.
- `ItemDuplicateRequest` currently only serializes 3 fields; adding new fields requires build_runner.
- Insurance section is currently an `ExpansionTile` without `insured` guard — add `if (item.insured)` wrapper.
- `warrantyExpires` field exists on `ItemDetail` model but may not be displayed in warranty `ExpansionTile` — add if missing.
- `lifetimeWarranty` is a `bool` field on `ItemDetail` — display as badge/chip in purchase section.

</code_context>

<specifics>
## Specific Ideas

- Move History tab should show directional arrows: "Location A → Location B" with timestamp below, matching web `/item/:id/moves` timeline.
- QR card: white card with centered QR code, item name as card title, asset ID below QR, print icon button in top-right corner of card.
- Inline quantity: keep it subtle — not a large control. Small `-` / `+` buttons flanking the quantity number, all in one row with the "Quantity" label.
- Subitems: show as compact `ListTile` cards with arrow icon (chevron_right) for navigation.

</specifics>

<deferred>
## Deferred Ideas

- Animated QR/barcode scanner from item detail (future phase — ITEMS-01 handles #assetId search)
- RTL layout for new Move History tab (deferred per PROJECT.md out-of-scope)
- Inline custom field editing from Details tab (edit form is the correct pattern)
- Sub-item list pagination beyond first 25 (navigates to items list for full view)

</deferred>
