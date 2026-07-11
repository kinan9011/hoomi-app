# Phase 35: New & Missing Screens - Pattern Map

**Mapped:** 2026-05-19
**Files analyzed:** 14 (11 new + 3 modify)
**Analogs found:** 14 / 14

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/onboarding/ui/splash_screen.dart` | screen | request-response | `lib/features/dashboard/ui/dashboard_screen.dart` | role-match |
| `lib/features/onboarding/ui/onboarding_screen.dart` | screen | event-driven | `lib/features/items/ui/item_detail_screen.dart` | role-match |
| `lib/features/onboarding/data/onboarding_notifier.dart` | notifier | CRUD | `lib/features/settings/controllers/active_group_notifier.dart` | exact |
| `lib/features/dashboard/ui/no_collections_screen.dart` | widget | request-response | `lib/core/widgets/empty_state_view.dart` | exact |
| `lib/features/locations/data/location_detail_controller.dart` | notifier | request-response | `lib/features/items/data/item_detail_controller.dart` | exact |
| `lib/features/locations/ui/location_detail_screen.dart` | screen | request-response | `lib/features/items/ui/item_detail_screen.dart` | exact |
| `lib/features/tags/data/tag_detail_controller.dart` | notifier | CRUD+pagination | `lib/features/items/data/items_controller.dart` | role-match |
| `lib/features/tags/ui/tag_detail_screen.dart` | screen | CRUD+pagination | `lib/features/locations/ui/locations_screen.dart` | role-match |
| `lib/core/widgets/confirm_delete_sheet.dart` | widget | event-driven | `lib/features/items/ui/widgets/bulk_action_sheet.dart` | role-match |
| `lib/core/routing/app_router.dart` | config | request-response | self | exact |
| `lib/features/items/ui/widgets/item_delete_dialog.dart` | widget | event-driven | self | exact |
| `lib/features/locations/ui/widgets/location_delete_dialog.dart` | widget | event-driven | self | exact |
| `lib/features/tags/ui/widgets/tag_delete_dialog.dart` | widget | event-driven | self | exact |
| `lib/features/dashboard/ui/dashboard_screen.dart` | screen | request-response | self | exact |

---

## Pattern Assignments

### `lib/features/onboarding/data/onboarding_notifier.dart` (notifier, SharedPreferences)

**Analog:** `lib/features/settings/controllers/active_group_notifier.dart`

**Imports pattern** (lines 1-4):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
```

**Provider declaration pattern** (lines 19-25):
```dart
final activeGroupNotifierProvider =
    StateNotifierProvider<ActiveGroupNotifier, GroupInfo?>((ref) {
  final notifier = ActiveGroupNotifier();
  notifier._ref = ref;
  notifier.init();
  return notifier;
});
```
Copy this structure for `firstRunProvider`:
```dart
// lib/features/onboarding/data/onboarding_notifier.dart
const _onboardingCompleteKey = 'onboarding_complete';

final firstRunProvider =
    StateNotifierProvider<OnboardingNotifier, bool>((ref) {
  return OnboardingNotifier()..load();
});
```

**Core SharedPreferences load pattern** (lines 36-46):
```dart
Future<void> init() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final storedId = prefs.getString(_activeGroupIdKey);
    if (storedId != null && mounted) {
      _ref?.read(activeGroupIdProvider.notifier).state = storedId;
    }
  } catch (_) {
    // SharedPreferences requires platform binding; silently skip in tests.
  }
}
```
Adapt for OnboardingNotifier:
```dart
Future<void> load() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final done = prefs.getBool(_onboardingCompleteKey) ?? false;
    if (mounted) state = !done; // true = first run
  } catch (_) {
    // silently keep default (true = first run) on error
  }
}

Future<void> complete() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingCompleteKey, true);
    if (mounted) state = false;
  } catch (_) {}
}
```

**CRITICAL:** `OnboardingNotifier` must default to `true` (first run) and only settle to `false` after `load()` reads prefs. The router redirect must guard against race: only redirect to `/onboarding` after `load()` has settled — use a tri-state or check that the prefs read has completed. See Pitfall 1 in RESEARCH.md.

---

### `lib/core/routing/app_router.dart` (MODIFY — add routes + firstRun redirect)

**Analog:** self (`lib/core/routing/app_router.dart`)

**Router refresh listener pattern** (lines 64-69) — add `firstRunProvider` alongside existing auth listener:
```dart
final goRouterProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshNotifier();
  ref.listen<AuthState>(authControllerProvider, (previous, next) {
    refresh.notify();
  });
  // ADD THIS:
  ref.listen<bool>(firstRunProvider, (_, __) { refresh.notify(); });
  ref.onDispose(refresh.dispose);
```

**Redirect chain extension** (lines 110-123) — insert firstRun check BEFORE existing unauthenticated logic:
```dart
if (auth.status == AuthStatus.unauthenticated ||
    auth.status == AuthStatus.failure) {
  // ADD: firstRun check at top of this branch
  final isFirstRun = ref.read(firstRunProvider);
  if (isFirstRun && currentLocation != AppRoutes.onboarding) {
    return AppRoutes.onboarding;
  }
  if (currentLocation == AppRoutes.onboarding) return null; // already there

  // existing logic follows unchanged:
  if (currentLocation == AppRoutes.loading && redirectTarget != null) { ... }
  if (isProtected) { ... }
  if (currentLocation == AppRoutes.loading) { return AppRoutes.login; }
}
```

**Loading route builder replacement** (lines 131-143) — replace `LoadingView` with `SplashScreen`:
```dart
GoRoute(
  path: AppRoutes.loading,
  builder: (context, state) => const SplashScreen(),
),
```

**New AppRoutes constants** — add to `abstract final class AppRoutes` (after line 504):
```dart
static const onboarding = '/onboarding';
static const tags = '/tags';
static String locationDetail(String id) => '/locations/$id';
static String tagDetail(String id) => '/tags/$id';
```

**New GoRoute entries:**
```dart
// Top-level (alongside /login, /blocked — NOT in shell, NOT in _protectedPaths):
GoRoute(
  path: AppRoutes.onboarding,
  builder: (context, state) => const OnboardingScreen(),
),

// In StatefulShellBranch branch 2 (alongside existing /locations route):
GoRoute(
  path: AppRoutes.locations,
  builder: (context, state) => const LocationsScreen(),
  routes: [
    GoRoute(
      path: ':id',
      builder: (context, state) =>
          LocationDetailScreen(locationId: state.pathParameters['id']!),
    ),
  ],
),
GoRoute(
  path: AppRoutes.tags,
  builder: (context, state) => const SizedBox.shrink(), // placeholder; tags list is out of scope
  routes: [
    GoRoute(
      path: ':id',
      builder: (context, state) =>
          TagDetailScreen(tagId: state.pathParameters['id']!),
    ),
  ],
),
```

**_isProtectedPath extension** (lines 576-582) — add locations/:id and tags/:id coverage:
```dart
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.locations}/') ||  // ADD
      path.startsWith('${AppRoutes.tags}/') ||        // ADD
      path.startsWith('${AppRoutes.settings}/') ||
      path.startsWith('${AppRoutes.templates}/') ||
      path.startsWith('${AppRoutes.profile}/') ||
      path.startsWith('${AppRoutes.admin}/');
}
```

---

### `lib/features/onboarding/ui/splash_screen.dart` (screen, request-response)

**Analog:** `lib/features/dashboard/ui/dashboard_screen.dart`

**Imports pattern:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../auth/auth_controller.dart';
```

**ConsumerStatefulWidget pattern** — SplashScreen needs `initState` for the timer:
```dart
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.wait([
      Future.delayed(const Duration(milliseconds: 1500)),
      ref.read(authControllerProvider.notifier).checkSession(),
    ]);
    // DO NOT call context.go() — router redirect handles navigation
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>();
    return Scaffold(
      backgroundColor: colors?.accent ?? Theme.of(context).colorScheme.primary,
      body: const Center(child: /* Hoomi logo widget */ FlutterLogo(size: 80)),
    );
  }
}
```

---

### `lib/features/onboarding/ui/onboarding_screen.dart` (screen, event-driven)

**Analog:** `lib/features/items/ui/item_detail_screen.dart` (ConsumerWidget with provider family)

**Imports pattern:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../data/onboarding_notifier.dart';
```

**Core pattern** — PageController-based carousel with ConsumerStatefulWidget:
```dart
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});
  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;
  static const _pageCount = 3;

  void _next() {
    if (_currentPage < _pageCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _complete();
    }
  }

  void _complete() {
    ref.read(firstRunProvider.notifier).complete();
    // router redirect fires automatically via refreshListenable
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
```

---

### `lib/features/dashboard/ui/no_collections_screen.dart` (widget, request-response)

**Analog:** `lib/core/widgets/empty_state_view.dart`

**EmptyStateView API** (lines 6-57 of empty_state_view.dart):
```dart
EmptyStateView(
  icon: Icons.home_work_outlined,
  title: title,       // required String
  subtitle: subtitle, // optional String?
  action: action,     // optional Widget?
)
// Icon color defaults to colors?.success — NoCollectionsScreen should pass
// a pre-colored Icon directly or wrap layout manually to control icon color.
```

**Core pattern** — NoCollectionsScreen is a StatelessWidget (not a route, rendered inline by DashboardScreen):
```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/theme/hoomi_spacing.dart';

class NoCollectionsScreen extends StatelessWidget {
  const NoCollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: EmptyStateView(
        icon: Icons.home_work_outlined,
        title: 'No collection found',
        subtitle: 'You are not part of any collection yet.',
        action: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => context.push(AppRoutes.settingsCollection),
              child: const Text('Create Collection'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              onPressed: () => context.push(AppRoutes.settingsInvites),
              child: const Text('Join with Invite'),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

### `lib/features/dashboard/ui/dashboard_screen.dart` (MODIFY — add NoCollections guard)

**Analog:** self

**Guard insertion pattern** — add at top of `build()` (lines 24-48), after existing watches:
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context)!;
  final authState = ref.watch(authControllerProvider);
  final state = ref.watch(dashboardControllerProvider);
  final controller = ref.read(dashboardControllerProvider.notifier);
  final firstName = _firstName(authState.user?.name);

  // ADD: NoCollections guard
  final collectionState = ref.watch(collectionControllerProvider);
  if (collectionState.groupInfo is AsyncLoading) {
    return const Scaffold(body: LoadingView(message: 'Loading...', semanticsLabel: 'Loading'));
  }
  if (collectionState.groupInfo is AsyncData &&
      (collectionState.groupInfo as AsyncData).value == null) {
    return const Scaffold(body: NoCollectionsScreen());
  }
  // existing isInitialLoading / hasTotalFailure checks follow unchanged
```

**Import to add:**
```dart
import '../../settings/controllers/collection_controller.dart';
import 'no_collections_screen.dart';
```

---

### `lib/features/locations/data/location_detail_controller.dart` (notifier, request-response)

**Analog:** `lib/features/items/data/item_detail_controller.dart`

**Family provider declaration** (lines 112-118):
```dart
final itemDetailControllerProvider = StateNotifierProvider.family
    <ItemDetailController, ItemDetailState, String>((ref, itemId) {
      return ItemDetailController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
      )..load();
    });
```

Copy for location detail:
```dart
final locationDetailControllerProvider = StateNotifierProvider.family
    <LocationDetailController, LocationDetailState, String>((ref, locationId) {
      return LocationDetailController(
        locationId: locationId,
        repository: ref.read(locationsRepositoryProvider),
      )..load();
    });
```

**State class pattern** (lines 17-118) — simplified for location (fewer sub-statuses):
```dart
enum LocationDetailStatus { initial, loading, loaded, notFound, failure }

class LocationDetailState {
  const LocationDetailState({
    required this.locationId,
    required this.status,
    this.location,
    this.error,
    required this.isRefreshing,
  });
  const LocationDetailState.initial(String locationId)
    : locationId = locationId,
      status = LocationDetailStatus.initial,
      location = null,
      error = null,
      isRefreshing = false;

  final String locationId;
  final LocationDetailStatus status;
  final LocationSummary? location;
  final Object? error;
  final bool isRefreshing;
}
```

**Repository method to ADD to `LocationsRepository`** (new method, after `fetchLocations`):
```dart
Future<LocationSummary> getLocation(String id) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/locations/$id'),
  );
  return LocationSummary.fromJson(response.data ?? const {});
}
```

**Load pattern** (mirrors `ItemDetailController.load()`):
```dart
Future<void> load() async {
  state = state.copyWith(status: LocationDetailStatus.loading);
  try {
    final location = await _repository.getLocation(state.locationId);
    state = state.copyWith(
      status: LocationDetailStatus.loaded,
      location: location,
    );
  } on NotFoundException {
    state = state.copyWith(status: LocationDetailStatus.notFound);
  } catch (error) {
    state = state.copyWith(status: LocationDetailStatus.failure, error: error);
  }
}
```

---

### `lib/features/locations/ui/location_detail_screen.dart` (screen, request-response)

**Analog:** `lib/features/items/ui/item_detail_screen.dart`

**Imports + ConsumerWidget pattern** (lines 1-32):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/location_detail_controller.dart';

class LocationDetailScreen extends ConsumerWidget {
  const LocationDetailScreen({super.key, required this.locationId});
  final String locationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(locationDetailControllerProvider(locationId));
    final controller = ref.read(locationDetailControllerProvider(locationId).notifier);
```

**Loading/Error/NotFound guard pattern** (lines 34-67 of item_detail_screen.dart):
```dart
if (state.status == LocationDetailStatus.loading && state.location == null) {
  return const Scaffold(body: LoadingView(message: 'Loading location...', semanticsLabel: 'Loading location'));
}
if (state.status == LocationDetailStatus.notFound) {
  return Scaffold(body: Center(child: EmptyStateView(
    icon: Icons.location_off_outlined,
    title: 'Location not found',
    action: FilledButton(onPressed: () => Navigator.of(context).maybePop(), child: const Text('Go Back')),
  )));
}
if (state.status == LocationDetailStatus.failure && state.location == null) {
  return Scaffold(body: ErrorView(
    message: 'Could not load location.',
    retryLabel: 'Retry',
    onRetry: controller.load,
  ));
}
```

**Breadcrumb pattern** — single level from `LocationSummary.parent`:
```dart
// In build(), after guard:
final location = state.location!;
// Breadcrumb row:
if (location.parent != null) ...[
  Row(children: [
    TextButton(
      onPressed: () => context.push(AppRoutes.locationDetail(location.parent!.id)),
      child: Text(location.parent!.name),
    ),
    const Icon(Icons.chevron_right, size: 16),
    Text(location.name),
  ]),
],
```

---

### `lib/features/tags/data/tag_detail_controller.dart` (notifier, CRUD+pagination)

**Analog:** `lib/features/items/data/items_controller.dart` (pagination pattern)

**Family provider declaration:**
```dart
final tagDetailControllerProvider = StateNotifierProvider.family
    <TagDetailController, TagDetailState, String>((ref, tagId) {
      return TagDetailController(
        tagId: tagId,
        repository: ref.read(itemsRepositoryProvider),
      )..load();
    });
```

**State class** — mirrors `ItemsState` but scoped to one tag:
```dart
enum TagDetailStatus { initial, loading, loaded, empty, failure }

class TagDetailState {
  const TagDetailState({
    required this.tagId,
    required this.status,
    required this.items,
    required this.total,
    required this.page,
    required this.isLoadingMore,
    this.error,
  });
  const TagDetailState.initial(String tagId)
    : tagId = tagId,
      status = TagDetailStatus.initial,
      items = const [],
      total = 0,
      page = 1,
      isLoadingMore = false,
      error = null;

  final String tagId;
  final TagDetailStatus status;
  final List<ItemSummary> items;
  final int total;
  final int page;
  final bool isLoadingMore;
  final Object? error;

  bool get hasMore => items.length < total;
}
```

**Load + loadMore pattern** (mirrors `ItemsController._loadPage` + `loadMore`, lines 142-193):
```dart
Future<void> load() async {
  state = state.copyWith(status: TagDetailStatus.loading);
  try {
    final page = await _repository.fetchItems(
      ItemsQuery(tagIds: [state.tagId], page: 1, pageSize: 25),
    );
    state = state.copyWith(
      status: page.items.isEmpty ? TagDetailStatus.empty : TagDetailStatus.loaded,
      items: page.items,
      total: page.total,
      page: 1,
    );
  } catch (error) {
    state = state.copyWith(status: TagDetailStatus.failure, error: error);
  }
}

Future<void> loadMore() async {
  if (state.isLoadingMore || !state.hasMore) return;
  state = state.copyWith(isLoadingMore: true);
  try {
    final nextPage = state.page + 1;
    final page = await _repository.fetchItems(
      ItemsQuery(tagIds: [state.tagId], page: nextPage, pageSize: 25),
    );
    state = state.copyWith(
      items: [...state.items, ...page.items],
      total: page.total,
      page: nextPage,
      isLoadingMore: false,
    );
  } catch (error) {
    state = state.copyWith(isLoadingMore: false, error: error);
  }
}
```

---

### `lib/features/tags/ui/tag_detail_screen.dart` (screen, CRUD+pagination)

**Analog:** `lib/features/locations/ui/locations_screen.dart`

**Imports pattern** (lines 1-13 of locations_screen.dart):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/tag_detail_controller.dart';
```

**Loading/error guard pattern** (lines 25-48 of locations_screen.dart):
```dart
class TagDetailScreen extends ConsumerWidget {
  const TagDetailScreen({super.key, required this.tagId});
  final String tagId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(tagDetailControllerProvider(tagId));
    final controller = ref.read(tagDetailControllerProvider(tagId).notifier);

    if (state.status == TagDetailStatus.loading && state.items.isEmpty) {
      return const Scaffold(body: LoadingView(message: 'Loading tag...', semanticsLabel: 'Loading tag'));
    }
    if (state.status == TagDetailStatus.failure && state.items.isEmpty) {
      return Scaffold(body: ErrorView(
        message: 'Could not load tag items.',
        retryLabel: 'Retry',
        onRetry: controller.load,
      ));
    }
```

**Hex color parsing pattern** (from RESEARCH.md):
```dart
// InventoryTag.color is '#RRGGBB' or ''
Color _parseTagColor(String hex, HoomiColors? colors) {
  if (hex.isEmpty) return colors?.accentSoft ?? Colors.grey;
  final value = int.tryParse(hex.replaceAll('#', ''), radix: 16);
  if (value == null) return colors?.accentSoft ?? Colors.grey;
  return Color(value | 0xFF000000);
}
// isValidTagHexColor() already exists in tag_models.dart — import and use it
```

**Pagination footer pattern** (mirrors `ItemsController.loadMore` caller):
```dart
// At bottom of ListView/SliverList:
if (state.hasMore)
  Padding(
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: state.isLoadingMore
        ? const CircularProgressIndicator()
        : FilledButton(
            onPressed: controller.loadMore,
            child: const Text('Load more'),
          ),
  ),
```

---

### `lib/core/widgets/confirm_delete_sheet.dart` (widget, event-driven)

**Analog:** `lib/features/items/ui/widgets/bulk_action_sheet.dart` (bottom sheet structure)

**Bottom sheet structure pattern** (lines 38-60 of bulk_action_sheet.dart):
```dart
// BulkActionSheet uses Padding + SingleChildScrollView + Column(mainAxisSize: min)
// ConfirmDeleteSheet is simpler — fixed height, no scroll needed
return Padding(
  padding: const EdgeInsets.fromLTRB(
    HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md, HoomiSpacing.lg,
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [...],
  ),
);
```

**Widget API** (from D-13):
```dart
class ConfirmDeleteSheet extends StatelessWidget {
  const ConfirmDeleteSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onConfirm,
    this.destructiveLabel = 'Delete',
    this.keepLabel = 'Keep',
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onConfirm;
  final String destructiveLabel;
  final String keepLabel;
}
```

**Callsite pattern** (from D-15):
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
    title: '...',
    description: '...',
    onConfirm: () { /* delete action */ },
  ),
);
```

**Dismiss pattern** — sheet dismisses via `Navigator.of(context).pop()` then calls `onConfirm`, matching existing dialog pattern from `item_delete_dialog.dart` (lines 26-30):
```dart
FilledButton(
  style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
  onPressed: () {
    Navigator.of(context).pop();
    onConfirm();
  },
  child: Text(destructiveLabel),
),
TextButton(
  onPressed: () => Navigator.of(context).pop(),
  child: Text(keepLabel),
),
```

---

### Migrate: `item_delete_dialog.dart`, `location_delete_dialog.dart`, `tag_delete_dialog.dart`

**Before (AlertDialog pattern)** — same structure in all 3 files:
```dart
// item_delete_dialog.dart lines 18-35
return AlertDialog(
  title: Text(l10n.deleteItemTitle(itemName)),
  content: Text(l10n.deleteItemBody),
  actions: [
    TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.cancel)),
    FilledButton(onPressed: () { Navigator.of(context).pop(); onConfirm(); },
      child: Text(l10n.deleteItemAction)),
  ],
);
```

**After (replace file contents entirely)** — each becomes a thin wrapper that calls `showModalBottomSheet`:
```dart
// item_delete_dialog.dart — replace StatelessWidget body with:
// Option A: keep the class as a static helper
static Future<void> show(BuildContext context, {
  required String itemName,
  required VoidCallback onConfirm,
}) {
  return showModalBottomSheet(
    context: context,
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline,
      title: l10n.deleteItemTitle(itemName),
      description: l10n.deleteItemBody,
      onConfirm: onConfirm,
      destructiveLabel: l10n.deleteItemAction,
      keepLabel: l10n.cancel,
    ),
  );
}
```
OR simply delete the files and update all callsites to call `showModalBottomSheet` + `ConfirmDeleteSheet` directly (preferred — fewer wrapper classes).

**Callsite locations to update:**
- `item_delete_dialog.dart` callsite: search for `showDialog.*ItemDeleteDialog` in `lib/features/items/`
- `location_delete_dialog.dart` callsite: search for `showDialog.*LocationDeleteDialog` in `lib/features/locations/`
- `tag_delete_dialog.dart` callsite: search for `showDialog.*TagDeleteDialog` in `lib/features/tags/`

---

## Shared Patterns

### ConsumerWidget / ConsumerStatefulWidget base class
**Source:** `lib/features/dashboard/ui/dashboard_screen.dart` lines 20-21, `lib/features/items/ui/item_detail_screen.dart` lines 22-23
**Apply to:** All new screen files
```dart
// Stateless data display — use ConsumerWidget:
class FooScreen extends ConsumerWidget {
  const FooScreen({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context, WidgetRef ref) { ... }
}

// Needs initState (timer, PageController) — use ConsumerStatefulWidget:
class FooScreen extends ConsumerStatefulWidget {
  const FooScreen({super.key});
  @override
  ConsumerState<FooScreen> createState() => _FooScreenState();
}
```

### HoomiColors / HoomiSpacing access
**Source:** `lib/core/widgets/empty_state_view.dart` lines 22-24, `lib/features/items/ui/widgets/bulk_action_sheet.dart` lines 4-5
**Apply to:** All new widget and screen files
```dart
final theme = Theme.of(context);
final colors = theme.extension<HoomiColors>();
// Use: colors?.accent, colors?.success, colors?.surface, colors?.accentSoft
// Spacing: HoomiSpacing.sm / md / lg / xl / radiusXl
```

### StateNotifier error handling (try/catch + status enum)
**Source:** `lib/features/settings/controllers/collection_controller.dart` lines 51-59
**Apply to:** `OnboardingNotifier`, `LocationDetailController`, `TagDetailController`
```dart
Future<void> load() async {
  state = state.copyWith(status: XStatus.loading);
  try {
    final data = await _repository.fetchX();
    state = state.copyWith(status: XStatus.loaded, data: data);
  } catch (error, stack) {
    state = state.copyWith(status: XStatus.failure, error: error);
  }
}
```

### Repository _guard pattern
**Source:** `lib/features/locations/data/locations_repository.dart` (used throughout), `lib/features/tags/data/tags_repository.dart` lines 60+
**Apply to:** New `getLocation(id)` method in `LocationsRepository`
```dart
// All repository HTTP calls go through _guard() which maps Dio errors to AppException
Future<LocationSummary> getLocation(String id) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/locations/$id'),
  );
  return LocationSummary.fromJson(response.data ?? const {});
}
```

### context.push vs context.go
**Source:** `lib/core/routing/app_router.dart` lines 147-154; CONTEXT.md
**Apply to:** All new screen navigation calls
```dart
context.push(AppRoutes.settingsCollection); // non-shell navigation, preserves back stack
context.go(AppRoutes.dashboard);            // shell destination change, replaces stack
// OnboardingScreen.complete() does NOT call context.go() — router redirect handles it
```

---

## No Analog Found

All files have analogs. No entries.

---

## Metadata

**Analog search scope:** `lib/features/`, `lib/core/`
**Files scanned:** 14 source files read directly
**Pattern extraction date:** 2026-05-19
