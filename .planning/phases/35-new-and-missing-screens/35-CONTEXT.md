# Phase 35: New & Missing Screens - Context

**Gathered:** 2026-05-19
**Status:** Ready for planning

<domain>
## Phase Boundary

Deliver all 6 screens absent from v1.0: SplashScreen, OnboardingScreen (3-step carousel), NoCollectionsScreen, LocationDetailScreen, TagDetailScreen, and ConfirmDeleteSheet. All screens must use Phase 33 design tokens and integrate cleanly with the Phase 34 GoRouter shell. ConfirmDeleteSheet replaces the 3 known ad-hoc AlertDialog delete widgets.

**Requirements:** SCR-01, SCR-02, SCR-03, SCR-04, SCR-05, SCR-06

</domain>

<decisions>
## Implementation Decisions

### Splash & Auth Integration
- **D-01:** `SplashScreen` replaces the existing `/loading` route — it IS the "checking session" placeholder. No new route constant needed.
- **D-02:** 1.5s timer and auth session check run concurrently (`Future.wait([Future.delayed(1500ms), authCheck])`). Navigation fires when BOTH complete.
- **D-03:** GoRouter redirect chain gains a new `firstRunProvider` check: `unauthenticated + firstRun = true` → `/onboarding`; `unauthenticated + firstRun = false` → `/login`.
- **D-04:** After completing OR skipping onboarding → always navigate to `/login`. No register shortcut from onboarding.
- **D-05:** `/onboarding` is NOT in `_protectedPaths` — it must be reachable while unauthenticated.

### Onboarding Persistence
- **D-06:** "Has seen onboarding" stored in `SharedPreferences` (already in pubspec: `shared_preferences: ^2.3.5`). Key: `'onboarding_complete'`; `false` = first run.
- **D-07:** `firstRunProvider` is an `AsyncNotifier<bool>` — same Riverpod pattern as `appearanceNotifierProvider` and `authControllerProvider`. GoRouter's `refreshListenable` already triggers redirect on notifier changes.
- **D-08:** `OnboardingNotifier.complete()` sets the flag to `true` in SharedPreferences and updates state, triggering redirect via router.

### NoCollections Detection
- **D-09:** Zero-collection check lives in `DashboardScreen` as a screen guard on `activeGroupNotifierProvider`. No router redirect change needed.
- **D-10:** If `activeGroupNotifierProvider` returns `null` (no active group / user has zero collections), `DashboardScreen` renders `NoCollectionsScreen` widget inline (not a separate route navigation — simpler and avoids redirect loops).
- **D-11:** "Create Collection" CTA → `context.push(AppRoutes.settingsCollection)` (`/settings/collection` — existing screen).
- **D-12:** "Join Collection" CTA → `context.push(AppRoutes.settingsInvites)` (`/settings/invites` — existing screen).

### ConfirmDeleteSheet
- **D-13:** Widget at `lib/core/widgets/confirm_delete_sheet.dart` — alongside `empty_state_view.dart`. API: `icon`, `title`, `description`, `onConfirm` (VoidCallback), optional `destructiveLabel`.
- **D-14:** Migrate all 3 known delete dialogs: `item_delete_dialog.dart`, `location_delete_dialog.dart`, `tag_delete_dialog.dart`. All replaced with `ConfirmDeleteSheet` via `showModalBottomSheet`.
- **D-15:** Callsite pattern: `showModalBottomSheet(context, builder: (_) => ConfirmDeleteSheet(icon: …, title: …, description: …, onConfirm: …))`.

### LocationDetail & TagDetail
- **D-16:** `LocationDetailScreen` uses `LocationSummary` model (already has `parent`, `children`, `itemCount`). Breadcrumb path — researcher to determine if API provides ancestors or tree traversal needed.
- **D-17:** `TagDetailScreen` uses `InventoryTag` model (has `name`, `color` as hex string, `itemCount`). Item list is paginated — researcher to determine pagination approach from existing `items_controller`.

### Claude's Discretion
- Onboarding illustration placeholders — colored shapes/containers (matching design prototype spirit: `OnboardArtA/B/C`)
- LocationDetail breadcrumb depth (API endpoint vs local tree traversal)
- TagDetail pagination (offset vs cursor, based on existing patterns in `items_controller`)
- AppRoute constant naming for `/no-collections`, `/onboarding`, `/splash` — follow existing `AppRoutes` convention

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Requirements & Design
- `.planning/REQUIREMENTS.md` — SCR-01 through SCR-06 definitions (full acceptance criteria)
- `.planning/ROADMAP.md` — Phase 35 success criteria
- `docs/design/project/screens-auth.jsx` — `ScreenSplash` and `ScreenOnboarding` component reference (OnboardArtA/B/C art, step structure, page indicator)

### Routing Infrastructure
- `lib/core/routing/app_router.dart` — existing auth redirect chain to extend for `firstRun` check; `AppRoutes` class for new route constants; `_protectedPaths` / `_authOnlyPaths` lists

### State Management Patterns
- `lib/features/settings/ui/appearance_screen.dart` — `AppearanceNotifier` AsyncNotifier pattern to replicate for `OnboardingNotifier`/`firstRunProvider`
- `lib/features/settings/controllers/active_group_notifier.dart` — `activeGroupNotifierProvider` used by NoCollections guard

### Existing Widgets to Reuse or Replace
- `lib/core/widgets/empty_state_view.dart` — reusable empty state pattern (reference for NoCollectionsScreen layout)
- `lib/features/items/ui/widgets/item_delete_dialog.dart` — replace with ConfirmDeleteSheet
- `lib/features/locations/ui/widgets/location_delete_dialog.dart` — replace with ConfirmDeleteSheet
- `lib/features/tags/ui/widgets/tag_delete_dialog.dart` — replace with ConfirmDeleteSheet

### Data Models
- `lib/features/locations/models/location_models.dart` — `LocationSummary` (parent, children, itemCount), `LocationRelationSummary`
- `lib/features/tags/models/tag_models.dart` — `InventoryTag` (name, color hex, itemCount)
- `lib/features/locations/data/locations_repository.dart` — for LocationDetail data fetching
- `lib/features/tags/data/tags_repository.dart` — for TagDetail data fetching

### Design System (Phase 33 output)
- `lib/core/theme/hoomi_colors.dart` — accent color tokens for Splash background
- `lib/core/theme/hoomi_typography.dart` — typography tokens

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `empty_state_view.dart` (`lib/core/widgets/`) — layout pattern for NoCollectionsScreen
- `activeGroupNotifierProvider` — already exposes active group (null = no group = zero collections)
- `appearanceNotifierProvider` pattern — template for `firstRunProvider` AsyncNotifier
- `shared_preferences: ^2.3.5` — already in pubspec, no new dependency
- `language_selector_tile.dart`, `theme_selector_tile.dart` — existing tile widgets used in Phase 34 (reference for onboarding step style)

### Established Patterns
- `AsyncNotifier<T>` with `Riverpod` — all new state providers follow this pattern
- Feature-first folder: splash and onboarding → `lib/features/onboarding/`, no-collections → `lib/features/dashboard/` (screen guard), location/tag detail → their respective feature folders
- GoRouter `refreshListenable` — router already re-evaluates on notifier changes; `firstRunProvider` needs to be added to `refreshListenable` list
- `context.push()` for non-shell navigation; `context.go()` for shell destination changes

### Integration Points
- `app_router.dart` redirect function — add `firstRun` check after existing auth checks
- `DashboardScreen` — add `activeGroupNotifierProvider` guard at top of `build()`
- `AppRoutes` class — add `static const splash = '/splash'` (or confirm `/loading` reuse), `onboarding`, `noCollections`
- Shell branch structure (Phase 34 output) — `/loading` becomes SplashScreen, no structural change needed

</code_context>

<specifics>
## Specific Ideas

- Splash: Hoomi logo centered on `HoomiColors.accent` (primary accent color from `appearanceNotifierProvider`). Timer exactly 1.5s. No animation complexity required.
- Onboarding: 3 steps with placeholder art (`Container` with accent fill), title + body text, `PageController`-based `PageView`, dot indicators, Skip (top right) and Next/Done (bottom right). Standard Flutter carousel.
- ConfirmDeleteSheet: Bottom sheet, NOT an AlertDialog. `showModalBottomSheet` with `isScrollControlled: false`. Red destructive button at bottom.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 35-New & Missing Screens*
*Context gathered: 2026-05-19*
