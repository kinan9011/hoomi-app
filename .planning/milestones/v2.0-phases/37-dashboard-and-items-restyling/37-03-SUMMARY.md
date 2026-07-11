---
phase: 37
plan: "03"
subsystem: items-ui
tags: [restyling, item-detail, item-form, hero-image, form-fields]
dependency_graph:
  requires: []
  provides: [item-detail-hero, item-detail-row-spec, item-attachment-card, item-form-fields-restyled, view-activity-lending-links]
  affects: [item_detail_screen, item_form_screen, details_tab_view]
tech_stack:
  added: [SectionHeader widget]
  patterns: [ConsumerWidget with HoomiColors extension, Phase-36 InputDecoration pattern]
key_files:
  created:
    - lib/core/widgets/section_header.dart
  modified:
    - lib/features/items/ui/widgets/item_detail_header.dart
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/features/items/ui/widgets/item_attachment_row.dart
    - lib/features/items/ui/widgets/tabs/details_tab_view.dart
    - lib/features/items/ui/widgets/item_form_fields.dart
    - lib/features/items/ui/item_detail_screen.dart
decisions:
  - "Used item.primaryPhoto getter (existing) for hero image URL instead of imageId-to-URL helper (none exists in codebase)"
  - "Worktree HoomiColors tokens are v1 (surfaceVariant/onSurface/outlineVariant) not v2 (surfaceAlt/ink/hairlineSoft) — mapped spec tokens to worktree equivalents"
  - "SectionHeader added to worktree as it did not exist there (only on master)"
  - "item_form_fields.dart modified instead of item_form_screen.dart since TextFormField widgets reside there"
  - "persistentFooterButtons uses string literals '/items/\$itemId/activity' per plan instruction (AppRoutes static methods added in Plan 04)"
metrics:
  duration: "~30 minutes"
  completed: "2026-05-19"
  tasks_completed: 2
  tasks_total: 2
  files_changed: 6
  files_created: 1
---

# Phase 37 Plan 03: Item Detail and Item Edit Restyling Summary

ItemDetailHeader rewritten as 220dp full-width hero using item.primaryPhoto with surfaceVariant placeholder; ItemDetailSections and ItemAttachmentRow restyled to 28dp icon containers and card shapes; ItemFormFields migrated to Phase-36 InputDecoration pattern with SectionHeader separators; ItemDetailScreen gains View Activity / View Lending persistent footer buttons.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Restyle ItemDetailHeader, ItemDetailSections, ItemAttachmentRow | 8d82dc4 | item_detail_header.dart, item_detail_sections.dart, item_attachment_row.dart, details_tab_view.dart, section_header.dart |
| 2 | Restyle ItemFormFields + add View Activity/Lending links | 6ec38b6 | item_form_fields.dart, item_detail_screen.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Worktree HoomiColors v1 token mismatch**
- **Found during:** Task 1
- **Issue:** Plan spec uses Phase 36 tokens (surfaceAlt, ink, inkMuted, inkSoft, hairlineSoft, accent) but worktree's HoomiColors is Phase 30 vintage with different token names (surfaceVariant, onSurface, onSurfaceVariant, outlineVariant, primary)
- **Fix:** Mapped all token references to worktree equivalents throughout all three widget files and section_header.dart
- **Files modified:** item_detail_header.dart, item_detail_sections.dart, item_attachment_row.dart, section_header.dart

**2. [Rule 2 - Missing file] section_header.dart not in worktree**
- **Found during:** Task 1
- **Issue:** item_detail_sections.dart imports section_header.dart, which exists on master but not in this worktree (Phase 30 base)
- **Fix:** Created section_header.dart in worktree with worktree-compatible token names
- **Files modified:** lib/core/widgets/section_header.dart (created)

**3. [Rule 1 - Bug] ItemDetailHeader API change required details_tab_view.dart update**
- **Found during:** Task 1
- **Issue:** New ItemDetailHeader removed onBack/onShare/onEdit/onDelete callbacks; details_tab_view.dart passed all four
- **Fix:** Updated details_tab_view.dart to use simplified `ItemDetailHeader(item: detail)` call; removed now-unused _showDeleteDialog method and cleaned imports
- **Files modified:** details_tab_view.dart

**4. [Rule 2 - Scope clarification] item_form_fields.dart modified instead of item_form_screen.dart**
- **Found during:** Task 2
- **Issue:** Plan lists item_form_screen.dart but all TextFormField widgets reside in item_form_fields.dart (a sub-widget). item_form_screen.dart only hosts the scaffold structure
- **Fix:** Applied InputDecoration pattern and SectionHeader separators directly in item_form_fields.dart; item_form_screen.dart unchanged (scaffold structure was already correct)

## Known Stubs

None — all navigation targets (/items/$itemId/activity and /items/$itemId/lending) are string literals pending Plan 04 route registration. The buttons render correctly but will 404 until Plan 04 adds the GoRouter routes.

## Threat Flags

None — changes are purely visual/decorative. No new network endpoints, auth paths, or trust boundary changes introduced.

## Self-Check: PASSED

- lib/core/widgets/section_header.dart: FOUND
- lib/features/items/ui/widgets/item_detail_header.dart: FOUND
- lib/features/items/ui/widgets/item_detail_sections.dart: FOUND
- lib/features/items/ui/widgets/item_attachment_row.dart: FOUND
- lib/features/items/ui/item_detail_screen.dart: FOUND
- lib/features/items/ui/widgets/item_form_fields.dart: FOUND
- commit 8d82dc4: FOUND
- commit 6ec38b6: FOUND
