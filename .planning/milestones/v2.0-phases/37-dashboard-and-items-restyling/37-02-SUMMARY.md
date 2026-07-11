---
phase: 37-dashboard-and-items-restyling
plan: "02"
subsystem: items-ui
tags: [restyling, items, sliver, cached-network-image, hoomi-colors]
dependency_graph:
  requires: []
  provides: [INV-01, INV-02]
  affects:
    - lib/features/items/ui/items_list_screen.dart
    - lib/features/items/ui/widgets/item_card.dart
    - lib/features/items/ui/widgets/items_search_field.dart
tech_stack:
  added: [cached_network_image ^3.4.1]
  patterns:
    - SliverAppBar with pinned title + PreferredSize bottom slot
    - ConsumerWidget for HoomiColors + currentBaseUrlProvider + activeAuthTokenProvider
    - CachedNetworkImage with Bearer auth headers
key_files:
  created: []
  modified:
    - lib/features/items/ui/items_list_screen.dart
    - lib/features/items/ui/widgets/item_card.dart
    - lib/features/items/ui/widgets/items_search_field.dart
decisions:
  - CachedNetworkImage uses httpHeaders with Bearer token from activeAuthTokenProvider; image URL pattern is $baseUrl/api/v1/items/$itemId/attachments/$imageId
  - ItemCard converted from StatelessWidget to ConsumerWidget to access HoomiColors and image URL providers
  - ItemsSearchField converted from StatelessWidget to ConsumerWidget to access HoomiColors
  - Pre-existing use_build_context_synchronously warnings in _onImportCsv/_onExportCsv left unchanged (out of scope)
metrics:
  duration_minutes: 25
  completed_date: "2026-05-19"
  tasks_completed: 2
  files_modified: 3
---

# Phase 37 Plan 02: Items List Screen & ItemCard Restyling Summary

Restyled ItemsListScreen with CustomScrollView + pinned SliverAppBar (28/w800 title, embedded search), and rewrote ItemCard with 60dp CachedNetworkImage thumbnail, surfaceAlt location chip, accentSoft value badge.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Restyle ItemCard + ItemsSearchField | a40dc31 | item_card.dart, items_search_field.dart |
| 2 | Convert ItemsListScreen to CustomScrollView + SliverAppBar | e0a31c4 | items_list_screen.dart |

## What Was Built

**ItemCard (item_card.dart):**
- Converted to `ConsumerWidget`; reads `HoomiColors`, `currentBaseUrlProvider`, `activeAuthTokenProvider`
- 60dp `CachedNetworkImage` with Bearer auth headers; placeholder/error containers with `colors.surfaceAlt` + `colors.inkMuted` icon
- When `thumbnailId`/`imageId` both null, renders placeholder container directly (no CachedNetworkImage call)
- Title: `fontSize: 16, fontWeight: FontWeight.w800, color: colors.ink`
- Location chip: `colors.surfaceAlt` bg, `radiusXs`, `13/w400/inkSoft` text
- Value badge: `colors.accentSoft` bg, `radiusXs`, `13/w800/ink` text, H:8 V:4 padding
- Selection checkmark: `colors.accent` icon
- Old quantity/tags rows removed

**ItemsSearchField (items_search_field.dart):**
- Converted to `ConsumerWidget`
- `filled: true`, `fillColor: colors.surfaceAlt`
- `enabledBorder`/`border`: `OutlineInputBorder` with `colors.hairlineSoft`, width 1, `radiusMd`
- `focusedBorder`: `OutlineInputBorder` with `colors.accent`, width 1.5, `radiusMd`
- `hintStyle: TextStyle(color: colors.inkMuted)`

**ItemsListScreen (items_list_screen.dart):**
- Removed `appBar: AppBar(...)` and `body: SingleChildScrollView(...)`
- `body:` now uses `SafeArea > RefreshIndicator > LayoutBuilder > CustomScrollView`
- `SliverAppBar(pinned: true, backgroundColor: colors.bgRaised)` with 28/w800 ink title
- `PopupMenuButton` import/export actions preserved unchanged
- `bottom: PreferredSize(height: 56)` housing `ItemsSearchField` — sticky after title scrolls
- `SliverPadding + SliverList` wraps all existing content: progress, BulkSelectionBar/_ItemsHeader, ActiveFilterChips, inline error, EmptyStateView/ItemsTableView/ItemsResultsGrid, ItemsPaginationFooter
- All helper methods unchanged

## Deviations from Plan

**1. [Rule 2 - Missing functionality] CachedNetworkImage auth headers added**
- **Found during:** Task 1
- **Issue:** Item images served via authenticated API — CachedNetworkImage without auth headers would fail with 401
- **Fix:** Read `activeAuthTokenProvider` in `ItemCard` (ConsumerWidget); pass `httpHeaders: {'Authorization': 'Bearer $token'}` to `CachedNetworkImage`
- **Files modified:** item_card.dart
- **Commit:** a40dc31

**2. [Rule 2 - Missing functionality] _thumbUrl uses item.id in URL path**
- **Found during:** Task 1
- **Issue:** Plan said to grep `item_detail_header.dart` for CachedNetworkImage URL pattern; no such pattern existed. Constructed URL from `items_repository.dart` attachment download endpoint: `/api/v1/items/$itemId/attachments/$attachmentId`
- **Fix:** `_thumbUrl` returns `$baseUrl/api/v1/items/${item.id}/attachments/$id` where `id = thumbnailId ?? imageId`
- **Files modified:** item_card.dart
- **Commit:** a40dc31

## Known Stubs

None — all data flows wired. Thumbnail uses real API URL with auth headers. Value and location display live item data.

## Threat Flags

None beyond the plan's documented T-37-02-01/T-37-02-02 (accepted).

## Verification

- `flutter analyze lib/features/items/ui/` — 19 info-level warnings, all pre-existing `use_build_context_synchronously` in unrelated files. Zero errors. Zero new issues from this plan.
- Grep confirms: `SliverAppBar`, `CustomScrollView`, `PreferredSize`, `28`, `w800` present in items_list_screen.dart
- Grep confirms: `60`, `accentSoft`, `surfaceAlt`, `CachedNetworkImage`, `w800` present in item_card.dart

## Self-Check: PASSED

- item_card.dart: exists, contains CachedNetworkImage + accentSoft + surfaceAlt
- items_search_field.dart: exists, contains surfaceAlt fill + hairlineSoft border
- items_list_screen.dart: exists, contains SliverAppBar + CustomScrollView + PreferredSize
- Commit a40dc31: verified in git log
- Commit e0a31c4: verified in git log
