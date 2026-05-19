# Phase 27: Admin Panel — Subscriptions, Collections, Branding — Context

**Gathered:** 2026-05-17
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 27 adds three new sections to the existing AdminShell (built in Phase 26):
1. **Subscriptions** — full CRUD for tiers + user tier assignment
2. **Collections** — list + delete only (no create/edit)
3. **Branding** — form (app name, support links) + logo upload/delete

Deliverables: 3 new GoRoutes, 3 new admin screens, 3 new controller pairs, new models, extended AdminRepository, updated AdminShell (5 destinations), l10n keys, and tests.

Phase 27 does NOT: implement payment processing, collection switching (Phase 30), or any end-user branding preview UI.

</domain>

<decisions>
## Implementation Decisions

### AdminShell Navigation

- Add 3 new `NavigationRailDestination` entries in AdminShell bringing total destinations to 5: Users (0), Unblock (1), Subscriptions (2), Collections (3), Branding (4).
- `selectedIndex` computed by matching `currentRoute` prefix against all 5 route constants — same `startsWith` pattern already used for destinations 0 and 1.
- `onDestinationSelected` maps index → `AppRoutes` constant via a fixed list, same inline switch already in AdminShell.
- No nested navigation within admin — all 5 sections are siblings under the existing `/admin` ShellRoute. Rationale: Phase 26 established flat sibling GoRoutes; nested ShellRoutes add complexity with no benefit at 5 destinations.
- New icons: `subscriptions` / `subscriptions_outlined`, `folder_outlined` / `folder`, `palette_outlined` / `palette`.

### Subscriptions Screen UX

- `AdminSubscriptionsScreen` hosts a `DefaultTabController` with 2 tabs: **Tiers** and **Users**. Rationale: both sub-features share the same route (`/admin/subscriptions`) and are logically coupled; a tab bar avoids adding 2 more destinations to an already-growing rail.
- **Tiers tab**: `ListView` of `TierListTile` rows + floating `FloatingActionButton` (add icon). Tap row → opens `_TierDialog` (add/edit mode). Long-press or trailing `PopupMenuButton` → Delete (with `AlertDialog` confirm). No swipe-to-dismiss (admin panel is desktop-primary).
- `_TierDialog` is an `AlertDialog` with a `Form` containing: name (`TextFormField`), limits JSON hint (`TextFormField`), price (`TextFormField`, numeric keyboard), Stripe link (`TextFormField`, URL keyboard). Edit mode pre-fills from existing tier.
- **Users tab**: `ListView` of `UserTierListTile` rows (user email + current tier name + trailing `DropdownButton<String>` for tier selection). No FAB. Bulk assign: `Checkbox` multi-select + bottom action bar with "Assign tier" `DropdownButton` + Apply button — shown only when 1+ rows are checked.
- Tier list loaded once on tab init; user-tier list paginated (20/page, load-more scroll) matching Phase 26 `UsersController` pagination pattern.

### Collections Screen UX

- `AdminCollectionsScreen`: `RefreshIndicator` wrapping `ListView` of `CollectionListTile` rows (name, owner email, item count, created date). No FAB (collections are created by users, not admin).
- Delete: trailing `IconButton(Icons.delete_outline)` → `AlertDialog` confirm → `DELETE /admin/collections/{id}` → optimistic remove from list state + reload on error.
- No pagination in MVP — load-all (collections list is bounded; same "load-all" decision as UnblockRequests in Phase 26).
- `EmptyStateView` + `AuthErrorBanner` same as other admin screens.

### Branding Screen UX

- `AdminBrandingScreen`: single-scroll `Form` with sections:
  - **App name**: `TextFormField`
  - **Support links**: 2 `TextFormField`s (support URL, privacy URL) — expandable to more in future
  - **Logo**: current logo shown in `CircleAvatar` (or placeholder icon if none); `OutlinedButton` "Upload logo" → `image_picker` `ImageSource.gallery`; `TextButton` "Delete logo" (shown only when logo exists)
- Save: single `FilledButton` "Save changes" at bottom triggers `PUT /branding` (all text fields) then `POST /branding/logo` if a new image was picked, sequentially.
- Logo upload uses `MultipartFile.fromFile` via Dio (same `image_picker` + `file_picker` already in `pubspec.yaml`).
- No unsaved-changes guard in this phase (keep simple).
- `sectionError` banner at top, same pattern as other admin screens.

### Repository

- **Extend existing `AdminRepository`** — do not create separate repos. Rationale: all endpoints are under `/api/v1/admin/*` or `/api/v1/branding`; a single repo already has `_guard()` and Dio injection; splitting adds boilerplate with no isolation benefit at this scale.
- New methods added to `AdminRepository`:
  - `fetchTiers()` → `List<SubscriptionTier>`
  - `createTier(SubscriptionTierInput)` → `SubscriptionTier`
  - `updateTier(String id, SubscriptionTierInput)` → `SubscriptionTier`
  - `deleteTier(String id)` → `void`
  - `fetchUserSubscriptions({int page, int pageSize})` → `PaginatedUserSubscriptions`
  - `assignUserTier(String userId, String tierId)` → `void`
  - `bulkAssignTier(List<String> userIds, String tierId)` → `void`
  - `fetchCollections()` → `List<AdminCollection>`
  - `deleteCollection(String collectionId)` → `void`
  - `fetchBranding()` → `BrandingSettings`
  - `saveBranding(BrandingInput)` → `void`
  - `uploadLogo(String filePath)` → `void`
  - `deleteLogo()` → `void`

### Models

- New `@JsonSerializable` classes in `lib/features/admin/models/admin_models.dart` (same file, extend existing):
  - `SubscriptionTier`: `id`, `name`, `limits` (Map<String,dynamic>), `price` (double), `stripeLink` (String?)
  - `SubscriptionTierInput`: `name`, `limits`, `price`, `stripeLink` (for POST/PUT body)
  - `UserSubscription`: `userId`, `userEmail`, `tierId`, `tierName`
  - `PaginatedUserSubscriptions`: `items` (List<UserSubscription>), `total`, `page`, `pageSize`
  - `AdminCollection`: `id`, `name`, `ownerEmail`, `itemCount` (int), `createdAt` (DateTime)
  - `BrandingSettings`: `appName`, `supportUrl`, `privacyUrl`, `logoUrl` (String?)
  - `BrandingInput`: `appName`, `supportUrl`, `privacyUrl`

### Controllers

- `SubscriptionTiersController extends StateNotifier<SubscriptionTiersState>` — `tiers: AsyncValue<List<SubscriptionTier>>`, `sectionError: String?`, `isSubmitting: bool`. Methods: `load()`, `createTier(...)`, `updateTier(...)`, `deleteTier(...)`.
- `UserSubscriptionsController extends StateNotifier<UserSubscriptionsState>` — `users: AsyncValue<List<UserSubscription>>`, `tiers: List<SubscriptionTier>`, `selectedUserIds: Set<String>`, `currentPage`, `hasMore`, `isLoadingMore`, `sectionError`. Methods: `load()`, `loadMore()`, `assignTier(userId, tierId)`, `bulkAssign(userIds, tierId)`, `toggleSelect(userId)`, `clearSelection()`.
- `CollectionsController extends StateNotifier<CollectionsState>` — `collections: AsyncValue<List<AdminCollection>>`, `sectionError: String?`. Methods: `load()`, `deleteCollection(id)`.
- `BrandingController extends StateNotifier<BrandingState>` — `branding: AsyncValue<BrandingSettings>`, `sectionError: String?`, `isSubmitting: bool`, `pendingLogoPath: String?`. Methods: `load()`, `save(BrandingInput)`, `pickLogo()`, `uploadLogo()`, `deleteLogo()`.
- All controllers: `StateNotifierProvider` auto-calls `load()` on construction (same pattern as Phase 26).
- `load()` after each mutating action (full reload) — consistent with Phase 26 "safe for admin" decision.

### Routing

- 3 new `GoRoute` siblings inside the existing `/admin` `ShellRoute` in `app_router.dart`:
  ```
  GoRoute(path: AppRoutes.adminSubscriptions, builder: ... AdminSubscriptionsScreen)
  GoRoute(path: AppRoutes.adminCollections,   builder: ... AdminCollectionsScreen)
  GoRoute(path: AppRoutes.adminBranding,      builder: ... AdminBrandingScreen)
  ```
- New `AppRoutes` constants:
  ```dart
  static const adminSubscriptions = '/admin/subscriptions';
  static const adminCollections   = '/admin/collections';
  static const adminBranding      = '/admin/branding';
  ```
- Add all 3 to `_protectedPaths` set.
- Default `/admin` route continues to redirect to `adminUsers` (no change).

### l10n

- New keys in both `.arb` files (English + Arabic):
  - `adminSubscriptionsTitle`, `adminTiersTab`, `adminUsersTab`
  - `adminTierName`, `adminTierLimits`, `adminTierPrice`, `adminTierStripeLink`
  - `adminAddTier`, `adminEditTier`, `adminDeleteTier`, `adminDeleteTierConfirm`
  - `adminAssignTier`, `adminBulkAssign`, `adminApply`
  - `adminCollectionsTitle`, `adminDeleteCollection`, `adminDeleteCollectionConfirm`
  - `adminBrandingTitle`, `adminAppName`, `adminSupportUrl`, `adminPrivacyUrl`
  - `adminUploadLogo`, `adminDeleteLogo`, `adminSaveChanges`

### Test Strategy

- Same RED → GREEN pattern as Phase 26.
- Plan 27-00: RED baseline — stub all new files, tests fail.
- Plan 27-01: Models + `admin_models.dart` additions (unit tests: fromJson/toJson round-trip).
- Plan 27-02: l10n keys (no direct test — verified by build).
- Plan 27-03: AdminRepository new methods (unit tests with `MockDio`, one test per method).
- Plan 27-04: `SubscriptionTiersController` + `UserSubscriptionsController` (unit tests: load, CRUD, pagination, bulk).
- Plan 27-05: `CollectionsController` + `BrandingController` (unit tests: load, delete, save, logo flow).
- Plan 27-06: AdminShell update — 5 destinations, selectedIndex logic (widget test).
- Plan 27-07: `AdminSubscriptionsScreen` + tile widgets (widget test: tab render, dialog open/close).
- Plan 27-08: `AdminCollectionsScreen` + `AdminBrandingScreen` (widget tests: list, delete confirm, form save).
- Each plan: Green-bar verification before next plan starts.

### Claude's Discretion

- Exact field names returned by server for `limits` (treat as `Map<String,dynamic>` — display as JSON string in form, parse on save).
- Pagination page size for user subscriptions (use 20, matching `UsersController`).
- Exact Stripe link validation (none in this phase — treat as plain URL string).
- Logo `CircleAvatar` size (use 64px radius).
- Whether `BrandingController.pickLogo()` uses `image_picker` `ImagePicker().pickImage()` or `file_picker` `FilePicker.platform.pickFiles()` — use `image_picker` (already used for profile photos elsewhere).

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets

- `AdminRepository` (`lib/features/admin/data/admin_repository.dart`) — `_guard()` wrapper, Dio injection, ready to extend.
- `admin_models.dart` — `@JsonSerializable` pattern established; extend same file.
- `AdminShell` (`lib/features/admin/ui/admin_shell.dart`) — `NavigationRail` + `Drawer` switcher; extend `railDestinations`, `drawerItems`, and `onDestinationSelected`.
- `AuthErrorBanner`, `EmptyStateView`, `HoomiCard` — reuse in all 3 new screens (same as Phase 26 screens).
- `image_picker: ^1.1.2` already in `pubspec.yaml` — no new dep for logo upload.
- `file_picker: ^8.0.3` also available if needed.
- `AlertDialog` + `StatefulBuilder` pattern for CRUD dialogs established in `invites_screen.dart`.
- `RefreshIndicator` + `ListView` + `EmptyStateView` + `AuthErrorBanner` — established screen scaffold.

### Established Patterns

- `StateNotifier<XState>` with `.initial()` const constructor, `copyWith`, `clearXxx` booleans.
- `sectionError: String?` + `clearSectionError: false` in every `copyWith`.
- `isSubmitting: bool` for async actions that block the form (add to tier + branding controllers).
- `actionId: String?` for in-flight per-row actions (add to `CollectionsController` as `deletingId`).
- `load()` full reload after every mutation — safe for admin, avoids stale.
- `StateNotifierProvider` auto-calls `load()` on construction via `..load()`.
- `ref.read(adminRepositoryProvider)` — no `ref.watch` in controllers.
- `_guard()` maps `DioException` → `AppException`, re-throws — callers catch and set `sectionError`.
- `@JsonSerializable()` + `fromJson`/`toJson` + `DateTime` via default ISO 8601 parsing.
- `DropdownButtonFormField` uses `initialValue` not `value` (Flutter 3.41.5 quirk, logged in Phase 26).
- `commonCancel` l10n key does not exist — use `cancel`.

### Integration Points

- `app_router.dart` — add 3 `GoRoute`s inside existing `/admin` `ShellRoute`; add 3 constants to `AppRoutes`; add 3 paths to `_protectedPaths`.
- `admin_shell.dart` — extend `railDestinations` list, `drawerItems` list, `selectedIndex` computation, `onDestinationSelected` mapping.
- `admin_models.dart` — append new `@JsonSerializable` classes (no new file).
- `admin_repository.dart` — append new methods (no new file).
- `lib/features/admin/controllers/` — 4 new controller files.
- `lib/features/admin/ui/` — 3 new screen files + `widgets/` subtiles.
- `app_localizations_en.arb` + `app_localizations_ar.arb` — new `admin*` keys.
- `lib/features/admin/ui/admin_shell.dart` — imports 3 new screen files.

</code_context>

<specifics>
## Specific Ideas

- Subscriptions screen uses `DefaultTabController` (not a custom tab state) — simplest Flutter-idiomatic approach.
- Bulk assign UX: checkboxes in leading of each `UserTierListTile`; bottom action bar (`BottomAppBar` or `AnimatedContainer`) slides up when `selectedUserIds.isNotEmpty`.
- Tier dialog `limits` field: single `TextFormField` that accepts raw JSON string — parsed with `jsonDecode` on save. Display hint text: `{"itemLimit": 100, "memberLimit": 5}`.
- Branding logo: show `Image.network(logoUrl)` in a 64px `CircleAvatar` when `logoUrl != null`; `Icon(Icons.image_outlined)` placeholder otherwise.
- Delete confirmation dialogs use danger-colored confirm button (`colors.danger`) — established in Phase 18 CONTEXT.
- Phase 26 key decision to carry forward: `DropdownButtonFormField` uses `initialValue` not `value`.

</specifics>

<deferred>
## Deferred Ideas

- Stripe webhook configuration UI — backend concern, not in scope.
- Branding preview (live app name/logo preview) — Phase 31 polish.
- Collection detail screen (view items within a collection from admin) — Phase 30 cross-cutting.
- Unsaved-changes guard on Branding form — Phase 31 polish.
- Subscription analytics / revenue charts — Phase 31 or separate analytics phase.
- Bulk delete for collections — not in ROADMAP; defer if requested.

</deferred>
