---
phase: 54
name: Supplies UI Screens
status: draft
created: 2026-05-21
---

# UI-SPEC: Phase 54 — Supplies UI Screens

## Scope

### Screens
| File | Route | Widget type |
|------|-------|-------------|
| `lib/features/supplies/ui/supplies_list_screen.dart` | `/pantry/supplies` | `ConsumerStatefulWidget` |
| `lib/features/supplies/ui/supply_item_detail_screen.dart` | `/pantry/supplies/:id` | `ConsumerWidget` |
| `lib/features/supplies/ui/supply_item_create_screen.dart` | `/pantry/supplies/new` | `ConsumerStatefulWidget` |
| `lib/features/supplies/ui/supplies_categories_screen.dart` | `/pantry/supplies/categories` | `ConsumerWidget` |

### Widgets — supplies-specific (`lib/features/supplies/ui/widgets/`)
- `supply_item_card.dart`
- `supplies_stats_strip.dart`
- `supplies_filter_sheet.dart`
- `supplies_category_picker_sheet.dart`

### Widgets — shared pantry (`lib/core/pantry/widgets/`)
- `pantry_batch_card.dart`
- `pantry_batch_form_sheet.dart`
- `pantry_category_row.dart`

---

## 1. Layout & Structure

### SuppliesListScreen

```
Scaffold
  AppBar
    title: "Supplies"
    actions:
      [categories icon] → push(AppRoutes.pantrySuppliesCategories)
      [filter icon + badge] → _showFilterSheet()
  body: Column
    Padding(md, sm, md, 0)
      TextField [search]
    SizedBox(sm)
    SuppliesStatsStrip          ← 2-chip horizontal strip
    SizedBox(sm)
    Expanded
      RefreshIndicator
        ListView.separated
          [0..n-1]: SupplyItemCard
          [n]: ItemsPaginationFooter
  floatingActionButton: FAB(Icons.add) → push(AppRoutes.pantrySuppliesNew)
```

State guards (before building Scaffold body):
- `status == loading && items.isEmpty` → full-screen `Scaffold(body: LoadingView(...), floatingActionButton: FAB)`
- `status == failure && items.isEmpty` → full-screen `Scaffold(body: ErrorView(...), floatingActionButton: FAB)`
- `status == empty` → `EmptyStateView` inside Expanded (replaces ListView)
- `displayItems.isEmpty && status == loaded` → `EmptyStateView` (filtered empty) inside Expanded

### SupplyItemDetailScreen

```
Scaffold
  AppBar
    title: item.name (maxLines:1, ellipsis)
    actions:
      PopupMenuButton
        "Delete item" → _showDeleteSheet()
  body: RefreshIndicator
    SingleChildScrollView(padding: all(md))
      Column
        _buildHeaderCard()          ← Card with category + quantity + low-stock chip + description
        SizedBox(md)
        SectionHeader(label: "Batches", actionLabel: "Add restock")
          → _showRestockSheet()
        SizedBox(sm)
        [if batches.isEmpty]
          Text(l10n.pantrySuppliesDetailNoBatches, bodySmall, inkMuted)
        [else]
          ...batches.map → Padding(bottom: sm)
            PantryBatchCard(batch, unitName, onEdit, onDelete)
        SizedBox(xl2)
```

State guards (same cascade as food detail):
- `status == loading && detail == null` → `Scaffold(body: LoadingView(...))`
- `status == notFound` → `Scaffold(body: EmptyStateView(...) + back button)`
- `status == failure && detail == null` → `Scaffold(body: ErrorView(...))`

#### `_buildHeaderCard` internals

```
Card
  Padding(all: md)
    Column
      Row
        [category badge or SizedBox.shrink]
        Spacer
        Text("N unit", titleMedium)
      [if isLowStock]
        SizedBox(xs)
        _lowStockChip()             ← warning color, same pattern as _expiryChip
      [if description.isNotEmpty]
        SizedBox(sm)
        Text(description, bodyMedium)
```

### SupplyItemCreateScreen

```
Scaffold
  AppBar
    title: "New supply"
    leading: IconButton(Icons.close) → context.pop()
  body: Form(key: _formKey)
    SingleChildScrollView(padding: all(md))
      Column
        TextFormField [name*]
        SizedBox(md)
        TextFormField [description]
        SizedBox(md)
        InkWell → _showCategoryPicker()
          InputDecorator [Category]
        SizedBox(md)
        InkWell → _showLocationPicker()
          InputDecorator [Location]
        SizedBox(md)
        DropdownButtonFormField<PantryUnit> [Unit]
        SizedBox(md)
        TextFormField(number) [Low stock threshold]
        SizedBox(md)
        TextFormField [Notes]
        SizedBox(lg)
        ExpansionTile("Add initial stock")
          _buildInitialBatchFields()   ← quantity + purchase date only
        SizedBox(xl2)
  bottomNavigationBar: Padding(all: md)
    SizedBox(height: 64)
      FilledButton("Add supply") / CircularProgressIndicator
```

### SuppliesCategoriesScreen

Identical layout to `FoodCategoriesScreen`:

```
Scaffold
  AppBar
    title: "Supply categories"
    actions: [IconButton(Icons.add)] → _showCreateSheet()
  body:
    [if empty status] EmptyStateView
    [else] ListView.separated
      SupplyCategoryRow (uses shared PantryBatchCard pattern for CRUD)
```

State guards:
- `loading && categories.isEmpty` → `Scaffold(body: LoadingView(...))`
- `failure && categories.isEmpty` → `Scaffold(body: ErrorView(...))`

---

### Widgets

#### SupplyItemCard

```
Semantics(label: "name, quantity unit")
  HoomiCard(onTap: → detail)
    Row(crossAxisAlignment: center)
      Container(48×48, surfaceAlt, radiusMd)
        Text(name[0].toUpperCase(), fontSize:20, w700, inkSoft)
      SizedBox(md)
      Expanded
        Column(crossAxisAlignment: start)
          Text(name, titleLarge, maxLines:1, ellipsis)
          SizedBox(xs)
          Row
            _categoryBadge(category?.name)
            Spacer
            Text("qty unit", bodySmall, inkSoft)
          SizedBox(xs)
          _lowStockChip(isLowStock)   ← warning color chip or SizedBox.shrink
      SizedBox(xs)
      IconButton(Icons.shopping_cart_outlined, onPressed: _onRestock)
        tooltip: "Restock"
```

`_lowStockChip` pattern (mirrors `_expiryChip` in food_item_card.dart):
```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: sm, vertical: xs),
  decoration: BoxDecoration(
    color: colors.warning.withValues(alpha: 0.12),
    borderRadius: BorderRadius.circular(radiusXs),
  ),
  child: Text("Low stock", style: TextStyle(fontSize:13, fontWeight:w600, color:colors.warning)),
)
```

#### SuppliesStatsStrip

```
Padding(horizontal: md, vertical: sm)
  Row
    _statChip(Icons.inventory_2_outlined, "$total items", surfaceAlt/ink)
    SizedBox(sm)
    _statChip(Icons.warning_amber_outlined, "$lowStockCount low", warning.0.12/warning)
```

`_statChip`:
```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: sm, vertical: xs),
  decoration: BoxDecoration(
    color: bg,
    borderRadius: BorderRadius.circular(radiusFull),
  ),
  child: Row
    Icon(icon, size:14, color:fgColor)
    SizedBox(4)
    Text(label, fontSize:13, w600, color:fgColor)
)
```

#### PantryBatchCard

```
HoomiCard
  Column(crossAxisAlignment: start)
    Row
      Text("qty unit", titleMedium)
      Spacer
      [if purchaseDate != null]
        Text("Purchased MMM d, y", bodySmall, inkMuted)
    [if notes.isNotEmpty]
      SizedBox(xs)
      Text(notes, bodySmall, inkSoft)
    SizedBox(sm)
    Row
      Spacer
      SizedBox(44, TextButton("Edit", accent)) → onEdit
      SizedBox(xs)
      SizedBox(44, TextButton("Delete", danger)) → onDelete
```

#### PantryBatchFormSheet

```
Padding(md, lg, md, viewInsets.bottom + lg)
  SingleChildScrollView
    Column(mainAxisSize: min)
      Text(title, titleLarge)    ← "Add restock" or "Edit restock"
      SizedBox(md)
      TextField [Quantity*] (numeric)
      SizedBox(md)
      TextField [Notes] (maxLines:2)
      SizedBox(md)
      ListTile [Purchase date] (optional, calendar picker)
      SizedBox(lg)
      Row
        Expanded(OutlinedButton("Cancel"))
        SizedBox(md)
        Expanded(FilledButton("Save") / spinner)
```

#### SuppliesFilterSheet

```
Padding(md, lg, md, viewInsets.bottom + lg)
  SingleChildScrollView
    Column(crossAxisAlignment: start, mainAxisSize: min)
      Center(drag handle: 32×4 Container, surfaceAlt, radiusFull)
      SizedBox(md)
      Text("Filters", titleLarge)
      SizedBox(md)
      Text("Category", fontSize:13, w600, inkSoft)
      SizedBox(sm)
      Wrap(spacing: sm)
        ...categories → FilterChip
      SizedBox(md)
      Text("Location", fontSize:13, w600, inkSoft)
      SizedBox(sm)
      Wrap(spacing: sm)
        ...locations → FilterChip
      SizedBox(md)
      Text("Sort by", fontSize:13, w600, inkSoft)
      SizedBox(sm)
      Wrap(spacing: sm)
        FilterChip("Name")
        FilterChip("Quantity")
        FilterChip("Last restocked")
      SizedBox(md)
      FilterChip("Low stock only") [full-width toggle]
      SizedBox(lg)
      Row
        Expanded(OutlinedButton("Reset"))
        SizedBox(md)
        Expanded(FilledButton("Apply"))
```

#### PantryCategoryRow / SupplyCategoryRow

```
ListTile
  title: Text(category.name, bodyLarge)
  subtitle: [if description.isNotEmpty] Text(description, bodySmall, inkMuted)
  trailing: Row(mainAxisSize: min)
    IconButton(Icons.edit_outlined) → onEdit
    IconButton(Icons.delete_outline, danger) → onDelete
```

---

## 2. Typography

| Element | textTheme / explicit style | Token |
|---------|---------------------------|-------|
| AppBar title | `textTheme.titleLarge` | system |
| Item name in card | `textTheme.titleLarge` | system |
| Quantity + unit (header card, batch) | `textTheme.titleMedium` | system |
| Body text, description | `textTheme.bodyMedium` | system |
| Category name (list row, picker) | `textTheme.bodyLarge` | system |
| Subtitle / secondary row text | `textTheme.bodySmall` | system |
| Chip label, badge label, section subheader | `TextStyle(fontSize:13, fontWeight:FontWeight.w600)` | explicit |
| Filter badge counter | `TextStyle(fontSize:10, fontWeight:FontWeight.w700)` | explicit |
| Avatar initial | `TextStyle(fontSize:20, fontWeight:FontWeight.w700)` | explicit |
| Sheet title | `textTheme.titleLarge` | system |
| Form field labels | `InputDecoration(labelText:...)` via theme | system |

Max 4 distinct sizes in use: 10, 13, 16 (bodyMedium/titleLarge via theme), 20.
Max 3 weights in use: w400 (system body), w600 (chips/labels), w700 (avatar/badge).

---

## 3. Color & Visual

| Element | Token | Notes |
|---------|-------|-------|
| Screen/scaffold background | `colors.surface` (via Scaffold default) | |
| Card background | `colors.surface` via `HoomiCard` | |
| Search field fill | `colors.surfaceAlt` | filled: true |
| Avatar background | `colors.surfaceAlt` | 48×48 container |
| Category badge background | `colors.surfaceAlt` | |
| Dividers between list rows | `colors.hairlineSoft` | height:1 |
| Primary text (names, quantities) | `colors.ink` | via textTheme |
| Secondary text (category labels, dates) | `colors.inkSoft` | |
| Muted text (empty, no batches) | `colors.inkMuted` | |
| Accent actions (Edit batch, filter icon) | `colors.accent` | |
| Destructive action (Delete batch text, delete icon) | `colors.danger` | |
| Low-stock chip background | `colors.warning.withValues(alpha: 0.12)` | |
| Low-stock chip text/icon | `colors.warning` | |
| Stats strip low-stock chip bg | `colors.warning.withValues(alpha: 0.12)` | |
| Stats strip total chip bg | `colors.surfaceAlt` | |
| Filter active badge | `colors.accent` (circle) / `colors.accentInk` (text) | |
| Filter chip selected | Material default (accent-tinted via theme) | |
| Bottom sheet drag handle | `colors.surfaceAlt` | 32×4dp |
| FAB | Material default (accent via theme) | |
| Primary CTA button | `FilledButton` → accent via theme | |
| Secondary/cancel button | `OutlinedButton` | |

---

## 4. Spacing & Density

| Location | Value | Token |
|----------|-------|-------|
| Screen horizontal padding (forms, sheets) | 16dp | `HoomiSpacing.md` |
| Screen vertical padding (top/bottom in forms) | 24dp | `HoomiSpacing.lg` |
| Card internal padding (HoomiCard) | 16dp | `HoomiSpacing.md` |
| Search field top margin | 8dp | `HoomiSpacing.sm` |
| Stats strip horizontal padding | 16dp | `HoomiSpacing.md` |
| Stats strip vertical padding | 8dp | `HoomiSpacing.sm` |
| Gap between search + stats strip | 8dp | `HoomiSpacing.sm` |
| Gap between stats strip + list | 8dp | `HoomiSpacing.sm` |
| Avatar size | 48×48dp | explicit |
| Gap: avatar → text | 16dp | `HoomiSpacing.md` |
| Gap: item name → subtitle row | 4dp | `HoomiSpacing.xs` |
| Gap: subtitle row → chip | 4dp | `HoomiSpacing.xs` |
| Batch card spacing between rows | 8dp | `HoomiSpacing.sm` |
| Padding between batch cards | 8dp bottom | `HoomiSpacing.sm` |
| Bottom scroll padding (detail screen) | 48dp | `HoomiSpacing.xl2` |
| Sheet bottom padding | `viewInsets.bottom + 24dp` | `+ HoomiSpacing.lg` |
| Sheet top padding | 24dp | `HoomiSpacing.lg` |
| Between form fields | 16dp | `HoomiSpacing.md` |
| Between form sections / expansion tiles | 24dp | `HoomiSpacing.lg` |
| BottomNav CTA bar height | 64dp | explicit |
| BottomNav padding | 16dp all sides | `HoomiSpacing.md` |
| Chip padding horizontal | 8dp | `HoomiSpacing.sm` |
| Chip padding vertical | 4dp | `HoomiSpacing.xs` |
| Filter wrap spacing | 8dp | `HoomiSpacing.sm` |
| Icon button touch target (batch actions) | min 44dp height | `SizedBox(height:44)` |
| Border radius — chips / badges | 4dp | `HoomiSpacing.radiusXs` |
| Border radius — cards | 8dp | `HoomiSpacing.radiusMd` |
| Border radius — search field | 8dp | `HoomiSpacing.radiusMd` |
| Border radius — bottom sheets | 16dp top corners | `HoomiSpacing.radiusXl` |
| Border radius — stat strip chips | 999dp (pill) | `HoomiSpacing.radiusFull` |

---

## 5. Copywriting

All strings use sentence case. L10n key prefix: `pantrySupplies*`.

| L10n Key | English String | Context |
|----------|---------------|---------|
| `pantrySuppliesTitle` | `Supplies` | AppBar title for list screen |
| `pantrySuppliesLoading` | `Loading supplies…` | LoadingView message |
| `pantrySuppliesError` | `Could not load supplies. Please try again.` | ErrorView message |
| `pantrySuppliesEmpty` | `No supplies yet` | EmptyStateView title |
| `pantrySuppliesEmptyBody` | `Add your first supply item to start tracking stock.` | EmptyStateView subtitle |
| `pantrySuppliesFilteredEmpty` | `No items match your filters` | EmptyStateView title (filter zero results) |
| `pantrySuppliesFilteredEmptyBody` | `Try clearing filters or adjusting your search.` | EmptyStateView subtitle |
| `pantrySuppliesSearchHint` | `Search supplies…` | Search field hint |
| `addSupplyItemTooltip` | `Add supply item` | FAB tooltip |
| `pantrySuppliesFilterTooltip` | `Filter supplies` | Filter icon tooltip |
| `pantrySuppliesCategoriesAction` | `Categories` | Categories AppBar icon tooltip |
| `pantrySuppliesStatsTotalLabel` | `{count} items` | Stats strip total chip |
| `pantrySuppliesStatsLowStockLabel` | `{count} low` | Stats strip low-stock chip |
| `pantrySuppliesDetailLoading` | `Loading supply details…` | LoadingView on detail screen |
| `pantrySuppliesDetailError` | `Could not load this supply. Please try again.` | ErrorView on detail screen |
| `pantrySuppliesDetailNotFound` | `Supply not found` | EmptyStateView title |
| `pantrySuppliesDetailNotFoundBody` | `This item may have been deleted.` | EmptyStateView subtitle |
| `pantrySuppliesDetailGoBack` | `Go back` | EmptyStateView action button |
| `pantrySuppliesDetailBatchesSection` | `Stock batches` | SectionHeader label |
| `pantrySuppliesDetailAddBatch` | `Add restock` | SectionHeader action label |
| `pantrySuppliesDetailNoBatches` | `No stock batches recorded.` | Empty batch list inline text |
| `pantrySuppliesDeleteItemMenu` | `Delete item` | PopupMenu item label |
| `pantrySuppliesDeleteItemTitle` | `Delete supply item?` | ConfirmDeleteSheet title |
| `pantrySuppliesDeleteItemDescription` | `This will remove the item and all its stock history. This cannot be undone.` | ConfirmDeleteSheet description |
| `pantrySuppliesDeleteSuccess` | `Supply item deleted` | Snackbar after delete |
| `pantrySuppliesRestockSuccess` | `Stock added` | Snackbar after successful restock |
| `pantrySuppliesRestockError` | `Could not add stock. Please try again.` | Snackbar on restock failure |
| `pantrySuppliesLowStockChip` | `Low stock` | Low-stock chip label on card and detail |
| `pantrySuppliesCreateTitle` | `New supply` | AppBar title for create screen |
| `pantrySuppliesNameLabel` | `Name` | Form field label |
| `pantrySuppliesDescriptionLabel` | `Description` | Form field label |
| `pantrySuppliesCategoryLabel` | `Category` | Form field label |
| `pantrySuppliesLocationLabel` | `Location` | Form field label |
| `pantrySuppliesUnitLabel` | `Unit` | Form field label |
| `pantrySuppliesLowStockThresholdLabel` | `Low stock threshold` | Form field label |
| `pantrySuppliesNotesLabel` | `Notes` | Form field label |
| `pantrySuppliesCreateBatchSection` | `Add initial stock (optional)` | ExpansionTile title |
| `pantrySuppliesCreateCta` | `Add supply` | BottomNav FilledButton |
| `pantrySuppliesCreateSuccess` | `Supply item added` | Snackbar after create |
| `pantrySuppliesCreateError` | `Could not save supply. Please try again.` | Snackbar on create failure |
| `pantrySuppliesNameRequired` | `Name is required` | Form validator message |
| `pantrySuppliesTotalCategoryNone` | `None` | Category picker — no selection label |
| `pantryCategoriesTitle` | `Supply categories` | AppBar title for categories screen |
| `pantryCategoriesLoading` | `Loading categories…` | LoadingView |
| `pantryCategoriesError` | `Could not load categories. Please try again.` | ErrorView |
| `pantryCategoriesEmpty` | `No categories yet` | EmptyStateView title |
| `pantryCategoriesEmptyBody` | `Create a category to organise your supplies.` | EmptyStateView subtitle |
| `addSupplyCategory` | `Add category` | AppBar icon tooltip + empty state action |
| `pantryCategoryEdit` | `Edit category` | Sheet title |
| `pantryCategoryDeleteTitle` | `Delete category?` | ConfirmDeleteSheet title |
| `pantryCategoryDeleteDescription` | `"{name}" will be removed. Items in this category will become uncategorised.` | ConfirmDeleteSheet description |
| `pantryCategoryDeleteSuccess` | `Category deleted` | Snackbar after category delete |
| `pantrySuppliesFilterTitle` | `Filters` | Filter sheet title |
| `pantrySuppliesFilterCategory` | `Category` | Filter section subheader |
| `pantrySuppliesFilterLocation` | `Location` | Filter section subheader |
| `pantrySuppliesFilterSortBy` | `Sort by` | Filter section subheader |
| `pantrySuppliesFilterSortName` | `Name` | Sort FilterChip |
| `pantrySuppliesFilterSortQuantity` | `Quantity` | Sort FilterChip |
| `pantrySuppliesFilterSortLastRestocked` | `Last restocked` | Sort FilterChip |
| `pantrySuppliesFilterLowStockOnly` | `Low stock only` | FilterChip toggle |
| `pantrySuppliesFilterReset` | `Reset filters` | OutlinedButton |
| `pantrySuppliesFilterApply` | `Apply filters` | FilledButton |
| `pantryBatchFormAddTitle` | `Add restock` | PantryBatchFormSheet title (add mode) |
| `pantryBatchFormEditTitle` | `Edit stock batch` | PantryBatchFormSheet title (edit mode) |
| `pantryBatchQtyLabel` | `Quantity` | Form field |
| `pantryBatchNotesLabel` | `Notes` | Form field |
| `pantryBatchPurchaseDateLabel` | `Purchase date (optional)` | ListTile title |
| `pantryBatchPurchaseDateNotSet` | `Not set` | ListTile subtitle when no date selected |
| `pantryBatchEditAction` | `Edit` | TextButton in PantryBatchCard |
| `pantryBatchDeleteAction` | `Delete` | TextButton in PantryBatchCard |
| `pantryBatchDeleteTitle` | `Delete batch?` | ConfirmDeleteSheet title |
| `pantryBatchDeleteDescription` | `This stock batch will be removed permanently.` | ConfirmDeleteSheet description |
| `pantryBatchDeleteSuccess` | `Batch deleted` | Snackbar |
| `pantryBatchQtyRequired` | `Quantity is required` | Form validator |
| `pantryBatchQtyMustBePositive` | `Quantity must be greater than zero` | Form validator |

---

## 6. Interaction & States

### SuppliesListScreen states

| State | Trigger | Visual |
|-------|---------|--------|
| Initial loading | `status == loading && items.isEmpty` | Full-screen `LoadingView` + FAB |
| Load error (empty) | `status == failure && items.isEmpty` | Full-screen `ErrorView` with retry + FAB |
| Truly empty (no items) | `status == empty` | `EmptyStateView(icon: Icons.inventory_2_outlined, ...)` inside Expanded + FAB |
| Filter/search no results | `displayItems.isEmpty && status == loaded` | `EmptyStateView(icon: Icons.search_off_outlined, ...)` — no action button |
| Loaded | default | ListView with stats strip |
| Load-more in progress | `isLoadingMore == true` | `ItemsPaginationFooter` shows spinner |
| Load-more error | `appendError != null` | `ItemsPaginationFooter` shows retry row |
| Pull-to-refresh | drag down | `RefreshIndicator` spinner overlay |
| Active filters | `activeFilterCount > 0` | Filled circle badge (16dp, accent color) over filter icon |

#### Search interaction
- Local filter on `state.items` — no debounce required (local only).
- Clear button (`Icons.clear`) appears in suffix when field is non-empty.
- `setState(() {})` on each `onChanged`.

#### Restock from card
- `SupplyItemCard` restock `IconButton` → `_showRestockSheet(context, item.id)`.
- Opens `PantryBatchFormSheet` in add mode.
- On success: dismiss sheet → show `SnackBar("Stock added")`.
- On failure: dismiss sheet → show `SnackBar("Could not add stock. Please try again.")`.

### SupplyItemDetailScreen states

| State | Trigger | Visual |
|-------|---------|--------|
| Initial loading | `status == loading && detail == null` | Full-screen `LoadingView` |
| Not found | `status == notFound` | `EmptyStateView` + back button |
| Load error | `status == failure && detail == null` | Full-screen `ErrorView` with retry |
| Loaded | default | Header card + batch list |
| Delete in progress | `deleteStatus == submitting` | PopupMenu item disabled (no spinner shown — delete is fast) |
| Delete success | `deleteStatus == success` | `ref.listen` fires: `clearDeleteFeedback()`, `context.pop()`, snackbar |
| Restock sheet | user taps "Add restock" | `showModalBottomSheet(isScrollControlled: true)` with `PantryBatchFormSheet` |
| Restock success | `batchStatus == success` | `clearBatchFeedback()`, sheet pops, snackbar |
| Restock error | `batchStatus == failure` | Sheet stays open, snackbar shown |
| Batch edit | user taps Edit on `PantryBatchCard` | `showModalBottomSheet` with `PantryBatchFormSheet` in edit mode |
| Batch delete | user taps Delete on `PantryBatchCard` | `showModalBottomSheet` with `ConfirmDeleteSheet` |
| Batch delete success | controller responds | Sheet dismissed, snackbar |

#### Delete item flow
1. User taps overflow menu → "Delete item" (red label + `Icons.delete_outline` in `colors.danger`).
2. `ConfirmDeleteSheet` slides up (bottom sheet, `radiusXl` top corners).
3. User confirms → `deleteItem()` called; sheet dismisses itself (`ConfirmDeleteSheet` pops before `onConfirm`).
4. `ref.listen` on `deleteStatus` → on `success`: `clearDeleteFeedback()` → `context.pop()` → snackbar.

### SupplyItemCreateScreen states

| State | Trigger | Visual |
|-------|---------|--------|
| Idle | initial | Form with all fields |
| Submitting | `createStatus == submitting` | CTA button shows `CircularProgressIndicator(strokeWidth:2, size:20×20)`; button disabled |
| Validation error | `_formKey.validate()` fails | Inline form field error text (Material default) |
| Create success | `createStatus == success` | `clearCreateFeedback()` → `context.pop()` → snackbar "Supply item added" |
| Create error | `createStatus == failure` | Snackbar "Could not save supply. Please try again." — form stays open |
| Category picker | InkWell tap on Category field | `SuppliesCategoryPickerSheet` modal bottom sheet |
| Location picker | InkWell tap on Location field | Location picker modal (same pattern) |
| Initial batch section | collapsed | `ExpansionTile` shows only title row |
| Initial batch section | expanded | Batch fields: quantity + purchase date (no price/lot/manufacturer/expiry — supplies don't track those) |

Form validation rules:
- `name`: required, non-empty after trim → error: "Name is required"
- `lowStockThreshold`: optional; defaults to `0`; `int.tryParse` → fallback `0`
- Initial batch `quantity`: optional; if expansion expanded and field non-empty, `num.tryParse` must be > 0 → error: "Quantity must be greater than zero"

### SuppliesCategoriesScreen states

| State | Trigger | Visual |
|-------|---------|--------|
| Loading | `loading && categories.isEmpty` | Full-screen `LoadingView` |
| Error | `failure && categories.isEmpty` | Full-screen `ErrorView` with retry |
| Empty | `status == empty` | `EmptyStateView` with `FilledButton("Add category")` |
| Loaded | default | `ListView.separated` of `SupplyCategoryRow` |
| Mutation submitting | `_isSubmitting == true` in sheet | FilledButton shows spinner; Cancel disabled |
| Mutation success | `onSubmit` returns `true` | Sheet pops automatically |
| Mutation error | `onSubmit` returns `false` | Snackbar "Could not save category. Please try again." — sheet stays open |
| Delete confirm | user taps delete icon | `ConfirmDeleteSheet` bottom sheet |
| Delete success | controller responds | `context.mounted` guard → snackbar "Category deleted" |

### PantryBatchFormSheet states

| State | Visual |
|-------|--------|
| Idle | Enabled fields and buttons |
| Submitting | FilledButton → spinner (20×20); Cancel disabled |
| Quantity empty on submit | `SnackBar("Quantity is required")` |
| Quantity ≤ 0 on submit | `SnackBar("Quantity must be greater than zero")` |
| Success | `clearBatchFeedback()` → `Navigator.of(context).pop()` → caller shows snackbar |
| Failure | Sheet stays; snackbar shown |

### General bottom sheet pattern

All bottom sheets use:
```dart
showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusXl),
    ),
  ),
  builder: (_) => ...,
)
```

Exception: `ConfirmDeleteSheet` does NOT need `isScrollControlled: true` (fixed height).

### Snackbar pattern (all screens)

```dart
ScaffoldMessenger.of(context)
  ..clearSnackBars()
  ..showSnackBar(SnackBar(content: Text(l10n.someKey)));
```

### mounted / clearFeedback pattern

After any `await` across an async gap:
- Use `if (!mounted) return;` (State.mounted — NOT `context.mounted`)
- Call `clearXxxFeedback()` on controller before `Navigator.pop()` or route push to prevent stale state on re-entry.

---

## Registry

Tool: none (Flutter project — no shadcn/web design system).
All components are custom Flutter widgets using `HoomiColors`, `HoomiSpacing`, `HoomiTypography` design tokens.
