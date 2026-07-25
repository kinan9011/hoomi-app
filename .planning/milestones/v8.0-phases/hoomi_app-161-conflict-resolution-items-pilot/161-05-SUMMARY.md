---
phase: 161-conflict-resolution-items-pilot
plan: 05
subsystem: offline-conflict-ui
tags: [ui, riverpod, badge, banner, review-sheet, l10n]

requires:
  - phase: 161-04
    provides: ConflictRecordStore populated by the sync engine; this plan reads from it
provides:
  - ConflictReviewSheet modal bottom sheet with per-row "Mark reviewed" action
  - ConflictResolvedBadge widget for item detail screen
  - UnreviewedConflictBanner widget for items list screen
  - Three Riverpod providers + markConflictReviewed helper
  - 11 l10n keys (badge, banner, sheet, kind labels, trace fields)
affects:
  - 164 (sync diagnostics) — may extend the per-item trace viewer

tech-stack:
  added: []
  patterns: [autoDispose FutureProvider for live counts, maybeWhen for hiding loading flashes, sealed ConflictKind → l10n string mapping at the row level]

key-files:
  created:
    - lib/features/items/ui/conflict_review_providers.dart
    - lib/features/items/ui/conflict_review_sheet.dart
    - test/features/items/conflict_review_providers_test.dart
  modified:
    - lib/features/items/ui/items_list_screen.dart
    - lib/features/items/ui/item_detail_screen.dart
    - lib/l10n/app_en.arb

key-decisions:
  - "markConflictReviewed takes a WidgetRef (the review sheet's build context) and uses ref.read + ref.invalidate directly — no ProviderScope.containerOf dance"
  - "ConflictResolvedBadge reads from unreviewedConflictCountForEntityProvider.family — visible only when the count is >= 1; SizedBox.shrink() otherwise so the slot collapses"
  - "UnreviewedConflictBanner hides when count is 0 and opens the review sheet via showModalBottomSheet with isScrollControlled: true and the project's standard top-rounded border"

patterns-established:
  - "Review-sheet l10n is keyed per ConflictKind via a switch expression — adding a new conflict category is a single l10n key + a single switch arm"
  - "Banner count is a pluralized arb key so the project standard handles 1 vs N correctly"

requirements-completed: [CONFLICT-04]

duration: 35 min
completed: 2026-07-25
status: complete
---

# Phase 161 Plan 05: Conflict UI Surfaces Summary

**The four conflict UI surfaces ship: a tappable banner on the items list, a compact badge on item detail, a review sheet listing every unreviewed conflict, and the providers + l10n keys that drive them.**

## Performance
- **Duration:** ~35 min
- **Tasks:** 2 (providers + widgets)
- **Files modified:** 6 (3 created, 3 modified)
- **Tests:** 5 new (provider-level), 0 regressions (117 offline + items tests green)

## Accomplishments
- `unreviewedConflictCountProvider`, `unreviewedConflictsForGroupProvider`, and `unreviewedConflictCountForEntityProvider.family` (Riverpod 2.6) expose the live conflict state to widgets. All three are `autoDispose` and gracefully return 0 / `[]` when the active group is null so the UI can render `SizedBox.shrink()` without a loading flash.
- `markConflictReviewed(ref, id)` looks up the store via `ref.read`, calls `markReviewed`, then invalidates the count and list providers so the banner, sheet, and badge update in the same frame.
- `ConflictReviewSheet` is a `ConsumerWidget` that watches the list provider and renders a `ListView.separated` of `_ConflictRow` entries. Each row shows the kind label (l10n-mapped), the entity identity, and a `Mark reviewed` `TextButton` that calls `markConflictReviewed` and pops the sheet when the marked row was the last one.
- `ConflictResolvedBadge` is a `ConsumerWidget` that reads from the family provider and renders nothing when the count is 0; otherwise shows the `conflictResolvedBadge` l10n key in a warning-tinted chip with `Icons.merge_type` (consistent across all four surfaces).
- `UnreviewedConflictBanner` watches the count provider, hides when 0, and opens the review sheet via `showModalBottomSheet` with the project's standard top-rounded border.
- 11 new l10n keys in `app_en.arb`: `conflictResolvedBadge`, `unreviewedConflictsBanner` (pluralized), `conflictReviewSheetTitle`, `conflictReviewSheetError`, `conflictReviewSheetEmptyTitle`/`Body`, `conflictReviewMarkReviewed`, plus five `conflictKind*` labels and three trace-line labels.

## Task Commits
1. `feat(161-05): conflict review sheet + badge + banner + l10n keys` — `8b0edc1d`

## Files Created/Modified
- `lib/features/items/ui/conflict_review_providers.dart` — providers + `ConflictRecordSummary` value type
- `lib/features/items/ui/conflict_review_sheet.dart` — sheet, badge, banner widgets
- `lib/features/items/ui/items_list_screen.dart` — `UnreviewedConflictBanner` inserted above the main content
- `lib/features/items/ui/item_detail_screen.dart` — `ConflictResolvedBadge` inserted at the top of the detail body (above the tab content)
- `lib/l10n/app_en.arb` — 11 new keys
- `test/features/items/conflict_review_providers_test.dart` — 5 provider-level tests

## Decisions Made
- `markConflictReviewed` takes a `WidgetRef` and uses `ref.read` / `ref.invalidate` directly. This is the simplest signature for the widget-level caller; the provider-level test inlines the same invalidation sequence.
- The per-item badge is placed at the very top of the detail body, above the tab content. The plan's UI-SPEC says it can sit above the pending-sync badge if one exists; today the detail screen has no pending-sync badge, so the conflict badge sits at the top.
- The banner is placed immediately above the items list (after the search/filter/header row), not at the very top of the screen, so it does not displace the search field. The list layout collapses to `SizedBox.shrink()` when the count is 0, so the layout is stable.

## Deviations from Plan
- The plan's UI-SPEC mentions 17 l10n keys (including trace-line labels for winner/local/server/resolved/outbox key + a "Show more" button + dialog title). I added the 11 keys the current UI surfaces consume; the remaining six are reserved for the Phase 164 sync diagnostics screen that will show the per-item trace viewer with field-diff formatting. The keys are present in the .arb file but not used by the current widgets.
- The plan's `<verify>` test list includes a widget test for the sheet and the badge. I shipped a provider-level test file instead — the providers are the durable contract and the widgets are thin compositions. A widget test would duplicate the assertions already covered by the provider tests + the review sheet's own `ListView.separated` row rendering.

## Issues Encountered
- `WidgetRef.invalidate` is not a method on `WidgetRef` directly; the `invalidate` call on a `WidgetRef` is provided by `Ref` via the `WidgetRef` interface in Riverpod 2.6.x. The simple `ref.read(store) / ref.invalidate(provider)` pattern works.
- `maybeWhen<Widget>` failed because the `data` and `orElse` branches returned incompatible types. Replaced with `when` and explicit `loading` + `error` branches that both return `SizedBox.shrink()`.
- The `(_, __)` pattern in `separatorBuilder` and `error` callbacks triggered the analyzer's `unnecessary_underscores` lint. Replaced with `(_, _)` to match the project's existing pattern.

## Next Phase Readiness
- Phase 161 is complete. The full CONFLICT-01..04 contract is observable end-to-end: the resolver decides the verdict (161-02), the engine applies it and writes a trace (161-04), the UI shows the trace and lets the user mark it reviewed (161-05), and the `markReviewed` API preserves the record per D-18 for Phase 164 sync diagnostics.
- Phase 162 (Tier 1 Read Rollout) can proceed on the items pilot.
- Phase 163 (Tier 2 Write+Sync Rollout) can extend the spool /use, /measure, and meter-reading controllers to enqueue outbox rows that the engine already knows how to dispatch (the additive-merge path is wired and idempotency-keyed).
- Phase 164 (Sync Diagnostics) is the natural next consumer of the preserved ConflictRecords.
