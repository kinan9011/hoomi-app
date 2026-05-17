# Phase 27: Admin Panel — Subscriptions, Collections, Branding — Pattern Map

**Mapped:** 2026-05-17
**Files analyzed:** 12
**Analogs found:** 12 / 12

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/admin/models/admin_subscription_models.dart` | model | CRUD | `lib/features/admin/models/admin_models.dart` | exact |
| `lib/features/admin/controllers/subscription_tiers_controller.dart` | controller | CRUD + pagination | `lib/features/admin/controllers/users_controller.dart` | exact |
| `lib/features/admin/controllers/user_subscriptions_controller.dart` | controller | CRUD + pagination | `lib/features/admin/controllers/users_controller.dart` | exact |
| `lib/features/admin/controllers/collections_controller.dart` | controller | CRUD | `lib/features/admin/controllers/unblock_requests_controller.dart` | exact |
| `lib/features/admin/controllers/branding_controller.dart` | controller | request-response | `lib/features/admin/controllers/unblock_requests_controller.dart` | role-match |
| `lib/features/admin/ui/admin_subscriptions_screen.dart` | component | request-response | `lib/features/admin/ui/admin_users_screen.dart` | exact |
| `lib/features/admin/ui/admin_collections_screen.dart` | component | request-response | `lib/features/admin/ui/admin_unblock_screen.dart` | exact |
| `lib/features/admin/ui/admin_branding_screen.dart` | component | request-response | `lib/features/settings/ui/shares_screen.dart` | role-match |
| `lib/features/admin/ui/widgets/subscription_tier_card.dart` | component | request-response | `lib/features/admin/ui/widgets/user_list_tile.dart` | exact |
| `lib/features/admin/ui/widgets/collection_list_tile.dart` | component | request-response | `lib/features/admin/ui/widgets/unblock_request_card.dart` | role-match |
| `lib/core/routing/app_router.dart` (modified) | config | request-response | itself | self |
| `lib/features/admin/ui/admin_shell.dart` (modified) | component | event-driven | itself | self |

---

## Pattern Assignments

### `lib/features/admin/models/admin_subscription_models.dart` (model, CRUD)

**Analog:** `lib/features/admin/models/admin_models.dart`

**Imports pattern** (lines 1–6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_subscription_models.freezed.dart';
part 'admin_subscription_models.g.dart';
```

**Core freezed model pattern** (lines 9–52):
```dart
@freezed
class AdminSubscriptionTier with _$AdminSubscriptionTier {
  const factory AdminSubscriptionTier({
    required String id,
    required String name,
    // ... fields
  }) = _AdminSubscriptionTier;

  factory AdminSubscriptionTier.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierFromJson(json);
}

@freezed
class PaginatedSubscriptionTiers with _$PaginatedSubscriptionTiers {
  const factory PaginatedSubscriptionTiers({
    required List<AdminSubscriptionTier> items,
    required int total,
    required int page,
    required int pageSize,
  }) = _PaginatedSubscriptionTiers;

  factory PaginatedSubscriptionTiers.fromJson(Map<String, dynamic> json) =>
      _$PaginatedSubscriptionTiersFromJson(json);
}
```

**Pattern notes:**
- Every model is `@freezed` with `const factory` constructor
- Paginated variants mirror the list shape (`items`, `total`, `page`, `pageSize`)
- File always has `part '*.freezed.dart'` and `part '*.g.dart'`
- `UserSubscription` follows same pattern (non-paginated, admin view of a user's active sub)
- `AdminCollection` and `BrandingSettings` same pattern — `@freezed`, `fromJson`

---

### `lib/features/admin/controllers/subscription_tiers_controller.dart` (controller, CRUD + pagination)

**Analog:** `lib/features/admin/controllers/users_controller.dart`

**Imports pattern** (lines 1–4):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/admin_repository.dart';
import '../models/admin_subscription_models.dart';
```

**State class pattern** (lines 6–56):
```dart
class SubscriptionTiersState {
  const SubscriptionTiersState({
    required this.tiers,
    required this.currentPage,
    required this.hasMore,
    required this.isLoadingMore,
    this.sectionError,
  });

  const SubscriptionTiersState.initial()
    : tiers = const AsyncLoading(),
      currentPage = 1,
      hasMore = true,
      isLoadingMore = false,
      sectionError = null;

  final AsyncValue<List<AdminSubscriptionTier>> tiers;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? sectionError;

  SubscriptionTiersState copyWith({
    AsyncValue<List<AdminSubscriptionTier>>? tiers,
    int? currentPage,
    bool? hasMore,
    bool? isLoadingMore,
    String? sectionError,
    bool clearSectionError = false,
  }) { ... }
}
```

**Provider + controller pattern** (lines 59–64):
```dart
final subscriptionTiersControllerProvider =
    StateNotifierProvider<SubscriptionTiersController, SubscriptionTiersState>((ref) {
      return SubscriptionTiersController(
        repository: ref.read(adminRepositoryProvider),
      )..load();
    });
```

**load() pattern** (lines 74–93 of analog):
```dart
Future<void> load() async {
  state = state.copyWith(
    tiers: const AsyncLoading(),
    currentPage: 1,
    hasMore: true,
  );
  try {
    final result = await _repository.fetchSubscriptionTiers(
      page: 1,
      pageSize: _pageSize,
    );
    state = state.copyWith(
      tiers: AsyncData(result.items),
      currentPage: 1,
    );
  } catch (e, st) {
    state = state.copyWith(tiers: AsyncError(e, st));
  }
}
```

**loadMore() pattern** (lines 95–119 of analog):
```dart
Future<void> loadMore() async {
  if (state.isLoadingMore || !state.hasMore) return;
  final existingItems = (state.tiers as AsyncData<List<AdminSubscriptionTier>>).value;
  state = state.copyWith(isLoadingMore: true);
  try {
    final nextPage = state.currentPage + 1;
    final result = await _repository.fetchSubscriptionTiers(
      page: nextPage, pageSize: _pageSize,
    );
    state = state.copyWith(
      tiers: AsyncData([...existingItems, ...result.items]),
      currentPage: nextPage,
      hasMore: result.items.length == _pageSize,
      isLoadingMore: false,
    );
  } catch (e) {
    state = state.copyWith(isLoadingMore: false, sectionError: e.toString());
  }
}
```

**Mutation action pattern** (lines 126–154 of analog):
```dart
Future<void> createTier(/* params */) async {
  state = state.copyWith(clearSectionError: true);
  try {
    await _repository.createSubscriptionTier(/* params */);
    await load();
  } catch (e) {
    state = state.copyWith(sectionError: e.toString());
  }
}
```

**Pattern notes:**
- `static const _pageSize = 20;`
- `UserSubscriptionsController` follows identical pattern but targets user-subscription endpoint
- Both controllers call `..load()` in provider factory

---

### `lib/features/admin/controllers/collections_controller.dart` (controller, CRUD)

**Analog:** `lib/features/admin/controllers/unblock_requests_controller.dart`

**Full state + controller pattern** (lines 1–99):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/admin_repository.dart';
import '../models/admin_subscription_models.dart';

class CollectionsState {
  const CollectionsState({
    required this.collections,
    this.actionCollectionId,
    this.sectionError,
  });

  const CollectionsState.initial()
    : collections = const AsyncLoading(),
      actionCollectionId = null,
      sectionError = null;

  final AsyncValue<List<AdminCollection>> collections;
  final String? actionCollectionId;
  final String? sectionError;

  CollectionsState copyWith({
    AsyncValue<List<AdminCollection>>? collections,
    String? actionCollectionId,
    bool clearActionCollectionId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) { ... }
}

final collectionsControllerProvider =
    StateNotifierProvider<CollectionsController, CollectionsState>(
      (ref) => CollectionsController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class CollectionsController extends StateNotifier<CollectionsState> {
  CollectionsController({required AdminRepository repository})
    : _repository = repository,
      super(const CollectionsState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(collections: const AsyncLoading());
    try {
      final data = await _repository.fetchCollections();
      state = state.copyWith(collections: AsyncData(data));
    } catch (error, stack) {
      state = state.copyWith(collections: AsyncError(error, stack));
    }
  }

  Future<void> deleteCollection(String id) async {
    state = state.copyWith(actionCollectionId: id, clearSectionError: true);
    try {
      await _repository.deleteCollection(id);
      await load();
    } catch (error) {
      state = state.copyWith(clearActionCollectionId: true, sectionError: error.toString());
      return;
    }
    state = state.copyWith(clearActionCollectionId: true);
  }
}
```

---

### `lib/features/admin/controllers/branding_controller.dart` (controller, request-response)

**Analog:** `lib/features/admin/controllers/unblock_requests_controller.dart` (simpler load + single save action)

**Pattern:**
```dart
class BrandingState {
  const BrandingState({required this.settings, this.isSaving, this.sectionError});
  const BrandingState.initial()
    : settings = const AsyncLoading(),
      isSaving = false,
      sectionError = null;

  final AsyncValue<BrandingSettings> settings;
  final bool isSaving;
  final String? sectionError;

  BrandingState copyWith({...}) { ... }
}

final brandingControllerProvider =
    StateNotifierProvider<BrandingController, BrandingState>(
      (ref) => BrandingController(repository: ref.read(adminRepositoryProvider))..load(),
    );

class BrandingController extends StateNotifier<BrandingState> {
  Future<void> load() async {
    state = state.copyWith(settings: const AsyncLoading());
    try {
      final data = await _repository.fetchBrandingSettings();
      state = state.copyWith(settings: AsyncData(data));
    } catch (e, st) {
      state = state.copyWith(settings: AsyncError(e, st));
    }
  }

  Future<void> save(BrandingSettings updated) async {
    state = state.copyWith(isSaving: true, clearSectionError: true);
    try {
      await _repository.updateBrandingSettings(updated);
      state = state.copyWith(settings: AsyncData(updated), isSaving: false);
    } catch (e) {
      state = state.copyWith(isSaving: false, sectionError: e.toString());
    }
  }
}
```

---

### `lib/features/admin/ui/admin_subscriptions_screen.dart` (component, request-response)

**Analog:** `lib/features/admin/ui/admin_users_screen.dart`

**Pattern notes:** This screen uses `DefaultTabController` with two tabs (Tiers, Users). Each tab body follows the `admin_users_screen.dart` pattern exactly. The outer widget is a `ConsumerStatefulWidget` to hold the `TabController`.

**Imports pattern** (lines 1–13 of analog):
```dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/subscription_tiers_controller.dart';
import '../controllers/user_subscriptions_controller.dart';
import 'widgets/subscription_tier_card.dart';
```

**Scaffold body pattern with tabs:**
```dart
return DefaultTabController(
  length: 2,
  child: Scaffold(
    appBar: AppBar(
      title: Text(l10n.adminSubscriptionsTitle),
      bottom: TabBar(tabs: [
        Tab(text: l10n.adminSubscriptionsTiersTab),
        Tab(text: l10n.adminSubscriptionsUsersTab),
      ]),
    ),
    body: TabBarView(children: [
      _TiersTab(),
      _UsersTab(),
    ]),
  ),
);
```

**List tab body pattern** (lines 79–113 of analog):
```dart
// Each tab: Column > [AuthErrorBanner?, Expanded > AsyncValue.when()]
Column(
  children: [
    if (state.sectionError != null)
      AuthErrorBanner(message: state.sectionError!),
    Expanded(
      child: state.tiers.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(message: l10n.adminTiersLoadError),
        data: (tiers) {
          if (tiers.isEmpty) {
            return EmptyStateView(
              icon: Icons.subscriptions_outlined,
              title: l10n.adminTiersEmptyHeading,
              subtitle: l10n.adminTiersEmptyBody,
            );
          }
          return ListView.builder(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 80),
            itemCount: tiers.length + (state.isLoadingMore ? 1 : 0),
            itemBuilder: (_, i) {
              if (i == tiers.length) {
                return const SizedBox(
                  height: 56,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              return SubscriptionTierCard(tier: tiers[i]);
            },
          );
        },
      ),
    ),
  ],
)
```

**Scroll + debounce pattern** (lines 28–52 of analog):
```dart
@override
void initState() {
  super.initState();
  _scrollController = ScrollController()..addListener(_onScroll);
}

void _onScroll() {
  if (_scrollController.position.extentAfter < 200) {
    ref.read(subscriptionTiersControllerProvider.notifier).loadMore();
  }
}
```

---

### `lib/features/admin/ui/admin_collections_screen.dart` (component, request-response)

**Analog:** `lib/features/admin/ui/admin_unblock_screen.dart`

**Full screen pattern** (lines 1–58 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/collections_controller.dart';
import 'widgets/collection_list_tile.dart';

class AdminCollectionsScreen extends ConsumerWidget {
  const AdminCollectionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(collectionsControllerProvider);
    final notifier = ref.read(collectionsControllerProvider.notifier);

    return Scaffold(
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.collections.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(message: l10n.adminCollectionsLoadError),
                data: (collections) {
                  if (collections.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.folder_outlined,
                      title: l10n.adminCollectionsEmptyHeading,
                      subtitle: l10n.adminCollectionsEmptyBody,
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    itemCount: collections.length,
                    itemBuilder: (_, i) => Padding(
                      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                      child: CollectionListTile(collection: collections[i]),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

### `lib/features/admin/ui/admin_branding_screen.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/shares_screen.dart`

**Imports pattern** (lines 1–8 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/branding_controller.dart';
```

**Form screen with FAB/save pattern** (lines 21–57 of analog):
```dart
class AdminBrandingScreen extends ConsumerWidget {
  const AdminBrandingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final state = ref.watch(brandingControllerProvider);
    final notifier = ref.read(brandingControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminBrandingTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: state.isSaving ? null : () => _save(ref),
        tooltip: l10n.adminBrandingSave,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        child: state.isSaving
            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : const Icon(Icons.save_outlined),
      ),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.settings.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
                data: (settings) => _buildForm(context, settings),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

### `lib/features/admin/ui/widgets/subscription_tier_card.dart` (component, request-response)

**Analog:** `lib/features/admin/ui/widgets/user_list_tile.dart`

**Imports pattern** (lines 1–8 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/subscription_tiers_controller.dart';
import '../../models/admin_subscription_models.dart';
```

**Widget + PopupMenuButton pattern** (lines 9–57 of analog):
```dart
class SubscriptionTierCard extends ConsumerWidget {
  const SubscriptionTierCard({super.key, required this.tier});

  final AdminSubscriptionTier tier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: colorScheme.primaryContainer,
        child: const Icon(Icons.subscriptions_outlined),
      ),
      title: Text(tier.name, style: theme.textTheme.bodyLarge),
      subtitle: Text(
        // price/description
        style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
      ),
      trailing: PopupMenuButton<String>(
        icon: const Icon(Icons.more_vert),
        onSelected: (value) => _onAction(context, ref, l10n, hoomiColors, colorScheme, value),
        itemBuilder: (_) => _buildItems(l10n, hoomiColors, colorScheme),
      ),
    );
  }
}
```

**Confirm dialog pattern** (lines 168–194 of analog):
```dart
Future<bool?> _showConfirmDialog(
  BuildContext context,
  AppLocalizations l10n,
  HoomiColors? hoomiColors,
  ColorScheme colorScheme,
  {required String title, required String body, required String confirmLabel}
) {
  final dangerColor = hoomiColors?.danger ?? colorScheme.error;
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: FilledButton.styleFrom(backgroundColor: dangerColor),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
}
```

---

### `lib/features/admin/ui/widgets/collection_list_tile.dart` (component, request-response)

**Analog:** `lib/features/admin/ui/widgets/unblock_request_card.dart`

**Imports pattern** (lines 1–9 of analog):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/collections_controller.dart';
import '../../models/admin_subscription_models.dart';
```

**HoomiCard + action row pattern** (lines 10–92 of analog):
```dart
class CollectionListTile extends ConsumerWidget {
  const CollectionListTile({super.key, required this.collection});

  final AdminCollection collection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(collectionsControllerProvider);
    final notifier = ref.read(collectionsControllerProvider.notifier);
    final isActing = state.actionCollectionId == collection.id;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header row
          Row(children: [
            CircleAvatar(radius: 18, child: const Icon(Icons.folder_outlined)),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(collection.name, style: theme.textTheme.titleMedium)),
          ]),
          const SizedBox(height: HoomiSpacing.md),
          // action row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isActing)
                const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
              else
                TextButton.icon(
                  onPressed: () => notifier.deleteCollection(collection.id),
                  icon: const Icon(Icons.delete_outline),
                  label: Text(l10n.adminDelete),
                  style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
```

---

### `lib/core/routing/app_router.dart` (modified — 3 new admin routes)

**Analog:** itself — lines 343–359 (ShellRoute block) and lines 408–411 (AppRoutes constants)

**ShellRoute addition pattern** (lines 343–359):
```dart
ShellRoute(
  builder: (context, state, child) => AdminShell(child: child),
  routes: [
    GoRoute(path: AppRoutes.admin,          builder: (_, __) => const AdminUsersScreen()),
    GoRoute(path: AppRoutes.adminUsers,     builder: (_, __) => const AdminUsersScreen()),
    GoRoute(path: AppRoutes.adminUnblockRequests, builder: (_, __) => const AdminUnblockScreen()),
    // ADD:
    GoRoute(path: AppRoutes.adminSubscriptions,  builder: (_, __) => const AdminSubscriptionsScreen()),
    GoRoute(path: AppRoutes.adminCollections,    builder: (_, __) => const AdminCollectionsScreen()),
    GoRoute(path: AppRoutes.adminBranding,       builder: (_, __) => const AdminBrandingScreen()),
  ],
),
```

**AppRoutes constants addition pattern** (lines 408–411):
```dart
static const adminSubscriptions = '/admin/subscriptions';
static const adminCollections   = '/admin/collections';
static const adminBranding      = '/admin/branding';
```

**`_protectedPaths` set** — add the 3 new constants to the existing `const _protectedPaths = <String>{...}` set (lines 429–461). The `path.startsWith('${AppRoutes.admin}/')` catch-all at line 483 already covers them, but explicit listing matches existing style.

**Import additions** — add 3 new screen imports at the top of the file following the existing admin import block (lines 5–7):
```dart
import '../../features/admin/ui/admin_subscriptions_screen.dart';
import '../../features/admin/ui/admin_collections_screen.dart';
import '../../features/admin/ui/admin_branding_screen.dart';
```

---

### `lib/features/admin/ui/admin_shell.dart` (modified — 5 destinations)

**Analog:** itself — full file (lines 1–93)

**Current selectedIndex logic** (lines 19–21):
```dart
final selectedIndex =
    currentRoute.startsWith(AppRoutes.adminUnblockRequests) ? 1 : 0;
```

**New 5-destination selectedIndex pattern:**
```dart
int get _selectedIndex {
  if (currentRoute.startsWith(AppRoutes.adminUnblockRequests)) return 1;
  if (currentRoute.startsWith(AppRoutes.adminSubscriptions))  return 2;
  if (currentRoute.startsWith(AppRoutes.adminCollections))    return 3;
  if (currentRoute.startsWith(AppRoutes.adminBranding))       return 4;
  return 0; // adminUsers default
}
```

**`onDestinationSelected` switch pattern** (lines 22–24 of analog):
```dart
void onDestinationSelected(int i) => context.go(switch (i) {
  1 => AppRoutes.adminUnblockRequests,
  2 => AppRoutes.adminSubscriptions,
  3 => AppRoutes.adminCollections,
  4 => AppRoutes.adminBranding,
  _ => AppRoutes.adminUsers,
});
```

**NavigationRailDestination addition pattern** (lines 26–37 of analog):
```dart
// Append to existing railDestinations list:
NavigationRailDestination(
  icon: const Icon(Icons.subscriptions_outlined),
  selectedIcon: const Icon(Icons.subscriptions),
  label: Text(l10n.adminSubscriptionsTitle),
),
NavigationRailDestination(
  icon: const Icon(Icons.folder_outlined),
  selectedIcon: const Icon(Icons.folder),
  label: Text(l10n.adminCollectionsTitle),
),
NavigationRailDestination(
  icon: const Icon(Icons.palette_outlined),
  selectedIcon: const Icon(Icons.palette),
  label: Text(l10n.adminBrandingTitle),
),
```

**Drawer ListTile addition pattern** (lines 39–58 of analog):
```dart
// Append to drawerItems list — same icon toggling pattern:
ListTile(
  leading: Icon(selectedIndex == 2 ? Icons.subscriptions : Icons.subscriptions_outlined),
  title: Text(l10n.adminSubscriptionsTitle),
  selected: selectedIndex == 2,
  onTap: () => context.go(AppRoutes.adminSubscriptions),
),
ListTile(
  leading: Icon(selectedIndex == 3 ? Icons.folder : Icons.folder_outlined),
  title: Text(l10n.adminCollectionsTitle),
  selected: selectedIndex == 3,
  onTap: () => context.go(AppRoutes.adminCollections),
),
ListTile(
  leading: Icon(selectedIndex == 4 ? Icons.palette : Icons.palette_outlined),
  title: Text(l10n.adminBrandingTitle),
  selected: selectedIndex == 4,
  onTap: () => context.go(AppRoutes.adminBranding),
),
```

**Responsive scaffold pattern** (lines 60–92 of analog) — unchanged structure, just the updated `selectedIndex`, `destinations`, and `drawerItems` lists flow in.

---

## Shared Patterns

### Error Banner
**Source:** `lib/features/auth/ui/auth_error_banner.dart`
**Apply to:** All screen files (admin_subscriptions_screen, admin_collections_screen, admin_branding_screen)
```dart
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

### AsyncValue.when() triple
**Source:** `lib/features/admin/ui/admin_unblock_screen.dart` lines 30–49
**Apply to:** All list screen bodies
```dart
state.requests.when(
  loading: () => const LoadingView(),
  error: (e, _) => ErrorView(message: l10n.adminXxxLoadError),
  data: (items) { ... },
)
```

### copyWith clear flags
**Source:** `lib/features/admin/controllers/unblock_requests_controller.dart` lines 22–37
**Apply to:** All new State classes
```dart
// clearXxx = false flag pattern for nullable fields:
actionId: clearActionId ? null : (actionId ?? this.actionId),
sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
```

### HoomiCard widget
**Source:** `lib/core/widgets/hoomi_card.dart`
**Apply to:** `collection_list_tile.dart` — use `HoomiCard` as root instead of bare `Card`

### EmptyStateView + ErrorView + LoadingView
**Source:** `lib/core/widgets/` directory
**Apply to:** All three new screens — use these core widgets consistently, not inline implementations

### RefreshIndicator wrapping
**Source:** `lib/features/admin/ui/admin_unblock_screen.dart` line 29
**Apply to:** `admin_collections_screen.dart` and `admin_branding_screen.dart`
```dart
RefreshIndicator(
  onRefresh: () async => notifier.load(),
  child: ...,
)
```

---

## No Analog Found

All 12 files have direct analogs. No files require fallback to RESEARCH.md patterns.

---

## Metadata

**Analog search scope:** `lib/features/admin/`, `lib/features/settings/ui/`, `lib/core/routing/`
**Files scanned:** 9 source files read directly
**Pattern extraction date:** 2026-05-17
