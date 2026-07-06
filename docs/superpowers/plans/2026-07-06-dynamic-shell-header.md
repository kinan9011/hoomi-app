# Dynamic Shell Header Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Eliminate the duplicate AppBar on detail screens by routing the location-detail AppBar content through a shared Riverpod header that `AdaptiveShell` renders at compact + medium breakpoints.

**Architecture:** A single-slot `pageHeaderProvider` (`StateNotifier<PageHeader?>`). `LocationDetailScreen` (now `ConsumerStatefulWidget`) calls `set` in `didChangeDependencies` (when `state.location` is non-null) and `clear` in `dispose`. The shell's compact + medium `AppBar` watches the provider and renders either the default chrome or the page-supplied title + actions + optional leading. Out of scope: `expanded` breakpoint, other detail screens.

**Tech Stack:** Flutter, Riverpod (StateNotifier pattern — matches existing controllers), go_router, Material 3 AppBar.

## Global Constraints

- All Flutter/Dart source stays under `lib/`. Tests under `test/`.
- Follow existing controller pattern: `StateNotifier<T>` from `flutter_riverpod` (matches `LocationDetailController`, `AppearanceNotifier`, etc.).
- Use `hoomi_colors`, `hoomi_spacing` from `core/theme/`. No new colors or spacing tokens.
- All user-facing strings stay in `app_localizations.dart` (English baseline acceptable if a key exists, otherwise English literal — match existing screen style which uses English literals for new strings, e.g. `'Edit location'`).
- New tests use the existing pattern: `ProviderScope` with `overrides` + `HoomiApp()` pump (see `test/core/routing/adaptive_shell_test.dart`).
- TDD: write failing test first, then minimal impl, then pass.

---

## File Map

| File | Action | Purpose |
|------|--------|---------|
| `lib/core/routing/page_header_provider.dart` | Create | `PageHeader` value + `PageHeaderController` (StateNotifier) + `pageHeaderProvider` export |
| `lib/core/routing/adaptive_shell.dart` | Modify | Read `pageHeaderProvider` in compact + medium `AppBar`; render supplied title + actions + leading when set, fall back to current behavior otherwise |
| `lib/features/locations/ui/location_detail_screen.dart` | Modify | Convert to `ConsumerStatefulWidget`; extract `_LocationActionsMenu`; drop inner `Scaffold`/`AppBar`; set header in `didChangeDependencies`, clear in `dispose` |
| `test/core/routing/page_header_provider_test.dart` | Create | Unit tests for `PageHeaderController` set / clear / null default |
| `test/core/routing/adaptive_shell_header_test.dart` | Create | Widget tests asserting shell AppBar rendering under `pageHeaderProvider` states (compact breakpoint) |

---

### Task 1: PageHeader value + StateNotifier + provider

**Files:**
- Create: `lib/core/routing/page_header_provider.dart`
- Create: `test/core/routing/page_header_provider_test.dart`

**Interfaces:**
- Consumes: none.
- Produces:
  - `class PageHeader { final String title; final Widget? leading; final List<Widget> actions; const PageHeader({required this.title, this.leading, this.actions = const []}); }`
  - `class PageHeaderController extends StateNotifier<PageHeader?> { PageHeaderController() : super(null); void set(PageHeader h); void clear(); }`
  - `final pageHeaderProvider = StateNotifierProvider<PageHeaderController, PageHeader?>((ref) => PageHeaderController());`

- [ ] **Step 1: Write the failing test**

Create `test/core/routing/page_header_provider_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/page_header_provider.dart';

void main() {
  group('PageHeaderController', () {
    test('starts as null', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      expect(container.read(pageHeaderProvider), isNull);
    });

    test('set stores the header', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(pageHeaderProvider.notifier);

      controller.set(const PageHeader(title: 'Bedroom'));

      expect(container.read(pageHeaderProvider)?.title, 'Bedroom');
    });

    test('clear returns state to null', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(pageHeaderProvider.notifier);

      controller.set(const PageHeader(title: 'Bedroom', actions: [Icon(Icons.edit)]));
      controller.clear();

      expect(container.read(pageHeaderProvider), isNull);
    });

    test('last set wins', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = container.read(pageHeaderProvider.notifier);

      controller.set(const PageHeader(title: 'First'));
      controller.set(const PageHeader(title: 'Second'));

      expect(container.read(pageHeaderProvider)?.title, 'Second');
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `flutter test test/core/routing/page_header_provider_test.dart`
Expected: FAIL — `page_header_provider.dart` does not exist (import error).

- [ ] **Step 3: Write minimal implementation**

Create `lib/core/routing/page_header_provider.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PageHeader {
  const PageHeader({
    required this.title,
    this.leading,
    this.actions = const [],
  });

  final String title;
  final Widget? leading;
  final List<Widget> actions;
}

class PageHeaderController extends StateNotifier<PageHeader?> {
  PageHeaderController() : super(null);

  void set(PageHeader header) => state = header;

  void clear() => state = null;
}

final pageHeaderProvider =
    StateNotifierProvider<PageHeaderController, PageHeader?>(
  (ref) => PageHeaderController(),
);
```

- [ ] **Step 4: Run test to verify it passes**

Run: `flutter test test/core/routing/page_header_provider_test.dart`
Expected: PASS (4 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/core/routing/page_header_provider.dart test/core/routing/page_header_provider_test.dart
git commit -m "feat(routing): page header provider"
```

---

### Task 2: Wire AdaptiveShell to read pageHeaderProvider

**Files:**
- Modify: `lib/core/routing/adaptive_shell.dart:74-132` (compact + medium `AppBar` branches)

**Interfaces:**
- Consumes: `pageHeaderProvider` (`PageHeader?`).
- Produces: shell `AppBar` renders header-aware content at compact + medium; expanded branch untouched.

- [ ] **Step 1: Add import and read**

At the top of `lib/core/routing/adaptive_shell.dart` (after existing `import` block), add:

```dart
import 'page_header_provider.dart';
```

In `_AdaptiveShellState.build`, just below the existing `ref.watch(printingSpoolEventListenerProvider);` line, add:

```dart
final pageHeader = ref.watch(pageHeaderProvider);
```

- [ ] **Step 2: Update compact branch AppBar**

Replace the compact `appBar: AppBar(...)` block (currently lines 75–82) so it becomes:

```dart
appBar: AppBar(
  automaticallyImplyLeading: pageHeader != null,
  leading: pageHeader?.leading,
  title: pageHeader != null
      ? Text(pageHeader!.title)
      : const CollectionSwitcherTitle(),
  actions: [
    if (pageHeader != null) ...pageHeader!.actions,
    _SearchButton(isDesktop: isDesktop),
    const NotificationBell(),
  ],
),
```

- [ ] **Step 3: Update medium branch AppBar**

Replace the medium `appBar: AppBar(...)` block (currently lines 101–107) with the same content as Step 2.

- [ ] **Step 4: Leave expanded branch alone**

The `expanded` branch (lines 133–162) keeps its current `_DesktopSidebar` setup. No header logic there.

- [ ] **Step 5: Run analyzer**

Run: `flutter analyze lib/core/routing/adaptive_shell.dart`
Expected: 0 errors.

- [ ] **Step 6: Run existing shell tests to confirm no regression**

Run: `flutter test test/core/routing/adaptive_shell_test.dart test/core/routing/adaptive_shell_shortcuts_test.dart`
Expected: PASS — default chrome (no header set) renders identically.

- [ ] **Step 7: Commit**

```bash
git add lib/core/routing/adaptive_shell.dart
git commit -m "feat(shell): render page header in compact/medium AppBar"
```

---

### Task 3: Shell widget tests for header rendering

**Files:**
- Create: `test/core/routing/adaptive_shell_header_test.dart`

**Interfaces:**
- Consumes: `pageHeaderProvider`, `HoomiApp`, `appRouterInitialLocationProvider`, `authControllerProvider`, dashboard/items/payment/settings repositories (reuse fakes pattern from `adaptive_shell_test.dart`).

- [ ] **Step 1: Write the failing test**

Create `test/core/routing/adaptive_shell_header_test.dart`:

```dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/routing/page_header_provider.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _FakeAuthRepository extends AuthRepository {
  _FakeAuthRepository() : super(Dio());
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());
  @override
  void initIAP(dynamic notifier) {}
  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus({CancelToken? cancelToken}) async =>
      const SubscriptionStatus(tier: SubscriptionTier.premium, isActive: true);
  @override
  void dispose() {}
}

class _FakeSettingsRepository extends SettingsRepository {
  _FakeSettingsRepository() : super(Dio());
  @override
  Future<AuthUser> fetchProfile({CancelToken? cancelToken}) async => _user;
  @override
  Future<AuthUser> updateProfile(UserUpdateRequest request, {CancelToken? cancelToken}) async =>
      _user;
}

class _FakeServerPreferencesStore implements ServerPreferencesStore {
  final Map<String, String> _values = {};
  @override
  Future<String?> getString(String key) async => _values[key];
  @override
  Future<void> remove(String key) async => _values.remove(key);
  @override
  Future<void> setString(String key, String value) async => _values[key] = value;
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController(String url) : super(_FakeServerPreferencesStore()) {
    state = AsyncData(ServerConfigState(
      currentBaseUrl: url,
      validation: validateServerUrl(url),
      usesCustomUrl: false,
    ));
  }
}

class _Authed extends AuthController {
  _Authed({required super.read, required super.tokenStore}) {
    state = const AuthState(status: AuthStatus.authenticated, user: _user);
  }
  @override
  Future<void> checkSession() async {}
}

class _Dashboard extends DashboardController {
  _Dashboard() : super(repository: _FakeDashboardRepository(), cancelToken: CancelToken());
}

class _Items extends ItemsController {
  _Items() : super(repository: _FakeItemsRepository(), cancelToken: CancelToken());
}

const _user = AuthUser(
  id: 'user-1', name: 'Test', email: 't@x.com',
  isSuperuser: false, isBlocked: false, defaultGroupId: null, groupIds: <String>[],
  isOwner: false, oidcIssuer: null, oidcSubject: null, permissions: <String>[], groupRole: '',
);

Future<void> _pumpCompact(WidgetTester tester, {PageHeader? header, String initial = AppRoutes.dashboard}) async {
  tester.view.physicalSize = const Size(390, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final container = ProviderContainer();
  addTearDown(container.dispose);

  if (header != null) {
    container.read(pageHeaderProvider.notifier).set(header);
  }

  await tester.pumpWidget(
    ProviderScope(
      parent: container,
      overrides: [
        authControllerProvider.overrideWith((ref) => _Authed(read: ref.read, tokenStore: _FakeTokenStore())),
        dashboardControllerProvider.overrideWith((ref) => _Dashboard()),
        itemsControllerProvider.overrideWith((ref) => _Items()),
        paymentRepositoryProvider.overrideWith((ref) => _FakePaymentRepository()),
        settingsRepositoryProvider.overrideWith((ref) => _FakeSettingsRepository()),
        serverConfigControllerProvider.overrideWith((ref) => _TestServerConfigController('http://localhost:7745')),
        appRouterInitialLocationProvider.overrideWith((ref) => initial),
      ],
      child: const HoomiApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('AppBar renders CollectionSwitcherTitle when header is null', (tester) async {
    await _pumpCompact(tester);
    expect(find.byType(IconButton), findsWidgets); // drawer + search + bell present
    expect(find.text('Bedroom'), findsNothing);
  });

  testWidgets('AppBar renders custom title + supplied actions when header is set', (tester) async {
    await _pumpCompact(
      tester,
      header: const PageHeader(
        title: 'Bedroom',
        actions: [Icon(Icons.edit_outlined)],
      ),
    );
    expect(find.text('Bedroom'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
  });

  testWidgets('Back button present when header is set', (tester) async {
    await _pumpCompact(tester, header: const PageHeader(title: 'Bedroom'));
    expect(find.byTooltip('Back'), findsOneWidget);
  });
}
```

- [ ] **Step 2: Run test to verify it passes**

Run: `flutter test test/core/routing/adaptive_shell_header_test.dart`
Expected: PASS — Task 2 already wired the shell, so the test should pass first time.

(If it fails, the wiring in Task 2 was incomplete. Fix before proceeding.)

- [ ] **Step 3: Commit**

```bash
git add test/core/routing/adaptive_shell_header_test.dart
git commit -m "test(shell): cover page header rendering"
```

---

### Task 4: Refactor LocationDetailScreen to use page header

**Files:**
- Modify: `lib/features/locations/ui/location_detail_screen.dart` (full file rewrite of structure, content mostly preserved)

**Interfaces:**
- Consumes: `locationDetailControllerProvider(locationId)`, `pageHeaderProvider`.
- Produces: page renders content directly (no inner `Scaffold`/`AppBar`); header is set in `didChangeDependencies` and cleared in `dispose`; popup menu extracted into private `_LocationActionsMenu`.

- [ ] **Step 1: Replace file with refactored version**

The header is set inside `build` (via a post-frame callback) rather than `didChangeDependencies`. Reason: Riverpod `ref.watch` does not register a dependency that re-triggers `didChangeDependencies`, so edit+reload would leave the header stale. Posting the set from `build` guarantees the header stays in sync with `state.location`.

The header passes `leading: const BackButton()` explicitly. Reason: `AdaptiveShell`'s compact + medium `Scaffold` has a `drawer:` attached, and Flutter's `AppBar` rendering rule shows the built-in `DrawerButton` (not a `BackButton`) whenever `hasDrawer == true`, regardless of `automaticallyImplyLeading`. Supplying an explicit `leading` makes the AppBar use ours and skip the auto-insert.

Overwrite `lib/features/locations/ui/location_detail_screen.dart` with:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/page_header_provider.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../items/ui/widgets/item_card.dart';
import '../data/location_detail_controller.dart';
import 'widgets/location_delete_dialog.dart';
import 'widgets/location_form_sheet.dart';

class LocationDetailScreen extends ConsumerStatefulWidget {
  const LocationDetailScreen({super.key, required this.locationId});

  final String locationId;

  @override
  ConsumerState<LocationDetailScreen> createState() =>
      _LocationDetailScreenState();
}

class _LocationDetailScreenState extends ConsumerState<LocationDetailScreen> {
  @override
  void dispose() {
    ref.read(pageHeaderProvider.notifier).clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(locationDetailControllerProvider(widget.locationId));
    final controller =
        ref.read(locationDetailControllerProvider(widget.locationId).notifier);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;

    // Keep the page header in sync with the loaded location. Post-frame so
    // we never mutate state during build (avoids rebuild loops with the
    // shell, which also watches pageHeaderProvider).
    final location = state.location;
    if (location != null) {
      final header = PageHeader(
        title: location.name,
        leading: const BackButton(),
        actions: [
          _LocationActionsMenu(
            locationId: widget.locationId,
            location: location,
          ),
        ],
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Only re-set when changed — guards against redundant rebuilds.
        final current = ref.read(pageHeaderProvider);
        if (current?.title != header.title) {
          ref.read(pageHeaderProvider.notifier).set(header);
        }
      });
    }

    if (state.status == LocationDetailStatus.loading &&
        state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      );
    }

    if (state.status == LocationDetailStatus.notFound) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: Center(
                child: EmptyStateView(
                  icon: Icons.location_off_outlined,
                  title: 'Location not found',
                  action: FilledButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: const Text('Go back'),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (state.status == LocationDetailStatus.failure && state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              child: ErrorView(
                message: AppLocalizations.of(context)!.couldNotLoadLocation,
                onRetry: controller.load,
                retryLabel: 'Retry',
              ),
            ),
          ],
        ),
      );
    }

    final location = state.location!;
    final children = location.children;

    return Scaffold(
      backgroundColor: colors.bg,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        icon: const Icon(Icons.add_outlined),
        label: Text(
          'Create item here',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        onPressed: () => context.push(
          Uri(
            path: AppRoutes.itemsNew,
            queryParameters: {'locationId': widget.locationId},
          ).toString(),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Header card: breadcrumb, item count, floor plan link
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (location.parent != null) ...[
                    Row(
                      children: [
                        InkWell(
                          onTap: () => context.push(
                              AppRoutes.locationDetail(location.parent!.id)),
                          child: Text(
                            location.parent!.name,
                            style: textTheme.bodyMedium
                                ?.copyWith(color: colors.inkSoft),
                          ),
                        ),
                        Icon(Icons.chevron_right,
                            size: 16, color: colors.inkMuted),
                        Text(
                          location.name,
                          style: textTheme.bodyMedium
                              ?.copyWith(color: colors.inkSoft),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  Row(
                    children: [
                      Icon(Icons.inventory_2_outlined,
                          size: 16, color: colors.inkMuted),
                      const SizedBox(width: 4),
                      Text(
                        '${location.itemCount} items',
                        style: textTheme.bodyMedium
                            ?.copyWith(color: colors.inkMuted),
                      ),
                    ],
                  ),
                  if (state.floorPlan != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.map_outlined,
                            size: 16, color: colors.accent),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: () => _openFloorPlan(
                              context, state.location?.name),
                          child: Text(
                            'View floor plan',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.accent,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Upload floor plan button (when no floor plan exists)
          if (state.floorPlan == null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.upload_outlined, size: 18),
                  label: const Text('Upload floor plan'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.accent,
                    side: BorderSide(color: colors.accent),
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                      vertical: HoomiSpacing.sm,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusMd),
                    ),
                  ),
                  onPressed: () =>
                      context.push(AppRoutes.floorPlan(widget.locationId)),
                ),
              ),
            ),

          // Section header — sub-locations
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text(
                'LOCATIONS',
                style:
                    textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ),
          ),

          // Child locations list (or empty state)
          if (children.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No sub-locations',
                  style: textTheme.bodyMedium
                      ?.copyWith(color: colors.inkMuted),
                ),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final child = children[i];
                  final isLast = i == children.length - 1;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: colors.accentSoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.location_on_outlined,
                            size: 24,
                            color: colors.accent,
                          ),
                        ),
                        title: Text(
                          child.name,
                          style: textTheme.titleMedium,
                        ),
                        trailing: Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: colors.inkMuted,
                        ),
                        onTap: () => context
                            .push(AppRoutes.locationDetail(child.id)),
                      ),
                      if (!isLast)
                        Divider(
                          height: 1,
                          color: colors.hairlineSoft,
                          indent: 16,
                          endIndent: 16,
                        ),
                    ],
                  );
                },
                childCount: children.length,
              ),
            ),

          // Items section header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ITEMS AT THIS LOCATION',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.inkMuted,
                      letterSpacing: 0.8,
                    ),
                  ),
                  Text(
                    '${state.total} items',
                    style:
                        textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                  ),
                ],
              ),
            ),
          ),

          // Items list — loading (no items yet and status == loading)
          if (state.status == LocationDetailStatus.loading &&
              state.items.isEmpty)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
          // Items list — empty (loaded and no items)
          else if (state.items.isEmpty)
            SliverToBoxAdapter(
              child: EmptyStateView(
                icon: Icons.inventory_2_outlined,
                title: 'No items at this location',
                subtitle:
                    'Create an item here or move one to this location.',
              ),
            )
          // Items list — loaded with items
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ItemCard(
                  item: state.items[index],
                  isSelected: false,
                  isSelectionMode: false,
                  onTap: () => context.push(
                    AppRoutes.itemDetail(state.items[index].id),
                  ),
                ),
                childCount: state.items.length,
              ),
            ),

          // Pagination footer
          if (state.hasMore)
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                child: state.isLoadingMore
                    ? LinearProgressIndicator(color: colors.accent)
                    : Center(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            foregroundColor: colors.accent,
                          ),
                          onPressed: controller.loadMore,
                          child: const Text('Load more items'),
                        ),
                      ),
              ),
            ),
        ],
      ),
    );
  }

  void _openFloorPlan(BuildContext context, String? locationName) {
    context.push(AppRoutes.floorPlan(widget.locationId), extra: locationName);
  }
}

class _LocationActionsMenu extends ConsumerWidget {
  const _LocationActionsMenu({
    required this.locationId,
    required this.location,
  });

  final String locationId;
  final dynamic location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final controller =
        ref.read(locationDetailControllerProvider(locationId).notifier);

    return PopupMenuButton<String>(
      onSelected: (value) async {
        switch (value) {
          case 'edit':
            await showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => LocationFormSheet(
                editingLocationId: locationId,
                initialName: location.name as String,
                initialParentId: location.parent?.id as String?,
              ),
            );
            if (context.mounted) controller.reload();
          case 'delete':
            LocationDeleteDialog.show(
              context,
              locationName: location.name as String,
              childCount: location.children.length as int,
              itemCount: location.itemCount as int,
              onConfirm: () => controller.deleteLocation(context),
            );
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(children: [
            Icon(Icons.edit_outlined, size: 18, color: colors.ink),
            const SizedBox(width: HoomiSpacing.sm),
            const Text('Edit location'),
          ]),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(children: [
            Icon(Icons.delete_outline, size: 18, color: colors.danger),
            const SizedBox(width: HoomiSpacing.sm),
            Text(
              'Delete location',
              style: TextStyle(color: colors.danger),
            ),
          ]),
        ),
      ],
    );
  }
}
```

- [ ] **Step 2: Type the popup menu fields correctly**

The `location` parameter in `_LocationActionsMenu` is typed `dynamic` for terseness. Replace `dynamic` with the proper type `LocationSummary`:

```dart
import '../../../models/location_models.dart';

class _LocationActionsMenu extends ConsumerWidget {
  const _LocationActionsMenu({
    required this.locationId,
    required this.location,
  });

  final String locationId;
  final LocationSummary location;
```

Then drop the `as String` / `as int` / `as String?` casts inside `build`.

- [ ] **Step 3: Run analyzer**

Run: `flutter analyze lib/features/locations/ui/location_detail_screen.dart`
Expected: 0 errors. Fix any import path mismatches (verify `LocationSummary` lives at `lib/features/locations/models/location_models.dart`).

- [ ] **Step 4: Run related tests**

Run: `flutter test test/features/locations/`
Expected: existing tests still pass.

- [ ] **Step 5: Run full shell test suite to confirm integration**

Run: `flutter test test/core/routing/`
Expected: all green.

- [ ] **Step 6: Commit**

```bash
git add lib/features/locations/ui/location_detail_screen.dart
git commit -m "feat(locations): route detail AppBar through page header"
```

---

### Task 5: Final verification

**Files:** none modified.

- [ ] **Step 1: Run analyzer on full lib**

Run: `flutter analyze lib/`
Expected: 0 errors.

- [ ] **Step 2: Run full test suite**

Run: `flutter test`
Expected: all green (or pre-existing failures documented).

- [ ] **Step 3: Manual visual smoke**

Run: `flutter run -d <device>` (or rely on existing CI smoke). Confirm on compact + medium breakpoints:
- `/locations/<id>` renders one AppBar with title "Bedroom" (or the location name) and the popup menu + notif + search.
- `/locations/<id>` no longer renders the duplicate title bar below.
- Back arrow returns to the previous route.
- Edit + delete still work via the popup menu.
- Collection switcher still appears when no detail page is active (e.g. `/locations` list).

- [ ] **Step 4: No commit unless fixes were needed**

If all green, done. If fixes were needed, commit them with `fix:` prefix.

---

## Self-Review

1. **Spec coverage:**
   - Problem statement → Task 2 + Task 4 (the actual fix).
   - Goal (one AppBar) → Tasks 2 + 4.
   - §1 PageHeader value class → Task 1.
   - §2 pageHeaderProvider → Task 1.
   - §3 Shell render change → Task 2.
   - §4 LocationDetailScreen refactor → Task 4.
   - §5 Header content source (popup menu refactored) → Task 4 (`_LocationActionsMenu`).
   - §6 Edge cases (edit+reload, actions priority, Material 3 sizing, expanded untouched) → addressed inline in Task 4 / Task 2.
   - §7 Testing → Task 1 (unit) + Task 3 (widget).
   - §8 Migration order → Task 1 → 2 → 3 → 4 → 5 matches the spec.

2. **Placeholder scan:** No TBD / TODO / "implement later" strings. All steps have full code. `dynamic` in Task 4 Step 1 is intentional interim (Step 2 fixes with `LocationSummary`).

3. **Type consistency:** `PageHeader.title` / `actions` / `leading` referenced identically in Tasks 1, 2, 3, 4. `pageHeaderProvider` always read via `ref.watch` (shell) or `ref.read(...notifier).set/clear` (screen). No naming drift.

4. **Risks noted:** Task 4 Step 1 uses `dynamic` to keep the diff readable; Step 2 fixes immediately. The `_LocationActionsMenu` widget receives a `LocationSummary` — confirm import path before commit (likely `lib/features/locations/models/location_models.dart`; verify with `grep`).

5. **Known acceptable simplifications:** Loading / notFound / error states in Task 4 keep a bare `Scaffold(body:)` with no `AppBar` — the shell's default chrome shows during these transient states. Marked acceptable in spec §4.

6. **Re-validated during pre-flight:** Plan originally used `didChangeDependencies` to set the header. Riverpod `ref.watch` does not register as an inherited-widget dependency, so this would not re-fire on edit+reload. Patched to set inside `build` via `addPostFrameCallback` with a change-guard to avoid redundant writes.