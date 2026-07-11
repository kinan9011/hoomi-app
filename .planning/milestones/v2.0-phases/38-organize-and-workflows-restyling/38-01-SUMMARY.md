# Plan 38-01 Summary

## What Was Built

Converted LocationsScreen from a standard Scaffold AppBar to a pinned SliverAppBar inside a CustomScrollView, using the large 28/w800 title style pattern established in Phase 37. Restyled LocationTreeRow to replace HoomiCard (outlined) with a flat Container using surfaceAlt background, radiusMd rounding, and correct HoomiColors typography tokens throughout.

## Files Modified

- lib/features/locations/ui/locations_screen.dart
- lib/features/locations/ui/widgets/location_tree_row.dart

## Key Changes

- LocationsScreen: removed `appBar:` from Scaffold; body is now `CustomScrollView` with `SliverAppBar(pinned: true, backgroundColor: colors.surface, elevation: 0)` as first sliver; title uses `fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink`; existing body content wrapped in `SliverToBoxAdapter`
- LocationTreeRow: replaced `HoomiCard(style: HoomiCardStyle.outlined)` with `Container(decoration: BoxDecoration(color: colors.surfaceAlt, borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd)))`; location name → 16/w700/colors.ink; item count → 13/w400/colors.inkMuted; chevron → colors.inkSoft; all edit/delete/floor-plan buttons preserved unchanged
- Deviation: `l10n.locationsTitle` key does not exist — used `l10n.locationsModule` (existing key, value "Locations") instead

## Verification

flutter analyze: passed — no issues in target files (1 pre-existing `prefer_initializing_formals` info in unrelated `location_detail_controller.dart`)
