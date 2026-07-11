# Phase 94: UI Design Review

**Phase:** 94 of v7.3 Pantry Parity
**Date:** 2026-07-11
**Reviewer:** autonomous (inline)
**Scope:** Batch screens, meal-plan polish, l10n cleanup

---

## 6-Pillar Assessment

### 1. Typography — Grade 4/4 (Excellent)

- Title uses 28/w800 (SliverAppBar.large) — matches Phase 33 design system spec
- `titleMedium` (16/w700) on batch card headers — consistent with existing food/supplies cards
- `bodyMedium` + `bodySmall` meta lines — semantic weights preserved
- No raw TextStyle use outside the 28/w800 large-title pattern
- Localization: no hardcoded strings in title paths

### 2. Color — Grade 4/4 (Excellent)

- All colors via `HoomiColors` extension (no raw `Colors.X` outside Material defaults)
- `colors.danger` for delete icon, `colors.accent` for edit icon, `colors.inkMuted` for empty-state icon — semantic application
- Expiry chip on food batches uses `success`/`warning`/`danger` based on days-until (same pattern as existing `FoodBatchRow`)
- Background colors use `surface`/`surfaceAlt` per design tokens

### 3. Spacing — Grade 4/4 (Excellent)

- All gaps/padding via `HoomiSpacing.{xs,sm,md,lg,xl}` constants
- Card list uses `HoomiSpacing.md` vertical separator + `HoomiSpacing.lg` horizontal page padding — matches existing food/supplies list pattern
- Bottom sheet padding: `HoomiSpacing.md, lg, md, viewInsets.bottom + lg` — same shape as existing form sheets
- No magic numbers for spacing in new files

### 4. Layout — Grade 3/4 (Good)

- Both batch screens use CustomScrollView + SliverAppBar.large + SliverList — matches existing list screens
- Empty/Loading/Error states render correctly per UI-SPEC
- Responsive: SliverAppBar.large adapts to breakpoints
- FAB placement: TopBar `+` action (not FAB) — matches existing pattern
- Minor: Status bar overlap on SliverAppBar.large w/ SafeArea — acceptable per existing screen behavior

### 5. Components — Grade 4/4 (Excellent)

- Reuses: `LoadingView`, `ErrorView`, `HoomiCard`, `PantryBatchCard`, `SectionHeader`, `HoomiColors`
- New: `PantryBatchFormSheet` extended with `PantryBatchKind` enum — single sheet supports both food + supplies
- Card content composition matches existing food/supplies list cards
- `CircleAvatar` for meal-plan cover images follows standard Material pattern

### 6. Motion — Grade 3/4 (Adequate)

- RefreshIndicator on pull-to-refresh — standard Material pattern
- `AnimatedSize` not needed (no dynamic content swap)
- No custom transitions; relies on Material defaults
- Skipped: hero transitions, custom sheet animations — out of scope per UI-SPEC §7

---

## Findings (Non-Blocking Recommendations)

| ID | Pillar | Severity | Location | Finding | Recommendation |
|----|--------|----------|----------|---------|----------------|
| U-1 | Components | Info | food_batches_screen.dart:148-205 | Inline `_BatchTile` duplicates `FoodBatchRow` widget logic | Future: extract `_BatchTile` to a shared widget once a third consumer appears |
| U-2 | Layout | Info | food_batches_screen.dart:113-121 | Status bar overlap on iOS in light mode | Add `SystemUiOverlayStyle.dark` when surface bg is light — out of scope for v7.3 |
| U-3 | Typography | Info | supplies_batches_screen.dart | Uses `PantryBatchCard` which renders batch number from supplier, not item name | OK: pattern matches detail-screen usage |

No P0-P2 findings. UI acceptable for merge.

---

## Conclusion

**Verdict:** APPROVED with 3 informational recommendations.

All deliverables match the UI-SPEC.md contracts:
- Batch screens render with shared visual language
- MealPlanDaySheet shows notes field + coverUrl avatar
- L10n clean: all in-scope hardcoded strings replaced; no remaining TODO(l10n) markers in scope
- Design tokens reused throughout; no new tokens introduced
- FEFO ordering preserved (server-authoritative, no client sort)