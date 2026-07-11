---
phase: 42-item-detail-completeness
plan: "04"
subsystem: ui
requirements-completed:
  - ITEM-02
  - ITEM-08
  - ITEM-09
tags:
  - qr-code
  - pdf-print
  - sub-items
  - quantity-control
  - riverpod
dependency-graph:
  requires:
    - 42-01 (ItemSummary model, ItemsQuery.parentId)
    - 42-02 (itemDetailControllerProvider, patchQuantity)
  provides:
    - ItemQrCard widget (ITEM-08)
    - itemSubItemsProvider (ITEM-02)
    - inline quantity Consumer (ITEM-09)
  affects:
    - lib/features/items/ui/widgets/item_detail_sections.dart
tech-stack:
  added:
    - printing: ^5.13.0
    - pdf: ^3.11.0
  patterns:
    - FutureProvider.autoDispose.family for subitems fetch
    - QrPainter.toImageData for PDF embedding
    - Consumer for scoped ref access within ConsumerWidget
key-files:
  created:
    - lib/features/items/ui/widgets/item_qr_card.dart
  modified:
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/features/items/data/item_detail_controller.dart
    - lib/features/items/models/item_models.dart
    - lib/features/items/models/item_models.freezed.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - pubspec.yaml
decisions:
  - Used QrPainter.toImageData(200) for PDF image bytes rather than pw.BarcodeWidget to keep QR rendering consistent with the Flutter QR widget
  - Converted ItemDetailSections from StatelessWidget to ConsumerWidget to support ref.watch in subitems section
  - Used Consumer widget for quantity control to keep ref.read scoped within the row
metrics:
  duration: "8m 3s"
  completed: "2026-05-20"
  tasks-completed: 2
  files-modified: 9
---

# Phase 42 Plan 04: QR Card, Subitems, and Quantity Control Summary

One-liner: "ItemQrCard with PDF print, itemSubItemsProvider for top-level items, inline +/-quantity Consumer — all wired into ItemDetailSections"

## Tasks Completed

| # | Task | Commit | Key Files |
|---|------|--------|-----------|
| 1 | Create ItemQrCard widget | 5e21d80 | item_qr_card.dart, app_en.arb, pubspec.yaml |
| 2 | Add subitems, QR card, quantity control to ItemDetailSections | f83bb60 | item_detail_sections.dart, item_detail_controller.dart, item_models.dart |

## What Was Built

### ITEM-08: ItemQrCard

`lib/features/items/ui/widgets/item_qr_card.dart` — `StatelessWidget` wrapping a `HoomiCard` that shows:
- Row with item name (`titleMedium`) + `print_outlined` IconButton
- `QrImageView(data: assetId, size: 150, backgroundColor: Colors.white)`
- `assetId` text in `labelMedium`

Print action: `Printing.layoutPdf` → `QrPainter.toImageData(200)` → `pw.MemoryImage` embedded in a `pw.Page` with name + assetId text. Error shows `SnackBar(qrPrintError)`.

Shown in `ItemDetailSections` when `item.assetId.isNotEmpty`, positioned after the location HoomiCard.

### ITEM-02: itemSubItemsProvider + Subitems ExpansionTile

File-level `FutureProvider.autoDispose.family` defined before `ItemDetailSections` class:
```dart
final itemSubItemsProvider = FutureProvider.autoDispose.family<List<ItemSummary>, String>((ref, itemId) async {
  final repo = ref.read(itemsRepositoryProvider);
  final page = await repo.fetchItems(const ItemsQuery().copyWith(parentId: itemId, pageSize: 25));
  return page.items;
});
```

`ExpansionTile(initiallyExpanded: true)` renders after Custom Fields, guarded by `if (item.parent == null)`. Shows loading spinner / empty state / sub-item ListTiles with `context.push(AppRoutes.itemDetail(sub.id))`.

### ITEM-09: Inline Quantity Consumer

`Consumer` inside the Information `HoomiCard` showing a centered Row: `[remove IconButton | quantity Text | add IconButton]`. Minus button disabled at `item.quantity <= 1`. Calls `controller.patchQuantity(±1)` via `ref.read(...notifier)`.

## Deviations from Plan

### Auto-fixed Issues (Rule 2 — Missing Critical Functionality)

**1. [Rule 2 - Missing] Added parentId to ItemsQuery in worktree**
- Found during: Task 2
- Issue: Worktree's `ItemsQuery` didn't have `parentId` field (added in 42-01 on master, not present in this worktree's branch base)
- Fix: Added `@JsonKey(includeIfNull: false) String? parentId` to factory constructor + `toQueryParameters()`. Regenerated freezed/JSON files via `dart run build_runner build`
- Files modified: item_models.dart, item_models.freezed.dart, item_models.g.dart

**2. [Rule 2 - Missing] Added patchQuantity to ItemDetailController in worktree**
- Found during: Task 2
- Issue: Worktree's controller didn't have `patchQuantity(int delta)` (added in 42-02 on master)
- Fix: Added method with optimistic update + rollback on error, using `clamp(1, 9999)`
- Files modified: item_detail_controller.dart

**3. [Rule 2 - Missing] Added pdf/printing packages to worktree pubspec**
- Found during: Task 1
- Issue: Worktree pubspec.yaml missing `pdf: ^3.11.0` and `printing: ^5.13.0`
- Fix: Added both packages, ran `flutter pub get`
- Files modified: pubspec.yaml, pubspec.lock

**4. [Rule 2 - Missing] Added ARB keys to worktree**
- Found during: Task 1
- Issue: Worktree's app_en.arb missing 6 keys added in plans 42-01/42-02/42-03
- Fix: Added `printQrTooltip`, `qrPrintError`, `subItemsSectionLabel`, `noSubItems`, `decreaseQuantityTooltip`, `increaseQuantityTooltip`; regenerated localizations
- Files modified: app_en.arb, app_localizations.dart, app_localizations_en.dart, app_localizations_ar.dart

**5. [Rule 1 - Bug] Converted ItemDetailSections to ConsumerWidget**
- Found during: Task 2
- Issue: Worktree's class was `StatelessWidget` with no `ref` — required for `ref.watch(itemSubItemsProvider)` and `Consumer` with `itemDetailControllerProvider`
- Fix: Changed to `ConsumerWidget`, updated `build(context, ref)` signature

**6. [Rule 1 - Bug] Removed unused item_attachment_row.dart import**
- Found during: Task 2
- Issue: Worktree's ItemDetailSections doesn't use `ItemAttachmentRow` (uses plain `ListTile`); import caused warning
- Fix: Removed the import

## Known Stubs

None — all three features are fully wired with real data providers.

## Self-Check

Files created/modified:
- `lib/features/items/ui/widgets/item_qr_card.dart` — FOUND
- `lib/features/items/ui/widgets/item_detail_sections.dart` — FOUND (itemSubItemsProvider, ItemQrCard, patchQuantity, item.parent == null all present)

Commits:
- `5e21d80` — Task 1
- `f83bb60` — Task 2
