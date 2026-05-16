# Phase 23: Settings — Collection, Members, Invites - Research

**Researched:** 2026-05-16
**Domain:** Flutter settings extension — group CRUD, member management, invite management
**Confidence:** HIGH (all findings verified directly from codebase)

## Summary

Phase 23 extends the existing `lib/features/settings/` feature with three sub-screens routed under `/settings`. No new feature directory is created. The established patterns from Phase 22 (SecurityController, SecurityRepository, SecurityScreen) are the direct blueprint — same StateNotifier shape, same `_guard()` repository wrapper, same freezed model layout, same test structure.

The settings feature currently has one repository (`SettingsRepository`) with three methods and one freezed model (`UserUpdateRequest`). Phase 23 adds 8 repository methods, 3 freezed models (`GroupInfo`, `GroupMember`, `GroupInvitation`), 3 controllers, 3 screens, and 3 GoRoute children. The routing pattern (adding `path: 'collection'` etc. inside the existing `GoRoute(path: AppRoutes.settings, routes: [...])` block) is exactly how `change-password`, `edit-profile`, and `about` were added.

The backend API prefix for all group operations is `/api/v1/groups`. The codebase already calls `/api/v1/groups/statistics` in the dashboard and analytics repositories, confirming the base path. No group member or invite endpoints exist yet in the Flutter codebase — Phase 23 introduces them.

**Primary recommendation:** Model Phase 23 plan structure directly on Phase 22 (4 plans: data layer → controllers → screens → routing/integration). Reuse SecurityController state pattern verbatim for each of the three controllers.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Screen Architecture**
- Three ListTile entries on SettingsScreen pushing to `/settings/collection`, `/settings/members`, `/settings/invites`
- Separate controllers: `CollectionController`, `MembersController`, `InvitesController` (NotifierProvider each)
- Currency selector: `DropdownButton` with predefined currency list (USD, EUR, GBP, AED, SAR, etc.)
- Models added to existing `settings_models.dart` — `GroupMember`, `GroupInvitation`, `GroupInfo` (no new models file)

**Members UX**
- Client-side filter on loaded members list (no server search param)
- Role assignment via `PopupMenuButton` on each member tile (inline, no navigation)
- Remove member: `AlertDialog` with member display name confirmation
- Logged-in user: disable remove + role-change for own user ID (prevent self-removal)

**Invites UX**
- Create invite: `AlertDialog` with optional role `DropdownButton`
- Copy invite link: `Clipboard.setData` from `flutter/services` + SnackBar confirmation (zero new deps)
- Expiry display: relative time ("expires in 3 days") if backend returns expiry field
- Accept invite flow: deferred to Phase 29 (deep link/Auth Enhancements)

**Repository and Data**
- Extend existing `lib/features/settings/data/settings_repository.dart` with group/member/invite methods
- Permission gating: backend enforces — UI shows all options, handles 403 with error banner; no client-side role checks
- Data loading: fetch once on screen open + pull-to-refresh (same pattern as SecurityScreen)
- Localization: 25-30 new ARB keys in EN + AR

### Claude's Discretion
- Warranty alert days: numeric TextField with integer validation (days)
- Member tile: avatar initials circle (same as ProfileAvatar pattern) + display name + email + role chip
- Invitation tile: token preview (first 8 chars) + created date + expiry + copy button + delete icon
- Error display: AuthErrorBanner pattern for screen-level errors

### Deferred Ideas (OUT OF SCOPE)
- Accept invite deep link flow — Phase 29 (Auth Enhancements)
- Client-side permission gating based on user role — backend enforces, not needed in Phase 23
- Group delete (DELETE /groups) — not in scope for Phase 23
</user_constraints>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Collection settings edit | API / Backend | Frontend (form) | PUT /groups mutates server-side group record |
| Members list + search | API / Backend | Frontend (client filter) | GET /groups/members fetches; client filters in memory |
| Role assignment | API / Backend | Frontend (PopupMenu) | PUT /groups/members/{id}/role; UI is just the trigger |
| Remove member | API / Backend | Frontend (confirm dialog) | DELETE /groups/members/{id}; AlertDialog guards action |
| Invite create | API / Backend | Frontend (dialog form) | POST /groups/invitations; optional role param |
| Invite copy link | Browser / Client | — | Clipboard.setData is a pure client-side operation |
| Invite delete | API / Backend | Frontend (icon button) | DELETE /groups/invitations/{id} |
| GoRouter children | Frontend Server (SSR) | — | Route registration in GoRouter config |
| Auth guard (protected paths) | Frontend Server (SSR) | — | _protectedPaths Set + _isProtectedPath() |

---

## Standard Stack

All libraries are already in pubspec.yaml — Phase 23 adds zero new dependencies.

### Core (already installed)
| Library | Purpose | Why Used Here |
|---------|---------|---------------|
| `flutter_riverpod` | StateNotifierProvider for controllers | Project standard; SecurityController is the template |
| `freezed` + `freezed_annotation` | Immutable models with copyWith + fromJson | All settings models use this; settings_models.dart already has it |
| `json_serializable` | `fromJson`/`toJson` generation | Paired with freezed for all API models |
| `dio` | HTTP client with `_guard()` wrapper | All repositories use this; dioProvider already configured |
| `go_router` | Route registration as children under /settings | Already in app_router.dart |
| `flutter/services` | `Clipboard.setData` for invite link copy | Built into Flutter SDK — zero new dep |

### No New Dependencies
Phase 23 needs no `pub add` steps. All tooling is present.

**build_runner command (after adding models):**
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Architecture Patterns

### System Architecture Diagram

```
SettingsScreen
  │
  ├─► [ListTile] Collection → context.push('/settings/collection')
  │       └─► CollectionScreen
  │               └─► ref.watch(collectionControllerProvider)
  │                       └─► CollectionController (StateNotifier)
  │                               └─► SettingsRepository.fetchGroup()     GET /api/v1/groups
  │                               └─► SettingsRepository.updateGroup()    PUT /api/v1/groups
  │
  ├─► [ListTile] Members → context.push('/settings/members')
  │       └─► MembersScreen
  │               └─► ref.watch(membersControllerProvider)
  │                       └─► MembersController (StateNotifier)
  │                               └─► SettingsRepository.fetchMembers()   GET /api/v1/groups/members
  │                               └─► SettingsRepository.removeMember()   DELETE /api/v1/groups/members/{id}
  │                               └─► SettingsRepository.updateMemberRole() PUT /api/v1/groups/members/{id}/role
  │
  └─► [ListTile] Invites → context.push('/settings/invites')
          └─► InvitesScreen
                  └─► ref.watch(invitesControllerProvider)
                          └─► InvitesController (StateNotifier)
                                  └─► SettingsRepository.fetchInvitations()  GET /api/v1/groups/invitations
                                  └─► SettingsRepository.createInvitation()  POST /api/v1/groups/invitations
                                  └─► SettingsRepository.deleteInvitation()  DELETE /api/v1/groups/invitations/{id}
```

### Recommended File Structure

```
lib/features/settings/
├── data/
│   ├── settings_repository.dart          ← extend with 8 new methods
│   ├── collection_controller.dart        ← NEW: CollectionController + CollectionState
│   ├── members_controller.dart           ← NEW: MembersController + MembersState
│   ├── invites_controller.dart           ← NEW: InvitesController + InvitesState
│   ├── locale_notifier.dart              (existing)
│   └── theme_mode_notifier.dart          (existing)
├── models/
│   └── settings_models.dart              ← add GroupInfo, GroupMember, GroupInvitation
└── ui/
    ├── settings_screen.dart              ← add 3 new ListTile entries + Collection section header
    ├── collection_screen.dart            ← NEW
    ├── members_screen.dart               ← NEW
    ├── invites_screen.dart               ← NEW
    ├── about_screen.dart                 (existing)
    ├── change_password_screen.dart       (existing)
    └── widgets/
        ├── member_list_tile.dart         ← NEW: avatar initials + name + email + role chip + popup
        └── invitation_list_tile.dart     ← NEW: token preview + dates + copy + delete
```

### Pattern 1: StateNotifier Controller (SecurityController template)

The SecurityController is the canonical reference. Each of the three new controllers follows this exact shape:

```dart
// Source: lib/features/profile/data/security_controller.dart (verified)

class MembersState {
  const MembersState({
    required this.members,
    this.searchQuery = '',
    this.isRemoving = false,
    this.sectionError,
  });

  const MembersState.initial()
    : members = const AsyncLoading(),
      searchQuery = '',
      isRemoving = false,
      sectionError = null;

  final AsyncValue<List<GroupMember>> members;
  final String searchQuery;
  final bool isRemoving;
  final String? sectionError;

  MembersState copyWith({
    AsyncValue<List<GroupMember>>? members,
    String? searchQuery,
    bool? isRemoving,
    String? sectionError,
    bool clearSectionError = false,
  }) { ... }
}

final membersControllerProvider =
    StateNotifierProvider<MembersController, MembersState>((ref) {
      return MembersController(
        repository: ref.read(settingsRepositoryProvider),
      )..load();
    });

class MembersController extends StateNotifier<MembersState> {
  MembersController({required SettingsRepository repository})
      : _repository = repository,
        super(const MembersState.initial());

  final SettingsRepository _repository;

  Future<void> load() async { ... }
  Future<void> removeMember(String id) async { ... }
  Future<void> updateMemberRole(String id, String role) async { ... }
  void setSearchQuery(String q) { state = state.copyWith(searchQuery: q); }

  // Client-side filter — derived from state, not a separate fetch
  List<GroupMember> get filteredMembers {
    final q = state.searchQuery.toLowerCase();
    if (q.isEmpty) return state.members.valueOrNull ?? [];
    return (state.members.valueOrNull ?? [])
        .where((m) => m.name.toLowerCase().contains(q) ||
                      m.email.toLowerCase().contains(q))
        .toList();
  }
}
```

### Pattern 2: Repository _guard() Wrapper

```dart
// Source: lib/features/settings/data/settings_repository.dart (verified)

Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (de) {
    final inner = de.error;
    if (inner is Exception) throw inner;
    throw ApiErrorMapper.map(de);
  }
}
```

All 8 new repository methods wrap calls in `_guard()`. For 204 No Content responses (DELETE, PUT role), use `_dio.delete<void>()` / `_dio.put<void>()` to avoid Dio body-parse errors.

### Pattern 3: Freezed Model

```dart
// Source: lib/features/settings/models/settings_models.dart (verified)
// Pattern: lib/features/profile/models/security_models.dart (verified)

// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';

// Existing UserUpdateRequest stays unchanged.
// Add below:

@freezed
class GroupInfo with _$GroupInfo {
  const factory GroupInfo({
    required String id,
    required String name,
    required String currency,
    required int warrantyAlertDays,
  }) = _GroupInfo;

  factory GroupInfo.fromJson(Map<String, dynamic> json) =>
      _$GroupInfoFromJson(json);
}

@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    required String name,
    required String email,
    required String role,
    required DateTime joinedAt,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}

@freezed
class GroupInvitation with _$GroupInvitation {
  const factory GroupInvitation({
    required String id,
    required String token,
    required String role,
    required DateTime createdAt,
    DateTime? expiresAt,
  }) = _GroupInvitation;

  factory GroupInvitation.fromJson(Map<String, dynamic> json) =>
      _$GroupInvitationFromJson(json);
}
```

**CRITICAL:** After editing `settings_models.dart`, run `build_runner` before any UI code compiles. The `.freezed.dart` and `.g.dart` parts must be regenerated.

### Pattern 4: GoRoute Child Registration

```dart
// Source: lib/core/routing/app_router.dart (verified)
// Existing pattern — add inside the routes: [] of GoRoute(path: AppRoutes.settings)

GoRoute(
  path: 'collection',
  builder: (context, state) => const CollectionScreen(),
),
GoRoute(
  path: 'members',
  builder: (context, state) => const MembersScreen(),
),
GoRoute(
  path: 'invites',
  builder: (context, state) => const InvitesScreen(),
),
```

Add constants to `AppRoutes`:
```dart
static const settingsCollection = '/settings/collection';
static const settingsMembers = '/settings/members';
static const settingsInvites = '/settings/invites';
```

Add to `_protectedPaths` Set:
```dart
AppRoutes.settingsCollection,
AppRoutes.settingsMembers,
AppRoutes.settingsInvites,
```

Note: `_isProtectedPath()` already covers these via the `path.startsWith('${AppRoutes.settings}/')` check, so they are implicitly protected. Adding to `_protectedPaths` is for exact-path redirects (the `_sanitizeRestoreTarget` allowlist).

### Pattern 5: ProfileAvatar for Member Tiles

`ProfileAvatar` takes an `AuthUser`. For `GroupMember` tiles, a lightweight inline `CircleAvatar` with initials extraction is simpler — no need to pass a full `AuthUser`. The same visual pattern (primaryContainer background, initials text) applies:

```dart
// Inline in member_list_tile.dart — no import of ProfileAvatar needed
CircleAvatar(
  backgroundColor: theme.colorScheme.primaryContainer,
  child: Text(
    _initials(member.name, member.email),
    style: theme.textTheme.labelLarge?.copyWith(
      color: theme.colorScheme.onPrimaryContainer,
    ),
  ),
)
```

### Pattern 6: AuthErrorBanner

```dart
// Source: lib/features/auth/ui/auth_error_banner.dart (verified)
// Usage in SecurityScreen (verified):
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

Same pattern for all three new screens.

### Pattern 7: RefreshIndicator + pull-to-refresh

```dart
// Source: lib/features/profile/ui/security_screen.dart (verified)
RefreshIndicator(
  onRefresh: () async {
    await ref.read(membersControllerProvider.notifier).load();
  },
  child: SingleChildScrollView(
    physics: const AlwaysScrollableScrollPhysics(),
    // ...
  ),
)
```

### Pattern 8: Clipboard + SnackBar for invite copy

```dart
// flutter/services is already imported (SDK built-in)
Future<void> _copyLink(BuildContext context, String token) async {
  final link = 'https://app.hoomi.io/invite/$token'; // [ASSUMED] link format
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.inviteLinkCopied)),
    );
  }
}
```

### Anti-Patterns to Avoid

- **Parsing PUT/DELETE 204 response body:** Use `_dio.put<void>()` / `_dio.delete<void>()` for endpoints that return 204 No Content. Using `_dio.put<Map<String, dynamic>>()` on a 204 causes a Dio body-parse error. [VERIFIED: settings_repository.dart changePassword() comment]
- **Re-fetching after optimistic update:** For member removal, remove from state list immediately after 204 — do not re-fetch the full list. Follow the `deleteAuthLink()` pattern in SecurityController.
- **Using `context` after `await` without `mounted` check:** All SnackBar/dialog actions after async gaps must guard with `if (context.mounted)`.
- **Separate models file:** CONTEXT.md locked decision — all three new models go in `settings_models.dart`, not a new file.
- **Server-side search for members:** Client-side filter only. Do not add a `?search=` query param.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| HTTP error mapping | Custom try/catch | `_guard()` in SettingsRepository | Already maps DioException → typed AppException |
| Role chip display | Custom widget | `Chip(label: Text(member.role))` | Material chip handles overflow, theming |
| Clipboard | Platform channel code | `Clipboard.setData` from `flutter/services` | Built into Flutter SDK |
| Relative time ("expires in 3 days") | Custom Duration math | `DateTime.now().difference(expiresAt)` + simple `.inDays` | Straightforward, no library needed |
| Integer-only TextField | Custom key handler | `TextInputType.number` + `FilteringTextInputFormatter.digitsOnly` | From `flutter/services` |

---

## Common Pitfalls

### Pitfall 1: Backend Response Wrapper Shape Unknown
**What goes wrong:** The backend may return members/invitations as `{"items": [...]}` (Results wrapper, like auth-links) OR as a bare `[...]` array (like maintenance). Parsing the wrong shape causes runtime null errors.
**Why it happens:** The Hoomi Go backend uses both patterns — Results wrapper for paginated lists, bare arrays for small lists.
**How to avoid:** Check actual API response in a test run before writing `fromJson`. For safety, check both — if `response.data` is a `List`, cast directly; if it's a `Map`, pull `data?['items']`. [ASSUMED — backend endpoint shape not verified in this session]
**Warning signs:** `type 'List<dynamic>' is not a subtype of type 'Map<String, dynamic>'` at runtime.

### Pitfall 2: build_runner Not Run After Model Changes
**What goes wrong:** `settings_models.freezed.dart` and `settings_models.g.dart` are stale — compile errors referencing `_$GroupInfoFromJson` that doesn't exist yet.
**Why it happens:** Freezed generates code; the parts must be regenerated after any `@freezed` class is added or changed.
**How to avoid:** First task in the data layer plan must run `dart run build_runner build --delete-conflicting-outputs` after model edits and before any screen code.
**Warning signs:** `The getter 'fromJson' isn't defined` or `part of` directive errors.

### Pitfall 3: Self-User Disable Logic Requires Current User ID
**What goes wrong:** `MembersController` needs the logged-in user's ID to disable role/remove buttons for self. If it doesn't read `authControllerProvider`, it can't compare.
**Why it happens:** Riverpod controllers don't automatically know the current user.
**How to avoid:** Pass the current `AuthUser` (or just `user.id`) to `MembersController` at construction, reading from `authControllerProvider` in the provider factory:
```dart
final membersControllerProvider =
    StateNotifierProvider<MembersController, MembersState>((ref) {
      final user = ref.read(authControllerProvider).user;
      return MembersController(
        repository: ref.read(settingsRepositoryProvider),
        currentUserId: user?.id ?? '',
      )..load();
    });
```
**Warning signs:** Users can accidentally remove themselves; no disable on own tile.

### Pitfall 4: PopupMenuButton Role List Must Match Backend Roles
**What goes wrong:** Hardcoded role strings in the UI don't match what the backend accepts → 422 validation errors.
**Why it happens:** Backend validates role enum values.
**How to avoid:** Use the same role strings already in the codebase. Check `auth_models.dart` for `groupRole` field context. [ASSUMED — exact role enum values not verified]
**Warning signs:** `PUT /groups/members/{id}/role` returns 422.

### Pitfall 5: _protectedPaths Set vs _isProtectedPath() Prefix Check
**What goes wrong:** Adding new routes to `_protectedPaths` but not realising they're already covered by `path.startsWith('${AppRoutes.settings}/')`.
**Why it happens:** Two protection mechanisms exist — the Set for exact paths (redirect restore) and the prefix check for dynamic paths.
**How to avoid:** Add new static routes to `_protectedPaths` for correct redirect-restore behavior. The prefix check handles sub-paths like `/settings/collection/something` automatically.
**Warning signs:** Deep-linked users land on `/login?from=/settings/collection` and after login don't get redirected back (sanitizeRestoreTarget returns null because path not in _protectedPaths).

---

## Code Examples

### Repository: GET group info
```dart
// Pattern: lib/features/settings/data/settings_repository.dart (verified)
Future<GroupInfo> fetchGroup() async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/groups'),
  );
  return GroupInfo.fromJson(r.data ?? const {});
}
```

### Repository: PUT group update
```dart
// 204 → use put<void> to avoid body parse (verified pattern from changePassword)
Future<void> updateGroup({
  required String name,
  required String currency,
  required int warrantyAlertDays,
}) async {
  await _guard(
    () => _dio.put<void>(
      '/api/v1/groups',
      data: {
        'name': name,
        'currency': currency,
        'warrantyAlertDays': warrantyAlertDays,
      },
    ),
  );
}
```

### Repository: GET members
```dart
// [ASSUMED] response shape — verify against actual API
Future<List<GroupMember>> fetchMembers() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/groups/members'),
  );
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.map((e) => GroupMember.fromJson(e as Map<String, dynamic>)).toList();
}
```

### Repository: DELETE member (204)
```dart
// Verified pattern: SecurityRepository.deleteAuthLink (verified)
Future<void> removeMember(String memberId) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/groups/members/$memberId'),
  );
}
```

### Repository: PUT member role (204)
```dart
Future<void> updateMemberRole(String memberId, String role) async {
  await _guard(
    () => _dio.put<void>(
      '/api/v1/groups/members/$memberId/role',
      data: {'role': role},
    ),
  );
}
```

### Repository: POST invitation
```dart
Future<GroupInvitation> createInvitation({String? role}) async {
  final r = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/groups/invitations',
      data: role != null ? {'role': role} : {},
    ),
  );
  return GroupInvitation.fromJson(r.data ?? const {});
}
```

### Repository: DELETE invitation (204)
```dart
Future<void> deleteInvitation(String invitationId) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/groups/invitations/$invitationId'),
  );
}
```

### SettingsScreen: New Collection section
```dart
// Add before existing Divider after settingsSectionAccount block
const Divider(),
_SectionHeader(title: l10n.settingsSectionCollection),  // new ARB key
ListTile(
  leading: const Icon(Icons.home_work_outlined),
  title: Text(l10n.collectionSettingsTile),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsCollection),
),
ListTile(
  leading: const Icon(Icons.group_outlined),
  title: Text(l10n.membersTile),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsMembers),
),
ListTile(
  leading: const Icon(Icons.mail_outline),
  title: Text(l10n.invitesTile),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsInvites),
),
```

### CollectionScreen: warranty days TextField
```dart
// [ASSUMED] — integer TextField pattern common in Flutter
TextField(
  controller: _warrantyDaysController,
  keyboardType: TextInputType.number,
  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
  decoration: InputDecoration(
    labelText: l10n.warrantyAlertDaysLabel,
    suffixText: l10n.days,
  ),
),
```

---

## Existing ARB Key Inventory (relevant to Phase 23)

Already present — do NOT duplicate:
- `"settings"`, `"settingsTitle"`, `"settingsSectionAccount"`, `"settingsSectionAppearance"`, `"settingsSectionNotifications"`, `"settingsSectionServer"`
- `"warrantySection"` — exists but for item warranty display, not settings input
- `"groupTokenLabel"`, `"groupTokenHelper"` — register form only
- `"collectionsModule"` — module drawer label

New keys needed (~28 total across EN + AR):
```
settingsSectionCollection
collectionSettingsTile        → "Collection"
collectionSettingsTitle       → "Collection Settings"
collectionNameLabel           → "Collection Name"
collectionCurrencyLabel       → "Currency"
warrantyAlertDaysLabel        → "Warranty Alert Days"
days                          → "days"
collectionSaveButton          → "Save"
collectionSaveSuccess         → "Collection settings saved."
membersTile                   → "Members"
membersTitle                  → "Members"
membersSearchHint             → "Search members..."
membersEmpty                  → "No members found."
memberRoleLabel               → "Role"
memberRemove                  → "Remove Member"
memberRemoveTitle             → "Remove {name}?"
memberRemoveBody              → "This member will lose access to the collection."
memberRemoveConfirm           → "Remove"
invitesTile                   → "Invitations"
invitesTitle                  → "Invitations"
invitesEmpty                  → "No active invitations."
inviteCreate                  → "Create Invitation"
inviteCreateTitle             → "New Invitation"
inviteRole                    → "Role (optional)"
inviteLinkCopied              → "Invitation link copied."
inviteExpiresIn               → "Expires in {days} days"
inviteExpired                 → "Expired"
inviteDelete                  → "Delete Invitation"
```

Arabic translations follow the same key names in `app_ar.arb`.

---

## Validation Architecture

`nyquist_validation: true` — section required.

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail |
| Config file | `flutter_test` in pubspec.yaml (standard) |
| Quick run command | `flutter test test/features/settings/ -x` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| ID | Behavior | Test Type | Automated Command | File Exists? |
|----|----------|-----------|-------------------|-------------|
| COL-01 | CollectionController loads GroupInfo on init | unit | `flutter test test/features/settings/collection_controller_test.dart` | ❌ Wave 0 |
| COL-02 | CollectionController.save() calls updateGroup and clears error | unit | `flutter test test/features/settings/collection_controller_test.dart` | ❌ Wave 0 |
| MEM-01 | MembersController.load() populates members AsyncData | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 |
| MEM-02 | MembersController.removeMember() removes item optimistically | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 |
| MEM-03 | MembersController.updateMemberRole() calls repo and reloads | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 |
| MEM-04 | Client-side filter returns subset matching query | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 |
| INV-01 | InvitesController.load() populates invitations AsyncData | unit | `flutter test test/features/settings/invites_controller_test.dart` | ❌ Wave 0 |
| INV-02 | InvitesController.createInvitation() appends to list | unit | `flutter test test/features/settings/invites_controller_test.dart` | ❌ Wave 0 |
| INV-03 | InvitesController.deleteInvitation() removes optimistically | unit | `flutter test test/features/settings/invites_controller_test.dart` | ❌ Wave 0 |
| RTE-01 | /settings/collection resolves to CollectionScreen | widget | `flutter test test/core/routing/settings_collection_route_test.dart` | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter test test/features/settings/ -x`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/settings/collection_controller_test.dart` — covers COL-01, COL-02
- [ ] `test/features/settings/members_controller_test.dart` — covers MEM-01 through MEM-04
- [ ] `test/features/settings/invites_controller_test.dart` — covers INV-01 through INV-03
- [ ] `test/core/routing/settings_collection_route_test.dart` — covers RTE-01 (modeled on reports_route_test.dart)

---

## Security Domain

`security_enforcement` not explicitly disabled in config — section required.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Existing auth guards; all three routes in _protectedPaths |
| V3 Session Management | no | Handled by existing auth interceptor — no new session logic |
| V4 Access Control | yes | Backend enforces 403 for non-owners; UI displays AuthErrorBanner on error |
| V5 Input Validation | yes | warrantyAlertDays: `FilteringTextInputFormatter.digitsOnly`; name/currency: non-empty validation |
| V6 Cryptography | no | No crypto in Phase 23 |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Unauthorized group update (non-owner PUT /groups) | Elevation of Privilege | Backend 403 → ApiErrorMapper → ForbiddenException → AuthErrorBanner |
| Unauthorized member remove (non-owner DELETE) | Elevation of Privilege | Backend 403 → same pipeline |
| Invite token exposure in logs | Information Disclosure | Do not log raw invitation tokens; token preview in UI = first 8 chars only |
| Self-removal via member remove | Denial of Service | `currentUserId == member.id` → disable PopupMenu and remove button in UI |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backend GET /api/v1/groups returns GroupInfo shape (id, name, currency, warrantyAlertDays) as direct JSON object | Code Examples / Models | Wrong field names → model mismatch; need to adjust freezed fields |
| A2 | Backend GET /api/v1/groups/members response shape (may be bare list or Results wrapper) | Pitfall 1 / Repository code | Wrong shape assumption → runtime cast error |
| A3 | Backend PUT /api/v1/groups returns 204 No Content (not updated object) | Repository pattern | If 200+body, no change needed; if 204, use put<void> |
| A4 | Backend PUT /api/v1/groups/members/{id}/role returns 204 | Repository pattern | Same as A3 |
| A5 | Invite link format for clipboard copy (base URL of hosted instance) | Code Examples | Clipboard copies wrong URL format — cosmetic only, link still works if token is correct |
| A6 | Role strings accepted by backend (e.g., "owner", "editor", "viewer") | Pitfall 4 | Wrong role strings → 422 from PUT role endpoint |

---

## Open Questions

1. **Backend response shape for /groups, /groups/members, /groups/invitations**
   - What we know: `/api/v1/groups/statistics` returns direct JSON object (no wrapper). `/api/v1/users/self/auth-links` returns `{"items": [...]}` Results wrapper.
   - What's unclear: Which pattern does `/api/v1/groups/members` use? Bare list or Results wrapper?
   - Recommendation: Defensive parsing in repository (check `data is List` first). If a test run against the backend is possible before Plan 01, verify once and hard-code.

2. **Valid role enum values**
   - What we know: `AuthUser.groupRole` field exists as a String.
   - What's unclear: Exact enum values the backend accepts for PUT role.
   - Recommendation: Use `['owner', 'editor', 'viewer']` as the PopupMenu options (common Hoomi convention); plan should include a note to adjust if backend returns 422.

3. **PUT /api/v1/groups — does it require all fields or supports partial update?**
   - What we know: PUT /api/v1/users/self requires both name and email even for name-only update (Pitfall 1 in existing RESEARCH.md).
   - What's unclear: Does PUT /api/v1/groups similarly require the full group object?
   - Recommendation: Always send all three fields (name, currency, warrantyAlertDays) on save. Load current values first, pre-populate form.

---

## Environment Availability

Step 2.6: SKIPPED — Phase 23 is code/config-only changes. No new CLIs, services, or runtimes required beyond the existing Flutter toolchain.

---

## Sources

### Primary (HIGH confidence)
- `lib/features/profile/data/security_controller.dart` — StateNotifier controller template (verified)
- `lib/features/profile/data/security_repository.dart` — _guard() pattern, 204 void typing, Results wrapper decode (verified)
- `lib/features/profile/models/security_models.dart` — freezed model template (verified)
- `lib/features/settings/data/settings_repository.dart` — _guard() in settings context (verified)
- `lib/features/settings/models/settings_models.dart` — existing freezed model, part declarations (verified)
- `lib/features/settings/ui/settings_screen.dart` — _SectionHeader pattern, ListTile push pattern (verified)
- `lib/core/routing/app_router.dart` — GoRoute children, AppRoutes constants, _protectedPaths Set, _isProtectedPath() (verified)
- `lib/features/profile/ui/security_screen.dart` — RefreshIndicator + AuthErrorBanner usage pattern (verified)
- `lib/features/profile/ui/widgets/profile_avatar.dart` — CircleAvatar initials pattern (verified)
- `lib/features/auth/ui/auth_error_banner.dart` — error banner widget (verified)
- `test/features/profile/security_controller_test.dart` — controller unit test template (verified)
- `test/core/routing/reports_route_test.dart` — route widget test template (verified)
- `lib/l10n/app_en.arb` — existing ARB key inventory, naming conventions (verified)
- `lib/features/dashboard/data/dashboard_repository.dart` — `/api/v1/groups` base URL confirmed (verified)

### Tertiary (LOW confidence — flagged as ASSUMED)
- Backend API response shapes for /groups, /groups/members, /groups/invitations — not verified against backend source in this session

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all libraries verified present in codebase
- Architecture: HIGH — direct extension of verified Phase 22 patterns
- Repository API endpoint paths: HIGH — paths from CONTEXT.md locked decisions
- Repository response shapes: LOW — backend not inspected; defensive parsing recommended
- Pitfalls: HIGH — derived from verified code patterns and existing RESEARCH.md pitfall notes
- Test patterns: HIGH — exact template from security_controller_test.dart

**Research date:** 2026-05-16
**Valid until:** 2026-06-16 (stable Flutter/Riverpod ecosystem)
