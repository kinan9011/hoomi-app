# Spec: Refactor ItemCard to HoomiCard in Printing Locations Screen

* Date: 2026-07-23
* Status: Approved

## Objective
Refactor the custom `_ItemCard` widget inside `lib/features/printing/ui/printing_locations_screen.dart` to use the unified `HoomiCard` component from `lib/core/widgets/hoomi_card.dart` instead of custom `Container` + `Material` + `InkWell` decorations, and fix the item tap routing to point to the correct `Routes.printingSpoolDetail_(id: item.id)` page instead of the non-existent `/items/${item.id}` page.

## Proposed Design
1. Import `hoomi_card.dart` and `manifest.dart` inside `lib/features/printing/ui/printing_locations_screen.dart`.
2. Modify `_ItemCard`'s `build` method to:
   - Use `HoomiCard` with `HoomiCardStyle.elevated` if `isDragging` is true, and `HoomiCardStyle.outlined` otherwise.
   - Supply the `onTap` parameter targeting `context.push(Routes.printingSpoolDetail_(id: item.id))`.
   - Wrap the card in a `SizedBox(width: 288)` if `isDragging` is true, keeping standard layout flow otherwise.
3. Keep the inner `Row` structure and styling of the item metadata exactly the same.
