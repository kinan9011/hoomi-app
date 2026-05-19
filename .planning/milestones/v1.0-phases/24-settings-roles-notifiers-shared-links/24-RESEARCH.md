# Phase 24: Settings — Roles, Notifiers, Shared Links - Research

**Researched:** 2026-05-16
**Domain:** Flutter settings sub-screens — CRUD list screens with dialogs, Riverpod StateNotifier, freezed models, GoRouter children
**Confidence:** HIGH

## Summary

Phase 24 extends the existing settings feature directory with three sub-screens (Roles, Notifiers, Shared Links) following patterns established and verified in Phase 23. The codebase already has the exact templates to copy: InvitesController → RolesController/NotifiersController/SharesController; InvitationListTile → RoleListTile/NotifierListTile/ShareListTile; InvitesScreen → RolesScreen/NotifiersScreen/SharesScreen. No new libraries needed. Code generation (build_runner) must run after adding freezed models.

The one non-trivial addition is the Roles permission editor: `ExpansionTile` per `PermissionCategory` containing `CheckboxListTile` per permission string, inside an `AlertDialog` with `StatefulBuilder` for local checkbox state. Permission categories are loaded from `GET /permissions` at screen load, cached in controller state, not refetched per dialog open.

**Primary recommendation:** Clone the Phase 23 InvitesController/InvitesScreen/InvitationListTile pattern exactly. The only novel UI element is the permissions checklist in the Roles dialog.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Permission editing: `CheckboxListTile` per permission grouped by category, loaded from `GET /permissions` API (returns `[{name, permissions}]` grouped array)
- Create/Edit flow: single reusable `AlertDialog` with name field, description field, and scrollable permissions checklist (StatefulBuilder for local checkbox state)
- System roles (`isSystem: true`): show lock icon, hide Edit/Delete buttons — read-only display
- Permission source: fetch from `/permissions` API at screen load (cached in controller state, not refetched every dialog open)
- Notifier URL field hint: show subtitle "Shoutrrr URL (e.g. ntfy://topic)" under URL TextField
- Notifier test button: inline `IconButton` in each list tile → `POST /notifiers/test` with `{notifierId}` → result SnackBar (success/failure)
- Notifier Create/Edit: single reusable `AlertDialog` with name, URL, isActive `Switch`
- Active toggle: `Switch` in list tile trailing for quick toggle (calls PUT endpoint) + also in create/edit dialog
- Share create dialog: simple — no filters in this phase (POST with empty body); expiry/location filter deferred
- Share token display: show first 8 chars of `shareToken` UUID + "..." prefix with copy button (same InvitationListTile pattern)
- Share copy link: construct `{baseUrl}/share/{shareToken}` URL
- Share revoke: direct delete with optimistic remove from state + error SnackBar on failure; no confirm dialog
- 3 new GoRoute children under `/settings`: `roles`, `notifiers`, `shares`
- 3 new `AppRoutes` constants: `settingsRoles`, `settingsNotifiers`, `settingsShares`
- 3 new entries in `_protectedPaths`
- 3 new section ListTile entries on `SettingsScreen` under new "Access Control" section header
- Controllers: `RolesController`, `NotifiersController`, `SharesController` (StateNotifierProvider each)
- Models: add to `lib/features/settings/models/settings_models.dart` — `GroupRole`, `RolePermissionCategory`, `GroupNotifier`, `GroupShare`
- Repository: extend `lib/features/settings/data/settings_repository.dart` with ~13 new methods

### Claude's Discretion
- Role permission list in dialog: group headers with `ExpansionTile` per category for readability
- Notifier test: pass `{id: notifierId}` JSON body to POST /notifiers/test endpoint
- Share list tile: show created date + expiry if present
- Error display: AuthErrorBanner pattern for screen-level errors; SnackBar for inline action results

### Deferred Ideas (OUT OF SCOPE)
- Share create with location/expiry filters
- Accept invite deep-link flow (deferred to Phase 29)
- Admin role assignment to members
</user_constraints>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Roles CRUD | API / Backend | Frontend (UI state) | Business logic in backend; UI reflects server state |
| Permission categories list | API / Backend | Frontend (cached) | Fetched once, cached in controller state |
| Notifiers CRUD + test fire | API / Backend | Frontend (UI state) | Webhook config and test dispatch owned by backend |
| Shares create/revoke | API / Backend | Frontend (UI state) | Token generation backend-only; UI shows/copies token |
| Share link construction | Frontend (client) | — | Concatenate baseUrl + shareToken client-side |
| Active toggle quick-update | API / Backend | Frontend (optimistic) | PUT endpoint immediately; UI reflects result |

## Standard Stack

### Core (all verified in existing codebase)
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| flutter_riverpod | existing | StateNotifierProvider for controllers | Phase 23 established pattern |
| freezed + json_serializable | existing | Immutable models with fromJson | All settings models use this |
| dio | existing | HTTP via SettingsRepository._guard() | Established in all repositories |
| go_router | existing | GoRoute children under /settings | Phase 23 routing pattern |
| flutter (Material) | existing | AlertDialog, CheckboxListTile, ExpansionTile, Switch | Standard Material widgets |

### No New Dependencies
Phase 24 requires zero new pub.dev packages. All patterns exist. [VERIFIED: codebase grep]

## Architecture Patterns

### System Architecture Diagram

```
SettingsScreen
    └── "Access Control" section (new)
         ├── ListTile → context.push(settingsRoles)   → RolesScreen
         ├── ListTile → context.push(settingsNotifiers) → NotifiersScreen
         └── ListTile → context.push(settingsShares)   → SharesScreen

RolesScreen (ConsumerWidget)
    ├── RolesController (StateNotifierProvider)
    │    ├── state.roles: AsyncValue<List<GroupRole>>
    │    ├── state.permissions: List<RolePermissionCategory>  ← cached from GET /permissions
    │    ├── load() → GET /roles + GET /permissions (parallel)
    │    ├── createRole(name, desc, perms) → POST /roles
    │    ├── updateRole(id, name, desc, perms) → PUT /roles/{id}
    │    └── deleteRole(id) → DELETE /roles/{id}
    └── FAB → _showRoleDialog() → AlertDialog
         └── StatefulBuilder (local: name, desc, selectedPerms Set<String>)
              └── ExpansionTile per RolePermissionCategory
                   └── CheckboxListTile per permission string

NotifiersScreen (ConsumerWidget)
    ├── NotifiersController (StateNotifierProvider)
    │    ├── state.notifiers: AsyncValue<List<GroupNotifier>>
    │    ├── state.testingId: String?
    │    ├── load() → GET /notifiers
    │    ├── createNotifier(name, url, isActive) → POST /notifiers
    │    ├── updateNotifier(id, name, url?, isActive) → PUT /notifiers/{id}
    │    ├── deleteNotifier(id) → DELETE /notifiers/{id}
    │    ├── toggleActive(id, isActive) → PUT /notifiers/{id} (isActive field only)
    │    └── testNotifier(id) → POST /notifiers/test {id: notifierId}
    └── ListView: NotifierListTile per item
         ├── trailing Switch → toggleActive()
         ├── trailing IconButton (test) → testNotifier() + SnackBar
         └── trailing IconButton (edit/delete)

SharesScreen (ConsumerWidget)
    ├── SharesController (StateNotifierProvider)
    │    ├── state.shares: AsyncValue<List<GroupShare>>
    │    ├── load() → GET /shares
    │    ├── createShare() → POST /shares (empty body)
    │    └── revokeShare(id) → DELETE /shares/{id} (optimistic remove)
    └── ListView: ShareListTile per item
         ├── title: shareToken[0..7] + "..."
         ├── subtitle: createdAt + expiresAt?
         ├── copy button → Clipboard + SnackBar
         └── delete button → revokeShare()
```

### Recommended Project Structure
```
lib/features/settings/
├── controllers/
│   ├── roles_controller.dart        # NEW
│   ├── notifiers_controller.dart    # NEW
│   ├── shares_controller.dart       # NEW
│   ├── collection_controller.dart   # existing
│   ├── invites_controller.dart      # existing (template)
│   └── members_controller.dart      # existing
├── data/
│   └── settings_repository.dart     # extend with ~13 new methods
├── models/
│   └── settings_models.dart         # add 4 new freezed models
└── ui/
    ├── roles_screen.dart            # NEW
    ├── notifiers_screen.dart        # NEW
    ├── shares_screen.dart           # NEW
    ├── settings_screen.dart         # extend: add Access Control section
    └── widgets/
        ├── role_list_tile.dart      # NEW
        ├── notifier_list_tile.dart  # NEW
        ├── share_list_tile.dart     # NEW
        └── invitation_list_tile.dart # existing (template)
```

### Pattern 1: StateNotifier Controller (clone of InvitesController)
```dart
// Source: lib/features/settings/controllers/invites_controller.dart (verified)
class RolesState {
  const RolesState({
    required this.roles,
    required this.permissions,  // cached from GET /permissions
    required this.isSubmitting,
    this.deletingId,
    this.sectionError,
  });

  const RolesState.initial()
    : roles = const AsyncLoading(),
      permissions = const [],
      isSubmitting = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<GroupRole>> roles;
  final List<RolePermissionCategory> permissions;
  final bool isSubmitting;
  final String? deletingId;
  final String? sectionError;

  RolesState copyWith({...}) { ... }
}

final rolesControllerProvider =
    StateNotifierProvider<RolesController, RolesState>((ref) {
  return RolesController(repository: ref.read(settingsRepositoryProvider))..load();
});
```

### Pattern 2: Permission Dialog with ExpansionTile + StatefulBuilder
```dart
// Source: decided in 24-CONTEXT.md; StatefulBuilder pattern from invites_screen.dart
void _showRoleDialog(BuildContext context, WidgetRef ref, {GroupRole? existing}) {
  final controller = ref.read(rolesControllerProvider);
  final categories = controller.permissions;  // already loaded
  final nameCtrl = TextEditingController(text: existing?.name ?? '');
  final descCtrl = TextEditingController(text: existing?.description ?? '');
  final selected = <String>{...?existing?.permissions};

  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(existing == null ? 'Create Role' : 'Edit Role'),
      content: StatefulBuilder(
        builder: (context, setStateLocal) => SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: categories.map((cat) => ExpansionTile(
                    title: Text(cat.name),
                    children: cat.permissions.map((perm) => CheckboxListTile(
                      title: Text(perm),
                      value: selected.contains(perm),
                      onChanged: (v) => setStateLocal(() {
                        v! ? selected.add(perm) : selected.remove(perm);
                      }),
                    )).toList(),
                  )).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        Consumer(builder: (context, ref, _) {
          final isSubmitting = ref.watch(rolesControllerProvider).isSubmitting;
          return FilledButton(
            onPressed: isSubmitting ? null : () async {
              if (existing == null) {
                await ref.read(rolesControllerProvider.notifier)
                    .createRole(nameCtrl.text, descCtrl.text, selected.toList());
              } else {
                await ref.read(rolesControllerProvider.notifier)
                    .updateRole(existing.id, nameCtrl.text, descCtrl.text, selected.toList());
              }
              if (context.mounted) Navigator.pop(context);
            },
            child: isSubmitting
                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(existing == null ? 'Create' : 'Save'),
          );
        }),
      ],
    ),
  );
}
```

### Pattern 3: Share link copy (clone of InvitationListTile._copyLink)
```dart
// Source: lib/features/settings/ui/widgets/invitation_list_tile.dart (verified)
Future<void> _copyShareLink(BuildContext context, WidgetRef ref) async {
  final baseUrl = ref.read(dioProvider).options.baseUrl;
  final link = '$baseUrl/share/${share.shareToken}';
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Link copied')),
    );
  }
}
```

### Pattern 4: Repository methods (_guard pattern)
```dart
// Source: lib/features/settings/data/settings_repository.dart (verified)
Future<List<GroupRole>> fetchRoles() async {
  final r = await _guard(() => _dio.get<dynamic>('/api/v1/roles'));
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(GroupRole.fromJson).toList();
}

Future<List<RolePermissionCategory>> fetchPermissions() async {
  final r = await _guard(() => _dio.get<dynamic>('/api/v1/roles/permissions'));
  final list = r.data as List;
  return list.cast<Map<String, dynamic>>().map(RolePermissionCategory.fromJson).toList();
}

Future<GroupRole> createRole(String name, String description, List<String> permissions) async {
  final r = await _guard(() => _dio.post<Map<String, dynamic>>(
    '/api/v1/roles', data: {'name': name, 'description': description, 'permissions': permissions},
  ));
  return GroupRole.fromJson(r.data ?? {});
}

Future<void> updateRole(String id, String name, String description, List<String> permissions) async {
  await _guard(() => _dio.put<void>(
    '/api/v1/roles/$id',
    data: {'name': name, 'description': description, 'permissions': permissions},
  ));
}

Future<void> deleteRole(String id) async {
  await _guard(() => _dio.delete<void>('/api/v1/roles/$id'));
}

Future<List<GroupNotifier>> fetchNotifiers() async { ... }
Future<GroupNotifier> createNotifier(String name, String url, bool isActive) async { ... }
Future<void> updateNotifier(String id, {String? name, String? url, bool? isActive}) async { ... }
Future<void> deleteNotifier(String id) async { ... }
Future<void> testNotifier(String id) async {
  await _guard(() => _dio.post<void>('/api/v1/notifiers/test', data: {'id': id}));
}

Future<List<GroupShare>> fetchShares() async { ... }
Future<GroupShare> createShare() async {
  final r = await _guard(() => _dio.post<Map<String, dynamic>>('/api/v1/shares', data: {}));
  return GroupShare.fromJson(r.data ?? {});
}
Future<void> deleteShare(String id) async {
  await _guard(() => _dio.delete<void>('/api/v1/shares/$id'));
}
```

### Pattern 5: New freezed models
```dart
// Source: lib/features/settings/models/settings_models.dart pattern (verified)

@freezed
class RolePermissionCategory with _$RolePermissionCategory {
  const factory RolePermissionCategory({
    required String name,
    required List<String> permissions,
  }) = _RolePermissionCategory;
  factory RolePermissionCategory.fromJson(Map<String, dynamic> json) =>
      _$RolePermissionCategoryFromJson(json);
}

@freezed
class GroupRole with _$GroupRole {
  const factory GroupRole({
    required String id,
    required String name,
    required String description,
    required List<String> permissions,
    required bool isSystem,
    required String groupId,
    required int userCount,
  }) = _GroupRole;
  factory GroupRole.fromJson(Map<String, dynamic> json) => _$GroupRoleFromJson(json);
}

@freezed
class GroupNotifier with _$GroupNotifier {
  const factory GroupNotifier({
    required String id,
    required String userId,
    required String groupId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String name,
    required bool isActive,
    required String url,
  }) = _GroupNotifier;
  factory GroupNotifier.fromJson(Map<String, dynamic> json) => _$GroupNotifierFromJson(json);
}

@freezed
class GroupShare with _$GroupShare {
  const factory GroupShare({
    required String id,
    required String shareToken,
    required DateTime createdAt,
    required String groupId,
    DateTime? expiresAt,
    String? locationId,
    @Default([]) List<String> tagIds,
    @Default([]) List<String> itemIds,
  }) = _GroupShare;
  factory GroupShare.fromJson(Map<String, dynamic> json) => _$GroupShareFromJson(json);
}
```

### Pattern 6: GoRouter extension
```dart
// Source: lib/core/routing/app_router.dart lines 329-331 (verified)
// Add to AppRoutes class:
static const settingsRoles = '/settings/roles';
static const settingsNotifiers = '/settings/notifiers';
static const settingsShares = '/settings/shares';

// Add to GoRoute children of AppRoutes.settings:
GoRoute(path: 'roles', builder: (context, state) => const RolesScreen()),
GoRoute(path: 'notifiers', builder: (context, state) => const NotifiersScreen()),
GoRoute(path: 'shares', builder: (context, state) => const SharesScreen()),

// NOTE: _protectedPaths does NOT need new entries — _isProtectedPath() already
// covers all /settings/* via: path.startsWith('${AppRoutes.settings}/')
// Source: app_router.dart line 413 (verified)
```

### Anti-Patterns to Avoid
- **Refetching permissions on every dialog open:** Permission categories must be loaded once in `load()` and cached in `state.permissions`. The dialog reads from controller state.
- **Parsing PUT/DELETE response bodies:** All update/delete endpoints return 204. Use `_dio.put<void>` / `_dio.delete<void>` as established in the repository.
- **Inline permission list (no ExpansionTile):** 16 permission categories × N permissions = overwhelming flat list. Use ExpansionTile grouping per locked decision.
- **Adding new entries to `_protectedPaths`:** Not needed — `_isProtectedPath` already covers `/settings/*` wildcard. Adding individual entries is redundant but harmless; omit for cleanliness.
- **Separate create vs edit dialogs:** One reusable dialog with `existing` nullable parameter, same pattern as InvitesScreen.
- **System roles editable:** `isSystem: true` roles must show lock icon and hide Edit/Delete actions entirely.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Clipboard copy | Custom platform channel | `flutter/services.dart Clipboard.setData` | Already used in InvitationListTile |
| HTTP error handling | Try/catch + manual mapping | `_guard()` in SettingsRepository | Established pattern, maps DioException to typed app exceptions |
| Async state UI (loading/error/data) | Manual bool flags | `AsyncValue<T>.when(loading, error, data)` | Riverpod standard |
| Stateful dialog checkboxes | StatelessWidget rebuild tricks | `StatefulBuilder` inside `AlertDialog` | Established in InvitesScreen |
| Consumer in dialog actions | Passing notifier as param | `Consumer` widget inside `AlertDialog.actions` | Established in InvitesScreen for loading state |

## Common Pitfalls

### Pitfall 1: Forgetting build_runner after adding freezed models
**What goes wrong:** Compiler errors on `_$GroupRoleFromJson`, `_$GroupRoleImpl`, etc.
**Why it happens:** Freezed and json_serializable require code generation.
**How to avoid:** Run `dart run build_runner build --delete-conflicting-outputs` after adding all 4 new models to settings_models.dart.
**Warning signs:** `part 'settings_models.freezed.dart'` file lacks new class implementations.

### Pitfall 2: GET /permissions endpoint path
**What goes wrong:** 404 if wrong path used.
**Why it happens:** Endpoint is `GET /permissions` not `GET /roles/permissions` — verify against backend.
**How to avoid:** Test with actual backend or confirm from API docs. The CONTEXT says "GET /permissions" as a standalone endpoint.
**Warning signs:** 404 response when fetching permission categories.

### Pitfall 3: List response shape — array vs wrapped object
**What goes wrong:** Null pointer or cast error parsing list responses.
**Why it happens:** Some backend endpoints return `[...]` directly, others wrap in `{"items": [...]}`.
**How to avoid:** Use the established defensive pattern from fetchMembers/fetchInvitations:
```dart
final data = r.data;
final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
```
**Warning signs:** Cast exception on `r.data as List`.

### Pitfall 4: Notifier quick-toggle calling full update
**What goes wrong:** PUT with only `isActive` may reset name/url to empty if backend requires all fields.
**Why it happens:** Backend `NotifierUpdate` has `url` as optional but `name` as required.
**How to avoid:** For quick-toggle, pass current name + new isActive (url can be omitted). Fetch current notifier from state before PUT.
**Warning signs:** Backend 422 validation error on toggle.

### Pitfall 5: Share revoke optimistic update not rolled back
**What goes wrong:** Share disappears from UI but backend DELETE fails; user sees no error.
**Why it happens:** Optimistic remove updates state before confirming server success.
**How to avoid:** Remove optimistically, catch error, re-add the share to state + show SnackBar. Or: remove only on success (simpler, slightly worse UX). CONTEXT says "optimistic remove + error SnackBar on failure" — implement re-add on failure.
**Warning signs:** No SnackBar on network error after delete.

### Pitfall 6: SizedBox.shrinkWrap in AlertDialog for long permission list
**What goes wrong:** Overflow on small screens if permission list is unconstrained.
**Why it happens:** AlertDialog content has no default scroll.
**How to avoid:** Wrap ListView in `Flexible` + `shrinkWrap: true` inside a `Column(mainAxisSize: MainAxisSize.min)` inside `SizedBox(width: double.maxFinite)` — the established Flutter pattern for scrollable dialog content.
**Warning signs:** Bottom overflow error in dialog on devices with small screens.

## Runtime State Inventory

Phase 24 is a new-feature phase (no rename/refactor). No runtime state inventory required.

## Environment Availability

Step 2.6: SKIPPED — phase is purely Flutter code changes, no new external tools or services required. Existing Dio client, Flutter SDK, and build_runner are already in use.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) + mocktail |
| Config file | none (standard flutter test) |
| Quick run command | `flutter test lib/test/features/settings/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements → Test Map

Phase 24 has no formal REQ-IDs in REQUIREMENTS.md (settings sub-screens are implementation detail of SETT-01..04 already completed). Test coverage should follow Phase 23 pattern: controller unit tests per screen.

| Behavior | Test Type | Automated Command | File Exists? |
|----------|-----------|-------------------|-------------|
| RolesController load() populates roles + permissions | unit | `flutter test lib/test/features/settings/roles_controller_test.dart -x` | ❌ Wave 0 |
| RolesController createRole() prepends to list | unit | same file | ❌ Wave 0 |
| RolesController deleteRole() removes from list | unit | same file | ❌ Wave 0 |
| NotifiersController load() populates notifiers | unit | `flutter test lib/test/features/settings/notifiers_controller_test.dart -x` | ❌ Wave 0 |
| NotifiersController toggleActive() calls PUT | unit | same file | ❌ Wave 0 |
| NotifiersController testNotifier() sets testingId + clears | unit | same file | ❌ Wave 0 |
| SharesController load() populates shares | unit | `flutter test lib/test/features/settings/shares_controller_test.dart -x` | ❌ Wave 0 |
| SharesController revokeShare() optimistic remove | unit | same file | ❌ Wave 0 |
| /settings/roles route navigates to RolesScreen | route | `flutter test lib/test/core/routing/ -x` | ❌ Wave 0 |
| /settings/notifiers route navigates | route | same | ❌ Wave 0 |
| /settings/shares route navigates | route | same | ❌ Wave 0 |

### Sampling Rate
- **Per task commit:** `flutter analyze lib/ --no-pub` (0 errors gate)
- **Per wave merge:** `flutter test lib/test/features/settings/ --no-pub`
- **Phase gate:** Full suite green + `flutter analyze lib/ --no-pub` before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `lib/test/features/settings/roles_controller_test.dart` — 3 controller behaviors
- [ ] `lib/test/features/settings/notifiers_controller_test.dart` — 3 controller behaviors
- [ ] `lib/test/features/settings/shares_controller_test.dart` — 2 controller behaviors
- [ ] `lib/test/core/routing/settings_sub_routes_test.dart` — 3 route navigation checks (or extend existing settings route test)

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Routes guarded by existing GoRouter redirect + _isProtectedPath |
| V3 Session Management | no | Handled by existing auth layer |
| V4 Access Control | yes | System roles (isSystem) display-only; no client-side permission bypass |
| V5 Input Validation | yes | Role name/description: non-empty check; Notifier URL: non-empty (format enforced by backend Shoutrrr) |
| V6 Cryptography | no | No secrets generated client-side |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Client bypasses isSystem lock | Tampering | Hide Edit/Delete entirely when `isSystem: true`; backend enforces |
| Notifier URL leaks internal endpoints | Info Disclosure | URL entered by user; display as-is; no URL parsing needed |
| Share token exposure in logs | Info Disclosure | Do not log shareToken; token shown only in UI |

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | GET /permissions returns `[{name, permissions: [...]}]` array directly | Repository Pattern 4 | Wrong shape → parse error; verify against live backend before Plan 01 |
| A2 | POST /notifiers/test body is `{id: notifierId}` | Notifier test pattern | Wrong field name → backend 422; confirm from API spec |
| A3 | All list endpoints return array directly (not wrapped) | Pitfall 3 | May need wrapped-object defensive parse; apply defensive pattern regardless |
| A4 | PUT /roles/{id} returns 204 No Content (not updated object) | Repository Pattern 4 | If returns updated object, parse it instead of refetching |

## Open Questions

1. **GET /permissions endpoint path**
   - What we know: CONTEXT.md says "GET /permissions"
   - What's unclear: Is it `/api/v1/permissions` or `/api/v1/roles/permissions`?
   - Recommendation: Check against live backend in Plan 01; use `/api/v1/permissions` as first attempt.

2. **Notifier quick-toggle update body**
   - What we know: `NotifierUpdate` has `name` required, `url?` optional
   - What's unclear: Can PUT receive only `{name, isActive}` without url?
   - Recommendation: Send `{name: current.name, isActive: newValue}` — omit url field.

## Sources

### Primary (HIGH confidence)
- `lib/features/settings/controllers/invites_controller.dart` — StateNotifier pattern verified
- `lib/features/settings/ui/invites_screen.dart` — AlertDialog + StatefulBuilder + Consumer pattern verified
- `lib/features/settings/ui/widgets/invitation_list_tile.dart` — copy link + optimistic delete pattern verified
- `lib/features/settings/data/settings_repository.dart` — _guard() + list parse pattern verified
- `lib/features/settings/models/settings_models.dart` — freezed model pattern verified
- `lib/core/routing/app_router.dart` — GoRoute children + _isProtectedPath wildcard verified (line 413)

### Secondary (MEDIUM confidence)
- `24-CONTEXT.md` — locked user decisions for UI behavior

### Tertiary (LOW confidence — ASSUMED)
- A1–A4 in Assumptions Log above

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — zero new packages, all patterns verified in codebase
- Architecture: HIGH — direct clone of Phase 23 patterns with well-defined additions
- Pitfalls: HIGH — derived from verified existing code and known Flutter dialog constraints
- API shapes: MEDIUM — from CONTEXT.md (user-confirmed during discuss), not live backend verification

**Research date:** 2026-05-16
**Valid until:** Stable — 30 days (no fast-moving dependencies)
