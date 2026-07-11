---
phase: 38
plan: "02"
subsystem: templates-ui
tags: [restyle, sliver, hoomi-colors, template-card]
dependency_graph:
  requires: [33-design-system]
  provides: [TemplatesScreen SliverAppBar, TemplateCard icon-circle]
  affects: [templates feature UI]
tech_stack:
  added: []
  patterns: [SliverAppBar pinned, SliverGrid 2-column, HoomiColors token ramp]
key_files:
  modified:
    - lib/features/templates/ui/templates_screen.dart
    - lib/features/templates/ui/widgets/template_card.dart
decisions:
  - Used SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2) per plan spec
  - itemCount shown as meta (model has itemCount? int); no other meta fields fabricated
  - Icon circle uses BorderRadius.circular(HoomiSpacing.radiusFull) for full circle shape
metrics:
  duration: "~10 min"
  completed: "2026-05-19"
  tasks_completed: 2
  files_modified: 2
---

# Phase 38 Plan 02: Templates Screen & Card Restyling Summary

TemplatesScreen migrated to SliverAppBar (pinned, 28/w800/ink title) + 2-column SliverGrid; TemplateCard restyled with flat surfaceAlt Container, 48dp accentSoft icon circle, and HoomiColors type ramp.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 38-02-T1 | Convert TemplatesScreen AppBar → SliverAppBar + SliverGrid | 0b08eb9 |
| 38-02-T2 | Restyle TemplateCard with icon circle and HoomiColors tokens | d953fd5 |

## Changes

### templates_screen.dart
- Removed `appBar:` from Scaffold
- Body is now `CustomScrollView` with three slivers: `SliverAppBar`, `SliverPadding(SliverGrid)`, `SliverToBoxAdapter(pagination footer)`
- `SliverAppBar(pinned: true, backgroundColor: colors.surface, surfaceTintColor: Colors.transparent, elevation: 0)`
- Title: `fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink`
- Grid: `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing/mainAxisSpacing: HoomiSpacing.sm, childAspectRatio: 0.85)`

### template_card.dart
- Replaced `Card` widget with `Container(decoration: BoxDecoration(color: colors.surfaceAlt, borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd)))`, elevation 0
- 48dp icon circle: `Container(width: 48, height: 48, decoration: BoxDecoration(color: colors.accentSoft, borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull)), child: Icon(Icons.copy_all, size: 24, color: colors.accent))`
- Template name: `TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: colors.ink)`
- Item count meta (only if `template.itemCount != null && > 0`): `TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: colors.inkMuted)`
- Popup menu (edit/duplicate/createItem/delete) and `GestureDetector` onTap preserved unchanged
- Removed `_ItemCountBadge` helper widget (inlined into Column)

## Deviations from Plan

None — plan executed exactly as written.

## Verification

`flutter analyze lib/features/templates/` — No issues found.

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes.

## Self-Check: PASSED

- lib/features/templates/ui/templates_screen.dart — modified (SliverAppBar confirmed)
- lib/features/templates/ui/widgets/template_card.dart — modified (accentSoft confirmed)
- Commit 0b08eb9 — exists
- Commit d953fd5 — exists
