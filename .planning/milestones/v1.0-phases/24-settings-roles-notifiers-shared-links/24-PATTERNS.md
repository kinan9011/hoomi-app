# Phase 24: Settings — Roles, Notifiers, Shared Links - Pattern Map

**Mapped:** 2026-05-16
**Files analyzed:** 18
**Analogs found:** 18 / 18

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/settings/models/settings_models.dart` | model | CRUD | same file (extend) | exact |
| `lib/features/settings/data/settings_repository.dart` | service | CRUD | same file (extend) | exact |
| `lib/features/settings/controllers/roles_controller.dart` | controller | CRUD | `invites_controller.dart` | exact |
| `lib/features/settings/controllers/notifiers_controller.dart` | controller | CRUD | `invites_controller.dart` | exact |
| `lib/features/settings/controllers/shares_controller.dart` | controller | CRUD | `invites_controller.dart` | exact |
| `lib/features/settings/ui/roles_screen.dart` | component | request-response | `invites_screen.dart` | exact |
| `lib/features/settings/ui/notifiers_screen.dart` | component | request-response | `invites_screen.dart` | exact |
| `lib/features/settings/ui/shares_screen.dart` | component | request-response | `invites_screen.dart` | exact |
| `lib/features/settings/ui/widgets/role_list_tile.dart` | component | request-response | `member_list_tile.dart` | role-match |
| `lib/features/settings/ui/widgets/notifier_list_tile.dart` | component | request-response | `invitation_list_tile.dart` | exact |
| `lib/features/settings/ui/widgets/share_list_tile.dart` | component | request-response | `invitation_list_tile.dart` | exact |
| `lib/core/routing/app_router.dart` | config | request-response | same file (extend) | exact |
| `lib/features/settings/ui/settings_screen.dart` | component | request-response | same file (extend) | exact |
| `lib/l10n/app_en.arb` | config | — | same file (extend) | exact |
| `test/features/settings/roles_controller_test.dart` | test | — | `invites_controller_test.dart` | exact |
| `test/features/settings/notifiers_controller_test.dart` | test | — | `invites_controller_test.dart` | exact |
| `test/features/settings/shares_controller_test.dart` | test | — | `invites_controller_test.dart` | exact |
| `test/core/routing/settings_roles_route_test.dart` | test | — | `settings_collection_route_test.dart` | exact |

---

## Pattern Assignments

### `lib/features/settings/models/settings_models.dart` (model, CRUD)

**Analog:** same file — extend with 4 new freezed classes

**Existing file structure** (lines 1-7):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';
```

**Existing model pattern** (lines 52-63, GroupInvitation):
```dart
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

**New models to append** (after line 63):
```dart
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
  factory GroupRole.fromJson(Map<String, dynamic> json) =>
      _$GroupRoleFromJson(json);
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
  factory GroupNotifier.fromJson(Map<String, dynamic> json) =>
      _$GroupNotifierFromJson(json);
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
  factory GroupShare.fromJson(Map<String, dynamic> json) =>
      _$GroupShareFromJson(json);
}
```

**After editing:** run `dart run build_runner build --delete-conflicting-outputs`

---

### `lib/features/settings/data/settings_repository.dart` (service, CRUD)

**Analog:** same file — extend with ~13 new methods after line 143

**Existing list-fetch pattern** (lines 113-125 — `fetchInvitations`):
```dart
Future<List<GroupInvitation>> fetchInvitations() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/groups/invitations'),
  );
  final data = r.data;
  final items =
      data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items
      .cast<Map<String, dynamic>>()
      .map(GroupInvitation.fromJson)
      .toList();
}
```

**Existing create pattern** (lines 127-136 — `createInvitation`):
```dart
Future<GroupInvitation> createInvitation({String? role}) async {
  final r = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/groups/invitations',
      data: role != null ? {'role': role} : {},
    ),
  );
  return GroupInvitation.fromJson(r.data ?? {});
}
```

**Existing delete pattern** (lines 138-143 — `deleteInvitation`):
```dart
Future<void> deleteInvitation(String id) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/groups/invitations/$id'),
  );
}
```

**Existing _guard pattern** (lines 145-155):
```dart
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

**New methods to add** (roles: 5, notifiers: 5, shares: 3):
```dart
// --- Roles ---
Future<List<GroupRole>> fetchRoles() async {
  final r = await _guard(() => _dio.get<dynamic>('/api/v1/roles'));
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(GroupRole.fromJson).toList();
}

Future<List<RolePermissionCategory>> fetchPermissions() async {
  final r = await _guard(() => _dio.get<dynamic>('/api/v1/permissions'));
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

// --- Notifiers ---
Future<List<GroupNotifier>> fetchNotifiers() async {
  final r = await _guard(() => _dio.get<dynamic>('/api/v1/notifiers'));
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(GroupNotifier.fromJson).toList();
}

Future<GroupNotifier> createNotifier(String name, String url, bool isActive) async {
  final r = await _guard(() => _dio.post<Map<String, dynamic>>(
    '/api/v1/notifiers', data: {'name': name, 'url': url, 'isActive': isActive},
  ));
  return GroupNotifier.fromJson(r.data ?? {});
}

Future<void> updateNotifier(String id, {required String name, String? url, required bool isActive}) async {
  await _guard(() => _dio.put<void>(
    '/api/v1/notifiers/$id',
    data: {'name': name, if (url != null) 'url': url, 'isActive': isActive},
  ));
}

Future<void> deleteNotifier(String id) async {
  await _guard(() => _dio.delete<void>('/api/v1/notifiers/$id'));
}

Future<void> testNotifier(String id) async {
  await _guard(() => _dio.post<void>('/api/v1/notifiers/test', data: {'id': id}));
}

// --- Shares ---
Future<List<GroupShare>> fetchShares() async {
  final r = await _guard(() => _dio.get<dynamic>('/api/v1/shares'));
  final data = r.data;
  final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(GroupShare.fromJson).toList();
}

Future<GroupShare> createShare() async {
  final r = await _guard(() => _dio.post<Map<String, dynamic>>('/api/v1/shares', data: {}));
  return GroupShare.fromJson(r.data ?? {});
}

Future<void> deleteShare(String id) async {
  await _guard(() => _dio.delete<void>('/api/v1/shares/$id'));
}
```

---

### `lib/features/settings/controllers/roles_controller.dart` (controller, CRUD)

**Analog:** `lib/features/settings/controllers/invites_controller.dart` (lines 1-107) — exact clone, adapted for roles

**Imports pattern** (invites_controller.dart lines 1-4):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/settings_repository.dart';
import '../models/settings_models.dart';
```

**State class pattern** (invites_controller.dart lines 6-41):
```dart
class RolesState {
  const RolesState({
    required this.roles,
    required this.permissions,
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
  final List<RolePermissionCategory> permissions;   // extra vs InvitesState
  final bool isSubmitting;
  final String? deletingId;
  final String? sectionError;

  RolesState copyWith({
    AsyncValue<List<GroupRole>>? roles,
    List<RolePermissionCategory>? permissions,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) { ... }
}
```

**Provider pattern** (invites_controller.dart lines 43-48):
```dart
final rolesControllerProvider =
    StateNotifierProvider<RolesController, RolesState>((ref) {
  return RolesController(repository: ref.read(settingsRepositoryProvider))..load();
});
```

**load() pattern** (invites_controller.dart lines 57-65 — parallel fetch for roles + permissions):
```dart
Future<void> load() async {
  state = state.copyWith(roles: const AsyncLoading());
  try {
    final results = await Future.wait([
      _repository.fetchRoles(),
      _repository.fetchPermissions(),
    ]);
    state = state.copyWith(
      roles: AsyncData(results[0] as List<GroupRole>),
      permissions: results[1] as List<RolePermissionCategory>,
    );
  } catch (error, stack) {
    state = state.copyWith(roles: AsyncError(error, stack));
  }
}
```

**createRole() — adapted from createInvitation()** (invites_controller.dart lines 67-81):
```dart
Future<void> createRole(String name, String description, List<String> permissions) async {
  state = state.copyWith(isSubmitting: true, clearSectionError: true);
  try {
    final newRole = await _repository.createRole(name, description, permissions);
    final current = state.roles.valueOrNull ?? [];
    state = state.copyWith(
      roles: AsyncData([newRole, ...current]),
      isSubmitting: false,
    );
  } catch (error) {
    state = state.copyWith(isSubmitting: false, sectionError: error.toString());
  }
}
```

**deleteRole() — copy deleteInvitation()** (invites_controller.dart lines 84-106), replacing type/id references.

**updateRole() — new method, no analog in InvitesController:**
```dart
Future<void> updateRole(String id, String name, String description, List<String> permissions) async {
  state = state.copyWith(isSubmitting: true, clearSectionError: true);
  try {
    await _repository.updateRole(id, name, description, permissions);
    final current = state.roles.valueOrNull ?? [];
    final updated = current.map((r) => r.id == id
        ? r.copyWith(name: name, description: description, permissions: permissions)
        : r).toList();
    state = state.copyWith(roles: AsyncData(updated), isSubmitting: false);
  } catch (error) {
    state = state.copyWith(isSubmitting: false, sectionError: error.toString());
  }
}
```

---

### `lib/features/settings/controllers/notifiers_controller.dart` (controller, CRUD)

**Analog:** `lib/features/settings/controllers/invites_controller.dart` — same structure, extra fields

**State additions vs InvitesState:**
- `notifiers: AsyncValue<List<GroupNotifier>>` (instead of `invitations`)
- `isSubmitting: bool` (rename from `isCreating`)
- `testingId: String?` (new — tracks which notifier is being tested)
- `deletingId: String?` (same)

**toggleActive() — new method:**
```dart
Future<void> toggleActive(String id, bool isActive) async {
  final current = state.notifiers.valueOrNull ?? [];
  final notifier = current.firstWhere((n) => n.id == id);
  // Optimistic update
  state = state.copyWith(
    notifiers: AsyncData(current.map((n) => n.id == id ? n.copyWith(isActive: isActive) : n).toList()),
  );
  try {
    await _repository.updateNotifier(id, name: notifier.name, isActive: isActive);
  } catch (error) {
    // Roll back
    state = state.copyWith(
      notifiers: AsyncData(current),
      sectionError: error.toString(),
    );
  }
}
```

**testNotifier() — new method:**
```dart
Future<void> testNotifier(String id) async {
  state = state.copyWith(testingId: id);
  try {
    await _repository.testNotifier(id);
    state = state.copyWith(clearTestingId: true);
  } catch (error) {
    state = state.copyWith(clearTestingId: true, sectionError: error.toString());
  }
}
```

---

### `lib/features/settings/controllers/shares_controller.dart` (controller, CRUD)

**Analog:** `lib/features/settings/controllers/invites_controller.dart` — simplest variant (no update)

**State:** `shares: AsyncValue<List<GroupShare>>`, `isCreating: bool`, `deletingId: String?`, `sectionError: String?`

**revokeShare() — optimistic delete with rollback** (adapted from deleteInvitation, lines 84-106):
```dart
Future<void> revokeShare(String id) async {
  final current = state.shares.valueOrNull ?? [];
  final removed = current.firstWhere((s) => s.id == id);
  state = state.copyWith(
    shares: AsyncData(current.where((s) => s.id != id).toList()),
    deletingId: id,
  );
  try {
    await _repository.deleteShare(id);
    state = state.copyWith(clearDeletingId: true);
  } catch (error) {
    // Re-add on failure
    state = state.copyWith(
      shares: AsyncData([...current]),
      clearDeletingId: true,
      sectionError: error.toString(),
    );
  }
}
```

---

### `lib/features/settings/ui/roles_screen.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/invites_screen.dart` (lines 1-153) — exact structure

**Imports pattern** (invites_screen.dart lines 1-8):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/roles_controller.dart';
import 'widgets/role_list_tile.dart';
```

**Screen scaffold pattern** (invites_screen.dart lines 10-59):
```dart
class RolesScreen extends ConsumerWidget {
  const RolesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(rolesControllerProvider);
    final notifier = ref.read(rolesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rolesTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showRoleDialog(context, ref),
        tooltip: l10n.roleCreate,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.roles.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
                data: (roles) {
                  if (roles.isEmpty) return _buildEmpty(context, theme, colorScheme);
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: roles.length,
                    itemBuilder: (_, i) => RoleListTile(role: roles[i]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
```

**_showRoleDialog() with StatefulBuilder + ExpansionTile + Consumer** (invites_screen.dart lines 93-152 is the StatefulBuilder pattern):
```dart
void _showRoleDialog(BuildContext context, WidgetRef ref, {GroupRole? existing}) {
  final categories = ref.read(rolesControllerProvider).permissions;
  final nameCtrl = TextEditingController(text: existing?.name ?? '');
  final descCtrl = TextEditingController(text: existing?.description ?? '');
  final selected = <String>{...?existing?.permissions};

  showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(existing == null ? l10n.roleCreateTitle : l10n.roleEditTitle),
      content: StatefulBuilder(
        builder: (context, setStateLocal) => SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: InputDecoration(labelText: l10n.roleName)),
              TextField(controller: descCtrl, decoration: InputDecoration(labelText: l10n.roleDescription)),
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
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
        Consumer(builder: (context, ref, _) {   // Consumer inside dialog — established pattern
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
                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : Text(existing == null ? l10n.roleCreate : l10n.save),
          );
        }),
      ],
    ),
  );
}
```

---

### `lib/features/settings/ui/notifiers_screen.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/invites_screen.dart` — same scaffold, dialog simpler

**Dialog pattern** — single AlertDialog with name TextField, URL TextField + subtitle, isActive Switch inside StatefulBuilder. Consumer in actions (same as invites_screen.dart lines 124-148).

---

### `lib/features/settings/ui/shares_screen.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/invites_screen.dart` — same scaffold, no edit action

**Create dialog** — minimal: no fields (POST with empty body). FAB calls `_showCreateDialog` which shows AlertDialog with just a confirm button + Consumer for loading state.

---

### `lib/features/settings/ui/widgets/role_list_tile.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/widgets/member_list_tile.dart` (lines 1-155)

**Imports pattern** (member_list_tile.dart lines 1-9):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/roles_controller.dart';
import '../../models/settings_models.dart';
```

**ListTile trailing with conditional edit/delete** (member_list_tile.dart lines 50-58):
```dart
trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    _buildRoleChip(...),
    const SizedBox(width: HoomiSpacing.xs),
    _buildRemoveButton(...),
  ],
),
```

**isSystem guard — hide Edit/Delete** (adapted from member_list_tile.dart line 109 `if (isSelf) return ...`):
```dart
// In role_list_tile.dart trailing:
if (!role.isSystem) ...[
  IconButton(icon: Icon(Icons.edit_outlined), onPressed: () => onEdit(role)),
  IconButton(icon: Icon(Icons.delete_outline, color: colorScheme.error), onPressed: () => notifier.deleteRole(role.id)),
] else
  Icon(Icons.lock_outline, color: colorScheme.onSurfaceVariant),
```

**isDeleting spinner pattern** (member_list_tile.dart lines 110-115):
```dart
if (isRemoving) {
  return const SizedBox(
    width: 16,
    height: 16,
    child: CircularProgressIndicator(strokeWidth: 2),
  );
}
```

---

### `lib/features/settings/ui/widgets/notifier_list_tile.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/widgets/invitation_list_tile.dart` (lines 1-123)

**Imports pattern** (invitation_list_tile.dart lines 1-11):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/notifiers_controller.dart';
import '../../models/settings_models.dart';
```

**ConsumerWidget build** (invitation_list_tile.dart lines 12-55):
```dart
class NotifierListTile extends ConsumerWidget {
  const NotifierListTile({super.key, required this.notifier});
  final GroupNotifier notifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notifiersControllerProvider);
    // trailing: Switch (toggleActive) + IconButton (test) + IconButton (edit) + IconButton (delete)
  }
```

**Switch trailing for toggleActive** (new, no exact analog but standard Flutter pattern):
```dart
Switch(
  value: notifier.isActive,
  onChanged: (v) => ref.read(notifiersControllerProvider.notifier).toggleActive(notifier.id, v),
),
```

**Test button with testingId spinner** (same pattern as isDeleting spinner in invitation_list_tile.dart lines 110-118):
```dart
final isTesting = state.testingId == notifier.id;
isTesting
    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
    : IconButton(
        icon: const Icon(Icons.send_outlined),
        onPressed: () async {
          await ref.read(notifiersControllerProvider.notifier).testNotifier(notifier.id);
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.notifierTestSuccess)),
            );
          }
        },
      ),
```

---

### `lib/features/settings/ui/widgets/share_list_tile.dart` (component, request-response)

**Analog:** `lib/features/settings/ui/widgets/invitation_list_tile.dart` (lines 1-123) — nearest exact clone

**Token preview pattern** (invitation_list_tile.dart lines 25-27):
```dart
final tokenLength = share.shareToken.length;
final tokenPreview =
    '${share.shareToken.substring(0, tokenLength > 8 ? 8 : tokenLength)}...';
```

**Copy link pattern** (invitation_list_tile.dart lines 93-103):
```dart
Future<void> _copyShareLink(BuildContext context, WidgetRef ref) async {
  final baseUrl = ref.read(dioProvider).options.baseUrl;
  final link = '$baseUrl/share/${share.shareToken}';
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.shareLinkCopied)),
    );
  }
}
```
(Import `../../../../core/api/dio_provider.dart` — same as invitation_list_tile.dart line 6)

**Expiry subtitle pattern** (invitation_list_tile.dart lines 57-79 — `_buildExpiryText`): copy verbatim, swap `invitation.expiresAt` → `share.expiresAt`.

**Delete button** (invitation_list_tile.dart lines 105-122 — `_buildDeleteButton`):
```dart
Widget _buildDeleteButton(SharesController notifier, ColorScheme colorScheme, bool isDeleting) {
  if (isDeleting) {
    return const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2));
  }
  return IconButton(
    icon: Icon(Icons.delete_outline, color: colorScheme.error),
    onPressed: () => notifier.revokeShare(share.id),
    tooltip: 'Revoke',
  );
}
```

---

### `lib/core/routing/app_router.dart` (config, request-response)

**Analog:** same file — two insertion points

**AppRoutes class extension** (after line 331 — `settingsInvites`):
```dart
static const settingsRoles = '/settings/roles';
static const settingsNotifiers = '/settings/notifiers';
static const settingsShares = '/settings/shares';
```

**GoRoute children** (after line 162 — `invites` GoRoute, inside `AppRoutes.settings` routes list):
```dart
GoRoute(
  path: 'roles',
  builder: (context, state) => const RolesScreen(),
),
GoRoute(
  path: 'notifiers',
  builder: (context, state) => const NotifiersScreen(),
),
GoRoute(
  path: 'shares',
  builder: (context, state) => const SharesScreen(),
),
```

**Import additions** (after line 30 — `invites_screen.dart` import):
```dart
import '../../features/settings/ui/roles_screen.dart';
import '../../features/settings/ui/notifiers_screen.dart';
import '../../features/settings/ui/shares_screen.dart';
```

**NOTE:** Do NOT add new entries to `_protectedPaths`. Line 413 already covers `/settings/*` via `path.startsWith('${AppRoutes.settings}/')`.

---

### `lib/features/settings/ui/settings_screen.dart` (component, request-response)

**Analog:** same file — insert after line 58 (`invitesTile` ListTile)

**Section header pattern** (settings_screen.dart lines 40-41):
```dart
const Divider(),
_SectionHeader(title: l10n.settingsSectionAccessControl),  // new l10n key
```

**New ListTile entries** (copy pattern from lines 41-58):
```dart
ListTile(
  leading: const Icon(Icons.admin_panel_settings_outlined),
  title: Text(l10n.rolesTile),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsRoles),
),
ListTile(
  leading: const Icon(Icons.webhook_outlined),
  title: Text(l10n.notifiersTile),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsNotifiers),
),
ListTile(
  leading: const Icon(Icons.share_outlined),
  title: Text(l10n.sharesTile),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsShares),
),
```

**Insertion point:** After the `invitesTile` ListTile (line 58), before `const Divider()` + `_SectionHeader(title: l10n.settingsSectionAppearance)` (line 59).

---

### `lib/l10n/app_en.arb` (config)

**Analog:** same file — append ~30 new keys

**Existing key format** (app_en.arb pattern):
```json
"rolesTitle": "Roles",
"rolesTile": "Roles",
"roleCreate": "Create Role",
"roleCreateTitle": "Create Role",
"roleEditTitle": "Edit Role",
"roleName": "Name",
"roleDescription": "Description",
"rolesEmpty": "No custom roles yet",
"rolesEmptyHint": "Tap + to create a custom role.",
"notifiersTitle": "Notifiers",
"notifiersTile": "Notifiers",
"notifierCreate": "Create Notifier",
"notifierCreateTitle": "Create Notifier",
"notifierEditTitle": "Edit Notifier",
"notifierName": "Name",
"notifierUrl": "URL",
"notifierUrlHint": "Shoutrrr URL (e.g. ntfy://topic)",
"notifierIsActive": "Active",
"notifierTestSuccess": "Test sent successfully",
"notifierTestFailed": "Test failed",
"notifiersEmpty": "No notifiers configured",
"notifiersEmptyHint": "Tap + to add a webhook notifier.",
"sharesTitle": "Shared Links",
"sharesTile": "Shared Links",
"shareCreate": "Create Link",
"shareCreateTitle": "Create Shared Link",
"shareLinkCopied": "Link copied",
"sharesEmpty": "No shared links",
"sharesEmptyHint": "Tap + to create a public share link.",
"settingsSectionAccessControl": "Access Control",
"save": "Save",
"cancel": "Cancel"
```

Also add corresponding AR entries to `lib/l10n/app_ar.arb`.

---

### `test/features/settings/roles_controller_test.dart` (test)

**Analog:** `test/features/settings/invites_controller_test.dart` (lines 1-91) — exact structure

**Test file structure** (invites_controller_test.dart lines 1-11):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/roles_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}
```

**setUp pattern** (invites_controller_test.dart lines 28-37):
```dart
setUp(() {
  mockRepo = MockSettingsRepository();
  container = ProviderContainer(
    overrides: [
      rolesControllerProvider.overrideWith(
        (ref) => RolesController(repository: mockRepo),
      ),
    ],
  );
});
tearDown(() => container.dispose());
```

**Test cases to implement:**
```dart
// ROL-01: load() populates roles + permissions
when(() => mockRepo.fetchRoles()).thenAnswer((_) async => [role1, role2]);
when(() => mockRepo.fetchPermissions()).thenAnswer((_) async => [cat1]);
await container.read(rolesControllerProvider.notifier).load();
expect(state.roles, isA<AsyncData<List<GroupRole>>>());
expect(state.permissions.length, 1);

// ROL-02: createRole() prepends to list
// ROL-03: deleteRole() removes from list (same pattern as INV-03)
```

---

### `test/features/settings/notifiers_controller_test.dart` (test)

**Analog:** `test/features/settings/invites_controller_test.dart`

**Extra test cases:**
```dart
// NOT-03: toggleActive() calls updateNotifier with new isActive value
when(() => mockRepo.updateNotifier(any(), name: any(named: 'name'), isActive: any(named: 'isActive')))
    .thenAnswer((_) async {});
await notifier.toggleActive(notifier1.id, false);
verify(() => mockRepo.updateNotifier(notifier1.id, name: notifier1.name, isActive: false)).called(1);

// NOT-04: testNotifier() sets testingId then clears it
when(() => mockRepo.testNotifier(any())).thenAnswer((_) async {});
final future = notifier.testNotifier(notifier1.id);
expect(container.read(notifiersControllerProvider).testingId, notifier1.id);
await future;
expect(container.read(notifiersControllerProvider).testingId, isNull);
```

---

### `test/features/settings/shares_controller_test.dart` (test)

**Analog:** `test/features/settings/invites_controller_test.dart`

**Extra test case:**
```dart
// SHR-02: revokeShare() removes optimistically, re-adds on error
when(() => mockRepo.deleteShare(any())).thenThrow(Exception('Network error'));
await notifier.revokeShare(share1.id);
final list = (state.shares as AsyncData<List<GroupShare>>).value;
expect(list.any((s) => s.id == share1.id), isTrue);  // re-added
expect(state.sectionError, isNotNull);
```

---

### `test/core/routing/settings_roles_route_test.dart` (test)

**Analog:** `test/core/routing/settings_collection_route_test.dart` (lines 1-194) — exact clone

**Key pattern** (settings_collection_route_test.dart lines 138-193):
```dart
testWidgets('RTE-XX: navigating to /settings/roles renders RolesScreen', (tester) async {
  // same stub setup as settings_collection_route_test.dart lines 150-186
  final container = ProviderContainer();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => authController),
        // ... same stubs ...
        appRouterInitialLocationProvider.overrideWith(
          (ref) => AppRoutes.settingsRoles,
        ),
        // Also override rolesControllerProvider to avoid real HTTP
        rolesControllerProvider.overrideWith(
          (ref) => RolesController(repository: mockRepo),
        ),
      ],
      child: const KeyedSubtree(
        key: ValueKey('/settings/roles'),
        child: HoomiApp(),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
  expect(find.byType(RolesScreen), findsOneWidget);
});
```

Repeat for `settingsNotifiers` → `NotifiersScreen` and `settingsShares` → `SharesScreen` — all 3 can live in one file.

---

## Shared Patterns

### Authentication / Route Guard
**Source:** `lib/core/routing/app_router.dart` line 413
**Apply to:** `app_router.dart` — no action needed; `_isProtectedPath` already guards all `/settings/*` paths via wildcard.
```dart
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.settings}/') ||   // covers /settings/roles, /settings/notifiers, /settings/shares
      ...
}
```

### Error Banner (screen-level)
**Source:** `lib/features/auth/ui/auth_error_banner.dart`
**Apply to:** `roles_screen.dart`, `notifiers_screen.dart`, `shares_screen.dart`
```dart
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

### SnackBar (inline action results)
**Source:** `lib/features/settings/ui/widgets/invitation_list_tile.dart` lines 97-102
**Apply to:** `notifier_list_tile.dart` (test result), `share_list_tile.dart` (copy result)
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(l10n.someKey)),
);
```

### AsyncValue.when() loading/error/data
**Source:** `lib/features/settings/ui/invites_screen.dart` lines 37-54
**Apply to:** All 3 new screens
```dart
state.roles.when(
  loading: () => const Center(child: CircularProgressIndicator()),
  error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
  data: (items) { ... },
),
```

### StatefulBuilder + Consumer inside AlertDialog
**Source:** `lib/features/settings/ui/invites_screen.dart` lines 100-148
**Apply to:** `roles_screen.dart` (permissions dialog), `notifiers_screen.dart` (create/edit dialog)
- `StatefulBuilder` for local checkbox/field state
- `Consumer` inside `actions` for loading state watching

### _guard() error wrapping
**Source:** `lib/features/settings/data/settings_repository.dart` lines 145-155
**Apply to:** All new repository methods (no new code needed — existing method, just call it)

### Clipboard + dioProvider.baseUrl
**Source:** `lib/features/settings/ui/widgets/invitation_list_tile.dart` lines 93-103
**Apply to:** `share_list_tile.dart`
```dart
import 'package:flutter/services.dart';
import '../../../../core/api/dio_provider.dart';
// ...
final baseUrl = ref.read(dioProvider).options.baseUrl;
await Clipboard.setData(ClipboardData(text: '$baseUrl/share/${share.shareToken}'));
```

### RefreshIndicator + AlwaysScrollableScrollPhysics
**Source:** `lib/features/settings/ui/invites_screen.dart` lines 35-55
**Apply to:** All 3 new screens
```dart
RefreshIndicator(
  onRefresh: () async => notifier.load(),
  child: ListView.builder(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: const EdgeInsets.only(bottom: 80),
    ...
  ),
),
```

---

## No Analog Found

All files have close analogs. No entries.

---

## Metadata

**Analog search scope:** `lib/features/settings/`, `lib/core/routing/`, `test/features/settings/`, `test/core/routing/`
**Files scanned:** 10 source files, 2 test files
**Pattern extraction date:** 2026-05-16
