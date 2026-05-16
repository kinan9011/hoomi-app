# Phase 27: Admin Panel — Subscriptions, Collections, Branding — Research

**Researched:** 2026-05-17
**Domain:** Flutter admin panel extension — Riverpod StateNotifier, GoRouter ShellRoute, image_picker, DefaultTabController
**Confidence:** HIGH

---

## Summary

Phase 27 extends the existing AdminShell (2 destinations → 5) and AdminRepository with 13 new Dio methods. All patterns are already established in Phase 26 — no new libraries, no new paradigms. The work is pure extension of proven structures.

**One naming conflict requires attention:** `SubscriptionTier` already exists as an `enum` in `lib/features/payments/models/subscription_models.dart`. The new admin model must use a distinct name — `AdminSubscriptionTier` — to avoid a compile-time conflict.

**Primary recommendation:** Extend `admin_models.dart` with `AdminSubscriptionTier` (not `SubscriptionTier`), follow the `UsersController` pagination pattern exactly for `UserSubscriptionsController`, and use the `attachment_source_sheet.dart` `ImagePicker().pickImage(ImageSource.gallery)` call pattern for logo upload.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**AdminShell Navigation**
- Add 3 new `NavigationRailDestination` entries, total 5 destinations: Users (0), Unblock (1), Subscriptions (2), Collections (3), Branding (4).
- `selectedIndex` via `startsWith` chain — all 5 route prefixes.
- `onDestinationSelected` maps index → fixed `AppRoutes` list.
- No nested navigation — all 5 sections are siblings under `/admin` ShellRoute.
- New icons: `subscriptions`/`subscriptions_outlined`, `folder`/`folder_outlined`, `palette`/`palette_outlined`.

**Subscriptions Screen UX**
- `DefaultTabController(length: 2)` — Tiers tab and Users tab.
- Tiers: `ListView` + `FloatingActionButton` (add). `_TierDialog` is `AlertDialog` with `Form`. No swipe-to-dismiss.
- Users: `CheckboxListTile` + `DropdownButton` per row + `AnimatedContainer` bottom action bar for bulk assign. Pagination 20/page.
- `DropdownButton` uses `initialValue` not `value` (Flutter 3.41.5 quirk — confirmed in Phase 26 CONTEXT).

**Collections Screen UX**
- Load-all (no pagination). `RefreshIndicator` + `ListView`. Delete via trailing `IconButton` → `AlertDialog` confirm → optimistic remove + reload on error.

**Branding Screen UX**
- `SingleChildScrollView` `Form`. Save = `PUT /branding` then `POST /branding/logo` sequentially if new image picked. `image_picker` (not `file_picker`) for logo.
- Logo: `CircleAvatar(radius: 64)`. No unsaved-changes guard.

**Repository**
- Extend existing `AdminRepository` — do not create separate repos.
- 13 new methods (see Standard Stack section).

**Models**
- Append to existing `admin_models.dart` — no new file.

**Controllers**
- 4 new controller files in `lib/features/admin/controllers/`.
- `StateNotifierProvider` auto-calls `load()` on construction (`..load()`).

**Routing**
- 3 new `GoRoute` siblings inside existing `/admin` `ShellRoute`.
- New `AppRoutes` constants: `adminSubscriptions`, `adminCollections`, `adminBranding`.
- Add all 3 to `_protectedPaths`.

**l10n**
- ~25 new `admin*` keys in both `.arb` files.

**Test Strategy**
- Plan 27-00: RED stubs. Plans 27-01 through 27-08: incremental GREEN.

### Claude's Discretion

- Exact field names for `limits` (treat as `Map<String,dynamic>`, display as JSON string in form).
- Pagination page size for user subscriptions: 20.
- No Stripe link validation — plain URL string.
- Logo `CircleAvatar` radius: 64dp.
- `BrandingController.pickLogo()` uses `image_picker` `ImagePicker().pickImage(ImageSource.gallery)`.

### Deferred Ideas (OUT OF SCOPE)

- Stripe webhook configuration UI
- Branding preview (live app name/logo preview)
- Collection detail screen from admin
- Unsaved-changes guard on Branding form
- Subscription analytics/revenue charts
- Bulk delete for collections
</user_constraints>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Tier CRUD (add/edit/delete) | API/Backend | — | Server-authoritative; admin-only |
| User tier assignment | API/Backend | — | Affects billing; server-side enforced |
| Collections list/delete | API/Backend | — | Cross-user data; admin-only |
| Branding text save | API/Backend | — | `PUT /branding` |
| Logo pick | Client (image_picker) | — | File chosen locally before upload |
| Logo upload | API/Backend | — | `POST /branding/logo` multipart |
| Tab state (Tiers/Users) | Client UI | — | `DefaultTabController`, no server involvement |
| Bulk select state | Client UI | — | `selectedUserIds: Set<String>` in controller state |
| AdminShell navigation | Client UI | GoRouter | `selectedIndex` computed from `currentRoute` |

---

## Standard Stack

### Core (all already in pubspec.yaml — no new deps)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `flutter_riverpod` | ^2.6.1 | State management | Already used for all controllers in app |
| `go_router` | ^14.8.1 | Routing | ShellRoute already wraps `/admin` |
| `dio` | ^5.7.0 | HTTP | All repository calls use Dio |
| `freezed_annotation` | ^2.4.4 | Immutable models | All admin models use `@freezed` |
| `json_annotation` | ^4.9.0 | JSON ser/deser | All `@JsonSerializable` models |
| `image_picker` | ^1.1.2 | Logo file pick | Already in pubspec; used in `attachment_source_sheet.dart` and `floor_plan_screen.dart` |

**No new dependencies.** [VERIFIED: pubspec.yaml]

### New Files to Create

| File | Purpose |
|------|---------|
| `lib/features/admin/controllers/subscription_tiers_controller.dart` | Tiers CRUD state |
| `lib/features/admin/controllers/user_subscriptions_controller.dart` | User tier assignment + pagination |
| `lib/features/admin/controllers/collections_controller.dart` | Collections list + delete |
| `lib/features/admin/controllers/branding_controller.dart` | Branding load/save/logo |
| `lib/features/admin/ui/admin_subscriptions_screen.dart` | DefaultTabController + 2 tabs |
| `lib/features/admin/ui/admin_collections_screen.dart` | Collections ListView |
| `lib/features/admin/ui/admin_branding_screen.dart` | Branding Form |
| `lib/features/admin/ui/widgets/tier_list_tile.dart` | ListTile + PopupMenuButton |
| `lib/features/admin/ui/widgets/user_tier_list_tile.dart` | CheckboxListTile + DropdownButton |
| `lib/features/admin/ui/widgets/collection_list_tile.dart` | ListTile + delete IconButton |

### Files to Modify

| File | Change |
|------|--------|
| `lib/features/admin/models/admin_models.dart` | Append 7 new `@freezed` / `@JsonSerializable` classes |
| `lib/features/admin/data/admin_repository.dart` | Append 13 new methods |
| `lib/features/admin/ui/admin_shell.dart` | Extend from 2 → 5 destinations |
| `lib/core/routing/app_router.dart` | 3 new GoRoutes, 3 new AppRoutes constants, 3 new _protectedPaths |
| `lib/l10n/app_en.arb` + `app_ar.arb` | ~25 new `admin*` keys |

---

## Architecture Patterns

### Pattern 1: AdminShell selectedIndex Extension

Current code (line 20 of `admin_shell.dart`):
```dart
final selectedIndex =
    currentRoute.startsWith(AppRoutes.adminUnblockRequests) ? 1 : 0;
```

Replace with nested ternary chain (from UI-SPEC):
```dart
final selectedIndex = currentRoute.startsWith(AppRoutes.adminUnblockRequests)
    ? 1
    : currentRoute.startsWith(AppRoutes.adminSubscriptions)
        ? 2
        : currentRoute.startsWith(AppRoutes.adminCollections)
            ? 3
            : currentRoute.startsWith(AppRoutes.adminBranding)
                ? 4
                : 0;
```

`onDestinationSelected` — replace the inline `i == 0 ? ... : ...` with:
```dart
void onDestinationSelected(int i) => context.go(
  const [
    AppRoutes.adminUsers,
    AppRoutes.adminUnblockRequests,
    AppRoutes.adminSubscriptions,
    AppRoutes.adminCollections,
    AppRoutes.adminBranding,
  ][i],
);
```

[VERIFIED: admin_shell.dart lines 20-23]

### Pattern 2: StateNotifier Controller (established — copy exactly)

From `users_controller.dart`:
```dart
class UsersState {
  const UsersState({...});
  const UsersState.initial() : users = const AsyncLoading(), ...;

  UsersState copyWith({
    ...,
    bool clearActionUserId = false,
    bool clearSectionError = false,
  }) { ... }
}

final usersControllerProvider =
    StateNotifierProvider<UsersController, UsersState>((ref) {
  return UsersController(ref.read(adminRepositoryProvider))..load();
});
```

Key details:
- `..load()` cascade on construction — auto-loads. [VERIFIED: users_controller.dart line 60-63]
- `clearSectionError: false` boolean in `copyWith` — not nullable clear pattern.
- `ref.read(adminRepositoryProvider)` — never `ref.watch` inside controllers.
- `sectionError: error.toString()` — caught exceptions stringified directly.

### Pattern 3: Paginated Controller (UserSubscriptionsController model)

`UserSubscriptionsController` mirrors `UsersController` pagination exactly:

```dart
class UserSubscriptionsState {
  final AsyncValue<List<UserSubscription>> users;
  final List<AdminSubscriptionTier> tiers;   // preloaded for DropdownButton
  final Set<String> selectedUserIds;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? sectionError;
  final bool isSubmitting;  // for bulk assign Apply button
}
```

`loadMore()` appends: `AsyncData([...existing, ...newPage])`. [VERIFIED: users_controller.dart pattern]

### Pattern 4: image_picker Usage

From `attachment_source_sheet.dart` (lines 60-74):
```dart
import 'package:image_picker/image_picker.dart';

final picker = ImagePicker();
final file = await picker.pickImage(source: ImageSource.gallery);
if (file == null) return;  // user cancelled
// file.path is the local file path
```

For `BrandingController.pickLogo()`:
```dart
Future<void> pickLogo() async {
  final picker = ImagePicker();
  final file = await picker.pickImage(source: ImageSource.gallery);
  if (file == null) return;
  state = state.copyWith(pendingLogoPath: file.path);
}
```

For `uploadLogo()` via Dio multipart — same pattern as Phase 7 item photo upload:
```dart
Future<void> uploadLogo(String filePath) async {
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(filePath),
  });
  await _dio.post<void>('/api/v1/branding/logo', data: formData);
}
```
[VERIFIED: image_picker usage in attachment_source_sheet.dart lines 4, 60-73]

### Pattern 5: GoRoute Extension in ShellRoute

Current `/admin` ShellRoute in `app_router.dart` (lines 343-359):
```dart
ShellRoute(
  builder: (context, state, child) => AdminShell(child: child),
  routes: [
    GoRoute(path: AppRoutes.admin, builder: ...),
    GoRoute(path: AppRoutes.adminUsers, builder: ...),
    GoRoute(path: AppRoutes.adminUnblockRequests, builder: ...),
    // ADD HERE:
    GoRoute(path: AppRoutes.adminSubscriptions, builder: ... AdminSubscriptionsScreen()),
    GoRoute(path: AppRoutes.adminCollections,   builder: ... AdminCollectionsScreen()),
    GoRoute(path: AppRoutes.adminBranding,      builder: ... AdminBrandingScreen()),
  ],
),
```

New `AppRoutes` constants (add after `adminUnblockRequests` line 411):
```dart
static const adminSubscriptions = '/admin/subscriptions';
static const adminCollections   = '/admin/collections';
static const adminBranding      = '/admin/branding';
```

Add to `_protectedPaths` set (already covered by `path.startsWith('${AppRoutes.admin}/')` on line 483, but explicit membership is the established pattern — add all 3). [VERIFIED: app_router.dart lines 343-359, 408-411, 429-461]

### Pattern 6: DefaultTabController with Conditional FAB

```dart
class AdminSubscriptionsScreen extends ConsumerStatefulWidget { ... }

class _AdminSubscriptionsScreenState extends ConsumerState<AdminSubscriptionsScreen> {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() => setState(() {}));  // rebuild for FAB visibility
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminSubscriptionsTitle),
        bottom: TabBar(controller: _tabController, tabs: [...]),
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton(onPressed: _openAddTierDialog, child: const Icon(Icons.add))
          : null,
      body: TabBarView(controller: _tabController, children: [_TiersTab(), _UsersTab()]),
    );
  }
}
```

Note: `ConsumerStatefulWidget` needed (not `ConsumerWidget`) because `TabController` requires `TickerProviderStateMixin`. [ASSUMED — standard Flutter pattern, but verify with flutter analyze]

### Pattern 7: Per-Row In-Flight Indicator (CollectionsController)

```dart
class CollectionsState {
  final AsyncValue<List<AdminCollection>> collections;
  final String? deletingId;   // which row shows spinner
  final String? sectionError;
}
```

In `CollectionListTile`:
```dart
trailing: state.deletingId == collection.id
    ? const SizedBox(width: 20, height: 20,
        child: CircularProgressIndicator(strokeWidth: 2))
    : IconButton(
        icon: const Icon(Icons.delete_outline),
        color: colorScheme.error,
        onPressed: () => _confirmDelete(context),
      ),
```

[VERIFIED: Pattern established via `actionUserId` in UsersController]

### Pattern 8: _TierDialog with StatefulBuilder

Inline dialog form without extracting to separate file — use `StatefulBuilder` to manage local `FormKey` and loading state, or extract `_TierDialog` as a `StatefulWidget`. The `InvitesScreen` uses `showDialog + StatefulBuilder` pattern. [VERIFIED: invites_screen.dart referenced in CONTEXT.md]

### Pattern 9: admin_models.dart Model Anatomy

Existing models use `@freezed` + `@JsonSerializable`. New admin models follow same pattern:
```dart
@freezed
class AdminSubscriptionTier with _$AdminSubscriptionTier {
  const factory AdminSubscriptionTier({
    required String id,
    required String name,
    @Default({}) Map<String, dynamic> limits,
    required double price,
    String? stripeLink,
  }) = _AdminSubscriptionTier;

  factory AdminSubscriptionTier.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierFromJson(json);
}
```

[VERIFIED: admin_models.dart lines 8-51]

### Anti-Patterns to Avoid

- **Using `SubscriptionTier` as class name:** Conflicts with existing `enum SubscriptionTier` in `lib/features/payments/models/subscription_models.dart`. Must use `AdminSubscriptionTier`. [VERIFIED: subscription_models.dart line 8]
- **`DropdownButton` with `value:`:** Use `initialValue:` — Flutter 3.41.5 quirk confirmed in Phase 26. [CITED: 27-CONTEXT.md]
- **`ref.watch` in controllers:** All controllers use `ref.read` — no reactive subscriptions. [VERIFIED: users_controller.dart]
- **Separate repo for branding:** Branding endpoints go in `AdminRepository` — established single-repo decision. [CITED: 27-CONTEXT.md]
- **`commonCancel` l10n key:** Does not exist — use `cancel`. [CITED: 27-CONTEXT.md]
- **`swipe-to-dismiss` on any list:** Admin panel is desktop-primary — no swipe gestures. [CITED: 27-UI-SPEC.md]

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| File picking for logo | Custom file browser | `ImagePicker().pickImage(ImageSource.gallery)` | Already used for photos; handles permissions, camera roll |
| HTTP multipart upload | Manual boundary encoding | `FormData.fromMap({'file': await MultipartFile.fromFile(path)})` | Dio handles multipart natively |
| Tab state management | Custom `ValueNotifier` | `TabController` (via `TickerProviderStateMixin`) | Flutter built-in, integrates with `TabBar` |
| JSON display for limits | Custom serializer | `jsonEncode(limits)` / `jsonDecode(text)` from `dart:convert` | Standard library |
| Optimistic list update | Re-fetch on every mutation | Remove from `AsyncData` list, reload on error | Established Phase 26 pattern for delete |

---

## Critical Name Conflict

**`SubscriptionTier` is taken.**

`lib/features/payments/models/subscription_models.dart` line 8:
```dart
enum SubscriptionTier { free, premium, selfHost }
```

The admin model that represents a server-defined subscription tier MUST be named differently. CONTEXT.md calls it `SubscriptionTier` but that will break the build.

**Resolution:** Use `AdminSubscriptionTier` throughout:
- Model class: `AdminSubscriptionTier`
- Input class: `AdminSubscriptionTierInput`
- State field: `tiers: List<AdminSubscriptionTier>`
- All controller, UI, and repository references: `AdminSubscriptionTier`

[VERIFIED: subscription_models.dart line 8 — enum SubscriptionTier exists in payments feature]

---

## Repository Method Signatures (exact, for implementation)

All appended to `AdminRepository` after line 97 (before `_guard`):

```dart
// --- Subscription Tiers ---
Future<List<AdminSubscriptionTier>> fetchTiers() async { ... }
Future<AdminSubscriptionTier> createTier(AdminSubscriptionTierInput input) async { ... }
Future<AdminSubscriptionTier> updateTier(String id, AdminSubscriptionTierInput input) async { ... }
Future<void> deleteTier(String id) async { ... }

// --- User Subscriptions ---
Future<PaginatedUserSubscriptions> fetchUserSubscriptions({int page = 1, int pageSize = 20}) async { ... }
Future<void> assignUserTier(String userId, String tierId) async { ... }
Future<void> bulkAssignTier(List<String> userIds, String tierId) async { ... }

// --- Collections ---
Future<List<AdminCollection>> fetchCollections() async { ... }
Future<void> deleteCollection(String collectionId) async { ... }

// --- Branding ---
Future<BrandingSettings> fetchBranding() async { ... }
Future<void> saveBranding(BrandingInput input) async { ... }
Future<void> uploadLogo(String filePath) async { ... }
Future<void> deleteLogo() async { ... }
```

API endpoints:
- `GET/POST /api/v1/admin/subscription/tiers`
- `PUT/DELETE /api/v1/admin/subscription/tiers/{id}`
- `GET /api/v1/admin/subscription/users`
- `PUT /api/v1/admin/subscription/users/{userId}`
- `POST /api/v1/admin/subscription/users/bulk`
- `GET/DELETE /api/v1/admin/collections/{id}`
- `GET/PUT /api/v1/branding`
- `POST/DELETE /api/v1/branding/logo`

[ASSUMED — endpoint paths follow REST conventions; verify against actual API spec if available]

---

## Common Pitfalls

### Pitfall 1: SubscriptionTier Name Collision
**What goes wrong:** Build fails with "SubscriptionTier is already defined" or wrong type used.
**Why it happens:** `payments/models/subscription_models.dart` exports `enum SubscriptionTier`. If admin model uses same name and both are imported in a file, compile error.
**How to avoid:** Name admin model `AdminSubscriptionTier` from the start. Grep for `SubscriptionTier` after writing to verify no ambiguity.
**Warning signs:** `dart analyze` reports "The name 'SubscriptionTier' is defined in the libraries..."

### Pitfall 2: TabController Requires TickerProvider
**What goes wrong:** `TabController` created in `ConsumerWidget.build()` — crashes or leaks.
**Why it happens:** `TabController` requires `vsync: this` from a `TickerProviderStateMixin`. `ConsumerWidget` does not have this.
**How to avoid:** `AdminSubscriptionsScreen` must be `ConsumerStatefulWidget` with `TickerProviderStateMixin`. Create `TabController` in `initState()`, dispose in `dispose()`.
**Warning signs:** "No TickerProvider" exception at runtime.

### Pitfall 3: FAB Visibility After Tab Switch
**What goes wrong:** FAB stays visible on Users tab, or doesn't appear on first render.
**Why it happens:** `TabController.addListener` only fires on change, not on initial build. FAB visibility tied to `_tabController.index`.
**How to avoid:** Add listener in `initState()` that calls `setState(() {})`. FAB condition: `_tabController.index == 0 ? FloatingActionButton(...) : null`.

### Pitfall 4: DropdownButton value vs initialValue
**What goes wrong:** `DropdownButton` with `value:` throws "value X not found in items" on first render.
**Why it happens:** Flutter 3.41.5 bug/quirk — use `initialValue` for `DropdownButtonFormField`, or set `value` only when guaranteed to exist in items list.
**How to avoid:** For `UserTierListTile` dropdown: use `DropdownButton` with `value: currentTierId` only after tiers are loaded. Guard with null check.
**Warning signs:** Red screen "There should be exactly one item with DropdownButton's value."

### Pitfall 5: _protectedPaths — New Routes Already Covered
**What goes wrong:** Adding new admin routes to `_protectedPaths` set explicitly is redundant — `_isProtectedPath` (line 483) already covers `path.startsWith('${AppRoutes.admin}/')`.
**Why it happens:** The `_isProtectedPath` function has a `startsWith` catch-all for `/admin/` paths.
**How to avoid:** Still add explicit entries to match the established pattern (all other admin routes are in the set). No functional harm; it's defensive.

### Pitfall 6: limits JSON field serialization
**What goes wrong:** `Map<String, dynamic>` with nested types fails `json_serializable` if it contains non-primitive values.
**Why it happens:** `json_serializable` cannot deeply serialize arbitrary maps without explicit converter.
**How to avoid:** Keep `limits` as `@Default({}) Map<String, dynamic> limits` — `@freezed` generates correct code for `Map<String, dynamic>`. In the form, convert: `jsonEncode(tier.limits)` for display, `jsonDecode(text) as Map<String, dynamic>` for save. Wrap in try/catch for malformed JSON.

### Pitfall 7: Logo Upload — Sequential Save Order
**What goes wrong:** Logo upload attempted before `PUT /branding` saves the rest of the form. If `POST /branding/logo` runs first and then `PUT /branding` fails, logo is orphaned.
**Why it happens:** Natural instinct to upload file first.
**How to avoid:** Always: `PUT /branding` text fields → if `pendingLogoPath != null` then `POST /branding/logo`. Both in same `save()` method.

---

## Code Examples

### AdminRepository — fetchTiers()
```dart
Future<List<AdminSubscriptionTier>> fetchTiers() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/admin/subscription/tiers'),
  );
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(AdminSubscriptionTier.fromJson).toList();
}
```
Pattern matches `fetchUnblockRequests()` dual-shape handling. [VERIFIED: admin_repository.dart lines 69-79]

### AdminRepository — uploadLogo()
```dart
Future<void> uploadLogo(String filePath) async {
  await _guard(
    () => _dio.post<void>(
      '/api/v1/branding/logo',
      data: FormData.fromMap({'file': await MultipartFile.fromFile(filePath)}),
    ),
  );
}
```

### BrandingController — save()
```dart
Future<void> save(BrandingInput input) async {
  state = state.copyWith(isSubmitting: true, clearSectionError: true);
  try {
    await _repository.saveBranding(input);
    if (state.pendingLogoPath != null) {
      await _repository.uploadLogo(state.pendingLogoPath!);
    }
    await load();
    state = state.copyWith(isSubmitting: false);
  } catch (error) {
    state = state.copyWith(isSubmitting: false, sectionError: error.toString());
  }
}
```

### CollectionsController — deleteCollection()
```dart
Future<void> deleteCollection(String id) async {
  state = state.copyWith(deletingId: id, clearSectionError: true);
  try {
    await _repository.deleteCollection(id);
    final current = state.collections;
    if (current is AsyncData<List<AdminCollection>>) {
      state = state.copyWith(
        collections: AsyncData(current.value.where((c) => c.id != id).toList()),
        clearDeletingId: true,
      );
    }
  } catch (error) {
    state = state.copyWith(sectionError: error.toString(), clearDeletingId: true);
    await load();  // reload on error — optimistic remove reverted
  }
}
```

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail ^1.0.5 |
| Config file | none (standard flutter test) |
| Quick run | `flutter test test/features/admin/` |
| Full suite | `flutter test` |

### Phase 27 Test Map

| Plan | Controller/Widget | Test Type | Key Behaviors |
|------|------------------|-----------|---------------|
| 27-00 | All new files (stubs) | RED baseline | All tests fail, files exist |
| 27-01 | `admin_models.dart` | unit | fromJson/toJson round-trip for all 7 new models |
| 27-03 | `AdminRepository` | unit (MockDio) | One test per new method — 13 tests |
| 27-04 | `SubscriptionTiersController` | unit | load, createTier, updateTier, deleteTier |
| 27-04 | `UserSubscriptionsController` | unit | load, loadMore, assignTier, bulkAssign, toggleSelect, clearSelection |
| 27-05 | `CollectionsController` | unit | load, deleteCollection (optimistic + error reload) |
| 27-05 | `BrandingController` | unit | load, save (text only), save (with logo), pickLogo, deleteLogo |
| 27-06 | `AdminShell` | widget | 5 destinations render, selectedIndex matches route |
| 27-07 | `AdminSubscriptionsScreen` | widget | TabBar renders 2 tabs, FAB on tab 0 only, dialog opens |
| 27-08 | `AdminCollectionsScreen` | widget | list renders, delete confirm dialog, spinner on deletingId |
| 27-08 | `AdminBrandingScreen` | widget | form renders, logo placeholder shown, save button |

### Wave 0 Gaps
- `test/features/admin/subscription_tiers_controller_test.dart` — does not exist yet
- `test/features/admin/user_subscriptions_controller_test.dart` — does not exist yet
- `test/features/admin/collections_controller_test.dart` — does not exist yet
- `test/features/admin/branding_controller_test.dart` — does not exist yet
- `test/features/admin/admin_repository_phase27_test.dart` — does not exist yet (extend or add new file)

---

## Environment Availability

Phase 27 is code/config-only extension — no new external dependencies. `image_picker` already in pubspec and functional. Step 2.6 SKIPPED for new dependencies.

Build runner required after adding new `@freezed` models:
```bash
dart run build_runner build --delete-conflicting-outputs
```
[VERIFIED: already in use for admin_models.dart]

---

## Security Domain

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V4 Access Control | yes | `isSuperuser` check already in router redirect (line 80-83 app_router.dart) — all `/admin` routes already guarded |
| V5 Input Validation | yes | Form validators on tier name (required), price (numeric), limits (valid JSON) |
| V6 Cryptography | no | No crypto in this phase |

Superuser guard is **router-level** (already implemented in Phase 26 — `auth.user?.isSuperuser != true → redirect to dashboard`). No additional guard needed in Phase 27 screens. [VERIFIED: app_router.dart lines 80-83]

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | API endpoints follow pattern `/api/v1/admin/subscription/tiers`, `/api/v1/admin/subscription/users`, `/api/v1/admin/collections`, `/api/v1/branding` | Repository Methods | Wrong paths → 404 at runtime; verify against API docs |
| A2 | `POST /api/v1/admin/subscription/users/bulk` accepts `{userIds: [...], tierId: "..."}` body | Repository Methods | Wrong body shape → 422; verify against API spec |
| A3 | `PUT /api/v1/admin/subscription/users/{userId}` accepts `{tierId: "..."}` body | Repository Methods | Same risk |
| A4 | `POST /api/v1/branding/logo` accepts multipart `file` field | Repository Methods | Field name mismatch → 400; check API spec |
| A5 | `DefaultTabController` with `ConsumerStatefulWidget` + `TickerProviderStateMixin` compiles without issue | Architecture | Standard Flutter pattern — LOW risk |
| A6 | `BrandingSettings.logoUrl` is a direct image URL accessible without auth headers (for `Image.network`) | Branding Screen | If auth-gated URL → `Image.network` won't load; may need `cached_network_image` with headers |

---

## Open Questions

1. **API spec for subscription/branding endpoints**
   - What we know: ROADMAP lists `GET/POST/PUT/DELETE /admin/subscription/tiers`, `GET/PUT /admin/subscription/users`, `GET/DELETE /admin/collections`, `PUT /branding`, `POST/DELETE /branding/logo`
   - What's unclear: Exact request body field names, response envelope shape (`items` vs flat array), bulk assign endpoint path
   - Recommendation: Use same dual-shape handling as `fetchUnblockRequests()` for list endpoints; adjust if 4xx responses appear

2. **Logo URL auth requirement**
   - What we know: `BrandingSettings.logoUrl` will be shown via `Image.network(logoUrl)`
   - What's unclear: Whether the URL requires auth headers
   - Recommendation: Start with `Image.network`; if broken, switch to `cached_network_image` with `httpHeaders: {'Authorization': token}`

---

## Sources

### Primary (HIGH confidence)
- `lib/features/admin/data/admin_repository.dart` — `_guard()` pattern, existing Dio methods
- `lib/features/admin/ui/admin_shell.dart` — current 2-destination NavigationRail structure
- `lib/features/admin/models/admin_models.dart` — `@freezed` + `@JsonSerializable` pattern
- `lib/features/admin/controllers/users_controller.dart` — StateNotifier pagination pattern
- `lib/core/routing/app_router.dart` — ShellRoute structure, AppRoutes, _protectedPaths
- `lib/features/payments/models/subscription_models.dart` — `enum SubscriptionTier` conflict confirmed
- `lib/features/items/ui/widgets/attachment_source_sheet.dart` — `ImagePicker().pickImage()` pattern
- `lib/features/settings/controllers/members_controller.dart` — StateNotifier controller pattern
- `pubspec.yaml` — dependency versions confirmed

### Secondary (MEDIUM confidence)
- `27-CONTEXT.md` — locked decisions, discretion areas
- `27-UI-SPEC.md` — visual/interaction contract
- `lib/features/settings/models/settings_models.dart` — `@freezed` model examples with `@Default`

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all deps verified in pubspec.yaml; no new packages
- Architecture patterns: HIGH — all verified from existing Phase 26 code
- Name conflict: HIGH — enum SubscriptionTier confirmed in payments/models
- API endpoint paths: LOW — assumed from ROADMAP description; not verified against server spec
- image_picker usage: HIGH — verified from attachment_source_sheet.dart

**Research date:** 2026-05-17
**Valid until:** 2026-06-17 (stable patterns — Flutter/Riverpod versions locked)
