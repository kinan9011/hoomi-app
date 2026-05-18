# Phase 28: Admin Panel — Landing Page, Auth, Backups, Modules - Pattern Map

**Mapped:** 2026-05-17
**Files analyzed:** 20 new/modified files
**Analogs found:** 20 / 20

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/admin/models/admin_models.dart` (extend) | model | CRUD | same file (existing) | exact |
| `lib/features/admin/data/admin_repository.dart` (extend) | service | CRUD | same file (existing) | exact |
| `lib/features/admin/controllers/landing_page_controller.dart` | controller | request-response | `controllers/branding_controller.dart` | exact |
| `lib/features/admin/controllers/auth_providers_controller.dart` | controller | CRUD | `controllers/subscription_tiers_controller.dart` | exact |
| `lib/features/admin/controllers/ai_config_controller.dart` | controller | request-response | `controllers/branding_controller.dart` | exact |
| `lib/features/admin/controllers/backup_controller.dart` | controller | event-driven | `controllers/collections_controller.dart` + Timer extension | role-match |
| `lib/features/admin/controllers/modules_controller.dart` | controller | CRUD | `controllers/collections_controller.dart` | exact |
| `lib/features/admin/ui/admin_landing_page_screen.dart` | component | request-response | `ui/admin_branding_screen.dart` | exact |
| `lib/features/admin/ui/admin_auth_screen.dart` | component | CRUD | `ui/admin_branding_screen.dart` + list layout | role-match |
| `lib/features/admin/ui/admin_ai_screen.dart` | component | request-response | `ui/admin_branding_screen.dart` | exact |
| `lib/features/admin/ui/admin_backup_screen.dart` | component | event-driven | `ui/admin_subscriptions_screen.dart` (TabBar) | role-match |
| `lib/features/admin/ui/admin_modules_screen.dart` | component | CRUD | `ui/admin_branding_screen.dart` + list layout | role-match |
| `lib/features/admin/ui/widgets/auth_provider_dialog.dart` | component | request-response | `_TierDialog` in `admin_subscriptions_screen.dart` | exact |
| `lib/features/admin/ui/widgets/auth_provider_list_tile.dart` | component | CRUD | `ui/widgets/tier_list_tile.dart` | exact |
| `lib/features/admin/ui/widgets/schedule_dialog.dart` | component | request-response | `_TierDialog` in `admin_subscriptions_screen.dart` | exact |
| `lib/features/admin/ui/admin_shell.dart` (extend) | component | request-response | same file (existing) | exact |
| `lib/core/routing/app_router.dart` (extend) | config | request-response | same file (existing) | exact |
| `lib/l10n/app_en.arb` (extend) | config | — | same file (existing) | exact |
| `lib/l10n/app_ar.arb` (extend) | config | — | same file (existing) | exact |
| `test/features/admin/admin_repository_28_test.dart` | test | CRUD | existing admin test files | role-match |

---

## Pattern Assignments

---

### `lib/features/admin/models/admin_models.dart` (extend)

**Analog:** same file, lines 1–172

**File header / part declarations** (lines 1–6 — do not change):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_models.freezed.dart';
part 'admin_models.g.dart';
```

**Core @freezed model pattern** (lines 9–22 — copy for every new model):
```dart
@freezed
class AdminUser with _$AdminUser {
  const factory AdminUser({
    required String id,
    required String name,
    required bool isBlocked,
    String? logoUrl,
    required DateTime createdAt,   // ISO 8601 via json_serializable
    required int size,
    @Default(false) bool enabled,
    @Default({}) Map<String, dynamic> limits,
  }) = _AdminUser;

  factory AdminUser.fromJson(Map<String, dynamic> json) =>
      _$AdminUserFromJson(json);
}
```

**Input model pattern** (lines 73–83 — request body models omit `id`):
```dart
@freezed
class AdminSubscriptionTierInput with _$AdminSubscriptionTierInput {
  const factory AdminSubscriptionTierInput({
    required String name,
    @Default({}) Map<String, dynamic> limits,
    required double price,
    String? stripeLink,
  }) = _AdminSubscriptionTierInput;

  factory AdminSubscriptionTierInput.fromJson(Map<String, dynamic> json) =>
      _$AdminSubscriptionTierInputFromJson(json);
}
```

**New models to append after line 172** (one block per model, same pattern):
- `LandingPageContent` — field: `content: String`
- `AuthProvider` — fields: `id, name, clientId, clientSecret?, callbackUrl?, enabled: bool`
- `AuthProviderInput` — fields: `name, clientId, clientSecret, callbackUrl?, enabled: bool`
- `McpConfig` — fields: use `@Default({}) Map<String, dynamic> settings` (shape unknown)
- `BackupFile` — fields: `id, filename, size: int, createdAt: DateTime, downloadUrl: String`
- `BackupJob` — fields: `id, status: String, progress: double`
- `BackupExportRequest` — fields: `modules: List<String>`
- `BackupSchedule` — fields: `id, label: String, cron: String, nextRun: DateTime?`
- `BackupScheduleInput` — fields: `label: String, cron: String`
- `AppModule` — fields: `id, name: String, description: String, enabled: bool`

Run `dart run build_runner build --delete-conflicting-outputs` after adding all models.

---

### `lib/features/admin/data/admin_repository.dart` (extend)

**Analog:** same file, lines 1–248

**Imports block** (lines 1–10 — no changes needed):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/admin_models.dart';
```

**_guard pattern** (lines 237–247 — already exists, never duplicate):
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

**GET single object pattern** (lines 206–210 — use for `fetchLandingPage`, `fetchMcpConfig`):
```dart
Future<BrandingSettings> fetchBranding() async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/branding'),
  );
  return BrandingSettings.fromJson(r.data ?? {});
}
```

**PUT void pattern** (lines 213–217 — use for `saveLandingPage`, `saveMcpConfig`, `toggleModule`):
```dart
Future<void> saveBranding(BrandingInput input) async {
  await _guard(
    () => _dio.put<void>('/api/v1/branding', data: input.toJson()),
  );
}
```

**GET list pattern** (lines 102–110 — use for `fetchAuthProviders`, `fetchBackups`, `fetchSchedules`, `fetchModules`):
```dart
Future<List<AdminSubscriptionTier>> fetchTiers() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/admin/subscription/tiers'),
  );
  final data = r.data;
  final items =
      data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(AdminSubscriptionTier.fromJson).toList();
}
```

**POST returning object pattern** (lines 113–120 — use for `createAuthProvider`, `createSchedule`, `startExport`):
```dart
Future<AdminSubscriptionTier> createTier(AdminSubscriptionTierInput input) async {
  final r = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/admin/subscription/tiers',
      data: input.toJson(),
    ),
  );
  return AdminSubscriptionTier.fromJson(r.data ?? {});
}
```

**PUT returning object pattern** (lines 124–133 — use for `updateAuthProvider`, `updateSchedule`):
```dart
Future<AdminSubscriptionTier> updateTier(String id, AdminSubscriptionTierInput input) async {
  final r = await _guard(
    () => _dio.put<Map<String, dynamic>>(
      '/api/v1/admin/subscription/tiers/$id',
      data: input.toJson(),
    ),
  );
  return AdminSubscriptionTier.fromJson(r.data ?? {});
}
```

**DELETE void pattern** (lines 136–140 — use for `deleteAuthProvider`, `deleteBackup`, `deleteSchedule`):
```dart
Future<void> deleteTier(String id) async {
  await _guard(
    () => _dio.delete<void>('/api/v1/admin/subscription/tiers/$id'),
  );
}
```

**Multipart POST pattern** (lines 221–228 — use for `importBackup`; note `fromFileSync` not `fromFile`):
```dart
Future<void> uploadLogo(String filePath) async {
  await _guard(
    () => _dio.post<void>(
      '/api/v1/branding/logo',
      data: FormData.fromMap({'file': MultipartFile.fromFileSync(filePath)}),
    ),
  );
}
```

---

### `lib/features/admin/controllers/landing_page_controller.dart` (new)

**Analog:** `lib/features/admin/controllers/branding_controller.dart`, lines 1–111

**State class** (lines 8–45 — adapt field names):
```dart
class BrandingState {
  const BrandingState({
    required this.branding,
    this.sectionError,
    this.isSubmitting = false,
  });

  const BrandingState.initial()
    : branding = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false;

  final AsyncValue<BrandingSettings> branding;
  final String? sectionError;
  final bool isSubmitting;

  BrandingState copyWith({
    AsyncValue<BrandingSettings>? branding,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
  }) {
    return BrandingState(
      branding: branding ?? this.branding,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}
```

**Provider + load + save** (lines 47–96):
```dart
final brandingControllerProvider =
    StateNotifierProvider<BrandingController, BrandingState>(
      (ref) => BrandingController(repository: ref.read(adminRepositoryProvider))..load(),
    );

class BrandingController extends StateNotifier<BrandingState> {
  BrandingController({required AdminRepository repository})
    : _repository = repository,
      super(const BrandingState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(branding: const AsyncLoading());
    try {
      final data = await _repository.fetchBranding();
      state = state.copyWith(branding: AsyncData(data));
    } catch (error, stack) {
      state = state.copyWith(branding: AsyncError(error, stack));
    }
  }

  Future<void> save(BrandingInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.saveBranding(input);
      await load();
    } catch (error) {
      state = state.copyWith(isSubmitting: false, sectionError: error.toString());
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }
}
```

**LandingPageController rename map:** `branding` → `content`, `BrandingSettings` → `LandingPageContent`, `BrandingInput` → `String content`, `fetchBranding` → `fetchLandingPage`, `saveBranding` → `saveLandingPage`. No `pendingLogoPath`.

---

### `lib/features/admin/controllers/auth_providers_controller.dart` (new)

**Analog:** `lib/features/admin/controllers/subscription_tiers_controller.dart`, lines 1–115

**State with `deletingId`** (lines 8–43):
```dart
class SubscriptionTiersState {
  const SubscriptionTiersState({
    required this.tiers,
    this.sectionError,
    this.isSubmitting = false,
    this.deletingId,
  });

  const SubscriptionTiersState.initial()
    : tiers = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      deletingId = null;

  final AsyncValue<List<SubscriptionTier>> tiers;
  final String? sectionError;
  final bool isSubmitting;
  final String? deletingId;

  SubscriptionTiersState copyWith({
    AsyncValue<List<SubscriptionTier>>? tiers,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return SubscriptionTiersState(
      tiers: tiers ?? this.tiers,
      sectionError: clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}
```

**create / update / delete methods** (lines 70–114):
```dart
Future<void> createTier(SubscriptionTierInput input) async {
  state = state.copyWith(isSubmitting: true, clearSectionError: true);
  try {
    await _repository.createTier(input);
    await load();
  } catch (error) {
    state = state.copyWith(isSubmitting: false, sectionError: error.toString());
    return;
  }
  state = state.copyWith(isSubmitting: false);
}

Future<void> deleteTier(String id) async {
  if (state.deletingId == id) return;
  state = state.copyWith(deletingId: id, clearSectionError: true);
  try {
    await _repository.deleteTier(id);
    await load();
  } catch (error) {
    state = state.copyWith(clearDeletingId: true, sectionError: error.toString());
    return;
  }
  state = state.copyWith(clearDeletingId: true);
}
```

**AuthProvidersController rename map:** `tiers` → `providers`, `SubscriptionTier` → `AuthProvider`, `SubscriptionTierInput` → `AuthProviderInput`, `fetchTiers` → `fetchAuthProviders`. Add `updateProvider` alongside `createProvider` (same `isSubmitting` pattern as `updateTier`).

---

### `lib/features/admin/controllers/ai_config_controller.dart` (new)

**Analog:** `lib/features/admin/controllers/branding_controller.dart`, lines 1–111

Simplest controller in Phase 28. State fields: `config: AsyncValue<McpConfig>`, `isSubmitting: bool`, `sectionError: String?`. Methods: `load()` + `save(McpConfig config)`. Copy `BrandingController` exactly; remove `pendingLogoPath`, `deleteLogo`, `pickLogo`. Rename map: `branding` → `config`, `BrandingSettings` → `McpConfig`.

---

### `lib/features/admin/controllers/backup_controller.dart` (new)

**Analog base:** `lib/features/admin/controllers/collections_controller.dart`, lines 1–78 (StateNotifier skeleton)

**Timer polling** (no codebase analog — use RESEARCH.md Pattern 2):
```dart
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class BackupController extends StateNotifier<BackupState> {
  BackupController({required AdminRepository repository})
    : _repository = repository,
      super(const BackupState.initial());

  final AdminRepository _repository;
  Timer? _pollTimer;

  Future<void> startExport(List<String> modules) async {
    state = state.copyWith(isExporting: true, clearSectionError: true);
    try {
      final job = await _repository.startExport(modules);
      state = state.copyWith(jobId: job.id);
      _pollTimer = Timer.periodic(
        const Duration(seconds: 3),
        (_) => _pollJob(job.id),
      );
    } catch (e) {
      state = state.copyWith(isExporting: false, sectionError: e.toString());
    }
  }

  Future<void> _pollJob(String jobId) async {
    try {
      final job = await _repository.fetchBackupJob(jobId);
      state = state.copyWith(jobProgress: job.progress);
      if (job.status == 'completed' || job.status == 'failed') {
        _pollTimer?.cancel();
        _pollTimer = null;
        state = state.copyWith(isExporting: false, clearJobId: true);
        if (job.status == 'completed') await loadBackups();
      }
    } catch (_) { /* silent — keep polling */ }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();   // CRITICAL — prevents setState-after-dispose
    super.dispose();
  }
}
```

**BackupState fields:**
```dart
class BackupState {
  const BackupState({
    required this.backups,
    required this.schedules,
    this.sectionError,
    this.isExporting = false,
    this.isImporting = false,
    this.jobId,
    this.jobProgress = 0.0,
    this.deletingId,
  });

  const BackupState.initial()
    : backups = const AsyncLoading(),
      schedules = const AsyncLoading(),
      sectionError = null,
      isExporting = false,
      isImporting = false,
      jobId = null,
      jobProgress = 0.0,
      deletingId = null;

  final AsyncValue<List<BackupFile>> backups;
  final AsyncValue<List<BackupSchedule>> schedules;
  final String? sectionError;
  final bool isExporting;
  final bool isImporting;
  final String? jobId;
  final double jobProgress;
  final String? deletingId;
  // copyWith includes clearSectionError, clearJobId, clearDeletingId booleans
}
```

---

### `lib/features/admin/controllers/modules_controller.dart` (new)

**Analog:** `lib/features/admin/controllers/collections_controller.dart`, lines 1–78

**Rename `deletingId` → `actionId`** for toggle in-flight tracking (same structural pattern):
```dart
class CollectionsState {
  final String? deletingId;   // rename to: actionId

  CollectionsState copyWith({
    String? deletingId,           // rename to: actionId
    bool clearDeletingId = false, // rename to: clearActionId
  }) { ... }
}

// CollectionsController.deleteCollection pattern → ModulesController.toggleModule:
Future<void> toggleModule(String id, bool enabled) async {
  if (state.actionId == id) return;
  state = state.copyWith(actionId: id, clearSectionError: true);
  try {
    await _repository.toggleModule(id, enabled);
    await load();
  } catch (error) {
    state = state.copyWith(clearActionId: true, sectionError: error.toString());
    return;
  }
  state = state.copyWith(clearActionId: true);
}
```

---

### `lib/features/admin/ui/admin_landing_page_screen.dart` (new)

**Analog:** `lib/features/admin/ui/admin_branding_screen.dart`, lines 1–260

**ConsumerStatefulWidget + no AppBar Scaffold** (lines 15–75):
```dart
class AdminBrandingScreen extends ConsumerStatefulWidget {
  const AdminBrandingScreen({super.key});

  @override
  ConsumerState<AdminBrandingScreen> createState() => _AdminBrandingScreenState();
}

class _AdminBrandingScreenState extends ConsumerState<AdminBrandingScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _appNameCtrl;

  @override
  void initState() {
    super.initState();
    _appNameCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _appNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(brandingControllerProvider);
    ref.listen(brandingControllerProvider, (prev, next) {
      next.branding.whenData((s) {
        if (_appNameCtrl.text.isEmpty) _appNameCtrl.text = s.appName;
      });
    });
    return Scaffold(
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: state.branding.when(
              loading: () => const LoadingView(),
              error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
              data: (settings) => _buildForm(context, state, settings),
            ),
          ),
        ],
      ),
    );
  }
}
```

**PopScope unsaved-changes pattern** (wraps the Scaffold — same as Phase 27 branding screen intent):
```dart
return PopScope(
  canPop: false,
  onPopInvokedWithResult: (didPop, _) async {
    if (didPop) return;
    final isDirty = _htmlCtrl.text != (state.content.value?.content ?? '');
    if (!isDirty) { Navigator.pop(context); return; }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l10n.adminUnsavedTitle),
        content: Text(l10n.adminUnsavedBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.adminDiscard),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) Navigator.pop(context);
  },
  child: Scaffold( /* body: Column + form */ ),
);
```

**Multiline monospace TextFormField** (HTML content field):
```dart
TextFormField(
  controller: _htmlCtrl,
  decoration: InputDecoration(
    labelText: l10n.adminLandingPageHtmlLabel,
    helperText: l10n.adminLandingPageHtmlHelper,
    alignLabelWithHint: true,
  ),
  style: const TextStyle(fontFamily: 'monospace'),
  maxLines: null,
  minLines: 12,
  keyboardType: TextInputType.multiline,
  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
),
```

**Save button pattern** (lines 151–168 — full-width FilledButton with isSubmitting spinner):
```dart
SizedBox(
  width: double.infinity,
  child: FilledButton(
    onPressed: state.isSubmitting ? null : () => _save(),
    child: state.isSubmitting
        ? SizedBox(
            width: 16, height: 16,
            child: CircularProgressIndicator(strokeWidth: 2, color: colorScheme.onPrimary),
          )
        : Text(l10n.adminSave),
  ),
),
```

---

### `lib/features/admin/ui/admin_auth_screen.dart` (new)

**Analog:** `lib/features/admin/ui/admin_branding_screen.dart` (screen shell) + list layout from `admin_collections_screen.dart`

**Screen structure** — no TabBar, no AppBar, FAB for add:
```dart
return Scaffold(
  floatingActionButton: FloatingActionButton(
    onPressed: () => _openDialog(context, null),
    child: const Icon(Icons.add),
  ),
  body: Column(
    children: [
      if (state.sectionError != null) AuthErrorBanner(message: state.sectionError!),
      Expanded(
        child: RefreshIndicator(
          onRefresh: () async =>
              ref.read(authProvidersControllerProvider.notifier).load(),
          child: state.providers.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(message: l10n.adminAuthLoadError),
            data: (providers) {
              if (providers.isEmpty) {
                return EmptyStateView(
                  icon: Icons.security_outlined,
                  title: l10n.adminAuthEmptyHeading,
                  subtitle: l10n.adminAuthEmptyBody,
                );
              }
              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: providers.length,
                itemBuilder: (_, i) => AuthProviderListTile(
                  provider: providers[i],
                  onEdit: () => _openDialog(context, providers[i]),
                ),
              );
            },
          ),
        ),
      ),
    ],
  ),
);
```

**showDialog call pattern** (lines 58–66 of `admin_subscriptions_screen.dart`):
```dart
Future<void> _openDialog(BuildContext context, AuthProvider? existing) async {
  await showDialog<void>(
    context: context,
    builder: (ctx) => AuthProviderDialog(existing: existing),
  );
}
```

---

### `lib/features/admin/ui/admin_ai_screen.dart` (new)

**Analog:** `lib/features/admin/ui/admin_branding_screen.dart`, lines 1–260

Copy `AdminBrandingScreen` exactly. Remove logo section. Replace form fields with fields derived from `McpConfig`. If `McpConfig` uses `Map<String,dynamic>`, generate one `TextFormField` per key. No `PopScope` needed. Single save button.

---

### `lib/features/admin/ui/admin_backup_screen.dart` (new)

**Analog:** `lib/features/admin/ui/admin_subscriptions_screen.dart`, lines 19–107 (TabBar + `TickerProviderStateMixin`)

**TabController init/dispose** (lines 36–49):
```dart
class _AdminSubscriptionsScreenState
    extends ConsumerState<AdminSubscriptionsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() { if (mounted) setState(() {}); });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
```

**CRITICAL — TabBar in body Column, NOT in AppBar.bottom** (AdminShell owns AppBar):
```dart
// AdminSubscriptionsScreen puts TabBar in AppBar.bottom — DO NOT copy for BackupScreen.
// BackupScreen has NO AppBar. Layout:
return Scaffold(
  floatingActionButton: _tabController.index == 1
      ? FloatingActionButton(
          onPressed: () => _openScheduleDialog(context, null),
          child: const Icon(Icons.add),
        )
      : null,
  body: Column(
    children: [
      if (state.sectionError != null) AuthErrorBanner(message: state.sectionError!),
      TabBar(
        controller: _tabController,
        tabs: [
          Tab(text: l10n.adminBackupFilesTab),
          Tab(text: l10n.adminBackupSchedulesTab),
        ],
      ),
      Expanded(
        child: TabBarView(
          controller: _tabController,
          children: [_buildFilesTab(context), _buildSchedulesTab(context)],
        ),
      ),
    ],
  ),
);
```

**Export progress indicator** (show when `state.isExporting`):
```dart
if (state.isExporting)
  Column(children: [
    LinearProgressIndicator(value: state.jobProgress > 0 ? state.jobProgress : null),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.xs),
      child: Text(
        state.jobProgress > 0
            ? '${(state.jobProgress * 100).toStringAsFixed(0)}%'
            : l10n.adminBackupExporting,
      ),
    ),
  ]),
```

**share_plus download** (no codebase analog yet — from pubspec `share_plus: ^10.1.4`):
```dart
import 'package:share_plus/share_plus.dart';

// In backup file row download IconButton:
await Share.shareUri(Uri.parse(file.downloadUrl));
```

**file_picker import** (from `admin_branding_screen.dart` lines 238–246):
```dart
import 'package:file_picker/file_picker.dart';

final result = await FilePicker.platform.pickFiles(
  type: FileType.any,
  allowMultiple: false,
);
if (result != null && result.files.single.path != null) {
  final path = result.files.single.path!;
  // pass to controller.importBackup(path, selectedStrategy)
}
```

**DropdownButtonFormField with `initialValue`** (strategy selector — Flutter 3.41.5 quirk):
```dart
// WRONG — causes assertion:
DropdownButtonFormField<String>(value: 'merge', items: [...])

// CORRECT:
DropdownButtonFormField<String>(
  initialValue: 'merge',
  decoration: InputDecoration(labelText: l10n.adminBackupStrategy),
  items: const [
    DropdownMenuItem(value: 'merge', child: Text('Merge')),
    DropdownMenuItem(value: 'replace', child: Text('Replace')),
  ],
  onChanged: (v) => setState(() => _strategy = v ?? 'merge'),
),
```

---

### `lib/features/admin/ui/admin_modules_screen.dart` (new)

**Analog:** `lib/features/admin/ui/admin_branding_screen.dart` (screen shell) + `SwitchListTile` from RESEARCH.md

**Screen structure** — no FAB, no dialog, no AppBar:
```dart
return Scaffold(
  body: Column(
    children: [
      if (state.sectionError != null) AuthErrorBanner(message: state.sectionError!),
      Expanded(
        child: RefreshIndicator(
          onRefresh: () async => ref.read(modulesControllerProvider.notifier).load(),
          child: state.modules.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(message: l10n.adminModulesLoadError),
            data: (modules) {
              if (modules.isEmpty) {
                return EmptyStateView(
                  icon: Icons.view_module_outlined,
                  title: l10n.adminModulesEmptyHeading,
                  subtitle: l10n.adminModulesEmptyBody,
                );
              }
              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: modules.length,
                itemBuilder: (_, i) => _ModuleTile(module: modules[i]),
              );
            },
          ),
        ),
      ),
    ],
  ),
);
```

**SwitchListTile with actionId guard** (per-row in-flight disables switch):
```dart
Card(
  margin: EdgeInsets.symmetric(
    horizontal: HoomiSpacing.md,
    vertical: HoomiSpacing.xs,
  ),
  child: SwitchListTile(
    title: Text(
      module.name,
      style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
    ),
    subtitle: Text(
      module.description,
      style: theme.textTheme.bodySmall?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
    ),
    secondary: Icon(Icons.extension_outlined, color: colorScheme.onSurfaceVariant),
    value: module.enabled,
    activeColor: colorScheme.primary,
    onChanged: state.actionId == module.id
        ? null
        : (v) => ref.read(modulesControllerProvider.notifier).toggleModule(module.id, v),
  ),
)
```

---

### `lib/features/admin/ui/widgets/auth_provider_dialog.dart` (new)

**Analog:** `_TierDialog` in `lib/features/admin/ui/admin_subscriptions_screen.dart`, lines 285–452

**ConsumerStatefulWidget skeleton** (lines 285–323):
```dart
class _TierDialog extends ConsumerStatefulWidget {
  const _TierDialog({this.existing});
  final AdminSubscriptionTier? existing;

  @override
  ConsumerState<_TierDialog> createState() => _TierDialogState();
}

class _TierDialogState extends ConsumerState<_TierDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  // one controller per field

  @override
  void initState() {
    super.initState();
    final t = widget.existing;
    _nameCtrl = TextEditingController(text: t?.name ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }
```

**_save with context.mounted + pop-on-success guard** (lines 325–369 — CRITICAL: only pop when `sectionError == null`):
```dart
Future<void> _save(BuildContext context) async {
  if (!_formKey.currentState!.validate()) return;

  final notifier = ref.read(authProvidersControllerProvider.notifier);
  if (widget.existing != null) {
    await notifier.updateProvider(widget.existing!.id, input);
  } else {
    await notifier.createProvider(input);
  }

  if (!context.mounted) return;
  // Only pop on success — do NOT pop unconditionally
  final error = ref.read(authProvidersControllerProvider).sectionError;
  if (error == null) {
    Navigator.pop(context);
  }
}
```

**AlertDialog with ConstrainedBox** (lines 379–451):
```dart
return AlertDialog(
  title: Text(isEdit ? l10n.adminAuthEditProvider : l10n.adminAuthAddProvider),
  content: ConstrainedBox(
    constraints: BoxConstraints(
      maxWidth: MediaQuery.sizeOf(context).width - 48 < 480
          ? MediaQuery.sizeOf(context).width - 48
          : 480,
    ),
    child: Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: InputDecoration(labelText: 'Provider Name'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            // clientId, clientSecret (obscureText: true), callbackUrl (optional), enabled toggle
          ],
        ),
      ),
    ),
  ),
  actions: [
    TextButton(
      onPressed: isSubmitting ? null : () => Navigator.pop(context),
      child: Text(l10n.cancel),   // cancel, NOT commonCancel
    ),
    FilledButton(
      onPressed: isSubmitting ? null : () => _save(context),
      child: isSubmitting
          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
          : Text(l10n.adminSaveChanges),
    ),
  ],
);
```

**`obscureText` for client secret field:**
```dart
TextFormField(
  controller: _clientSecretCtrl,
  decoration: const InputDecoration(labelText: 'Client Secret'),
  obscureText: true,
  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
),
```

---

### `lib/features/admin/ui/widgets/auth_provider_list_tile.dart` (new)

**Analog:** `lib/features/admin/ui/widgets/tier_list_tile.dart`, lines 1–135

**ConsumerWidget with `deletingId` spinner** (lines 9–51):
```dart
class TierListTile extends ConsumerWidget {
  const TierListTile({super.key, required this.tier, required this.onEdit});

  final AdminSubscriptionTier tier;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDeleting =
        ref.watch(subscriptionTiersControllerProvider).deletingId == tier.id;

    return ListTile(
      leading: Icon(Icons.layers_outlined, color: colorScheme.primary),
      title: Text(tier.name, style: theme.textTheme.bodyLarge),
      subtitle: Text('...', style: theme.textTheme.bodySmall),
      onTap: onEdit,
      trailing: isDeleting
          ? const SizedBox(
              width: 20, height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              onSelected: (value) => _onAction(context, ref, l10n, value),
              itemBuilder: (_) => _buildItems(l10n),
            ),
    );
  }
}
```

**Delete confirm dialog** (lines 109–134 — with `dangerColor`):
```dart
Future<bool?> _showDeleteConfirm(BuildContext context, AppLocalizations l10n) {
  final dangerColor = hoomiColors?.danger ?? colorScheme.error;
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.adminAuthDeleteTitle),
      content: Text(l10n.adminAuthDeleteBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: FilledButton.styleFrom(backgroundColor: dangerColor),
          child: Text(l10n.adminDelete),
        ),
      ],
    ),
  );
}
```

**AuthProviderListTile rename map:** `tier` → `provider`, `subscriptionTiersControllerProvider` → `authProvidersControllerProvider`, `deletingId` same name. Secondary icon: `Icons.security_outlined`. Subtitle: show `provider.enabled ? 'Enabled' : 'Disabled'`.

---

### `lib/features/admin/ui/widgets/schedule_dialog.dart` (new)

**Analog:** `_TierDialog` in `lib/features/admin/ui/admin_subscriptions_screen.dart`, lines 285–452

Same structure as `AuthProviderDialog`. Fields: `label` (required TextFormField), `cron` (required TextFormField with hint `'0 2 * * *'`). No `obscureText`. Uses `backupControllerProvider` notifier. Methods: `createSchedule` / `updateSchedule`. Pop-on-success guard identical to `AuthProviderDialog._save`.

---

### `lib/features/admin/ui/admin_shell.dart` (extend)

**Analog:** same file, lines 1–145

**selectedIndex chain extension** (lines 19–27 — extend existing chain):
```dart
// Current (lines 19–27):
final selectedIndex = currentRoute.startsWith(AppRoutes.adminUnblockRequests)
    ? 1
    : currentRoute.startsWith(AppRoutes.adminSubscriptions)
        ? 2
        : currentRoute.startsWith(AppRoutes.adminCollections)
            ? 3
            : currentRoute.startsWith(AppRoutes.adminBranding)
                ? 4
                : 0;

// Extended to indices 5–9 (append before the final : 0):
                : currentRoute.startsWith(AppRoutes.adminLandingPage)
                    ? 5
                    : currentRoute.startsWith(AppRoutes.adminAuth)
                        ? 6
                        : currentRoute.startsWith(AppRoutes.adminAi)
                            ? 7
                            : currentRoute.startsWith(AppRoutes.adminBackup)
                                ? 8
                                : currentRoute.startsWith(AppRoutes.adminModules)
                                    ? 9
                                    : 0;
```

**onDestinationSelected switch extension** (lines 29–35 — add cases 5–9):
```dart
void onDestinationSelected(int i) => context.go(switch (i) {
  1 => AppRoutes.adminUnblockRequests,
  2 => AppRoutes.adminSubscriptions,
  3 => AppRoutes.adminCollections,
  4 => AppRoutes.adminBranding,
  5 => AppRoutes.adminLandingPage,
  6 => AppRoutes.adminAuth,
  7 => AppRoutes.adminAi,
  8 => AppRoutes.adminBackup,
  9 => AppRoutes.adminModules,
  _ => AppRoutes.adminUsers,
});
```

**5 new NavigationRailDestinations** (append to `railDestinations` list, lines 37–63):
```dart
NavigationRailDestination(
  icon: const Icon(Icons.web_outlined),
  selectedIcon: const Icon(Icons.web),
  label: Text(l10n.adminLandingPageTitle),
),
NavigationRailDestination(
  icon: const Icon(Icons.security_outlined),
  selectedIcon: const Icon(Icons.security),
  label: Text(l10n.adminAuthTitle),
),
NavigationRailDestination(
  icon: const Icon(Icons.smart_toy_outlined),
  selectedIcon: const Icon(Icons.smart_toy),
  label: Text(l10n.adminAiTitle),
),
NavigationRailDestination(
  icon: const Icon(Icons.backup_outlined),
  selectedIcon: const Icon(Icons.backup),
  label: Text(l10n.adminBackupTitle),
),
NavigationRailDestination(
  icon: const Icon(Icons.view_module_outlined),
  selectedIcon: const Icon(Icons.view_module),
  label: Text(l10n.adminModulesTitle),
),
```

**5 new drawerItems + Divider** (insert into `drawerItems` list, lines 65–110):
```dart
// After index 4 (adminBranding ListTile), insert Divider then 5 new ListTiles:
const Divider(height: 1, indent: HoomiSpacing.md, endIndent: HoomiSpacing.md),
ListTile(
  leading: Icon(selectedIndex == 5 ? Icons.web : Icons.web_outlined),
  title: Text(l10n.adminLandingPageTitle),
  selected: selectedIndex == 5,
  onTap: () => context.go(AppRoutes.adminLandingPage),
),
// ... repeat for auth (6), ai (7), backup (8), modules (9)
```

**Compact Drawer ListView** (line 124 — Divider is in drawer only, not NavigationRail):
```dart
drawer: Drawer(
  child: SafeArea(child: ListView(children: drawerItems)),
),
```

---

### `lib/core/routing/app_router.dart` (extend)

**Analog:** same file, lines 346–374 (ShellRoute block) + lines 381–432 (AppRoutes)

**5 new GoRoutes inside ShellRoute** (append after line 372):
```dart
GoRoute(
  path: AppRoutes.adminLandingPage,
  builder: (context, state) => const AdminLandingPageScreen(),
),
GoRoute(
  path: AppRoutes.adminAuth,
  builder: (context, state) => const AdminAuthScreen(),
),
GoRoute(
  path: AppRoutes.adminAi,
  builder: (context, state) => const AdminAiScreen(),
),
GoRoute(
  path: AppRoutes.adminBackup,
  builder: (context, state) => const AdminBackupScreen(),
),
GoRoute(
  path: AppRoutes.adminModules,
  builder: (context, state) => const AdminModulesScreen(),
),
```

**5 new AppRoutes constants** (append after line 428):
```dart
static const adminLandingPage = '/admin/landing-page';
static const adminAuth        = '/admin/auth';
static const adminAi          = '/admin/ai';
static const adminBackup      = '/admin/backup';
static const adminModules     = '/admin/modules';
```

**5 new `_protectedPaths` entries** (append after line 481):
```dart
AppRoutes.adminLandingPage,
AppRoutes.adminAuth,
AppRoutes.adminAi,
AppRoutes.adminBackup,
AppRoutes.adminModules,
```

**Note:** `_isProtectedPath` (line 498–504) already covers all `/admin/*` via `path.startsWith('${AppRoutes.admin}/')` — no change needed there.

**5 new screen imports** (append to imports block, lines 4–8):
```dart
import '../../features/admin/ui/admin_landing_page_screen.dart';
import '../../features/admin/ui/admin_auth_screen.dart';
import '../../features/admin/ui/admin_ai_screen.dart';
import '../../features/admin/ui/admin_backup_screen.dart';
import '../../features/admin/ui/admin_modules_screen.dart';
```

---

### `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` (extend)

**Analog:** existing entries following `"admin*"` prefix pattern

Add 43 new keys (see RESEARCH.md L10n Keys table). Key rules:
- Prefix: `admin` for all admin panel keys
- Do NOT add: `adminSaveChanges`, `adminDelete`, `cancel` — already exist
- `adminSave` is new (short "Save" label for landing page save button)

---

## Shared Patterns

### Authentication / Authorization
**Source:** `lib/core/routing/app_router.dart` lines 82–85
**Apply to:** All new screen files (no action needed — existing superuser guard in GoRouter `redirect` already handles all `/admin/*`)
```dart
if (currentLocation.startsWith('/admin') && auth.user?.isSuperuser != true) {
  return AppRoutes.dashboard;
}
```

### Error Banner
**Source:** `lib/features/auth/ui/auth_error_banner.dart` (imported in all admin screens)
**Apply to:** All 5 new screens — top of body Column
```dart
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

### Loading / Empty / Error Views
**Source:** `lib/core/widgets/loading_view.dart`, `lib/core/widgets/empty_state_view.dart`, `lib/core/widgets/error_view.dart`
**Apply to:** All 5 new screens — inside `AsyncValue.when()`
```dart
loading: () => const LoadingView(),
error: (e, _) => ErrorView(message: l10n.adminXxxLoadError),
data: (items) => items.isEmpty ? EmptyStateView(...) : ListView.builder(...),
```

### Spacing Constants
**Source:** `lib/core/theme/hoomi_spacing.dart` — `HoomiSpacing.xs`, `.sm`, `.md`, `.lg`, `.xl`
**Apply to:** All padding/margin in new screens and widgets (never hardcoded values)

### Cancel Key
**Source:** `lib/l10n/app_en.arb` — key `"cancel"`
**Apply to:** All new dialog cancel buttons — `l10n.cancel` (NOT `l10n.commonCancel` which does not exist)

### DropdownButtonFormField initialValue
**Apply to:** BackupScreen strategy dropdown, AuthProviderDialog enabled toggle
```dart
// Always initialValue, never value, in new forms (Flutter 3.41.5)
DropdownButtonFormField<String>(initialValue: 'merge', ...)
```

### context.mounted guard after async
**Apply to:** All `_save()` methods in dialogs, all delete confirm handlers
```dart
if (!context.mounted) return;
```

### Pop-on-success guard
**Apply to:** `AuthProviderDialog._save()`, `ScheduleDialog._save()`
```dart
final error = ref.read(xControllerProvider).sectionError;
if (error == null) Navigator.pop(context);
// Do NOT pop unconditionally after await
```

---

## No Analog Found

All files have analogs. No entries in this section.

---

## Metadata

**Analog search scope:** `lib/features/admin/`, `lib/core/routing/`
**Files scanned:** 21 source files
**Pattern extraction date:** 2026-05-17
