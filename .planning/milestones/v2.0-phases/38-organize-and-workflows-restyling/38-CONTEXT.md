# Phase 38: Organize & Workflows Restyling — Context

<domain>
Restyle Locations tree, Templates grid, Calendar, Maintenance, and Reports screens to pixel-match the prototype card and header styles. Wire tag tap → TagDetail navigation. No functional changes to data flow or controllers.

**Requirements:** ORG-01, ORG-02, ORG-03, WORK-01, WORK-02, WORK-03
</domain>

<decisions>

### Locations Tree — ORG-01
- Convert `LocationsScreen` `AppBar` → `CustomScrollView + SliverAppBar(pinned: true, 28/w800)` matching Phase 37 pattern
- `location_tree_row.dart`: restyle using HoomiColors tokens
  - Card: `colors.surfaceAlt` background, `HoomiSpacing.radiusMd` border radius, elevation 0
  - Location name: 16/w700/ink
  - Item count (`${node.recursiveItemCount} items`): 13/regular/inkMuted
  - Expand/collapse chevron: `colors.inkSoft`
  - Keep all existing tree expand/collapse + edit/delete icon button functionality
- Do NOT change `LocationTreeSection` structure or `taxonomy_controller` behavior

### Templates Grid — ORG-02
- `TemplatesScreen`: convert AppBar → `SliverAppBar(pinned, 28/w800)` + convert list to 2-column `GridView`
- `template_card.dart`: restyle to show:
  - Icon: `Icons.copy_all` in 40dp `accentSoft` circle container (or use `template.icon` if field exists on model)
  - Template name: 16/w700/ink
  - Field count: 13/regular/inkMuted (use `template.fieldCount` or fallback label if model lacks it)
  - Last-used: 13/regular/inkMuted (`template.lastUsedAt` or omit if field absent)
  - Card background: `colors.surfaceAlt`, border radius `HoomiSpacing.radiusMd`, elevation 0
  - Keep existing `onTap` → `_showEditSheet` and popup menu actions unchanged

### Tag Navigation — ORG-03
- `tag_board_section.dart`: locate where `TagChip` widgets are rendered in the `Wrap`
- Add `onTap: () => context.push(AppRoutes.tagDetail(tag.id))` to each `TagChip`
- `AppRoutes.tagDetail(id)` already exists at line 560 of `app_router.dart`
- `TagDetailScreen` already implemented (Phase 35)
- If `TagChip` takes an `onTap` param, pass it; otherwise wrap in `GestureDetector`

### Calendar Event Cards — WORK-01
- `calendar_event_card.dart`: replace `_StatusBadge` chip with colored 8dp dot + right-aligned status text
  - Scheduled (completedDate == null): dot = `colors.accent`
  - Completed (completedDate != null): dot = `colors.inkMuted`
  - Add overdue detection: scheduledDate < now && completedDate == null → dot = `colors.danger`
- Title: 16/w700/ink (replace `textTheme.titleMedium`)
- Date/time meta: 13/regular/inkMuted (replace `textTheme.bodySmall`)
- Calendar screen: convert `AppBar` → `SliverAppBar(pinned, 28/w800)` if screen has one

### Maintenance Entry Cards — WORK-02
- `maintenance_entry_card.dart`: already uses HoomiColors — restyle card + status badge
  - Card: `colors.surfaceAlt`, elevation 0
  - Status badge: `scheduled` → accent chip, `overdue` (scheduledDate < now) → danger chip, `completed` → inkMuted chip
  - Item name row: 16/w700/ink
  - Due date: 13/regular/inkMuted
  - Quick-complete button: keep existing mark-complete action, restyle as small `OutlinedButton` with accent foreground
- `maintenance_screen.dart`: convert `AppBar` → `CustomScrollView + SliverAppBar(pinned, 28/w800)` + keep `TabBar` as `SliverPersistentHeader` or bottom of SliverAppBar

### Reports Screen Cards — WORK-03
- `reports_screen.dart`: convert to `CustomScrollView + SliverAppBar(28/w800)` + `SliverList` of report cards
- All 3 report cards (`bom_report_card.dart`, `insurance_report_card.dart`, `label_sheet_card.dart`): restyle to:
  - 48dp `accentSoft` circle container with accent icon (use existing card icon if any, otherwise: BOM → `Icons.list_alt`, Insurance → `Icons.shield_outlined`, Label → `Icons.label_outline`)
  - Card title: 16/w700/ink
  - Description: 13/regular/inkSoft
  - Primary action button: `FilledButton` with accent background
  - Card background: `colors.surfaceAlt`, radius `HoomiSpacing.radiusMd`, elevation 0

### Shared Patterns (carry-forward from Phases 33–37)
- Design token access: `Theme.of(context).extension<HoomiColors>()!`
- Spacing: `HoomiSpacing.sm / .md / .lg / .xl`
- Large-title TopBar: `CustomScrollView + SliverAppBar(pinned: true, backgroundColor: colors.surface, surfaceTintColor: Colors.transparent, elevation: 0, title: Text(label, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink)))`
- SectionHeader: `lib/core/widgets/section_header.dart` — reuse if section grouping needed

### Claude's Discretion
- Overdue logic: `entry.scheduledDate != null && entry.scheduledDate!.isBefore(DateTime.now()) && entry.completedDate == null`
- If `ItemTemplateSummary` lacks `fieldCount` or `lastUsedAt`, show what's available — don't fabricate fields
- Status badge shape: small `Container` with 6dp radius, 4dp horizontal padding, 2dp vertical padding
- Colored dot: `Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: dotColor))`

</decisions>

<canonical_refs>
- `lib/features/locations/ui/locations_screen.dart` — screen to convert to SliverAppBar
- `lib/features/locations/ui/widgets/location_tree_row.dart` — restyle card + typography
- `lib/features/templates/ui/templates_screen.dart` — convert to grid + SliverAppBar
- `lib/features/templates/ui/widgets/template_card.dart` — restyle with icon circle + type ramp
- `lib/features/tags/ui/widgets/tag_board_section.dart` — add tap → TagDetail navigation
- `lib/features/tags/ui/widgets/tag_chip.dart` — check onTap parameter
- `lib/features/calendar/ui/calendar_screen.dart` — convert to SliverAppBar
- `lib/features/calendar/ui/widgets/calendar_event_card.dart` — restyle with dot + type ramp
- `lib/features/maintenance/ui/maintenance_screen.dart` — convert to SliverAppBar + TabBar
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` — restyle status badge + type ramp
- `lib/features/reports/ui/reports_screen.dart` — convert to SliverAppBar
- `lib/features/reports/ui/widgets/bom_report_card.dart` — restyle with accent-soft circle
- `lib/features/reports/ui/widgets/insurance_report_card.dart` — restyle with accent-soft circle
- `lib/features/reports/ui/widgets/label_sheet_card.dart` — restyle with accent-soft circle
- `lib/core/widgets/section_header.dart` — shared section header (Phase 37 artifact)
- `lib/core/routing/app_router.dart:560` — AppRoutes.tagDetail(id) already defined
</canonical_refs>

<code_context>

### Existing Files — Locations
- `lib/features/locations/ui/locations_screen.dart` — `ConsumerWidget`, uses `AppBar` + `location_tree_section.dart` + `tag_board_section.dart`
- `lib/features/locations/ui/widgets/location_tree_row.dart` — `ConsumerWidget`, uses `HoomiCard(style: HoomiCardStyle.outlined)` — already uses HoomiCard
- `lib/features/locations/ui/widgets/location_tree_section.dart` — hosts the tree rows

### Existing Files — Templates
- `lib/features/templates/ui/templates_screen.dart` — uses `AppBar` + current list layout
- `lib/features/templates/ui/widgets/template_card.dart` — `ConsumerWidget`, uses `Card` with `outlineVariant` border, taps to `_showEditSheet`

### Existing Files — Tags
- `lib/features/tags/ui/widgets/tag_board_section.dart` — `ConsumerStatefulWidget`, renders tags as `TagChip` in a `Wrap`; no navigation tap currently
- `lib/features/tags/ui/widgets/tag_chip.dart` — check if has `onTap` parameter (needs verification)
- `AppRoutes.tagDetail(String id)` — exists at line 560 of app_router.dart

### Existing Files — Calendar
- `lib/features/calendar/ui/calendar_screen.dart` — check AppBar structure
- `lib/features/calendar/ui/widgets/calendar_event_card.dart` — `StatelessWidget`, uses `Card(color: colors.surfaceVariant)` with `_StatusBadge` chip widget; already has `HoomiColors` access

### Existing Files — Maintenance
- `lib/features/maintenance/ui/maintenance_screen.dart` — `ConsumerStatefulWidget` with `TabController` + `AppBar` + `TabBar`; already uses `HoomiColors`
- `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` — `ConsumerStatefulWidget`; already uses `HoomiColors`; has `listenManual` for error snackbars (preserve this)

### Existing Files — Reports
- `lib/features/reports/ui/reports_screen.dart` — check structure
- `lib/features/reports/ui/widgets/bom_report_card.dart` — restyle target
- `lib/features/reports/ui/widgets/insurance_report_card.dart` — restyle target
- `lib/features/reports/ui/widgets/label_sheet_card.dart` — restyle target
</code_context>
