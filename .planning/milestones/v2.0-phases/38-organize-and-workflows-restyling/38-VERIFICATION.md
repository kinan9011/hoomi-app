---
phase: 38-organize-and-workflows-restyling
verified: 2026-05-19T00:00:00Z
status: human_needed
score: 6/6 must-haves verified
human_verification:
  - test: "Tap any tag chip in the Locations screen Tags section"
    expected: "TagDetailScreen opens for that tag"
    why_human: "Navigation behavior requires running app; cannot verify context.push routing at runtime via grep"
  - test: "Scroll the Locations, Templates, Calendar, Maintenance, and Reports screens"
    expected: "Large (28pt w800) title pins to top on scroll for all 5 screens"
    why_human: "SliverAppBar pinned behavior is visual/runtime — cannot verify scroll physics via static analysis"
  - test: "View a maintenance entry that is overdue (scheduledDate in the past, not completed)"
    expected: "Badge shows danger-colored background with 'Overdue' label"
    why_human: "3-state badge color logic requires runtime data to exercise all branches"
---

# Phase 38: Organize and Workflows Restyling — Verification Report

**Phase Goal:** Locations tree, Templates, Calendar, Maintenance, and Reports screens pixel-match the prototype card and header styles; Tag Detail is reachable by tapping any tag in the locations/tags section.
**Verified:** 2026-05-19
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | LocationsScreen uses CustomScrollView + SliverAppBar(pinned, 28/w800) | ✓ VERIFIED | locations_screen.dart:65–79 — CustomScrollView, SliverAppBar(pinned:true), fontSize:28, FontWeight.w800 |
| 2 | LocationTreeRow uses Container with colors.surfaceAlt (not Card/HoomiCard) | ✓ VERIFIED | location_tree_row.dart:41–45 — Container with BoxDecoration(color: colors.surfaceAlt, borderRadius: HoomiSpacing.radiusMd); note: HoomiCard still used in _ItemTreeRow (child item rows only, not the location row itself) |
| 3 | TemplatesScreen has SliverAppBar + SliverGrid (2-column) | ✓ VERIFIED | templates_screen.dart:137–165 — SliverAppBar(pinned:true) + SliverGrid with crossAxisCount:2 |
| 4 | TemplateCard has 48dp accentSoft circle + 16/w700/ink title | ✓ VERIFIED | template_card.dart:88–99 (Container w:48 h:48, colors.accentSoft, colors.accent icon), lines 182–189 (TextStyle fontSize:16, w700, colors.ink) |
| 5 | TagChip has VoidCallback? onTap; TagBoardSection passes context.push(AppRoutes.tagDetail(tag.id)) | ✓ VERIFIED | tag_chip.dart:13,18 — onTap: VoidCallback? param; tag_board_section.dart:91 — onTap: () => context.push(AppRoutes.tagDetail(tag.id)) |
| 6 | CalendarScreen has SliverAppBar; CalendarEventCard uses 8dp BoxShape.circle dot with 3-state color logic (no _StatusBadge chip) | ✓ VERIFIED | calendar_screen.dart:55–68 — SliverAppBar(pinned:true, 28/w800); calendar_event_card.dart:18–36 — _dotColor()/_statusLabel() helpers, Container(w:8 h:8 BoxShape.circle) at line 74–80 |
| 7 | MaintenanceScreen has SliverAppBar(bottom:TabBar) + SliverFillRemaining; AutomaticKeepAliveClientMixin preserved | ✓ VERIFIED | maintenance_screen.dart:58–98 — SliverAppBar with TabBar as bottom, SliverFillRemaining wrapping TabBarView; line 116 — AutomaticKeepAliveClientMixin on _MaintenanceTabBodyState |
| 8 | MaintenanceEntryCard has 3-state badge (scheduled/overdue/completed) | ✓ VERIFIED | maintenance_entry_card.dart:256–304 — _EntryStatusBadge with isCompleted→transparent/inkMuted, isOverdue→danger.withValues(0.12)/danger, else→accentSoft/accent |
| 9 | ReportsScreen has SliverAppBar + SliverList with all 3 cards | ✓ VERIFIED | reports_screen.dart:25–51 — SliverAppBar(pinned:true) + SliverPadding/SliverList containing BomReportCard, InsuranceReportCard, LabelSheetCard |
| 10 | All 3 report cards have 48dp accentSoft icon circle + FilledButton with colors.accent | ✓ VERIFIED | bom_report_card.dart:33–45,74–79 (accentSoft circle, FilledButton accent); insurance_report_card.dart:66–78,200–206 (same pattern); label_sheet_card.dart:124–135,233–240 (same pattern) |

**Score:** 6/6 requirements verified (10/10 individual truths)

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/locations/ui/locations_screen.dart` | SliverAppBar header | ✓ VERIFIED | SliverAppBar pinned:true at line 68 |
| `lib/features/locations/ui/widgets/location_tree_row.dart` | surfaceAlt Container | ✓ VERIFIED | Container+BoxDecoration(color:colors.surfaceAlt) at line 41; HoomiCard remains in _ItemTreeRow (sub-items) only |
| `lib/features/templates/ui/templates_screen.dart` | SliverAppBar + grid | ✓ VERIFIED | SliverAppBar at line 137, SliverGrid at line 153 |
| `lib/features/templates/ui/widgets/template_card.dart` | 48dp accentSoft circle | ✓ VERIFIED | Container w:48 h:48 colors.accentSoft at line 88 |
| `lib/features/tags/ui/widgets/tag_chip.dart` | onTap parameter | ✓ VERIFIED | VoidCallback? onTap at line 18, GestureDetector wrapping at line 22 |
| `lib/features/tags/ui/widgets/tag_board_section.dart` | Navigation wiring | ✓ VERIFIED | context.push(AppRoutes.tagDetail(tag.id)) at line 91 |
| `lib/features/calendar/ui/calendar_screen.dart` | SliverAppBar header | ✓ VERIFIED | SliverAppBar pinned:true at line 55 |
| `lib/features/calendar/ui/widgets/calendar_event_card.dart` | 8dp dot, 3-state color | ✓ VERIFIED | BoxShape.circle dot at line 77, _dotColor() at line 18 |
| `lib/features/maintenance/ui/maintenance_screen.dart` | SliverAppBar + TabBar + SliverFillRemaining | ✓ VERIFIED | All three at lines 58, 71, 90 |
| `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` | 3-state badge | ✓ VERIFIED | _EntryStatusBadge with full 3-state logic at line 256 |
| `lib/features/reports/ui/reports_screen.dart` | SliverAppBar + SliverList | ✓ VERIFIED | Lines 25 and 41 |
| `lib/features/reports/ui/widgets/bom_report_card.dart` | accentSoft circle + FilledButton | ✓ VERIFIED | Lines 33–45, 74–79 |
| `lib/features/reports/ui/widgets/insurance_report_card.dart` | accentSoft circle + FilledButton | ✓ VERIFIED | Lines 66–78, 200–206 |
| `lib/features/reports/ui/widgets/label_sheet_card.dart` | accentSoft circle + FilledButton | ✓ VERIFIED | Lines 124–135, 233–240 |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| tag_board_section.dart | app_router.dart (AppRoutes.tagDetail) | context.push(AppRoutes.tagDetail(tag.id)) | ✓ WIRED | Import at line 5; call at line 91 |
| templates_screen.dart | template_card.dart | SliverGrid SliverChildBuilderDelegate | ✓ WIRED | TemplateCard(template: state.templates[index]) at line 156 |
| maintenance_screen.dart | _MaintenanceTabBody | TabBarView children | ✓ WIRED | SliverFillRemaining(child: TabBarView) at line 90 |
| reports_screen.dart | bom/insurance/label cards | SliverList delegate | ✓ WIRED | All 3 cards in SliverChildListDelegate at lines 43–48 |

### Requirements Coverage

| Requirement | Plan | Status | Evidence |
|-------------|------|--------|----------|
| ORG-01 | 38-01 | ✓ SATISFIED | LocationsScreen SliverAppBar + LocationTreeRow surfaceAlt Container verified |
| ORG-02 | 38-02 | ✓ SATISFIED | TemplatesScreen SliverGrid + TemplateCard accentSoft circle verified |
| ORG-03 | 38-03 | ✓ SATISFIED | TagChip onTap + TagBoardSection navigation wiring verified |
| WORK-01 | 38-04 | ✓ SATISFIED | CalendarScreen SliverAppBar + CalendarEventCard 8dp dot pattern verified |
| WORK-02 | 38-05 | ✓ SATISFIED | MaintenanceScreen SliverAppBar+TabBar+SliverFillRemaining + 3-state badge verified |
| WORK-03 | 38-06 | ✓ SATISFIED | ReportsScreen SliverAppBar+SliverList + all 3 cards with accentSoft/FilledButton verified |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| location_tree_row.dart | 7, 166–167 | HoomiCard import + usage in _ItemTreeRow | ℹ️ Info | _ItemTreeRow renders item sub-rows (not location rows). Plan scope was LocationTreeRow widget — this is a sibling widget in the same file. No functional regression; item rows still display correctly. |

No TBD/FIXME/XXX markers found in phase-modified files.

### Human Verification Required

#### 1. Tag Navigation — Tap to TagDetailScreen

**Test:** Open the app on the Locations tab. Scroll down to the Tags section. Tap any tag chip.
**Expected:** TagDetailScreen opens and displays details for the tapped tag.
**Why human:** Routing via context.push is wired in code but navigation behavior requires a running app to confirm GoRouter resolves AppRoutes.tagDetail(id) correctly.

#### 2. SliverAppBar Pinned Behavior — All 5 Screens

**Test:** On each of Locations, Templates, Calendar, Maintenance, and Reports screens, scroll the content downward.
**Expected:** The large (28pt bold) title stays pinned at the top of the screen while content scrolls beneath it.
**Why human:** SliverAppBar scroll physics and pinned behavior requires runtime verification; cannot be confirmed by static analysis.

#### 3. MaintenanceEntryCard Overdue Badge

**Test:** With a maintenance entry whose scheduledDate is in the past and completedDate is null, view it in the Scheduled tab.
**Expected:** The badge shows a danger-red background with white/danger-colored "Overdue" label text.
**Why human:** Requires real or mocked data with a past scheduledDate to exercise the overdue branch of _EntryStatusBadge at runtime.

---

_Verified: 2026-05-19T00:00:00Z_
_Verifier: Claude (gsd-verifier)_
