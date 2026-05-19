# Phase 37: Dashboard & Items Restyling — Context

<domain>
Restyle the Home dashboard and all Inventory screens (list, card, detail, edit, activity, lending) to pixel-match the prototype — bento-grid stats, large-title TopBars, correct type ramp on data values, and activity/lending extracted to standalone screens.

**Requirements:** DASH-01, DASH-02, DASH-03, INV-01, INV-02, INV-03, INV-04, INV-05, INV-06
</domain>

<decisions>

### Dashboard Bento Grid (DASH-01, DASH-02, DASH-03)
- Bento grid: `GridView` 2-column base with select cards spanning full width — density-aware via `HoomiSpacing`
- Subscription-gated stat widgets: show with locked overlay (user sees premium value proposition) — do NOT hide
- SectionHeader: new shared `lib/core/widgets/section_header.dart` — 12.5/regular uppercase label + optional right-aligned action link — reused across phases 37-40
- Dashboard large title: 28/w800 matching Phase 34 large-title TopBar pattern (consistency) — reuse established TopBar widget or pattern

### Activity & Lending Standalone Screens (INV-05, INV-06)
- Routing: new GoRoutes `/items/:id/activity` and `/items/:id/lending` added to `app_router.dart`
- Content: wrap existing `activity_tab_view.dart` and `lending_tab_view.dart` content inside new scaffolds with large-title TopBars — minimal code change, no full rewrite
- Data access: pass `itemId` only — re-fetch via `itemDetailControllerProvider(itemId)` — single source of truth, no route extras
- Back navigation: standard `context.pop()` via GoRouter — router handles history

### Item List TopBar & Card (INV-01, INV-02)
- Embedded search: `SliverAppBar` with `bottom: PreferredSize` housing the search field — title scrolls away, search stays sticky
- Image loading: `CachedNetworkImage` at 60dp thumbnail (consistent with existing codebase patterns)
- Value badge: `Row` with `Spacer` before the value badge — flexible for long item titles
- Items TopBar title: 28/w800 matching Phase 34 large-title pattern

### Item Detail Hero & Sections (INV-03, INV-04)
- Hero image: fixed 220dp height (`SizedBox(height: 220)`) — per spec
- Detail row icon container: 30dp `Container` with `borderRadius: BorderRadius.circular(8)` and `colors.surfaceAlt` background — matches spec exactly; NOT CircleAvatar
- Attachment cards: restyle existing `item_attachment_row.dart` to match prototype card look — avoid widget duplication
- Item Edit form fields: restyle to match Phase 36 AuthFormShell input patterns (`colors.hairlineSoft` border, `colors.surfaceAlt` fill, `colors.inkMuted` label)

### Claude's Discretion
- Typography: `22/w800` for stat card large values; `11/regular` for hint text; `16/w700` for item list card titles; `13/regular` for location chips; `12.5/regular uppercase` for section headers; `13/w700` for detail row values
- Stat card skeleton states while loading
- Empty state handling for zero items in Activity and Lending screens
- All HoomiColors accessed via `Theme.of(context).extension<HoomiColors>()!`
- All spacing via `HoomiSpacing.sm/md/lg/xl`
</decisions>

<code_context>

### Existing Files — Dashboard
- `lib/features/dashboard/ui/dashboard_screen.dart` — main screen, uses `dashboardControllerProvider`
- `lib/features/dashboard/ui/widgets/dashboard_header.dart` — current header widget (replace with large-title TopBar pattern)
- `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` — restyle to bento GridView
- `lib/features/dashboard/ui/widgets/stat_card.dart` — restyle value/hint typography
- `lib/features/dashboard/ui/widgets/home_pulse_card.dart` — reuse, restyle tokens
- `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart` — add SectionHeader
- `lib/features/dashboard/ui/widgets/recent_items_section.dart` — add SectionHeader

### Existing Files — Items
- `lib/features/items/ui/items_list_screen.dart` — restyle with SliverAppBar + embedded search
- `lib/features/items/ui/item_detail_screen.dart` — add hero image, restyle tabs; add links to Activity/Lending standalone screens
- `lib/features/items/ui/item_form_screen.dart` — restyle form fields
- `lib/features/items/ui/widgets/item_card.dart` — restyle: 60dp thumb, 16/w700 title, value badge
- `lib/features/items/ui/widgets/item_detail_header.dart` — restyle with 220dp hero
- `lib/features/items/ui/widgets/item_detail_sections.dart` — restyle: 30dp icon container, 12.5/regular label, 13/w700 value
- `lib/features/items/ui/widgets/item_attachment_row.dart` — restyle to card look
- `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` — wrap in new `ItemActivityScreen`
- `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` — wrap in new `ItemLendingScreen`

### Design Token Access Pattern (established Phase 36)
```dart
final HoomiColors colors = Theme.of(context).extension<HoomiColors>()!;
// colors.surfaceAlt, .hairlineSoft, .ink, .inkSoft, .inkMuted, .accent, .accentSoft, .accentInk
// HoomiSpacing.sm / .md / .lg / .xl
```

### New Files to Create
- `lib/core/widgets/section_header.dart` — shared SectionHeader component
- `lib/features/items/ui/item_activity_screen.dart` — standalone Activity screen
- `lib/features/items/ui/item_lending_screen.dart` — standalone Lending screen

### Router Integration
- `lib/core/routing/app_router.dart` — add `/items/:id/activity` and `/items/:id/lending` routes
</code_context>

<specifics>
- Stat card large value: 22/w800; hint text: 11/regular — per success criteria SC-3
- SectionHeader: 12.5/regular uppercase label — per success criteria SC-2
- Items list TopBar: 28/w800 large title with embedded search field below title row — per SC-4
- Item list card: 60dp image thumbnail, title 16/w700, location chip, right-aligned value badge — per SC-5
- Item Detail: full-width ~220dp image hero, detail rows 30dp rounded icon container + 12.5/regular label + 13/w700 value — per SC-6
- Activity screen: chronological timeline with avatar, action description, timestamp — per SC-8
- Lending screen: active and history lending cards with borrower name, date range, return action — per SC-9
</specifics>

<deferred>
- Bento grid responsive breakpoints for tablet/desktop (defer to Phase 40 polish)
- Subscription tier enforcement beyond overlay (business logic — not UI phase)
- Condition history and maintenance tabs within Item Detail (not in Phase 37 scope — remain as tabs)
</deferred>
