---
plan: 40-05
phase: 40-sheets-modals-and-polish
status: complete
completed_at: 2026-05-19
---

# Plan 40-05 Summary — Global Search Overlay v2 Tokens

## Tasks

| # | Task | Status |
|---|------|--------|
| 1 | Migrate search_result_tile.dart — 48dp accentSoft circle + v2 typography | ✅ done |
| 2 | Migrate global_search_overlay.dart — surfaceAlt ActionChip | ✅ done |

## Changes

### lib/features/search/ui/search_result_tile.dart
- Added `hoomi_colors.dart` import
- Leading Container: 40dp square `surfaceContainerHighest` → 48dp `accentSoft` circle (`BoxShape.circle`)
- Leading Icon: `onSurfaceVariant` + size 20 → `colors.accent` + size 24
- Title: `theme.textTheme.bodyLarge` → `TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: colors.ink)`
- Location subtitle: `bodySmall + onSurfaceVariant` → `TextStyle(fontSize: 13, color: colors.inkSoft)`
- Match highlight spans: `colorScheme.primary` → `colors.accent`
- `_buildHighlightedName` signature: `(ThemeData theme)` → `(HoomiColors colors)`

### lib/features/search/ui/global_search_overlay.dart
- Added `hoomi_colors.dart` import
- `_buildRecentSearches`: added `final colors = Theme.of(context).extension<HoomiColors>()!;`
- `ActionChip`: added `backgroundColor: colors.surfaceAlt`

## Requirements Met

- MOD-05: SearchResultTile 48dp accentSoft circle ✅
- MOD-05: 16/w700 ink title ✅
- MOD-05: 13/inkSoft location subtitle ✅
- MOD-05: accent highlight spans ✅
- MOD-05: ActionChip surfaceAlt background ✅

## Verification

```
flutter analyze lib/features/search/ui/search_result_tile.dart lib/features/search/ui/global_search_overlay.dart
→ No issues found!
```
