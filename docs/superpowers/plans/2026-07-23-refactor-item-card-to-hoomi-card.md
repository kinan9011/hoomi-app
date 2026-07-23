# Refactor ItemCard to HoomiCard Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Refactor custom ItemCard inside printing locations screen to use HoomiCard.

**Architecture:** Use HoomiCard's outlined style for standard states and elevated style for dragging states. Wrap the HoomiCard in a SizedBox when dragging to preserve width constraints.

**Tech Stack:** Flutter, Riverpod, Hoomi UI Widgets.

## Global Constraints

- Must import `hoomi_card.dart` in `lib/features/printing/ui/printing_locations_screen.dart`
- No placeholders, all styling must match HoomiCard conventions.

---

### Task 1: Refactor _ItemCard to HoomiCard

**Files:**
- Modify: `lib/features/printing/ui/printing_locations_screen.dart`

**Interfaces:**
- Consumes: `HoomiCard` widget from `lib/core/widgets/hoomi_card.dart`
- Produces: Refactored `_ItemCard` Widget

- [ ] **Step 1: Import hoomi_card.dart**

Add import statement at the top of `lib/features/printing/ui/printing_locations_screen.dart`:
```dart
import '../../../core/widgets/hoomi_card.dart';
```

- [ ] **Step 2: Replace _ItemCard build method**

Replace lines 885-979 with:
```dart
    final card = HoomiCard(
      style: isDragging ? HoomiCardStyle.elevated : HoomiCardStyle.outlined,
      padding: EdgeInsets.all(HoomiSpacing.md),
      onTap: () {
        context.push('/items/${item.id}');
      },
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: displayColor,
              shape: BoxShape.circle,
              border: Border.all(color: colors.hairlineSoft),
            ),
          ),
          SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.filament?.name ?? l10n.printingUnknownMaterial,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      typeName,
                      style: TextStyle(
                        fontSize: 12,
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.inkMuted,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.printingRemaining(remainingPct.toString()),
                      style: TextStyle(
                        fontSize: 12,
                        color: remainingPct < 20
                            ? colors.danger
                            : colors.inkMuted,
                        fontWeight: remainingPct < 20
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.drag_indicator, size: 16, color: colors.inkMuted),
        ],
      ),
    );

    if (isDragging) {
      return SizedBox(
        width: 288,
        child: card,
      );
    }
    return card;
```

- [ ] **Step 3: Run static analysis to verify correctness**

Run: `flutter analyze`
Expected: Passes with no errors in `printing_locations_screen.dart`.

- [ ] **Step 4: Commit changes**

Run:
```bash
git add lib/features/printing/ui/printing_locations_screen.dart docs/superpowers/specs/2026-07-23-refactor-item-card-to-hoomi-card-design.md docs/superpowers/plans/2026-07-23-refactor-item-card-to-hoomi-card.md
git commit -m "refactor: replace custom _ItemCard with HoomiCard in locations screen"
```

### Task 2: Correct Item Tap Routing

**Files:**
- Modify: `lib/features/printing/ui/printing_locations_screen.dart`

**Interfaces:**
- Consumes: `Routes` class from `../../../core/routing/generated/manifest.dart`
- Produces: Correct route redirection to printing spool detail screen

- [x] **Step 1: Import manifest.dart**

Add import statement at the top of `lib/features/printing/ui/printing_locations_screen.dart`:
```dart
import '../../../core/routing/generated/manifest.dart';
```

- [x] **Step 2: Correct routing target in onTap callback**

Replace the onTap implementation in `_ItemCard`:
```dart
      onTap: () {
        context.push(Routes.printingSpoolDetail_(id: item.id));
      },
```

- [x] **Step 3: Run static analysis to verify correctness**

Run: `flutter analyze`
Expected: Passes with no errors in `printing_locations_screen.dart`.

- [x] **Step 4: Commit changes**

Run:
```bash
git add lib/features/printing/ui/printing_locations_screen.dart docs/superpowers/plans/2026-07-23-refactor-item-card-to-hoomi-card.md
git commit -m "fix: route spool card tap to 3d-printing details screen"
```
