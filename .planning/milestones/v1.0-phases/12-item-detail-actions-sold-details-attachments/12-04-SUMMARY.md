---
phase: 12-item-detail-actions-sold-details-attachments
plan: "04"
subsystem: items-ui
tags: [widget, localization, attachments, sold-details]
dependency_graph:
  requires: [12-02]
  provides: [ItemDetailSections-restructured]
  affects: [item_detail_screen, plan-12-05-photo-cards]
tech_stack:
  added: []
  patterns: [categorized-attachment-grouping, showAll-toggle, conditional-section-tile]
key_files:
  created: []
  modified:
    - lib/features/items/ui/widgets/item_detail_sections.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - showAll param accepted by _SectionText but null/empty values always hide (consistent with existing behavior)
  - Unknown attachment types fall into 'other' bucket via else branch (T-12-04-01 mitigated)
  - l10n keys added directly to generated files (Rule 3 deviation from missing Plan 02 work)
metrics:
  duration: ~15min
  completed: 2026-05-14
---

# Phase 12 Plan 04: ItemDetailSections Restructure Summary

Restructured ItemDetailSections widget with showAll toggle param, purchaseTime/insurance date rows, conditional Sold Details ExpansionTile, and categorized attachment layout replacing the flat nonPhotoAttachments list.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add showAll param, extend Purchase/Insurance/Sold sections | 1e37ace | item_detail_sections.dart, l10n/* |
| 2 | Replace flat attachment list with categorized layout | 1e37ace | item_detail_sections.dart |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Missing l10n keys from Plan 12-02**
- **Found during:** Task 1 (pre-implementation read of app_en.arb)
- **Issue:** app_en.arb, app_ar.arb, app_localizations.dart, app_localizations_en.dart, app_localizations_ar.dart all lacked the 15 new keys that Plan 02 was supposed to add (soldDetailsSection, soldDateLabel, soldToLabel, soldPriceLabel, soldNotesLabel, purchaseDateLabel, insuranceCoverageStartLabel, insuranceCoverageEndLabel, attachmentSectionPhotos, attachmentSectionWarranty, attachmentSectionManuals, attachmentSectionReceipts, attachmentSectionOther, nullFieldPlaceholder)
- **Fix:** Added all 15 keys to all 4 generated files and both ARB files
- **Files modified:** lib/l10n/app_en.arb, lib/l10n/app_ar.arb, lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart
- **Commit:** 1e37ace

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced. T-12-04-01 (unknown attachment.type) handled: unknown types fall into 'other' bucket via else branch in grouping logic.

## Self-Check: PASSED

- lib/features/items/ui/widgets/item_detail_sections.dart: exists, flutter analyze 0 errors
- Commit 1e37ace: present
- showAll count: 17 (>=5 required)
- soldTime count: 2 (>=2 required)
- purchaseTime count: 2 (>=1 required)
- insuranceStartDate count: 2 (>=1 required)
- nonPhotoAttachments count: 0 (removed, required)
- attachmentSectionPhotos count: 1 (>=1 required)
- attachmentSectionOther count: 1 (>=1 required)
