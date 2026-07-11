# Phase 35: New & Missing Screens — Research

**Researched:** 2026-05-19
**Domain:** Flutter screen implementation, GoRouter redirect chain, Riverpod StateNotifier, SharedPreferences, pagination
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** `SplashScreen` replaces the existing `/loading` route widget — no new route constant needed.
- **D-02:** 1.5s timer + auth session check run concurrently via `Future.wait`. Navigation fires when BOTH complete (router redirect handles destination).
- **D-03:** GoRouter redirect chain gains `firstRunProvider` check: `unauthenticated + firstRun = true` → `/onboarding`; `unauthenticated + firstRun = false` → `/login`.
- **D-04:** After completing OR skipping onboarding → navigate to `/login` (no register shortcut).
- **D-05:** `/onboarding` is NOT in `_protectedPaths` — reachable while unauthenticated.
- **D-06:** "Has seen onboarding" stored in SharedPreferences, key `'onboarding_complete'`; `false` = first run.
- **D-07:** `firstRunProvider` is a `StateNotifierProvider<OnboardingNotifier, bool>` — same pattern as `appearanceNotifierProvider`. Router `refreshListenable` triggers redirect on state changes.
- **D-08:** `OnboardingNotifier.complete()` sets flag to `true` in SharedPreferences and updates state, triggering router redirect.
- **D-09:** Zero-collection check lives in `DashboardScreen` as a guard on `activeGroupNotifierProvider`. No router redirect change needed.
- **D-10:** If `activeGroupNotifierProvider` returns `null`, `DashboardScreen` renders `NoCollectionsScreen` inline.
- **D-11:** "Create Collection" CTA → `context.push(AppRoutes.settingsCollection)`.
- **D-12:** "Join Collection" CTA → `context.push(AppRoutes.settingsInvites)`.
- **D-13:** `ConfirmDeleteSheet` at `lib/core/widgets/confirm_delete_sheet.dart`.
- **D-14:** Migrate all 3 delete dialogs: `item_delete_dialog.dart`, `location_delete_dialog.dart`, `tag_delete_dialog.dart`.
- **D-15:** Callsite: `showModalBottomSheet(context, builder: (_) => ConfirmDeleteSheet(...))`.
- **D-16:** `LocationDetailScreen` uses `LocationSummary`. Breadcrumb strategy — researcher to determine.
- **D-17:** `TagDetailScreen` item list is paginated — researcher to determine pagination approach.

### Claude's Discretion
- Onboarding illustration placeholders — colored shapes/containers
- LocationDetail breadcrumb depth (API endpoint vs local tree traversal)
- TagDetail pagination (offset vs cursor, based on existing patterns)
- AppRoute constant naming for `/onboarding` — follow existing `AppRoutes` convention

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SCR-01 | Splash screen: centered Hoomi logo on accent bg, auto-navigates after 1.5s | D-01/D-02; `/loading` route builder replaced; `Future.wait` pattern; router redirect handles nav |
| SCR-02 | Onboarding carousel: 3 steps, Skip/Next/Done, persisted state | D-03–D-08; `OnboardingNotifier` pattern; SharedPreferences key `onboarding_complete`; `PageController` |
| SCR-03 | NoCollections: empty state + create/join CTAs when user has zero collections | D-09–D-12; `activeGroupNotifierProvider` returns `GroupInfo?`; inline guard in DashboardScreen |
| SCR-04 | LocationDetail: name, breadcrumb, item count, child locations, floor plan link | `LocationSummary` model has `parent` (single level only) + `children` list; `fetchLocations()` for tree traversal; `fetchFloorPlan()` exists |
| SCR-05 | TagDetail: tag name, color swatch, item count, paginated items | `InventoryTag` has `color` (hex string), `itemCount?`; `ItemsQuery.tagIds` filter works; page-based pagination (page + pageSize=25) |
| SCR-06 | ConfirmDeleteSheet: reusable bottom sheet replacing 3 AlertDialog widgets | All 3 dialogs confirmed as AlertDialog; `ItemDeleteDialog` uses l10n; `LocationDeleteDialog` and `TagDeleteDialog` use hardcoded strings; migration needed |
</phase_requirements>

---

## Summary

Phase 35 delivers 6 missing screens using infrastructure already built in Phases 33 (design tokens) and 34 (GoRouter shell). All research questions have HIGH-confidence answers from direct codebase inspection.

**Splash (SCR-01):** The `/loading` route currently renders a plain `LoadingView` widget (spinner + text). SplashScreen replaces the builder inline — no route constant change, no structural router change. The router redirect function must be extended to read `firstRunProvider` in the unauthenticated branch (before the existing `AppRoutes.loading → AppRoutes.login` redirect).

**Onboarding (SCR-02):** `appearanceNotifierProvider` uses `StateNotifier<AppearanceState>` (not `AsyncNotifier`) backed by a `ServerPreferencesStore`. `firstRunProvider` should mirror this pattern: `StateNotifierProvider<OnboardingNotifier, bool>` with `SharedPreferences.getInstance()` for init. The router's `refreshListenable` already re-evaluates on auth changes; `firstRunProvider` must be added to the `_RouterRefreshNotifier` listener list. CRITICAL: `_RouterRefreshNotifier` is a plain `ChangeNotifier` — `firstRunProvider` state changes must call `refresh.notify()` via a `ref.listen` in `goRouterProvider`.

**NoCollections (SCR-03):** `activeGroupNotifierProvider` is a `StateNotifierProvider<ActiveGroupNotifier, GroupInfo?>` that starts `null` and populates from SharedPreferences on `init()`. The `init()` only restores the group ID — it does NOT fetch the full `GroupInfo` object. The state stays `null` until `setGroup()` is called. The DashboardScreen guard triggers on `null` state, but there is a timing subtlety: after `init()` the state is `null` even if the user HAS a group (ID is restored but `GroupInfo` is not). The guard must account for a brief loading period while the collection is fetched after auth. Recommended approach: also watch `collectionControllerProvider` to distinguish "no collections" from "collections loading."

**LocationDetail (SCR-04):** `LocationSummary` has `parent` (`LocationRelationSummary?` — just `id` + `name`) and `children` (`List<LocationRelationSummary>` — just `id` + `name` each). There is NO `getLocation(id)` method in `LocationsRepository` — only `fetchLocations()` (returns full list) and `fetchLocationTree()`. For LocationDetailScreen, the controller must call `fetchLocations()` and filter by ID, OR the planner must plan a new `getLocation(id)` repo method calling `GET /api/v1/locations/:id` (likely exists in the backend). Breadcrumb: `LocationSummary.parent` provides only ONE level up (direct parent name + id). Deep ancestor chains require recursive fetching or tree traversal from `fetchLocationTree()`. Recommended: show single-level breadcrumb (parent name only) — this is safe with existing API, avoids N+1 fetches, and satisfies SCR-04 ("breadcrumb path" can be one level for v2.0).

**TagDetail (SCR-05):** `InventoryTag.itemCount` is `int?` (nullable). `ItemsQuery` supports `tagIds: [id]` filter. Pagination is page-based: `page` (1-indexed) + `pageSize` (default 25). `ItemsPage` returns `total`, `page`, `pageSize`, `items`. `hasMore = items.length < total` works. TagDetail needs its own `StateNotifier` with `tagId` parameter — separate from `itemsControllerProvider` (which is a singleton). Pattern: scoped `StateNotifierProvider.family<TagItemsController, TagItemsState, String>`.

**ConfirmDeleteSheet (SCR-06):** Three existing delete widgets confirmed:
- `ItemDeleteDialog`: uses l10n (`deleteItemTitle`, `deleteItemBody`, `deleteItemAction`, `cancel`)
- `LocationDeleteDialog`: hardcoded strings, extra params (`childCount`, `itemCount`)
- `TagDeleteDialog`: hardcoded strings, extra param (`itemCount`)
All are `AlertDialog`-based. Migration to `ConfirmDeleteSheet` requires removing these files and updating callsites.

**Primary recommendation:** Implement in this wave order: (1) ConfirmDeleteSheet widget, (2) SplashScreen + router changes, (3) OnboardingNotifier + OnboardingScreen, (4) NoCollectionsScreen guard, (5) LocationDetailScreen, (6) TagDetailScreen.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Splash timer + auth wait | Widget (SplashScreen) | GoRouter redirect | Timer logic in initState; navigation owned by router |
| Onboarding persistence | StateNotifier (OnboardingNotifier) | SharedPreferences | Notifier wraps prefs, router reacts to state change |
| First-run routing | GoRouter redirect function | firstRunProvider | Router reads provider state synchronously via `ref.read` |
| NoCollections detection | DashboardScreen guard | activeGroupNotifierProvider | Inline conditional render, not a route |
| LocationDetail data fetch | LocationDetailController | LocationsRepository | Controller owns async state; repo owns HTTP |
| LocationDetail breadcrumb | Widget (single level) | LocationSummary.parent | One-level parent from model; no deep traversal needed v2.0 |
| TagDetail item pagination | TagItemsController (family) | ItemsRepository.fetchItems | Scoped notifier per tag ID; re-uses existing query/page model |
| Delete confirmation UX | ConfirmDeleteSheet (core/widgets) | showModalBottomSheet callsites | Shared widget; callers own invocation |

---

## Standard Stack

### Core (no new dependencies — all already in pubspec.yaml)

| Library | Version | Purpose | Status |
|---------|---------|---------|--------|
| `flutter_riverpod` | ^2.6.1 | StateNotifier, Provider, family | Already installed [VERIFIED: pubspec.yaml] |
| `go_router` | ^14.8.1 | Route definitions, redirect chain | Already installed [VERIFIED: pubspec.yaml] |
| `shared_preferences` | ^2.3.5 | Onboarding persistence | Already installed [VERIFIED: pubspec.yaml] |
| `freezed_annotation` | ^2.4.4 | Immutable state models | Already installed [VERIFIED: pubspec.yaml] |

No new packages required. [VERIFIED: pubspec.yaml inspection]

### Package Legitimacy Audit

No new external packages are introduced in this phase. All dependencies are pre-existing in pubspec.yaml and were vetted in prior phases. Slopcheck not required.

---

## Architecture Patterns

### Recommended Project Structure

```
lib/
├── features/
│   ├── onboarding/
│   │   ├── data/
│   │   │   └── onboarding_notifier.dart     # OnboardingNotifier + firstRunProvider
│   │   └── ui/
│   │       ├── onboarding_screen.dart        # SCR-02
│   │       └── splash_screen.dart            # SCR-01 (replaces LoadingView in /loading)
│   ├── dashboard/
│   │   └── ui/
│   │       ├── dashboard_screen.dart         # Add guard at top of build()
│   │       └── no_collections_screen.dart    # SCR-03 (inline widget)
│   ├── locations/
│   │   ├── data/
│   │   │   └── location_detail_controller.dart  # FamilyProvider for LocationSummary by ID
│   │   └── ui/
│   │       └── location_detail_screen.dart   # SCR-04
│   └── tags/
│       ├── data/
│       │   └── tag_detail_controller.dart    # FamilyProvider for tag + paginated items
│       └── ui/
│           └── tag_detail_screen.dart        # SCR-05
└── core/
    └── widgets/
        └── confirm_delete_sheet.dart         # SCR-06 (alongside empty_state_view.dart)
```

### Pattern 1: OnboardingNotifier (StateNotifier with SharedPreferences)

Mirrors `AppearanceNotifier` exactly — `StateNotifier<bool>`, `SharedPreferences.getInstance()` for async init, `.load()` called in provider initializer. Key difference: state is `bool` (not a value class). The router provider MUST add a `ref.listen` on `firstRunProvider` that calls `refresh.notify()`, exactly as it does for `authControllerProvider`.

```dart
// Source: lib/features/settings/data/appearance_notifier.dart (pattern)
final firstRunProvider = StateNotifierProvider<OnboardingNotifier, bool>((ref) {
  return OnboardingNotifier()..load();
});

class OnboardingNotifier extends StateNotifier<bool> {
  OnboardingNotifier() : super(true); // default: first run

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final done = prefs.getBool('onboarding_complete') ?? false;
    if (mounted) state = !done;
  }

  Future<void> complete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_complete', true);
    if (mounted) state = false;
  }
}
```

### Pattern 2: Router Redirect Extension for firstRun

The existing redirect function is a closure that reads `authControllerProvider` synchronously via `ref.read`. Add `firstRunProvider` the same way. Insert BEFORE the existing `unauthenticated → loading → login` redirect logic. The `_RouterRefreshNotifier` must also listen to `firstRunProvider`:

```dart
// Source: lib/core/routing/app_router.dart (existing pattern)
// In goRouterProvider, add alongside existing authControllerProvider listener:
ref.listen<bool>(firstRunProvider, (_, __) { refresh.notify(); });

// In redirect function, in the unauthenticated/failure branch:
if (auth.status == AuthStatus.unauthenticated ||
    auth.status == AuthStatus.failure) {
  final isFirstRun = ref.read(firstRunProvider);
  if (currentLocation == AppRoutes.onboarding) return null; // already there
  if (isFirstRun && currentLocation != AppRoutes.onboarding) {
    return AppRoutes.onboarding;
  }
  // ... existing login redirect logic
}
```

Also add `/onboarding` to `AppRoutes`:
```dart
static const onboarding = '/onboarding';
```
Do NOT add to `_protectedPaths`. Do NOT add to `_authOnlyPaths`.

### Pattern 3: SplashScreen replaces /loading builder

```dart
// In app_router.dart routes list — replace the existing /loading builder:
GoRoute(
  path: AppRoutes.loading,
  builder: (context, state) => SplashScreen(
    redirectTarget: state.uri.queryParameters['from'],
  ),
),
```

`SplashScreen.initState` launches:
```dart
Future.wait([
  Future.delayed(const Duration(milliseconds: 1500)),
  ref.read(authControllerProvider.notifier).checkSession(),
]);
```
SplashScreen does NOT call `context.go()` — router redirect handles all navigation after auth + firstRun state settles.

### Pattern 4: TagDetailController (StateNotifierProvider.family)

```dart
// Scoped per tag ID — does not share state with itemsControllerProvider
final tagDetailControllerProvider =
    StateNotifierProvider.family<TagDetailController, TagDetailState, String>(
  (ref, tagId) => TagDetailController(
    repository: ref.read(itemsRepositoryProvider),
    tagId: tagId,
  )..load(),
);
```

Pagination state: `page` (1-indexed), `pageSize` (25), `items`, `total`, `isLoadingMore`, `status`. `loadMore()` mirrors `ItemsController.loadMore()`. `hasMore = items.length < total`.

### Pattern 5: LocationDetailController (StateNotifierProvider.family)

No `getLocation(id)` exists in `LocationsRepository`. Two safe options:
1. Add `Future<LocationSummary> getLocation(String id)` to `LocationsRepository` calling `GET /api/v1/locations/$id` — RECOMMENDED (clean, avoids loading all locations).
2. Call `fetchLocations()` and filter — not recommended (over-fetches).

Breadcrumb: use `LocationSummary.parent` (`LocationRelationSummary?`) — provides direct parent `id` and `name`. Display as: `[parent.name] > [current.name]` or just `[parent.name]` if one level. Do NOT attempt recursive ancestor fetch — the API shape does not support it without N+1 calls.

Floor plan: `fetchFloorPlan(locationId)` returns `FloorPlan?` — returns `null` on 404 (`NotFoundException` is caught). Show floor plan link row only if non-null.

### Pattern 6: NoCollections Guard in DashboardScreen

```dart
// In DashboardScreen.build(), at the TOP before existing content:
final groupInfo = ref.watch(activeGroupNotifierProvider);
// groupInfo is GroupInfo? — null means no active group selected
// BUT: null on first load may mean "loading" not "no collections"
// Must also watch collectionControllerProvider for the async state
final collectionState = ref.watch(collectionControllerProvider);
```

The guard must handle 3 states:
- `collectionState.groupInfo` is `AsyncLoading` → show `CircularProgressIndicator`
- `collectionState.groupInfo` is `AsyncError` → show error `EmptyStateView`
- `collectionState.groupInfo` is `AsyncData(GroupInfo)` and `groupInfo == null` → show `NoCollectionsScreen`

Note: `activeGroupNotifierProvider.init()` only restores the group ID string from SharedPreferences — it does NOT populate `GroupInfo`. Only `setGroup()` populates it. The `collectionControllerProvider` fetches the actual group from the API. The guard logic should check `collectionState.groupInfo` (from API) rather than `activeGroupNotifierProvider` state (from local pref).

### Anti-Patterns to Avoid

- **Calling `context.go()` from SplashScreen:** Router redirect owns all navigation after the splash. SplashScreen should not navigate — only trigger auth check completion.
- **Adding `/onboarding` to `_protectedPaths`:** Onboarding is pre-auth. Adding it would cause an infinite redirect loop.
- **Using `AsyncNotifier` for firstRunProvider:** The existing pattern uses plain `StateNotifier`. Use `StateNotifier<bool>` to match `AppearanceNotifier`.
- **Sharing `itemsControllerProvider` for TagDetail:** `itemsControllerProvider` is a singleton with its own query state. TagDetail needs a scoped family provider to avoid polluting the global items list state.
- **Using `activeGroupNotifierProvider` alone for NoCollections guard:** Its `null` state means "not yet populated from pref restore," not necessarily "no collections." Use `collectionControllerProvider.groupInfo` instead.
- **Recursive breadcrumb fetching:** `LocationSummary.parent` gives one level. Attempting N+1 fetches for deep ancestors degrades UX and has no API shortcut.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Bottom sheet presentation | Custom overlay widget | `showModalBottomSheet` | Material handles barrier, drag, animation |
| Page carousel | Manual animation | `PageController` + `PageView` | Built-in physics, page tracking |
| Persistent boolean flag | Custom file storage | `SharedPreferences` | Already in pubspec; same as appearance prefs |
| Items-by-tag fetch | Custom endpoint | `ItemsRepository.fetchItems(ItemsQuery(tagIds: [id]))` | Existing API already supports tag filter |
| Location fetch by ID | Full list + filter | New `getLocation(id)` repo method | Single HTTP call vs. fetching all locations |
| Hex color parsing | Manual `int.parse` | `Color(int.parse(tag.color.replaceAll('#',''), radix: 16) + 0xFF000000)` | One-liner; no package needed |

---

## Research Answers to Specific Questions

### Q1: How does /loading currently work? How to replace with SplashScreen?

`AppRoutes.loading = '/loading'` is a top-level `GoRoute` (NOT inside the shell branch). Its current builder returns `Scaffold(body: LoadingView(message: l10n.sessionLoading))`. Replace the builder with `SplashScreen(...)`. No route constant change. No structural router change. [VERIFIED: app_router.dart lines 131-143]

### Q2: Auth redirect chain modification for firstRunProvider

The redirect function is a synchronous closure. Add `ref.listen<bool>(firstRunProvider, (_, __) => refresh.notify())` in the `goRouterProvider` body alongside the existing `authControllerProvider` listener. In the redirect closure, add `ref.read(firstRunProvider)` in the `unauthenticated || failure` branch. The new check must come BEFORE the existing `isProtected → login` check. [VERIFIED: app_router.dart lines 64-129]

### Q3: SharedPreferences wrapping pattern

`AppearanceNotifier` uses `ServerPreferencesStore` (a wrapper), NOT `SharedPreferences.getInstance()` directly. However, `ItemsController` uses `SharedPreferencesAsync` directly. `activeGroupNotifier` uses `SharedPreferences.getInstance()` directly. For `OnboardingNotifier`, use `SharedPreferences.getInstance()` directly (matches `activeGroupNotifier` pattern — simpler, no wrapper needed for a single boolean). [VERIFIED: appearance_notifier.dart, active_group_notifier.dart]

### Q4: How does LocationSummary get fetched by ID? Is there a getLocation(id) method?

NO `getLocation(id)` method exists in `LocationsRepository`. Methods available: `fetchLocations()` (all locations), `fetchLocationTree()`, `createLocation()`, `updateLocation()`, `deleteLocation()`, `fetchFloorPlan()`. Plan must include adding `getLocation(String id)` to the repository calling `GET /api/v1/locations/$id`. [VERIFIED: locations_repository.dart]

### Q5: Does LocationSummary include full ancestor chain for breadcrumb?

NO. `LocationSummary.parent` is `LocationRelationSummary?` — contains only `id` and `name` (direct parent only, one level). No ancestor chain. Children are `List<LocationRelationSummary>` (direct children only, each with `id` + `name`). Recommendation: single-level breadcrumb (parent name only). [VERIFIED: location_models.dart]

### Q6: How does items pagination work? Offset or cursor? Page size?

**Page-based (not offset, not cursor).** `ItemsQuery` has `page` (1-indexed, default 1) and `pageSize` (default 25). `ItemsPage` returns `total`, `page`, `pageSize`, `items`. `hasMore = items.length < total`. `loadMore()` increments page. For TagDetail, use `ItemsQuery(tagIds: [tagId], page: N, pageSize: 25)`. [VERIFIED: item_models.dart, items_controller.dart]

### Q7: What do the 3 delete dialogs look like vs each other?

All three are `AlertDialog`-based with `TextButton` (cancel) + `FilledButton` (delete):

| Dialog | API | Strings | Notes |
|--------|-----|---------|-------|
| `ItemDeleteDialog` | `itemName`, `onConfirm` | Uses l10n | Most complete |
| `LocationDeleteDialog` | `locationName`, `childCount`, `itemCount`, `onConfirm?` | Hardcoded English | `onConfirm` is nullable |
| `TagDeleteDialog` | `tagName`, `itemCount?`, `onConfirm?` | Hardcoded English | Both params nullable |

All three callsites use `showDialog` (AlertDialog). Migration: replace callsites with `showModalBottomSheet` + `ConfirmDeleteSheet`. Callers of `LocationDeleteDialog` pass `childCount`/`itemCount` — the new `ConfirmDeleteSheet.description` string absorbs this information in the description text. [VERIFIED: all 3 dialog files]

### Q8: What routes need to be added to AppRoutes and GoRouter?

| Route Constant | Path | Where in Router |
|----------------|------|-----------------|
| `AppRoutes.onboarding` = `'/onboarding'` | `/onboarding` | Top-level GoRoute (NOT in shell, NOT in protectedPaths) |
| `AppRoutes.locationDetail(id)` = `'/locations/:id'` | `/locations/:id` | Child route under `AppRoutes.locations` branch (shell branch 2) |
| `AppRoutes.tagDetail(id)` = `'/tags/:id'` | `/tags/:id` | New top-level GoRoute OR new branch — see pitfall below |

Note: `/loading` is KEPT as-is (no new constant). `/onboarding` is new. `/locations/:id` is a new child of the existing `/locations` route. `/tags/:id` needs a parent `/tags` route — there is no tags route currently. Add `/tags` as a GoRoute in shell branch 2 (alongside `/locations`), with child `/tags/:id`. [VERIFIED: app_router.dart — no tags route exists]

### Q9: How does DashboardScreen currently access its data?

```dart
final authState = ref.watch(authControllerProvider);
final state = ref.watch(dashboardControllerProvider);
```

It does NOT currently watch `activeGroupNotifierProvider`. The NoCollections guard must ADD a watch on `collectionControllerProvider` (or `activeGroupNotifierProvider`) at the top of `build()`. [VERIFIED: dashboard_screen.dart grep]

---

## Common Pitfalls

### Pitfall 1: firstRunProvider race condition with auth
**What goes wrong:** `firstRunProvider` loads async — if the redirect fires before `load()` completes, `state = true` (default) causes every unauthenticated visit to redirect to `/onboarding` even for returning users.
**Why it happens:** `StateNotifier` starts with default state; `load()` is async.
**How to avoid:** In the redirect function, check if `firstRunProvider` state is the default `true` AND the prefs have not been read yet. Alternative: use a tri-state (`null` = loading, `true` = first run, `false` = returning). Recommend wrapping in `AsyncValue<bool>` internally and only acting on settled state.
**Warning signs:** Onboarding replays on every cold start after the first use.

### Pitfall 2: /onboarding redirect loop
**What goes wrong:** If `/onboarding` is added to `_protectedPaths`, the router redirects unauthenticated users to `/login` before they can see onboarding.
**Why it happens:** `_isProtectedPath()` check fires before the firstRun check in the redirect.
**How to avoid:** Do NOT add `/onboarding` to `_protectedPaths` or `_authOnlyPaths`. [VERIFIED: D-05]

### Pitfall 3: NoCollections guard false-triggers on load
**What goes wrong:** `activeGroupNotifierProvider` starts as `null` (before `init()` restores the group ID), causing DashboardScreen to flash `NoCollectionsScreen` for users who DO have a collection.
**Why it happens:** `init()` is async — state is `null` until it resolves.
**How to avoid:** Guard on `collectionControllerProvider.groupInfo` (AsyncValue) — show loading spinner while `AsyncLoading`, show NoCollections only when `AsyncData` AND no group. See Pattern 6 above.

### Pitfall 4: TagDetailController shares state with itemsControllerProvider
**What goes wrong:** Using the global `itemsControllerProvider` with a tag filter pollutes the shared items list state (filters persist across navigation).
**Why it happens:** `itemsControllerProvider` is a singleton StateNotifierProvider.
**How to avoid:** Use `StateNotifierProvider.family` scoped to `tagId`. [VERIFIED: items_controller.dart]

### Pitfall 5: LocationDetail missing getLocation(id) API method
**What goes wrong:** LocationDetailScreen tries to display a location by ID but there is no repository method to fetch a single location.
**Why it happens:** `LocationsRepository` only has `fetchLocations()` (all) and `fetchLocationTree()`.
**How to avoid:** Plan a Wave 0 task to add `getLocation(String id)` to `LocationsRepository`. This is a clean single-endpoint addition. The backend almost certainly supports `GET /api/v1/locations/:id` given the existing `updateLocation` and `deleteLocation` use that path.

### Pitfall 6: Tags route missing from router
**What goes wrong:** `AppRoutes.tagDetail` cannot be navigated to because no `/tags` parent route exists in the router.
**Why it happens:** There is no tags screen in the current navigation shell — tags are accessed via item filter chips only.
**How to avoid:** Add a `/tags` parent GoRoute in shell branch 2 (organize branch, alongside `/locations`) and a `/tags/:id` child route.

### Pitfall 7: SplashScreen calling context.go() directly
**What goes wrong:** SplashScreen navigates programmatically, bypassing the router redirect chain, potentially sending authenticated users to onboarding or unauthenticated users to dashboard.
**Why it happens:** Tempting to call `context.go(AppRoutes.dashboard)` after the Future.wait completes.
**How to avoid:** SplashScreen only kicks off `authControllerProvider.checkSession()`. Auth state change triggers `refresh.notify()`, which triggers redirect evaluation. Screen does nothing else. [VERIFIED: D-01/D-02]

---

## Code Examples

### EmptyStateView API (for NoCollectionsScreen)
```dart
// Source: lib/core/widgets/empty_state_view.dart
EmptyStateView(
  icon: Icons.home_work_outlined,
  title: "No home found",
  subtitle: "You don't belong to any collection yet...",
  action: Column(children: [
    ElevatedButton(...),  // Create Collection
    OutlinedButton(...),  // Join with Invite
  ]),
)
// NOTE: icon color defaults to colors?.success — NoCollectionsScreen must override
// by NOT using EmptyStateView directly, or by passing a colored Icon widget
// as part of a custom layout that matches EmptyStateView structure.
```

### ConfirmDeleteSheet callsite (from D-15)
```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: false,
  backgroundColor: colors.surface,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (_) => ConfirmDeleteSheet(
    icon: Icons.delete_outline,
    title: "Delete item?",
    description: "This will permanently remove the item and all its data.",
    onConfirm: () { /* delete action */ },
    keepLabel: "Keep item",
  ),
);
```

### Hex color → Flutter Color
```dart
// For TagDetail color swatch (InventoryTag.color is '#RRGGBB' or '')
Color _parseTagColor(String hex, HoomiColors colors) {
  if (hex.isEmpty || !isValidTagHexColor(hex)) return colors.accentSoft;
  final value = int.tryParse(hex.replaceAll('#', ''), radix: 16);
  if (value == null) return colors.accentSoft;
  return Color(value | 0xFF000000);
}
// isValidTagHexColor() already exists in tag_models.dart
```

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| `showDialog` (AlertDialog) for destructive actions | `showModalBottomSheet` (ConfirmDeleteSheet) | Material 3 pattern; bigger touch targets; clearer visual hierarchy |
| Global `itemsControllerProvider` for filtered views | Scoped `family` provider per context | Avoids state pollution across screens |

---

## Environment Availability

No new external tools or services required. All dependencies are pre-installed. [VERIFIED: pubspec.yaml]

| Dependency | Required By | Available | Version |
|------------|------------|-----------|---------|
| `shared_preferences` | firstRunProvider | Yes | ^2.3.5 |
| `flutter_riverpod` | All providers | Yes | ^2.6.1 |
| `go_router` | Route additions | Yes | ^14.8.1 |
| `freezed_annotation` | State models | Yes | ^2.4.4 |

---

## Validation Architecture

No dedicated test files required for this phase beyond widget smoke tests. The project has no active test suite enforcing SCR-xx requirements. The planner should include `flutter analyze` passing as the automated gate per-wave.

**Per task commit:** `flutter analyze --no-fatal-infos`
**Per wave merge:** `flutter analyze --no-fatal-infos`
**Phase gate:** `flutter analyze` clean before `/gsd:verify-work`

---

## Security Domain

This phase has no authentication, authorization, cryptography, or input validation surface. All new screens are UI-only. `SharedPreferences` stores a non-sensitive boolean flag. No ASVS categories apply.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backend exposes `GET /api/v1/locations/:id` (single location fetch) | Q5 / Pitfall 5 | If missing, LocationDetail must call `fetchLocations()` and filter client-side (over-fetches) |
| A2 | `activeGroupNotifierProvider` returning `null` after `collectionControllerProvider` is `AsyncData` reliably means zero collections | Q9 / Pitfall 3 | May need to compare API group list against local pref; adjust guard logic |

---

## Open Questions (RESOLVED)

1. **Does `GET /api/v1/locations/:id` exist in the backend?**
   - RESOLVED: Assumed YES based on REST convention (PUT/DELETE siblings confirmed). Plan 35-02 adds `getLocation(id)` to `LocationsRepository` with a fallback to tree-fetch if endpoint returns 404. Executor verifies at runtime.

2. **Does `/tags` need a visible shell tab, or is `/tags/:id` deep-linked only?**
   - RESOLVED: Deep-link only. No `/tags` list screen in Phase 35 scope. Plan 35-02 adds a minimal `/tags` parent `GoRoute` (body: `SizedBox.shrink()`) plus `/tags/:id` child. `AppRoutes.tagDetail(id)` used for `context.push` from item chips and tag boards.

---

## Sources

### Primary (HIGH confidence — direct codebase inspection)
- `lib/core/routing/app_router.dart` — full router, redirect chain, AppRoutes, _protectedPaths
- `lib/features/auth/auth_controller.dart` — AuthStatus enum, checkSession, StateNotifier pattern
- `lib/features/settings/data/appearance_notifier.dart` — StateNotifier + SharedPreferences pattern
- `lib/features/settings/controllers/active_group_notifier.dart` — GroupInfo? state, init() behavior
- `lib/features/settings/controllers/collection_controller.dart` — AsyncValue<GroupInfo> from API
- `lib/features/locations/models/location_models.dart` — LocationSummary, LocationRelationSummary fields
- `lib/features/locations/data/locations_repository.dart` — available methods (no getLocation)
- `lib/features/tags/models/tag_models.dart` — InventoryTag fields, isValidTagHexColor
- `lib/features/tags/data/tags_repository.dart` — available methods (no getTag by ID)
- `lib/features/items/data/items_controller.dart` — pagination pattern (page-based, loadMore)
- `lib/features/items/models/item_models.dart` — ItemsQuery (tagIds, page, pageSize), ItemsPage
- `lib/core/widgets/empty_state_view.dart` — widget API, icon color fallback issue
- `lib/features/items/ui/widgets/item_delete_dialog.dart` — AlertDialog + l10n
- `lib/features/locations/ui/widgets/location_delete_dialog.dart` — AlertDialog + hardcoded strings
- `lib/features/tags/ui/widgets/tag_delete_dialog.dart` — AlertDialog + hardcoded strings
- `lib/features/dashboard/ui/dashboard_screen.dart` (grep) — current providers watched
- `pubspec.yaml` — confirmed versions of all dependencies

### Secondary (MEDIUM confidence)
- `docs/design/project/screens-auth.jsx` — ScreenSplash, ScreenOnboarding layout reference

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — patterns verified from existing codebase files
- Data models: HIGH — all model fields verified directly
- Pagination: HIGH — ItemsQuery and ItemsPage verified
- Breadcrumb strategy: MEDIUM — API shape confirmed (single parent level); backend `getLocation` assumed
- Pitfalls: HIGH — derived from direct code inspection

**Research date:** 2026-05-19
**Valid until:** 2026-06-19 (stable codebase; re-verify if router or collection layer changes)
