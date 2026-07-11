---
plan: 35-05
phase: 35-new-and-missing-screens
status: complete
wave: 2
tasks_total: 2
tasks_complete: 2
requirements: [SCR-03]
---

# Plan 35-05 Summary — NoCollectionsScreen + DashboardScreen Guard

## What Was Built

**Task 1 — NoCollectionsScreen widget** (`lib/features/dashboard/ui/no_collections_screen.dart`)
- `StatelessWidget` with centered column layout
- House icon (72dp), title "No home found", subtitle explaining collections
- "Create a collection" primary button → `context.push(AppRoutes.settingsCollection)`
- "Join with an invite" secondary/outlined button → `context.push(AppRoutes.settingsInvites)`
- Uses `HoomiColors`, `HoomiTypography`, `HoomiSpacing` tokens throughout

**Task 2 — DashboardScreen collection guard** (`lib/features/dashboard/ui/dashboard_screen.dart`)
- Added `ref.watch(collectionControllerProvider)` at top of `build()` before all conditional returns
- `AsyncLoading` → `CircularProgressIndicator` centered spinner
- `AsyncError` → `NoCollectionsScreen` (covers both 404/null group scenarios)
- `AsyncData(null)` → `NoCollectionsScreen`
- `AsyncData(groupInfo)` → existing dashboard content unchanged

## Decisions Made

- Used `collectionControllerProvider` (per RESEARCH.md) not `activeGroupNotifierProvider` — avoids false-null race condition on app resume
- `AsyncError` also shows `NoCollectionsScreen` because a 404 group fetch is functionally equivalent to zero collections for the user

## Artifacts

| File | Status |
|------|--------|
| `lib/features/dashboard/ui/no_collections_screen.dart` | Created |
| `lib/features/dashboard/ui/dashboard_screen.dart` | Modified |

## Commits

- `921baa0` feat(35-05): create NoCollectionsScreen widget (SCR-03)
- `7d87d1d` feat(35-05): add NoCollections guard to DashboardScreen (SCR-03)
