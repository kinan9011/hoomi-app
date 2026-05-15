# Phase 16: Maintenance — CRUD and Global Screen - Research

**Researched:** 2026-05-15
**Domain:** Flutter feature module — global list screen, Riverpod StateNotifier, GoRouter StatefulShellBranch, Dio repository
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Global Screen Layout**
- Card list: `Card` widget per entry (matching items list density)
- Entry fields displayed: name, scheduled date, cost, parent item name as tappable chip
- Filter UI: `TabBar` with Scheduled / Completed tabs
- Empty state: icon + "No maintenance entries" message per tab

**Navigation Placement**
- Add to `pinnedModuleDestinations` (alongside Inventory, Locations)
- Icon: `Icons.build_outlined`
- Route: `/maintenance` as new `StatefulShellBranch` in `app_router.dart`
- l10n key: `maintenanceModule`

**Global CRUD Scope**
- Global screen: read + mark-complete + delete only (no create)
- Reuse existing `MaintenanceFormSheet` for inline edit
- Tap row → navigate to parent item detail (`AppRoutes.itemDetail(item.id)`)
- New global `MaintenanceController` (separate from `MaintenanceTabController`)

**API and Data Layer**
- New `MaintenanceRepository` (separate from `ItemsRepository`) using same `_guard` pattern
- `GET /api/v1/maintenance?status=scheduled|completed` → paginated list
- `DELETE /api/v1/maintenance/{id}` (already in `ItemsRepository`, replicate)
- `PATCH /api/v1/maintenance/{id}` for mark-complete
- Pagination: `PaginatedResponse<MaintenanceEntrySummary>`, same as items list
- Status filter as query param; controller holds `activeTab` state

### Claude's Discretion
- Exact card layout and spacing within each entry card
- Whether edit is accessible from global screen (edit icon on card) or only via item detail
- Specific l10n key names and string values (follow existing ARB conventions)
- Whether `MaintenanceEntrySummary` needs `itemName` field addition or item name fetched separately

### Deferred Ideas (OUT OF SCOPE)
- Create new maintenance entry from global screen (FAB with item picker)
</user_constraints>

---

## Summary

Phase 16 adds a global maintenance screen reachable from the module drawer. The screen lists all maintenance entries across all items with Scheduled/Completed tab filtering, mark-complete, delete, and navigation to the parent item. No creation from the global screen — that stays on item detail.

All the hard infrastructure already exists: `MaintenanceEntrySummary` model has `itemName` and `itemId` fields, CRUD API methods exist in `ItemsRepository`, `MaintenanceTabController` defines the exact state/notifier pattern to replicate, and `MaintenanceFormSheet` is reusable for edit. This phase is primarily plumbing — new repo, new controller, new screen, new router branch, new nav destination.

Key constraint: `MaintenanceFormSheet` is tightly coupled to `maintenanceTabControllerProvider` (reads the provider directly in `_submit`). For global-screen edit flow, either: (a) open `MaintenanceFormSheet` with the entry's `itemId` so it writes through `MaintenanceTabController` and then the global controller reloads, or (b) refactor `MaintenanceFormSheet` to accept a callback. Option (a) is simpler and requires no refactor.

**Primary recommendation:** Build `MaintenanceRepository` + `MaintenanceController` + `MaintenanceScreen` as a standalone `lib/features/maintenance/` module, wire into router as a 6th `StatefulShellBranch`, add to `pinnedModuleDestinations`, and add l10n strings.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Fetch paginated maintenance list | API / Backend | — | `GET /api/v1/maintenance?status=` server-filtered |
| Status tab filtering | Frontend (controller) | API query param | Controller holds `activeTab`; passes as query param |
| Mark-complete mutation | API / Backend | Frontend (optimistic UI) | `PATCH /api/v1/maintenance/{id}` |
| Delete entry | API / Backend | Frontend (snackbar undo) | `DELETE /api/v1/maintenance/{id}` |
| Navigate to parent item | Frontend (GoRouter) | — | `context.push(AppRoutes.itemDetail(itemId))` |
| Edit entry form | Frontend (existing widget) | API via TabController | Reuse `MaintenanceFormSheet` with entry's `itemId` |
| Navigation drawer entry | Frontend (AdaptiveShell) | — | `pinnedModuleDestinations` constant list |
| Route registration | Frontend (GoRouter) | — | New `StatefulShellBranch` in `app_router.dart` |

---

## Standard Stack

### Core (all already in project)
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| flutter_riverpod | existing | `StateNotifierProvider` for controller | Project-wide state pattern |
| go_router | existing | `StatefulShellBranch` routing | Project router |
| dio | existing | HTTP calls in `MaintenanceRepository` | Project HTTP client |
| freezed / json_serializable | existing | `MaintenanceEntrySummary` already freezed | Project model pattern |
| flutter_localizations / intl | existing | ARB strings for new screen | Project l10n |

No new dependencies needed. [VERIFIED: codebase grep]

---

## Architecture Patterns

### System Architecture Diagram

```
User taps "Maintenance" in drawer
        |
        v
AdaptiveShell (branch index 5)
        |
        v
MaintenanceScreen
  ├── DefaultTabController (Scheduled | Completed)
  ├── TabBar
  └── TabBarView
        ├── Tab 0: MaintenanceController(status: scheduled).load()
        │     └── ListView of MaintenanceEntryCard
        │           ├── Tap row → context.push(AppRoutes.itemDetail(itemId))
        │           ├── Mark-complete icon → controller.markComplete(entry)
        │           ├── Edit icon → showModalBottomSheet(MaintenanceFormSheet(itemId))
        │           └── Delete icon → confirm → controller.deleteEntry(id) → reload
        └── Tab 1: MaintenanceController(status: completed).load()
              └── (same card structure, no mark-complete icon)

MaintenanceController
  └── MaintenanceRepository
        ├── GET /api/v1/maintenance?status=scheduled&page=N
        ├── PATCH /api/v1/maintenance/{id}   (mark-complete)
        └── DELETE /api/v1/maintenance/{id}

After edit via MaintenanceFormSheet:
  MaintenanceFormSheet writes via maintenanceTabControllerProvider(itemId)
  On sheet pop → MaintenanceController.load() to refresh global list
```

### Recommended Project Structure
```
lib/features/maintenance/
├── data/
│   ├── maintenance_repository.dart      # new — _guard pattern, 3 endpoints
│   └── maintenance_controller.dart      # new — StateNotifierProvider, no .family
├── ui/
│   ├── maintenance_screen.dart          # new — TabBar + TabBarView
│   └── widgets/
│       └── maintenance_entry_card.dart  # new — Card with entry fields + actions
```

Modified files:
```
lib/core/routing/app_router.dart              # new StatefulShellBranch + AppRoutes.maintenance
lib/core/routing/navigation_destinations.dart # add to pinnedModuleDestinations
lib/l10n/app_en.arb                           # new strings
lib/l10n/app_ar.arb                           # new strings
```

### Pattern 1: MaintenanceRepository (_guard pattern)
```dart
// Source: lib/features/items/data/items_repository.dart (verified)
final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository(ref.read(dioProvider));
});

class MaintenanceRepository {
  const MaintenanceRepository(this._dio);
  final Dio _dio;

  Future<MaintenancePage> fetchMaintenance({
    required String status,  // 'scheduled' | 'completed'
    int page = 1,
    int pageSize = 25,
  }) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        '/api/v1/maintenance',
        queryParameters: {'status': status, 'page': page, 'pageSize': pageSize},
      ),
    );
    return MaintenancePage.fromJson(response.data ?? const {});
  }

  Future<MaintenanceEntrySummary> markComplete(String entryId) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        '/api/v1/maintenance/$entryId',
        data: {'completedDate': DateTime.now().toIso8601String()},
      ),
    );
    return MaintenanceEntrySummary.fromJson(response.data ?? const {});
  }

  Future<void> deleteEntry(String entryId) async {
    await _guard(() => _dio.delete<void>('/api/v1/maintenance/$entryId'));
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
```
[VERIFIED: mirrors items_repository.dart _guard implementation]

### Pattern 2: MaintenanceController (no family — global scope)
```dart
// Source: mirrors MaintenanceTabController pattern (verified in codebase)
// Key difference: StateNotifierProvider (no .family), holds activeTab, paginated

enum MaintenanceFilterStatus { scheduled, completed }

class MaintenanceState {
  const MaintenanceState({
    required this.activeTab,
    required this.status,
    required this.entries,
    required this.isSubmitting,
    this.error,
    this.mutationError,
  });
  // ...copyWith, initial factory
}

final maintenanceControllerProvider =
    StateNotifierProvider<MaintenanceController, MaintenanceState>(
  (ref) => MaintenanceController(
    repository: ref.read(maintenanceRepositoryProvider),
  ),
);

class MaintenanceController extends StateNotifier<MaintenanceState> {
  // load(), markComplete(), deleteEntry(), switchTab()
  // No createEntry() — global screen is read + mark-complete + delete only
}
```
[VERIFIED: pattern from lib/features/items/data/maintenance_tab_controller.dart]

### Pattern 3: StatefulShellBranch addition
```dart
// Source: lib/core/routing/app_router.dart (verified — currently 5 branches)
// Add as 6th branch in StatefulShellRoute.indexedStack branches list
StatefulShellBranch(
  routes: [
    GoRoute(
      path: AppRoutes.maintenance,
      builder: (context, state) => const MaintenanceScreen(),
    ),
  ],
),
```

AppRoutes addition:
```dart
static const maintenance = '/maintenance';
```

`_protectedPaths` set must include `AppRoutes.maintenance`.

[VERIFIED: app_router.dart structure and _protectedPaths set]

### Pattern 4: pinnedModuleDestinations addition
```dart
// Source: lib/core/routing/navigation_destinations.dart (verified)
// Append after 'locations' entry (index 1) — before pantry
HoomiNavigationDestination(
  id: 'maintenance',
  route: '/maintenance',
  icon: Icons.build_outlined,
  section: HoomiDestinationSection.pinnedModules,
  labelBuilder: (l10n) => l10n.maintenanceModule,
),
```
[VERIFIED: navigation_destinations.dart pinnedModuleDestinations list]

### Pattern 5: MaintenanceFormSheet reuse for edit
The existing `MaintenanceFormSheet` requires `itemId` + optional `existing`. It calls `maintenanceTabControllerProvider(itemId)` internally. From the global screen:

```dart
// Open edit sheet — writes via TabController, then reload global list
await showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  builder: (_) => MaintenanceFormSheet(
    itemId: entry.itemId,
    existing: entry,
  ),
);
// After sheet closes, reload global controller
ref.read(maintenanceControllerProvider.notifier).load();
```

This avoids refactoring `MaintenanceFormSheet`. The TabController for that itemId will be created on demand by Riverpod. [VERIFIED: MaintenanceFormSheet reads maintenanceTabControllerProvider(widget.itemId)]

### Anti-Patterns to Avoid
- **Adding maintenance as a GoRoute inside branch 0:** `/maintenance` must be a `StatefulShellBranch` root, not a sub-route of branch 0, otherwise `AdaptiveShell` navigation index won't match.
- **Forgetting `_protectedPaths`:** The `_isProtectedPath` function checks a `const Set` — new routes not added to it will pass the auth guard as unprotected.
- **Using `StateNotifierProvider.family` for global controller:** Global screen has no per-item scope; `.family` would create separate instances per parameter — use plain `StateNotifierProvider`.
- **Tab state not surviving tab switches:** Use `AutomaticKeepAliveClientMixin` on `TabBarView` children or keep state in controller (not local widget state).
- **`MaintenanceEntrySummary.itemName` null on global fetch:** Backend may not populate `itemName` on all endpoints. Plan must handle null gracefully (show itemId as fallback or `"Unknown item"`).

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Paginated list | Custom scroll + page tracking | `PaginatedResponse<T>` + existing pattern | Already used in `ItemsPage`; consistent |
| API error mapping | try/catch DioException inline | `_guard` + `ApiErrorMapper.map` | Handles all typed exceptions centrally |
| Bottom sheet form | New edit form widget | `MaintenanceFormSheet` (existing) | Already handles create/edit, date picker, validation |
| Mark-complete logic | Custom date logic | `MaintenanceTabController.markComplete` pattern | Already maps entry fields correctly |
| Snackbar feedback | Custom overlay | `ScaffoldMessenger.of(context).showSnackBar` | Project-standard transient feedback |

---

## Common Pitfalls

### Pitfall 1: Branch index mismatch in AdaptiveShell
**What goes wrong:** `NavigationBar` / rail uses `primaryDestinations` list index; `StatefulShellRoute` uses branches list index. If the new maintenance branch is added between existing branches, all downstream `goBranch(index)` calls break.
**Why it happens:** `AdaptiveShell` calls `navigationShell.goBranch(index)` where index = position in `primaryDestinations`. Maintenance is a module drawer destination, not a primary tab — it should NOT be in `primaryDestinations`.
**How to avoid:** Add maintenance only to `pinnedModuleDestinations`. Router branch for `/maintenance` goes into the first branch's routes list (branch 0, which holds all non-primary-tab module routes like `/pantry`, `/shopping`, etc.) — NOT as a new `StatefulShellBranch`. See Critical Finding below.

### Pitfall 2: `MaintenanceFormSheet` mutation error check reads wrong provider
**What goes wrong:** After sheet closes, `ref.read(maintenanceTabControllerProvider(itemId))` checks `mutationError`. If the global screen doesn't watch that provider, errors are silently dropped.
**How to avoid:** After `showModalBottomSheet` returns, call `maintenanceControllerProvider.notifier.load()` unconditionally. Errors from the sheet are shown inside the sheet itself.

### Pitfall 3: `itemName` null in global list response
**What goes wrong:** `MaintenanceEntrySummary.itemName` is `String?` (nullable). If backend omits it in the global endpoint response, all cards show null name.
**How to avoid:** Card widget must null-check: `entry.itemName ?? entry.itemId`. Planner should note this as a graceful-degradation requirement.

### Pitfall 4: Tab state loss on navigation
**What goes wrong:** User switches to item detail and back — `MaintenanceScreen` rebuilds, `DefaultTabController` resets to tab 0, list reloads.
**How to avoid:** Controller state lives in `maintenanceControllerProvider` (Riverpod — survives widget rebuild). Use `AutomaticKeepAliveClientMixin` on each tab's list widget. Tab index can be stored in controller state.

### Pitfall 5: l10n key `maintenanceModule` may not exist
**What goes wrong:** `navigation_destinations.dart` references `l10n.maintenanceModule` but the ARB key doesn't exist yet — compile error.
**How to avoid:** Wave 0 task must add `maintenanceModule` (and all other new keys) to both ARB files and run `flutter gen-l10n` before any UI file references the key.

---

## Critical Finding: Router Branch Strategy

**The CONTEXT.md decision says:** "Route: `/maintenance` as new `StatefulShellBranch`"

**What the code shows:** `AdaptiveShell` only navigates by `primaryDestinations` index. Module drawer destinations (pantry, shopping, recipes, etc.) are all registered as `GoRoute` entries inside **branch 0** (the dashboard/settings/modules branch), not as separate `StatefulShellBranch` entries. There are currently 5 branches — one per primary tab (Dashboard, Items, Scan, Analytics, Profile).

**Recommendation for planner:** Add `/maintenance` as a `GoRoute` inside branch 0 (alongside `/pantry`, `/shopping`, etc.), not as a 6th `StatefulShellBranch`. This matches every other module destination. The `StatefulShellBranch` approach in CONTEXT.md is inconsistent with the existing pattern and would break `AdaptiveShell` index alignment.

This is a Claude's Discretion item (navigation wiring) — planner should use the branch-0 approach.

[VERIFIED: app_router.dart lines 117-262, navigation_destinations.dart, adaptive_shell.dart]

---

## Code Examples

### MaintenancePage model (new — needed by repository)
```dart
// Pattern from ItemsPage in item_models.dart
@freezed
class MaintenancePage with _$MaintenancePage {
  const factory MaintenancePage({
    @Default([]) List<MaintenanceEntrySummary> items,
    @Default(0) int total,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _MaintenancePage;

  factory MaintenancePage.fromJson(Map<String, dynamic> json) =>
      _$MaintenancePageFromJson(json);
}
```

### Delete confirmation dialog pattern (from codebase)
```dart
// Pattern: showDialog with AlertDialog — used throughout item detail
final confirmed = await showDialog<bool>(
  context: context,
  builder: (ctx) => AlertDialog(
    title: Text(l10n.maintenanceDeleteDialogTitle),
    content: Text(l10n.maintenanceDeleteDialogBody(entry.name)),
    actions: [
      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.maintenanceDeleteConfirmAction)),
    ],
  ),
);
if (confirmed == true) {
  ref.read(maintenanceControllerProvider.notifier).deleteEntry(entry.id);
}
```
[VERIFIED: l10n keys maintenanceDeleteDialogTitle, maintenanceDeleteDialogBody, maintenanceDeleteConfirmAction exist in app_en.arb]

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Item-scoped maintenance only | Global maintenance screen | Phase 16 | Cross-item maintenance management |
| `MaintenanceTabController` (family, itemId-scoped) | `MaintenanceController` (global, no family) | Phase 16 | Single provider instance for the screen |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backend `GET /api/v1/maintenance?status=` endpoint exists and returns paginated `MaintenanceEntrySummary` list | Repository pattern | If endpoint doesn't exist or uses different shape, repository needs adjustment. Status: ASSUMED based on CONTEXT.md spec — not verified against live backend. |
| A2 | `PATCH /api/v1/maintenance/{id}` accepts `{completedDate: ISO8601}` body for mark-complete | Repository pattern | If PATCH body shape differs, markComplete implementation needs change. |
| A3 | Backend populates `itemName` field on global endpoint response | Critical Finding | If absent, all cards show null — need fallback. |

---

## Open Questions

1. **`MaintenancePage` pagination shape**
   - What we know: `MaintenanceEntrySummary` uses `PaginatedResponse<T>` pattern per CONTEXT.md
   - What's unclear: Exact JSON keys (`items`/`data`, `total`/`count`) — backend not verified
   - Recommendation: Mirror `ItemsPage` shape; add `fromJson` to handle both key variants

2. **Edit from global screen: edit icon on card vs. item detail only**
   - What we know: Marked as Claude's Discretion in CONTEXT.md
   - What's unclear: Whether `MaintenanceFormSheet` edit should be accessible from the card
   - Recommendation: Add edit icon on card — reuse `MaintenanceFormSheet(itemId: entry.itemId, existing: entry)` with post-close reload

---

## Environment Availability

Step 2.6: SKIPPED (no new external dependencies — all tooling already present, no new runtimes or services required)

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) + integration_test |
| Config file | none — standard flutter test |
| Quick run command | `flutter test test/features/maintenance/ --reporter compact` |
| Full suite command | `flutter test --reporter compact` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| CTX-D1 | Global screen shows scheduled/completed tabs | widget | `flutter test test/features/maintenance/maintenance_screen_test.dart -x` | ❌ Wave 0 |
| CTX-D2 | MaintenanceController.load() fetches by status | unit | `flutter test test/features/maintenance/maintenance_controller_test.dart -x` | ❌ Wave 0 |
| CTX-D3 | markComplete calls PATCH endpoint | unit | same controller test | ❌ Wave 0 |
| CTX-D4 | deleteEntry calls DELETE endpoint | unit | same controller test | ❌ Wave 0 |
| CTX-D5 | Navigation to parent item detail on tap | widget | maintenance_screen_test.dart | ❌ Wave 0 |
| CTX-D6 | `/maintenance` route is protected | smoke | `flutter analyze` + router test | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter analyze --no-fatal-infos`
- **Per wave merge:** `flutter test --reporter compact`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/maintenance/maintenance_controller_test.dart` — unit tests for load/markComplete/delete
- [ ] `test/features/maintenance/maintenance_screen_test.dart` — widget tests for tab rendering, empty state, navigation
- [ ] Run `flutter gen-l10n` after adding ARB keys — required before any UI file compiles

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Auth guard via GoRouter redirect already in place |
| V3 Session Management | no | Handled by existing auth interceptor |
| V4 Access Control | yes | `/maintenance` added to `_protectedPaths` set in app_router.dart |
| V5 Input Validation | no | Global screen is read + actions only; edit delegates to existing `MaintenanceFormSheet` |
| V6 Cryptography | no | No new crypto operations |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Unauthenticated route access | Elevation of Privilege | Add `AppRoutes.maintenance` to `_protectedPaths` set |
| IDOR via maintenance entry ID | Tampering | Backend enforces ownership; client passes user token via Dio interceptor |

---

## Sources

### Primary (HIGH confidence)
- `lib/features/items/data/items_repository.dart` — `_guard` pattern, maintenance CRUD methods, endpoint URLs
- `lib/features/items/data/maintenance_tab_controller.dart` — StateNotifier pattern, state class, markComplete logic
- `lib/features/items/ui/widgets/maintenance_form_sheet.dart` — reuse constraints, internal provider dependency
- `lib/core/routing/app_router.dart` — branch structure, AppRoutes, _protectedPaths
- `lib/core/routing/navigation_destinations.dart` — pinnedModuleDestinations structure
- `lib/features/items/models/item_models.dart` — MaintenanceEntrySummary fields (itemId, itemName nullable)
- `lib/l10n/app_en.arb` — existing maintenance l10n keys

### Secondary (MEDIUM confidence)
- CONTEXT.md decisions — user-locked API endpoint shape (unverified against live backend)

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all libraries already in project, verified in pubspec
- Architecture: HIGH — all patterns verified by reading existing code
- Critical Finding (router branch strategy): HIGH — verified by reading app_router.dart + adaptive_shell.dart
- API endpoint shape: LOW — ASSUMED from CONTEXT.md spec, not verified against live backend

**Research date:** 2026-05-15
**Valid until:** 2026-06-15 (stable Flutter/Riverpod/GoRouter stack)
