# Phase 23: Settings — Collection, Members, Invites - Pattern Map

**Mapped:** 2026-05-16
**Files analyzed:** 11 new/modified files + 4 test files
**Analogs found:** 11 / 11

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/settings/models/settings_models.dart` | model | CRUD | `lib/features/profile/models/security_models.dart` | exact |
| `lib/features/settings/data/settings_repository.dart` | repository | CRUD | `lib/features/profile/data/security_repository.dart` | exact |
| `lib/features/settings/controllers/collection_controller.dart` | controller | request-response | `lib/features/profile/data/security_controller.dart` | exact |
| `lib/features/settings/controllers/members_controller.dart` | controller | CRUD | `lib/features/profile/data/security_controller.dart` | exact |
| `lib/features/settings/controllers/invites_controller.dart` | controller | CRUD | `lib/features/profile/data/security_controller.dart` | exact |
| `lib/features/settings/ui/collection_screen.dart` | screen | request-response | `lib/features/profile/ui/security_screen.dart` | role-match |
| `lib/features/settings/ui/members_screen.dart` | screen | CRUD | `lib/features/profile/ui/security_screen.dart` | role-match |
| `lib/features/settings/ui/invites_screen.dart` | screen | CRUD | `lib/features/profile/ui/security_screen.dart` | role-match |
| `lib/features/settings/ui/settings_screen.dart` | screen | request-response | `lib/features/settings/ui/settings_screen.dart` (self) | exact |
| `lib/core/routing/app_router.dart` | config | request-response | `lib/core/routing/app_router.dart` (self) | exact |
| `lib/l10n/arb/app_en.arb` + `app_ar.arb` | localization | — | existing ARB files | exact |
| `test/features/settings/collection_controller_test.dart` | test | — | `test/features/profile/security_controller_test.dart` | exact |
| `test/features/settings/members_controller_test.dart` | test | — | `test/features/profile/security_controller_test.dart` | exact |
| `test/features/settings/invites_controller_test.dart` | test | — | `test/features/profile/security_controller_test.dart` | exact |
| `test/core/routing/settings_collection_route_test.dart` | test | — | `test/core/routing/reports_route_test.dart` | exact |

**Note on file placement:** RESEARCH.md places controllers under `lib/features/settings/controllers/` but CONTEXT.md lists no explicit subdirectory. The analog (security_controller.dart) lives under `lib/features/profile/data/`. Planner must decide: `data/` (matches analog) or `controllers/` (RESEARCH.md). Either is valid; pick one and be consistent.

---

## Pattern Assignments

### `lib/features/settings/models/settings_models.dart` (model, CRUD)

**Analog:** `lib/features/profile/models/security_models.dart`

**File header + part declarations** (lines 1–6 of security_models.dart → adapt):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';
```

**Existing model to preserve** (lines 1–19 of settings_models.dart):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';

@freezed
class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}
```

**Freezed model pattern** (lines 11–19 of security_models.dart → copy shape):
```dart
@freezed
class TwoFactorStatus with _$TwoFactorStatus {
  const factory TwoFactorStatus({
    required bool totpEnabled,
    required int webauthnCount,
    required int recoveryCodesRemaining,
  }) = _TwoFactorStatus;

  factory TwoFactorStatus.fromJson(Map<String, dynamic> json) =>
      _$TwoFactorStatusFromJson(json);
}
```

**Apply this pattern to add below UserUpdateRequest:**
```dart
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

**CRITICAL:** Run `dart run build_runner build --delete-conflicting-outputs` after editing before any screen code.

---

### `lib/features/settings/data/settings_repository.dart` (repository, CRUD)

**Analog:** `lib/features/profile/data/security_repository.dart`

**Imports + provider** (lines 1–11 of settings_repository.dart — already correct, no change):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../auth/models/auth_models.dart';
import '../models/settings_models.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.read(dioProvider));
});
```

**_guard() pattern** (lines 55–65 of settings_repository.dart — already present, do NOT duplicate):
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

**GET direct object pattern** (lines 18–24 of security_repository.dart):
```dart
Future<TwoFactorStatus> fetch2FAStatus() async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/2fa/status'),
  );
  return TwoFactorStatus.fromJson(r.data ?? const {});
}
```
Apply to: `fetchGroup()` → `GroupInfo.fromJson(r.data ?? const {})` at `/api/v1/groups`

**DELETE 204 void pattern** (lines 46–48 of security_repository.dart):
```dart
Future<void> disableTotp() async {
  await _guard(() => _dio.delete<void>('/api/v1/users/self/totp'));
}
```
Apply to: `removeMember(String id)` at `/api/v1/groups/members/$id` and `deleteInvitation(String id)` at `/api/v1/groups/invitations/$id`

**PUT 204 void pattern** (lines 42–53 of settings_repository.dart):
```dart
Future<void> changePassword({
  required String current,
  required String newPassword,
}) async {
  await _guard(
    () => _dio.put<void>(
      '/api/v1/users/change-password',
      data: {'current': current, 'new': newPassword},
    ),
  );
}
```
Apply to: `updateGroup(...)` at `/api/v1/groups` and `updateMemberRole(String id, String role)` at `/api/v1/groups/members/$id/role`

**GET list with Results wrapper defensive pattern** (lines 62–70 of security_repository.dart):
```dart
Future<List<AuthLink>> fetchAuthLinks() async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/auth-links'),
  );
  final items = r.data?['items'] as List? ?? [];
  return items
      .map((e) => AuthLink.fromJson(e as Map<String, dynamic>))
      .toList();
}
```
Apply to: `fetchMembers()` and `fetchInvitations()` — but use defensive shape check (bare list OR Results wrapper):
```dart
Future<List<GroupMember>> fetchMembers() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/groups/members'),
  );
  final data = r.data;
  final items = data is List
      ? data
      : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items
      .map((e) => GroupMember.fromJson(e as Map<String, dynamic>))
      .toList();
}
```

**POST returning object pattern** (lines 25–31 of security_repository.dart):
```dart
Future<TotpSetupResponse> setupTotp() async {
  final r = await _guard(
    () => _dio.post<Map<String, dynamic>>('/api/v1/users/self/totp/setup'),
  );
  return TotpSetupResponse.fromJson(r.data ?? const {});
}
```
Apply to: `createInvitation({String? role})` at `/api/v1/groups/invitations` → returns `GroupInvitation`

---

### `lib/features/settings/controllers/collection_controller.dart` (controller, request-response)

**Analog:** `lib/features/profile/data/security_controller.dart`

**Imports** (lines 1–5 of security_controller.dart → adapt):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/settings_repository.dart';
import '../models/settings_models.dart';
```

**State class shape** (lines 17–70 of security_controller.dart → adapt to CollectionState):
```dart
class CollectionState {
  const CollectionState({
    required this.groupInfo,
    this.isSaving = false,
    this.sectionError,
  });

  const CollectionState.initial()
    : groupInfo = const AsyncLoading(),
      isSaving = false,
      sectionError = null;

  final AsyncValue<GroupInfo> groupInfo;
  final bool isSaving;
  final String? sectionError;

  CollectionState copyWith({
    AsyncValue<GroupInfo>? groupInfo,
    bool? isSaving,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return CollectionState(
      groupInfo: groupInfo ?? this.groupInfo,
      isSaving: isSaving ?? this.isSaving,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}
```

**Provider declaration** (lines 76–82 of security_controller.dart → adapt):
```dart
final collectionControllerProvider =
    StateNotifierProvider<CollectionController, CollectionState>((ref) {
      return CollectionController(
        repository: ref.read(settingsRepositoryProvider),
      )..load();
    });
```

**Controller class + load** (lines 88–126 of security_controller.dart → adapt):
```dart
class CollectionController extends StateNotifier<CollectionState> {
  CollectionController({required SettingsRepository repository})
      : _repository = repository,
        super(const CollectionState.initial());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(groupInfo: const AsyncLoading());
    try {
      final data = await _repository.fetchGroup();
      state = state.copyWith(groupInfo: AsyncData(data));
    } catch (error, stack) {
      state = state.copyWith(groupInfo: AsyncError(error, stack));
    }
  }

  Future<void> save({
    required String name,
    required String currency,
    required int warrantyAlertDays,
  }) async {
    state = state.copyWith(isSaving: true, clearSectionError: true);
    try {
      await _repository.updateGroup(
        name: name,
        currency: currency,
        warrantyAlertDays: warrantyAlertDays,
      );
      // Reload to reflect server-confirmed values
      await load();
      state = state.copyWith(isSaving: false);
    } catch (error) {
      state = state.copyWith(isSaving: false, sectionError: error.toString());
    }
  }
}
```

---

### `lib/features/settings/controllers/members_controller.dart` (controller, CRUD)

**Analog:** `lib/features/profile/data/security_controller.dart`

**State class** (same shape as SecurityState but typed for members):
```dart
class MembersState {
  const MembersState({
    required this.members,
    this.searchQuery = '',
    this.isRemoving = false,
    this.removingId,
    this.sectionError,
  });

  const MembersState.initial()
    : members = const AsyncLoading(),
      searchQuery = '',
      isRemoving = false,
      removingId = null,
      sectionError = null;

  final AsyncValue<List<GroupMember>> members;
  final String searchQuery;
  final bool isRemoving;
  final String? removingId;
  final String? sectionError;

  MembersState copyWith({
    AsyncValue<List<GroupMember>>? members,
    String? searchQuery,
    bool? isRemoving,
    String? removingId,
    bool clearRemovingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return MembersState(
      members: members ?? this.members,
      searchQuery: searchQuery ?? this.searchQuery,
      isRemoving: isRemoving ?? this.isRemoving,
      removingId: clearRemovingId ? null : (removingId ?? this.removingId),
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}
```

**Provider — reads currentUserId from authControllerProvider** (from RESEARCH.md Pitfall 3):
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

**Optimistic delete pattern** (lines 183–196 of security_controller.dart → adapt):
```dart
Future<void> removeMember(String memberId) async {
  state = state.copyWith(
    isRemoving: true,
    removingId: memberId,
    clearSectionError: true,
  );
  try {
    await _repository.removeMember(memberId);
    final current = state.members;
    if (current is AsyncData<List<GroupMember>>) {
      final updated =
          current.value.where((m) => m.id != memberId).toList();
      state = state.copyWith(
        members: AsyncData(updated),
        isRemoving: false,
        clearRemovingId: true,
      );
    }
  } catch (error) {
    state = state.copyWith(
      isRemoving: false,
      clearRemovingId: true,
      sectionError: error.toString(),
    );
  }
}
```

**Client-side filter getter** (derived from RESEARCH.md Pattern 1):
```dart
List<GroupMember> get filteredMembers {
  final q = state.searchQuery.toLowerCase();
  if (q.isEmpty) return state.members.valueOrNull ?? [];
  return (state.members.valueOrNull ?? [])
      .where((m) =>
          m.name.toLowerCase().contains(q) ||
          m.email.toLowerCase().contains(q))
      .toList();
}

void setSearchQuery(String q) {
  state = state.copyWith(searchQuery: q);
}
```

---

### `lib/features/settings/controllers/invites_controller.dart` (controller, CRUD)

**Analog:** `lib/features/profile/data/security_controller.dart`

**State class:**
```dart
class InvitesState {
  const InvitesState({
    required this.invitations,
    this.isCreating = false,
    this.deletingId,
    this.sectionError,
  });

  const InvitesState.initial()
    : invitations = const AsyncLoading(),
      isCreating = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<GroupInvitation>> invitations;
  final bool isCreating;
  final String? deletingId;
  final String? sectionError;

  InvitesState copyWith({
    AsyncValue<List<GroupInvitation>>? invitations,
    bool? isCreating,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return InvitesState(
      invitations: invitations ?? this.invitations,
      isCreating: isCreating ?? this.isCreating,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}
```

**Prepend-on-create pattern** (mirror of optimistic delete but for list prepend):
```dart
Future<void> createInvitation({String? role}) async {
  state = state.copyWith(isCreating: true, clearSectionError: true);
  try {
    final newInvite = await _repository.createInvitation(role: role);
    final current = state.invitations.valueOrNull ?? [];
    state = state.copyWith(
      invitations: AsyncData([newInvite, ...current]),
      isCreating: false,
    );
  } catch (error) {
    state = state.copyWith(isCreating: false, sectionError: error.toString());
  }
}
```

**Optimistic delete** (same pattern as deleteAuthLink, lines 183–196 of security_controller.dart):
```dart
Future<void> deleteInvitation(String invitationId) async {
  state = state.copyWith(deletingId: invitationId, clearSectionError: true);
  try {
    await _repository.deleteInvitation(invitationId);
    final current = state.invitations;
    if (current is AsyncData<List<GroupInvitation>>) {
      final updated =
          current.value.where((i) => i.id != invitationId).toList();
      state = state.copyWith(
        invitations: AsyncData(updated),
        clearDeletingId: true,
      );
    }
  } catch (error) {
    state = state.copyWith(
      clearDeletingId: true,
      sectionError: error.toString(),
    );
  }
}
```

---

### `lib/features/settings/ui/collection_screen.dart` (screen, request-response)

**Analog:** `lib/features/profile/ui/security_screen.dart`

**Imports** (lines 1–8 of security_screen.dart → adapt):
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/collection_controller.dart';
import '../models/settings_models.dart';
```

**Screen scaffold + RefreshIndicator** (lines 13–57 of security_screen.dart → adapt):
```dart
class CollectionScreen extends ConsumerStatefulWidget {
  const CollectionScreen({super.key});

  @override
  ConsumerState<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends ConsumerState<CollectionScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _warrantyDaysController;
  String? _selectedCurrency;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _warrantyDaysController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _warrantyDaysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(collectionControllerProvider);
    // Pre-populate form once data arrives
    ref.listen<CollectionState>(collectionControllerProvider, (prev, next) {
      final info = next.groupInfo.valueOrNull;
      if (info != null && prev?.groupInfo.valueOrNull == null) {
        _nameController.text = info.name;
        _warrantyDaysController.text = info.warrantyAlertDays.toString();
        setState(() => _selectedCurrency = info.currency);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.collectionSettingsTitle),
        actions: [
          TextButton(
            onPressed: state.isSaving ? null : _onSave,
            child: state.isSaving
                ? const SizedBox(
                    width: 16, height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.collectionSaveButton),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(collectionControllerProvider.notifier).load();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.sectionError != null)
                  AuthErrorBanner(message: state.sectionError!),
                // Form fields rendered only when data is loaded
                state.groupInfo.when(
                  loading: () => const LinearProgressIndicator(),
                  error: (e, _) => AuthErrorBanner(message: e.toString()),
                  data: (_) => _buildForm(context, l10n),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

**AuthErrorBanner usage** (line 41–42 of security_screen.dart):
```dart
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

---

### `lib/features/settings/ui/members_screen.dart` (screen, CRUD)

**Analog:** `lib/features/profile/ui/security_screen.dart`

**Core scaffold structure** (lines 26–57 of security_screen.dart → adapt for Column layout with SearchBar):
```dart
class MembersScreen extends ConsumerWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(membersControllerProvider);
    final notifier = ref.read(membersControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.membersTitle)),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            child: TextField(
              onChanged: notifier.setSearchQuery,
              decoration: InputDecoration(
                hintText: l10n.membersSearchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.members.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => AuthErrorBanner(message: e.toString()),
                data: (_) {
                  final members = notifier.filteredMembers;
                  if (members.isEmpty) {
                    return _buildEmpty(context, l10n);
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    itemCount: members.length,
                    itemBuilder: (context, i) =>
                        MemberListTile(member: members[i]),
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

### `lib/features/settings/ui/invites_screen.dart` (screen, CRUD)

**Analog:** `lib/features/profile/ui/security_screen.dart`

**FAB + ListView scaffold pattern:**
```dart
class InvitesScreen extends ConsumerWidget {
  const InvitesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(invitesControllerProvider);
    final notifier = ref.read(invitesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.invitesTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context, ref, l10n),
        tooltip: l10n.inviteCreate,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.invitations.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => AuthErrorBanner(message: e.toString()),
                data: (invitations) {
                  if (invitations.isEmpty) return _buildEmpty(context, l10n);
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: invitations.length,
                    itemBuilder: (context, i) =>
                        InvitationListTile(invitation: invitations[i]),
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

### `lib/features/settings/ui/settings_screen.dart` (screen, modification)

**Analog:** self — `lib/features/settings/ui/settings_screen.dart`

**Existing ListTile pattern to replicate** (lines 27–38 of settings_screen.dart):
```dart
ListTile(
  leading: const Icon(Icons.lock_outline),
  title: Text(l10n.changePasswordTileLabel),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.settingsChangePassword),
),
```

**_SectionHeader pattern** (lines 62–80 of settings_screen.dart):
```dart
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
```

**Insert point:** After the existing `const Divider()` that follows `settingsSectionAccount` block (line 39), before `_SectionHeader(title: l10n.settingsSectionAppearance)` (line 40). Add:
```dart
const Divider(),
_SectionHeader(title: l10n.settingsSectionCollection),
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

---

### `lib/core/routing/app_router.dart` (config, modification)

**Analog:** self

**Existing GoRoute children pattern** (lines 136–149 of app_router.dart):
```dart
GoRoute(
  path: AppRoutes.settings,
  builder: (context, state) => const SettingsScreen(),
  routes: [
    GoRoute(
      path: 'change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      path: 'edit-profile',
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: 'about',
      builder: (context, state) => const AboutScreen(),
    ),
  ],
),
```

**Add inside `routes: [...]` of the settings GoRoute:**
```dart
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

**AppRoutes constants pattern** (lines 310–313 of app_router.dart):
```dart
static const settingsEditProfile = '/settings/edit-profile';
static const settingsChangePassword = '/settings/change-password';
static const settingsAbout = '/settings/about';
```
Add:
```dart
static const settingsCollection = '/settings/collection';
static const settingsMembers = '/settings/members';
static const settingsInvites = '/settings/invites';
```

**_protectedPaths Set** (lines 347–373 of app_router.dart — add the 3 new constants):
```dart
AppRoutes.settingsCollection,
AppRoutes.settingsMembers,
AppRoutes.settingsInvites,
```

**_isProtectedPath note** (line 392 of app_router.dart): `path.startsWith('${AppRoutes.settings}/')` already covers all `/settings/*` paths implicitly. Adding to `_protectedPaths` ensures `_sanitizeRestoreTarget` allowlist works for redirect-restore after login.

**Screen imports to add** (after line 28):
```dart
import '../../features/settings/ui/collection_screen.dart';
import '../../features/settings/ui/members_screen.dart';
import '../../features/settings/ui/invites_screen.dart';
```

---

### `lib/l10n/arb/app_en.arb` + `app_ar.arb` (localization)

**Analog:** existing ARB files — same structure throughout

**Standard key pattern** (no placeholders):
```json
"settingsSectionCollection": "Collection",
"@settingsSectionCollection": {}
```

**ICU placeholder pattern** (from UI-SPEC.md Localization Contract):
```json
"memberRemoveTitle": "Remove {name}?",
"@memberRemoveTitle": {
  "placeholders": {
    "name": { "type": "String" }
  }
},
"inviteExpiresIn": "Expires in {days} days",
"@inviteExpiresIn": {
  "placeholders": {
    "days": { "type": "int" }
  }
}
```

**All 30 new EN keys** (insert in ARB after existing settings keys):
```json
"settingsSectionCollection": "Collection",
"@settingsSectionCollection": {},
"collectionSettingsTile": "Collection",
"@collectionSettingsTile": {},
"collectionSettingsTitle": "Collection Settings",
"@collectionSettingsTitle": {},
"collectionNameLabel": "Collection Name",
"@collectionNameLabel": {},
"collectionCurrencyLabel": "Currency",
"@collectionCurrencyLabel": {},
"warrantyAlertDaysLabel": "Warranty Alert Days",
"@warrantyAlertDaysLabel": {},
"days": "days",
"@days": {},
"collectionSaveButton": "Save Collection",
"@collectionSaveButton": {},
"collectionSaveSuccess": "Collection settings saved.",
"@collectionSaveSuccess": {},
"membersTile": "Members",
"@membersTile": {},
"membersTitle": "Members",
"@membersTitle": {},
"membersSearchHint": "Search members...",
"@membersSearchHint": {},
"membersEmpty": "No members yet.",
"@membersEmpty": {},
"membersEmptyHint": "Invite someone using the Invitations screen.",
"@membersEmptyHint": {},
"memberRemove": "Remove Member",
"@memberRemove": {},
"memberRemoveTitle": "Remove {name}?",
"@memberRemoveTitle": {
  "placeholders": { "name": { "type": "String" } }
},
"memberRemoveBody": "This member will lose access to the collection.",
"@memberRemoveBody": {},
"memberRemoveConfirm": "Remove Member",
"@memberRemoveConfirm": {},
"memberRemoveCancel": "Discard",
"@memberRemoveCancel": {},
"invitesTile": "Invitations",
"@invitesTile": {},
"invitesTitle": "Invitations",
"@invitesTitle": {},
"invitesEmpty": "No active invitations.",
"@invitesEmpty": {},
"inviteCreate": "Create Invitation",
"@inviteCreate": {},
"inviteCreateTitle": "New Invitation",
"@inviteCreateTitle": {},
"inviteCreateDiscard": "Discard",
"@inviteCreateDiscard": {},
"inviteRole": "Role (optional)",
"@inviteRole": {},
"inviteLinkCopied": "Invitation link copied.",
"@inviteLinkCopied": {},
"inviteExpiresIn": "Expires in {days} days",
"@inviteExpiresIn": {
  "placeholders": { "days": { "type": "int" } }
},
"inviteExpired": "Expired",
"@inviteExpired": {}
```

---

### Test files

#### `test/features/settings/collection_controller_test.dart`

**Analog:** `test/features/profile/security_controller_test.dart` (full file)

**Setup pattern** (lines 22–45 of security_controller_test.dart):
```dart
class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        collectionControllerProvider.overrideWith(
          (ref) => CollectionController(repository: mockRepo)..load(),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  Future<void> triggerLoad() async {
    await container.read(collectionControllerProvider.notifier).load();
  }
}
```

**Test shape for COL-01** (lines 53–68 of security_controller_test.dart → adapt):
```dart
test('COL-01: load() populates groupInfo with AsyncData<GroupInfo>', () async {
  when(() => mockRepo.fetchGroup()).thenAnswer(
    (_) async => const GroupInfo(
      id: 'g1', name: 'Test', currency: 'USD', warrantyAlertDays: 30,
    ),
  );
  await triggerLoad();
  final state = container.read(collectionControllerProvider);
  expect(state.groupInfo, isA<AsyncData<GroupInfo>>());
});
```

**Test shape for COL-02** (lines 182–199 of security_controller_test.dart deleteAuthLink → adapt):
```dart
test('COL-02: save() calls updateGroup and clears sectionError', () async {
  when(() => mockRepo.fetchGroup()).thenAnswer(
    (_) async => const GroupInfo(
      id: 'g1', name: 'Test', currency: 'USD', warrantyAlertDays: 30,
    ),
  );
  when(() => mockRepo.updateGroup(
    name: any(named: 'name'),
    currency: any(named: 'currency'),
    warrantyAlertDays: any(named: 'warrantyAlertDays'),
  )).thenAnswer((_) async {});

  await triggerLoad();
  await container.read(collectionControllerProvider.notifier).save(
    name: 'New Name', currency: 'EUR', warrantyAlertDays: 14,
  );

  verify(() => mockRepo.updateGroup(
    name: 'New Name', currency: 'EUR', warrantyAlertDays: 14,
  )).called(1);
  final state = container.read(collectionControllerProvider);
  expect(state.sectionError, isNull);
});
```

#### `test/core/routing/settings_collection_route_test.dart`

**Analog:** `test/core/routing/reports_route_test.dart` (full file)

**Copy entire file structure verbatim.** Change only:
- Line 19: `import 'package:hoomi_app/features/reports/ui/reports_screen.dart'` → `import 'package:hoomi_app/features/settings/ui/collection_screen.dart'`
- Test ID: `RPT-05` → `RTE-01`
- Route: `AppRoutes.reports` → `AppRoutes.settingsCollection`
- Screen type: `ReportsScreen` → `CollectionScreen`
- KeyedSubtree key: `'/reports'` → `'/settings/collection'`
- testWidgets description: update to match RTE-01

The stub controllers (DashboardController, ItemsController, TaxonomyController) are identical — copy as-is since the full HoomiApp widget requires them regardless of which screen is under test.

---

## Shared Patterns

### AuthErrorBanner
**Source:** `lib/features/auth/ui/auth_error_banner.dart`
**Usage pattern** (line 41–42 of security_screen.dart):
```dart
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```
**Apply to:** CollectionScreen, MembersScreen, InvitesScreen — all three.

### HoomiSpacing constants
**Source:** `lib/core/theme/hoomi_spacing.dart`
**Usage** (security_screen.dart line 37–38):
```dart
import '../../../core/theme/hoomi_spacing.dart';
// ...
padding: const EdgeInsets.all(HoomiSpacing.md),
```
**Apply to:** All three new screens for consistent padding.

### RefreshIndicator + AlwaysScrollableScrollPhysics
**Source:** `lib/features/profile/ui/security_screen.dart` (lines 30–37)
```dart
body: RefreshIndicator(
  onRefresh: () async {
    await ref.read(securityControllerProvider.notifier).load();
  },
  child: SafeArea(
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
```
**Apply to:** CollectionScreen (SingleChildScrollView), MembersScreen and InvitesScreen (ListView.builder with AlwaysScrollableScrollPhysics).

### _guard() wrapper — do NOT duplicate
**Source:** `lib/features/settings/data/settings_repository.dart` (lines 55–65)
The `_guard()` method already exists in SettingsRepository. New methods call it directly — do NOT add a second `_guard()`.

### context.mounted guard after async
**Source pattern** (from RESEARCH.md anti-pattern):
```dart
if (context.mounted) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(l10n.inviteLinkCopied)),
  );
}
```
**Apply to:** Any SnackBar shown after `await Clipboard.setData(...)` in InvitationListTile and any dialog close after async action.

### Clipboard + SnackBar for invite copy
**Source:** flutter/services SDK (no import beyond `flutter/services.dart`)
```dart
Future<void> _copyLink(BuildContext context, String token, AppLocalizations l10n) async {
  final link = 'https://your-server/invite/$token'; // use AppConfig.baseUrl
  await Clipboard.setData(ClipboardData(text: link));
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.inviteLinkCopied)),
    );
  }
}
```
**Apply to:** `InvitationListTile` copy button `onPressed`.

### Integer TextField validation
**Source:** flutter/services SDK
```dart
keyboardType: TextInputType.number,
inputFormatters: [FilteringTextInputFormatter.digitsOnly],
```
**Apply to:** Warranty alert days field in CollectionScreen.

---

## No Analog Found

All files in Phase 23 have close analogs. The two new widget files have no direct analog but are composed entirely of standard Material widgets following established patterns:

| File | Role | Data Flow | Reason |
|---|---|---|---|
| `lib/features/settings/ui/widgets/member_list_tile.dart` | widget | — | No existing member-tile widget; build with CircleAvatar + PopupMenuButton following UI-SPEC.md spec |
| `lib/features/settings/ui/widgets/invitation_list_tile.dart` | widget | — | No existing invitation-tile widget; build with standard Material tile following UI-SPEC.md spec |

For these two: use `CircleAvatar(backgroundColor: colorScheme.primaryContainer)` from `lib/features/profile/ui/widgets/profile_avatar.dart` as the visual reference for the initials circle, but build inline (no ProfileAvatar import needed — it takes AuthUser, not GroupMember).

---

## Metadata

**Analog search scope:** `lib/features/settings/`, `lib/features/profile/`, `lib/core/routing/`, `test/features/profile/`, `test/core/routing/`
**Files read:** 9 source files, 2 test files
**Pattern extraction date:** 2026-05-16
