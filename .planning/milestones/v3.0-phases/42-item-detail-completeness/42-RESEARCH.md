# Phase 42: Item Detail Completeness - Research

**Researched:** 2026-05-20
**Domain:** Flutter — ItemDetailScreen, Riverpod StateNotifier, Freezed models, qr_flutter, pdf/printing
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**ITEM-01 (Move History Tab)**
- D-01: Add 6th tab; label `l10n.tabMoveHistory` ("Moves"); insert after ConditionHistory.
- D-02: New freezed model `ItemMoveEvent`: `{id, fromLocation?, toLocation, movedAt}`.
- D-03: New paginated model `ItemMovesPage`: `{items, nextCursor?}`.
- D-04: Repository method `fetchMoveHistory(itemId, {cursor?, limit=25})` → `GET /api/v1/items/{id}/moves`.
- D-05: `ItemMoveHistoryNotifier` + `itemMoveHistoryProvider` family. State: `{status, items, nextCursor, isLoadingMore}`.
- D-06: New `move_history_tab_view.dart` in `tabs/`. ListTile list. "Load more" button. Loading indicator.
- D-07: Timestamp: `DateFormat.yMd(locale).add_jm()`. Null fromLocation → "Unknown location".

**ITEM-02 (Subitems Section)**
- D-08: Fetch via `fetchItems(ItemsQuery(parentId: itemId, pageSize: 25))`. Add `parentId` to `ItemsQuery` if missing.
- D-09: New `itemSubItemsProvider` (FutureProvider.family by itemId). Single-page, no load-more.
- D-10: Add subitems `ExpansionTile` to `ItemDetailSections` between Custom Fields and attachments.
- D-11: Empty state: `Text(l10n.noSubItems)`. Only show section when `item.parent == null`.

**ITEM-03 (Attachment Grouping)**
- D-12: Verify grouping logic in `item_detail_sections.dart`. Fix silently skipped groups.
- D-13: Add `if (grouped[key]!.isNotEmpty)` guard — already present in current code (confirmed).

**ITEM-04 (Purchase — lifetimeWarranty)**
- D-14: When `item.lifetimeWarranty == true`, show `Chip`/`_SectionText` with `l10n.lifetimeWarrantyLabel` at top of purchase children.
- D-15: price, purchaseFrom, purchaseTime already rendered.

**ITEM-05 (Warranty — warrantyExpires)**
- D-16: Add `warrantyExpires` date row when non-null.
- D-17: `warrantyDetails` already shown.

**ITEM-06 (Insurance — conditional)**
- D-18: Guard insurance `ExpansionTile` with `if (item.insured)`.

**ITEM-07 (Sold Section)**
- D-19: Already conditional on `soldTime != null`. Verify soldTo, soldPrice, soldNotes. No changes if correct.

**ITEM-08 (QR/Asset-ID Card)**
- D-20: Show `ItemQrCard` in Details tab after location section when `item.assetId.isNotEmpty`.
- D-21: `qr_flutter: ^4.1.0` already in pubspec.
- D-22: Add `printing: ^5.13.0` and `pdf: ^3.11.0` to pubspec.yaml.
- D-23: New `item_qr_card.dart` in `lib/features/items/ui/widgets/`.

**ITEM-09 (Inline Quantity)**
- D-24: `_QuantityControl` StatefulWidget in `ItemDetailSections`. Render in Information section.
- D-25: Row: `IconButton(remove)` — `Text(quantity)` — `IconButton(add)`.
- D-26: Disable minus when `quantity <= 1`.
- D-27: Tap calls `patchQuantity(delta)` on controller. Optimistic update.
- D-28: `ItemPatchRequest` already has `int? quantity` field — confirmed.
- D-29: `ItemDetailSections` is ConsumerWidget — can use `ref.watch()` directly.

**ITEM-10 (Duplicate Dialog — missing options)**
- D-30: Missing: `copyChildren`, `nameSuffix`, `quantityBehavior`.
- D-31: Add state: `bool _copyChildren = false`, `String _nameSuffix = ' (Copy)'`, `String _quantityBehavior = 'keep'`.
- D-32: Add UI: CheckboxListTile + TextFormField + DropdownButtonFormField.
- D-33: Extend `ItemDuplicateRequest` with 3 new `@JsonKey(includeIfNull: false)` fields. Run build_runner.

**ITEM-11 (Save as Template)**
- D-34: Already fully wired (lines 120-139 item_detail_screen.dart). Verify only.

**ITEM-12 (Create Sub-Item)**
- D-35: Already wired at line 111-119 (`case 'subitem'`). Handler navigates to itemsNew with parentId query param. Verify works.
- D-36: `ItemCreateRequest` already has `parentId` field (line 376 of item_models.dart).

**ITEM-13 (Show/Hide Toggle)**
- D-37: Already fully wired (lines 96-98). Verify only.

### Claude's Discretion
- ARB key naming: follow existing pattern.
- Move History empty state: `EmptyStateView` with appropriate icon.
- QR PDF layout: simple white page, centered QR + item name + asset ID. No branding.
- `_QuantityControl` placement: below itemType/condition rows in Information card.
- `insurancePolicyNumber` and `insuranceNotes`: add to insurance section if not present.
- Subitems section title: `l10n.subItemsSectionLabel` ("Sub-items").

### Deferred Ideas (OUT OF SCOPE)
- Animated QR/barcode scanner from item detail
- RTL layout for new Move History tab
- Inline custom field editing
- Sub-item list pagination beyond first 25
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| ITEM-01 | Move History tab — location-change timeline with load-more pagination | New tab, new models, new repository method, new StateNotifier |
| ITEM-02 | Subitems list in Details tab | FutureProvider fetching items with parentId filter; ItemsQuery needs parentId param |
| ITEM-03 | Attachment grouping by type | Already grouped; D-13 guard already present in code — verify only |
| ITEM-04 | Purchase section with lifetimeWarranty flag | `item.lifetimeWarranty` bool field confirmed on `ItemDetail` |
| ITEM-05 | Warranty section with warrantyExpires date | `item.warrantyExpires` field confirmed on `ItemDetail` |
| ITEM-06 | Insurance section conditional on insured flag | `item.insured` bool field confirmed on `ItemDetail`; guard missing |
| ITEM-07 | Sold/disposed section when sold | Already conditional on `soldTime != null` — verify fields |
| ITEM-08 | QR/asset-ID card with print action | `qr_flutter` present; `printing`+`pdf` must be added to pubspec |
| ITEM-09 | Inline quantity +/- from Details tab | `ItemPatchRequest.quantity` confirmed; controller `patchItem` confirmed; patchQuantity method to add |
| ITEM-10 | Duplicate dialog with full options | `ItemDuplicateRequest` has 3 fields; add 3 more + build_runner |
| ITEM-11 | Save as template from actions menu | Fully wired — verify only |
| ITEM-12 | Create sub-item from header action | Fully wired — verify handler compiles and navigates correctly |
| ITEM-13 | Show/hide empty fields toggle | Fully wired — verify only |
</phase_requirements>

---

## Summary

Phase 42 brings the Flutter item detail screen to full parity with the web `/item/:id` page. The codebase is well-structured and roughly 60% of the work is either already wired (ITEM-07, ITEM-11, ITEM-12, ITEM-13) or trivially verifiable. The heavier work is: (1) the new Move History tab (new models + provider + repository method + UI), (2) the subitems section (new provider + `ItemsQuery.parentId`), (3) the QR card with print action (new widget + two pubspec deps + PDF rendering), and (4) extending the duplicate dialog with 3 new fields (model + build_runner + UI).

All model fields needed for display (lifetimeWarranty, warrantyExpires, insured, soldTime, assetId, quantity) are already present on `ItemDetail`. `ItemPatchRequest` already has `int? quantity`. `ItemCreateRequest` already has `String? parentId`. The only model changes needed are: add `parentId` to `ItemsQuery.toQueryParameters()`, add 3 fields to `ItemDuplicateRequest`, and create the two new freezed models `ItemMoveEvent` + `ItemMovesPage`.

The attachment grouping guard (`if (grouped[key]!.isNotEmpty)`) is already present in `item_detail_sections.dart`. No fix needed for ITEM-03 beyond verification.

**Primary recommendation:** Wave 1 = data layer + models + pubspec (parallelizable); Wave 2 = UI widgets; Wave 3 = integration + verification tasks.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Move History tab (ITEM-01) | Frontend (Flutter) | API (read-only) | UI consumes existing `/api/v1/items/{id}/moves` endpoint |
| Subitems list (ITEM-02) | Frontend (Flutter) | API (read-only) | Reuses existing `fetchItems` with parentId filter |
| Attachment grouping (ITEM-03) | Frontend (Flutter) | — | Pure UI concern; API returns flat attachment list |
| QR card + print (ITEM-08) | Frontend (Flutter) | — | All rendering done client-side via qr_flutter + pdf |
| Inline quantity (ITEM-09) | Frontend (Flutter) | API (PATCH) | `PATCH /api/v1/items/{id}` already exists |
| Duplicate options (ITEM-10) | Frontend (Flutter) | API (POST) | `POST /api/v1/items/{id}/duplicate` already exists |
| All "verify" items (ITEM-07,11,12,13) | Frontend (Flutter) | — | Already implemented; code path verification only |

---

## Standard Stack

### Core (all already in project)
| Library | Version | Purpose | Status |
|---------|---------|---------|--------|
| flutter_riverpod | existing | State management (StateNotifier, FutureProvider) | In use |
| freezed / freezed_annotation | existing | Immutable models + code gen | In use |
| json_annotation / json_serializable | existing | JSON serialization | In use |
| go_router | existing | Navigation (context.push with queryParameters) | In use |
| intl | existing | DateFormat for timestamps | In use |
| qr_flutter | ^4.1.0 | QR code rendering | Already in pubspec [VERIFIED: pubspec.yaml] |

### New Dependencies Required
| Library | Version | Purpose | Status |
|---------|---------|---------|--------|
| printing | ^5.13.0 | PDF print/share action | Must add to pubspec [ASSUMED] |
| pdf | ^3.11.0 | PDF document construction | Must add to pubspec [ASSUMED] |

**Installation (new deps only):**
```bash
flutter pub add printing:'^5.13.0' pdf:'^3.11.0'
```

---

## Package Legitimacy Audit

| Package | Registry | Notes | slopcheck | Disposition |
|---------|----------|-------|-----------|-------------|
| printing | pub.dev | Well-known Flutter printing package by NicolaVerbeeck/baseflow | [ASSUMED] | Approved — verify on pub.dev before install |
| pdf | pub.dev | Companion to printing, same authors | [ASSUMED] | Approved — verify on pub.dev before install |

*slopcheck not run (Dart/pub.dev ecosystem, not npm). Both packages are well-established in the Flutter ecosystem per training knowledge. Verify at pub.dev/packages/printing and pub.dev/packages/pdf before adding.*

---

## Architecture Patterns

### Recommended File Structure (new files only)
```
lib/features/items/
├── models/
│   └── item_models.dart              # add ItemMoveEvent, ItemMovesPage, extend ItemDuplicateRequest
├── data/
│   ├── items_repository.dart         # add fetchMoveHistory(); add parentId to ItemsQuery
│   └── move_history_tab_controller.dart  # NEW: ItemMoveHistoryNotifier + provider
├── ui/widgets/
│   ├── item_qr_card.dart             # NEW: QR card widget
│   └── tabs/
│       └── move_history_tab_view.dart    # NEW: MoveHistoryTabView
```

### Pattern 1: Paginated Tab (copy from ActivityTabView)
```dart
// Source: lib/features/items/ui/widgets/tabs/activity_tab_view.dart
class MoveHistoryTabView extends ConsumerStatefulWidget { ... }
class _MoveHistoryTabViewState extends ConsumerState<MoveHistoryTabView>
    with AutomaticKeepAliveClientMixin {
  bool get wantKeepAlive => true;

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(itemMoveHistoryProvider(widget.itemId).notifier).load();
    });
  }
}
```

### Pattern 2: FutureProvider.family for subitems
```dart
// Source: Riverpod pattern used throughout codebase
final itemSubItemsProvider = FutureProvider.autoDispose
    .family<List<ItemSummary>, String>((ref, itemId) async {
  final repo = ref.read(itemsRepositoryProvider);
  final page = await repo.fetchItems(
    const ItemsQuery().copyWith(parentId: itemId, pageSize: 25),
  );
  return page.items;
});
```

### Pattern 3: Freezed model extension (add fields)
```dart
// Source: lib/features/items/models/item_models.dart pattern
@freezed
class ItemDuplicateRequest with _$ItemDuplicateRequest {
  const factory ItemDuplicateRequest({
    @Default(true) bool copyMaintenance,
    @Default(true) bool copyAttachments,
    @Default(true) bool copyCustomFields,
    @JsonKey(includeIfNull: false) bool? copyChildren,      // NEW
    @JsonKey(includeIfNull: false) String? nameSuffix,      // NEW
    @JsonKey(includeIfNull: false) String? quantityBehavior, // NEW
  }) = _ItemDuplicateRequest;
}
```

### Pattern 4: Insurance guard
```dart
// Current (WRONG — no guard):
ExpansionTile(title: Text(l10n.insuranceSection), ...)

// Fixed (D-18):
if (item.insured)
  ExpansionTile(title: Text(l10n.insuranceSection), ...)
```

### Pattern 5: patchQuantity on controller
```dart
// Add to ItemDetailController (lib/features/items/data/item_detail_controller.dart)
Future<void> patchQuantity(int delta) async {
  final current = state.detail?.quantity ?? 1;
  final newQty = (current + delta).clamp(1, 9999);
  // Optimistic update
  state = state.copyWith(detail: state.detail?.copyWith(quantity: newQty));
  await repository.patchItem(itemId, ItemPatchRequest(quantity: newQty));
}
```

### Anti-Patterns to Avoid
- **Do NOT** use `ConsumerStatefulWidget` for `_QuantityControl` — it's nested inside `ItemDetailSections` which is already a `ConsumerWidget`. Use a simple `StatelessWidget` + pass `itemId` down, or lift to a `Consumer` child widget.
- **Do NOT** add `parentId` filter directly to `ItemsQuery`'s `toQueryParameters()` without also adding the field to the freezed constructor — build_runner must regenerate.
- **Do NOT** skip `AutomaticKeepAliveClientMixin` in `MoveHistoryTabView` — tab state is lost on scroll without it.
- **Do NOT** call `build_runner` only once — run `--delete-conflicting-outputs` when multiple freezed files change in the same pass.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| QR code rendering | Custom canvas painter | `QrImageView` from qr_flutter | Handles error correction, sizing, padding |
| PDF generation | Manual byte construction | `pdf` package `PdfPageFormat` + `pw.Center` | Handles page dimensions, DPI, text layout |
| PDF printing/sharing | Platform channel | `Printing.layoutPdf()` | Handles iOS/Android print dialogs natively |
| Paginated list state | Custom list+page tracking | Copy ActivityTabView StateNotifier pattern | Established pattern with loading/error/more states |
| Date formatting | Custom format strings | `DateFormat.yMd(locale).add_jm()` | Locale-aware, already used throughout codebase |

---

## Verified State of Existing Code

### ITEM-07 (Sold Section) — VERIFIED COMPLETE [VERIFIED: source read]
Lines 219-247 of `item_detail_sections.dart`: `if (item.soldTime != null)` guard present. Renders soldTime, soldTo, soldPrice, soldNotes. No changes needed.

### ITEM-11 (Save as Template) — VERIFIED COMPLETE [VERIFIED: source read]
Lines 120-139 of `item_detail_screen.dart`: `case 'template':` handler calls `controller.saveAsTemplate()` with snackbar feedback including retry action.

### ITEM-12 (Create Sub-Item) — VERIFIED COMPLETE [VERIFIED: source read]
Lines 111-119 of `item_detail_screen.dart`: `case 'subitem':` handler does `context.push(Uri(path: AppRoutes.itemsNew, queryParameters: {'parentId': itemId}).toString())`. `ItemCreateRequest.parentId` exists at model line 376.

### ITEM-13 (Show/Hide Toggle) — VERIFIED COMPLETE [VERIFIED: source read]
Lines 96-98 of `item_detail_screen.dart`: `onPressed` toggles `showAllFieldsProvider`. Already wired.

### ITEM-03 (Attachment Grouping) — VERIFIED COMPLETE [VERIFIED: source read]
Lines 303-321 of `item_detail_sections.dart`: `for (final type in attachmentOrder) if ((grouped[type] ?? []).isNotEmpty)` — guard is already present. Renders `SectionHeader` + `ItemAttachmentRow` list per group.

### ItemPatchRequest.quantity — VERIFIED PRESENT [VERIFIED: source read]
Line 470: `int? quantity` field exists. No model change needed for ITEM-09.

### ItemCreateRequest.parentId — VERIFIED PRESENT [VERIFIED: source read]
Line 376: `@JsonKey(includeIfNull: false) String? parentId`. No model change needed for ITEM-12.

### ItemDetail.insured — VERIFIED PRESENT [VERIFIED: source read]
Line 137: `@Default(false) bool insured`. Insurance guard (D-18) is a UI-only fix.

### ItemDetail.lifetimeWarranty — VERIFIED PRESENT [VERIFIED: source read]
Line 151: `@Default(false) bool lifetimeWarranty`. Display chip is UI-only addition.

### ItemDetail.warrantyExpires — VERIFIED PRESENT [VERIFIED: source read]
Line 156: `DateTime? warrantyExpires`. Display row is UI-only addition.

### ItemsQuery.parentId — MISSING [VERIFIED: source read]
`ItemsQuery` freezed constructor (lines 234-243) has no `parentId` field. Must add field + update `toQueryParameters()` + run build_runner.

### ItemDuplicateRequest fields — PARTIAL [VERIFIED: source read]
Lines 722-731: Only 3 fields (copyMaintenance, copyAttachments, copyCustomFields). Must add copyChildren, nameSuffix, quantityBehavior + run build_runner.

### patchQuantity on controller — MISSING [VERIFIED: source read]
`grep` confirmed no `patchQuantity` in controller. Must add method.

### `printing`/`pdf` in pubspec — MISSING [VERIFIED: pubspec grep]
Only `qr_flutter: ^4.1.0` present. `printing` and `pdf` packages absent.

### Tab count — VERIFIED: 5 tabs currently [VERIFIED: source read]
`DefaultTabController(length: 5, ...)` at line 79. Must change to 6.

---

## Common Pitfalls

### Pitfall 1: build_runner must run after every freezed model change
**What goes wrong:** Stale `.freezed.dart` and `.g.dart` files cause compile errors referencing missing fields.
**How to avoid:** Run `flutter pub run build_runner build --delete-conflicting-outputs` after ALL model changes in a single pass. Group model edits into one wave before build_runner task.
**Warning signs:** `The getter 'copyChildren' isn't defined` or similar at compile time.

### Pitfall 2: ItemsQuery.parentId needs both model field and toQueryParameters() update
**What goes wrong:** Adding parentId to freezed constructor but not to `toQueryParameters()` means the filter is silently never sent to the API.
**How to avoid:** Edit both the constructor and the method in the same task. Verify the generated `.g.dart` includes the field.

### Pitfall 3: InsurancePolicyNumber and insuranceNotes not displayed
**What goes wrong:** `item.insurancePolicyNumber` and `item.insuranceNotes` fields exist on `ItemDetail` (lines 139, 150) but are NOT rendered in the insurance `ExpansionTile` children in `item_detail_sections.dart`. The current insurance section only shows provider, value, start/end dates.
**How to avoid:** Add display rows for these two fields inside the insurance section (Claude's Discretion scope).

### Pitfall 4: MoveHistoryTabView without AutomaticKeepAliveClientMixin
**What goes wrong:** Loaded move history items are discarded when user swipes to another tab and back.
**How to avoid:** Add `with AutomaticKeepAliveClientMixin` and `bool get wantKeepAlive => true` and call `super.build(context)` — exactly as ActivityTabView does.

### Pitfall 5: _QuantityControl needs WidgetRef
**What goes wrong:** `ItemDetailSections` is a `ConsumerWidget` so `ref` is available in `build()`. A nested `_QuantityControl` as `StatelessWidget` has no `ref`. 
**How to avoid:** Either (a) inline the quantity row directly in `ItemDetailSections.build()` with a `Consumer` wrapper, or (b) pass `itemId` + a callback down to `_QuantityControl`. Option (a) is simpler.

### Pitfall 6: QR card shown when assetId is empty string
**What goes wrong:** `item.assetId` is `required String` (always present) but may be an empty string for items without assigned asset IDs.
**How to avoid:** Guard with `if (item.assetId.isNotEmpty)` as specified in D-20.

---

## New ARB Keys Required

All keys below are absent from `app_en.arb` (verified by grep returning no output):

| Key | English Value | Used In |
|-----|--------------|---------|
| `tabMoveHistory` | `"Moves"` | Tab label |
| `moveHistoryEmpty` | `"No location changes recorded"` | Empty state |
| `moveHistoryLoadMore` | `"Load more"` | Load-more button |
| `moveHistoryUnknownLocation` | `"Unknown location"` | Null fromLocation |
| `lifetimeWarrantyLabel` | `"Lifetime Warranty"` | Purchase section chip |
| `warrantyExpiresLabel` | `"Warranty expires"` | Warranty section row |
| `noSubItems` | `"No sub-items"` | Subitems empty state |
| `subItemsSectionLabel` | `"Sub-items"` | Subitems section title |
| `itemQrCardPrintButton` | `"Print"` | QR card print button |
| `duplicateItemCopyChildren` | `"Copy sub-items"` | Duplicate dialog checkbox |
| `duplicateItemNameSuffix` | `"Name suffix"` | Duplicate dialog text field |
| `duplicateItemQuantityBehavior` | `"Quantity behavior"` | Duplicate dialog dropdown |
| `duplicateItemQuantityKeep` | `"Keep original"` | Dropdown option |
| `duplicateItemQuantityReset` | `"Set to 1"` | Dropdown option |
| `insurancePolicyNumberLabel` | `"Policy number"` | Insurance section (discretion) |
| `insuranceNotesLabel` | `"Insurance notes"` | Insurance section (discretion) |

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| flutter / dart SDK | All | ✓ | existing | — |
| build_runner | Model changes | ✓ | existing | — |
| qr_flutter | ITEM-08 | ✓ | ^4.1.0 | — |
| printing | ITEM-08 print action | ✗ | — | Add to pubspec |
| pdf | ITEM-08 print action | ✗ | — | Add to pubspec |

**Missing dependencies with no fallback:** printing, pdf — must be added to pubspec.yaml before implementing ITEM-08 print action.

---

## Validation Architecture

No automated test framework detected for widget tests in this project. Manual verification protocol:

### Phase Requirements → Verification Map
| Req ID | Behavior | Test Type | Verification |
|--------|----------|-----------|-------------|
| ITEM-01 | Moves tab appears, shows location changes, load-more works | Manual smoke | Navigate to item with moves; verify tab 6 present |
| ITEM-02 | Sub-items shown in Details tab for parent items | Manual smoke | Navigate to item with children; verify section |
| ITEM-03 | Attachment groups render with correct section headers | Manual smoke | Item with mixed attachment types |
| ITEM-04 | Lifetime warranty chip visible in purchase section | Manual smoke | Item with `lifetimeWarranty: true` |
| ITEM-05 | Warranty expiry date shown in warranty section | Manual smoke | Item with `warrantyExpires` set |
| ITEM-06 | Insurance section hidden when `insured: false` | Manual smoke | Uninsured item → no insurance section |
| ITEM-07 | Sold section visible when sold | Manual smoke | Sold item shows all sold fields |
| ITEM-08 | QR card visible for items with assetId; print button works | Manual smoke | Item with assetId set |
| ITEM-09 | +/- buttons update quantity inline without form | Manual smoke | Tap +, verify quantity increments |
| ITEM-10 | Duplicate dialog shows all 6 options | Manual smoke | Open dialog; verify 3 new fields present |
| ITEM-11 | Save as template produces snackbar | Manual smoke | Tap menu → save as template |
| ITEM-12 | Create sub-item navigates to form with parentId | Manual smoke | Tap menu → create sub-item |
| ITEM-13 | Toggle hides/shows empty fields | Manual smoke | Tap visibility icon |

**Build check:** `flutter build apk --debug` (or `flutter analyze`) after each wave as compile gate.

---

## State of the Art

| Area | Current State | Phase 42 Change |
|------|--------------|-----------------|
| Tab count | 5 tabs | 6 tabs (add Moves) |
| ItemDuplicateRequest fields | 3 fields | 6 fields + build_runner |
| Insurance section | Always visible | Conditional on `insured` |
| Warranty section | Notes only | + warrantyExpires date |
| Purchase section | Price + from + date | + lifetimeWarranty chip |
| Quantity | Display only | Inline +/- edit |
| ItemsQuery | No parentId filter | + parentId for subitems |
| QR card | Absent | New widget + print |
| pubspec printing/pdf | Absent | Added |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `printing: ^5.13.0` and `pdf: ^3.11.0` are the correct current versions | Standard Stack | Wrong version in pubspec; pub get fails or uses wrong API |
| A2 | Backend `/api/v1/items/{id}/moves` endpoint exists and returns `{items, nextCursor}` | ITEM-01 | MoveHistoryTab makes requests that 404 |
| A3 | `ItemsQuery` accepts `parentId` as a backend query parameter | ITEM-02 | Sub-items fetch returns all items, not children only |

---

## Open Questions

1. **Backend `/api/v1/items/{id}/moves` response shape**
   - What we know: D-03 specifies `{items: List<ItemMoveEvent>, nextCursor?: String}` cursor-based pagination
   - What's unclear: Actual field names from backend (snake_case vs camelCase, exact cursor param name)
   - Recommendation: Check backend API or test with a real call before finalizing `ItemMoveEvent` JSON keys. Use `@JsonKey(name: 'snake_case')` if needed.

2. **`parentId` filter backend parameter name**
   - What we know: `ItemCreateRequest` uses `parentId` (camelCase)
   - What's unclear: Whether `GET /api/v1/items?parentId=...` is the correct query parameter
   - Recommendation: Verify against web frontend source (`/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend`) if subitems fetch returns wrong results.

---

## Sources

### Primary (HIGH confidence)
- `lib/features/items/ui/item_detail_screen.dart` — verified tab count (5), action handlers, showAll toggle
- `lib/features/items/ui/widgets/item_detail_sections.dart` — verified grouping guard, insurance unguarded, missing lifetimeWarranty/warrantyExpires display
- `lib/features/items/models/item_models.dart` — verified all ItemDetail fields, ItemPatchRequest.quantity, ItemDuplicateRequest fields (3 only), ItemCreateRequest.parentId, ItemsQuery (no parentId)
- `lib/features/items/data/items_repository.dart` — verified patchItem exists, patchQuantity absent
- `lib/features/items/ui/widgets/duplicate_item_dialog.dart` — verified 3 existing checkboxes
- `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` — paginated tab pattern confirmed
- `pubspec.yaml` — verified qr_flutter present, printing/pdf absent

### Secondary (MEDIUM confidence)
- CONTEXT.md decisions (D-01 through D-37) — authoritative user decisions for all implementation choices

### Tertiary (LOW confidence / ASSUMED)
- `printing: ^5.13.0`, `pdf: ^3.11.0` version numbers [ASSUMED — verify on pub.dev]
- Backend `/api/v1/items/{id}/moves` endpoint shape [ASSUMED — not verified against backend source]

---

## Metadata

**Confidence breakdown:**
- Existing code state: HIGH — all key files read directly
- New models/providers: HIGH — clear patterns established
- New pubspec deps: LOW (versions) — assumed from CONTEXT.md decisions
- Backend API shape for moves: LOW — not verified against backend source

**Research date:** 2026-05-20
**Valid until:** 2026-06-20
