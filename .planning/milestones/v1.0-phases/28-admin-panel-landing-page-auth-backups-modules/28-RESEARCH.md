# Phase 28: Admin Panel — Landing Page, Auth, Backups, Modules - Research

**Researched:** 2026-05-17
**Domain:** Flutter admin panel extension — 5 new screens, 10+ repository methods, NavigationRail expansion
**Confidence:** HIGH

---

## Summary

Phase 28 extends the existing admin panel (Phases 26/27) with five new screens. All infrastructure (AdminRepository, AdminShell, GoRouter ShellRoute, StateNotifier pattern, l10n) is already proven and just needs extension. No new packages are required — `share_plus` (^10.1.4) and `file_picker` (^8.0.3) are already in `pubspec.yaml`. The primary complexity lives in BackupScreen's Timer-based job polling and the TabBar layout with two independently-scrollable sub-sections.

The TierDialog pattern (inline `_TierDialog` ConsumerStatefulWidget in `admin_subscriptions_screen.dart`) is the direct model for `AuthProviderDialog` and `ScheduleDialog`. AdminShell currently has 5 destinations (indices 0–4); Phase 28 adds indices 5–9 with a `Divider` between index 4 and index 5 in the compact Drawer only.

**Primary recommendation:** Follow the exact Phases 26/27 wave structure — Wave 0 RED stubs → Wave 1 models+l10n in parallel → Wave 2 repository → Wave 3 controllers in parallel → Wave 4 screens in parallel → Wave 5 shell+routing integration.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

- **AdminShell navigation:** Flat scrollable NavigationRail (10 items total) — no grouping. Keep `/admin` redirect to `/admin/users`. Icons: `web`/`web_outlined` (landing), `security`/`security_outlined` (auth), `smart_toy`/`smart_toy_outlined` (AI), `backup`/`backup_outlined` (backup), `view_module`/`view_module_outlined` (modules). Add a thin `Divider` in compact Drawer between Phase 26/27 group and Phase 28 group.
- **Landing page editor:** Plain `TextFormField` (multiline, monospace hint style). No WebView preview. `PopScope(canPop: false)` unsaved-changes warning dialog — same pattern as Phase 27 branding screen. Single HTML blob field.
- **Backup & restore:** `Timer.periodic` at 3-second intervals for job progress polling. `share_plus` `ShareParams(fileNameOrUri: ...)` for downloads. `BackupScreen` uses `TabBar` with 2 tabs: "Files" and "Schedules". `file_picker` for import + `DropdownButtonFormField(initialValue: ...)` for strategy.
- **Repository & Controller:** Extend `AdminRepository` with all Phase 28 methods. Timer-based polling in `BackupController`, cancelled on `dispose()`. Full `load()` reload after every module toggle. `AuthProviderDialog` pattern matches `TierDialog`.

### Claude's Discretion

- Exact page size for backup file list (suggest 20).
- Whether AI config screen is a single-card form or has multiple sections.
- L10n key naming (follow `admin*` prefix pattern).
- Exact Divider styling in compact Drawer.

### Deferred Ideas (OUT OF SCOPE)

None — discussion stayed within phase scope.
</user_constraints>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Landing page HTML GET/PUT | API / Backend | — | Server owns landing page content; Flutter is just an editor UI |
| OIDC provider CRUD | API / Backend | — | Auth providers are server-side config; Flutter manages CRUD UI |
| AI/MCP config GET/PUT | API / Backend | — | Server-side config; Flutter renders a form |
| Backup export/import + polling | API / Backend | Flutter Client (polling) | Export job runs server-side; client polls job status via Timer |
| Scheduled backups CRUD | API / Backend | — | Schedules persisted server-side |
| Backup file download | Flutter Client | — | `share_plus` shares the download URL; no server-side involvement in Flutter |
| Module toggle | API / Backend | Flutter Client (optimistic UI) | Server owns module enable/disable state; client shows `actionId` spinner |
| NavigationRail 5→10 expansion | Flutter Client | — | Pure UI change in `AdminShell` |
| Timer job polling | Flutter Client | — | `Timer.periodic` in `BackupController`, cancelled on `dispose()` |

---

## Standard Stack

### Core (all already in pubspec.yaml)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| flutter_riverpod | existing | StateNotifier + Provider | Established across all 27 prior phases |
| freezed / json_serializable | existing | `@JsonSerializable` models + codegen | All admin models use this |
| dio | existing | HTTP client | `AdminRepository` uses Dio directly |
| go_router | existing | Routing | `ShellRoute` for `/admin` already wired |
| share_plus | ^10.1.4 | Backup file share/download | Already in pubspec — `ShareParams(fileNameOrUri: ...)` |
| file_picker | ^8.0.3 | Import file selection | Already in pubspec |
| dart:async Timer | SDK | Job progress polling | `Timer.periodic(Duration(seconds: 3), ...)` |

**No new packages required.** [VERIFIED: pubspec.yaml grep]

### Build tooling

```bash
dart run build_runner build --delete-conflicting-outputs
```

Run after adding new `@JsonSerializable` / `@freezed` models.

---

## Architecture Patterns

### System Architecture Diagram

```
Admin user navigates to /admin/backup
        │
        ▼
AdminShell (ShellRoute) ──── NavigationRail index 8
        │
        ▼
AdminBackupScreen (ConsumerStatefulWidget + TickerProviderStateMixin)
        │
   TabController (2 tabs)
        │
  ┌─────┴─────┐
Files Tab    Schedules Tab
  │                │
  ├─ FilledButton → Export → POST /admin/backups/export
  │                              │
  │              BackupController.startExport()
  │                              │
  │              Timer.periodic(3s) → GET /admin/backups/jobs/{id}
  │                              │
  │              _ExportProgressBanner (LinearProgressIndicator)
  │
  ├─ OutlinedButton → Import → showDialog (ImportDialog)
  │    file_picker + DropdownButtonFormField(initialValue)
  │    → POST /admin/backups/import
  │
  ├─ ListView.builder (backup files)
  │    ├─ IconButton share_outlined → ShareParams(fileNameOrUri)
  │    └─ IconButton delete_outline → confirm → DELETE /admin/backups/{id}
  │
  └─ (FAB in Schedules tab) → ScheduleDialog → POST/PUT /backups/schedules
```

```
AdminShell compact Drawer layout:
  Users (index 0)
  Unblock (index 1)
  Subscriptions (index 2)
  Collections (index 3)
  Branding (index 4)
  ─── Divider(height:1, indent:md, endIndent:md) ───
  Landing Page (index 5)
  Auth Providers (index 6)
  AI / MCP (index 7)
  Backup (index 8)
  Modules (index 9)
```

### Recommended Project Structure

```
lib/features/admin/
├── controllers/
│   ├── branding_controller.dart          (existing)
│   ├── landing_page_controller.dart      (new)
│   ├── auth_providers_controller.dart    (new)
│   ├── ai_config_controller.dart         (new)
│   ├── backup_controller.dart            (new — Timer polling)
│   ├── modules_controller.dart           (new)
│   └── ... (existing controllers)
├── data/
│   └── admin_repository.dart             (extend with 10+ methods)
├── models/
│   └── admin_models.dart                 (extend with 7+ new @JsonSerializable classes)
└── ui/
    ├── admin_shell.dart                  (extend: 5→10 destinations + Drawer divider)
    ├── admin_landing_page_screen.dart    (new)
    ├── admin_auth_screen.dart            (new)
    ├── admin_ai_screen.dart              (new)
    ├── admin_backup_screen.dart          (new — TabBar)
    ├── admin_modules_screen.dart         (new)
    └── widgets/
        ├── auth_provider_list_tile.dart  (new)
        ├── auth_provider_dialog.dart     (new — reuse _TierDialog pattern)
        └── schedule_dialog.dart          (new)
```

### Pattern 1: StateNotifier Controller (established)

```dart
// Source: lib/features/admin/controllers/branding_controller.dart [VERIFIED]
class XState {
  const XState({
    required this.data,
    this.sectionError,
    this.isSubmitting = false,
    this.actionId,              // per-row in-flight tracking
  });

  const XState.initial()
    : data = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      actionId = null;

  XState copyWith({
    AsyncValue<T>? data,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    String? actionId,
    bool clearActionId = false,
  }) { ... }
}

final xControllerProvider = StateNotifierProvider<XController, XState>(
  (ref) => XController(repository: ref.read(adminRepositoryProvider))..load(),
);

class XController extends StateNotifier<XState> {
  XController({required AdminRepository repository})
    : _repository = repository,
      super(const XState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(data: const AsyncLoading());
    try {
      final result = await _repository.fetchX();
      state = state.copyWith(data: AsyncData(result));
    } catch (e, s) {
      state = state.copyWith(data: AsyncError(e, s));
    }
  }
}
```

### Pattern 2: Timer Polling in BackupController

```dart
// Source: 28-CONTEXT.md decisions + dart:async SDK [VERIFIED]
import 'dart:async';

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
      _pollTimer = Timer.periodic(const Duration(seconds: 3), (_) => _pollJob(job.id));
    } catch (e) {
      state = state.copyWith(isExporting: false, sectionError: e.toString());
    }
  }

  Future<void> _pollJob(String jobId) async {
    try {
      final job = await _repository.fetchJob(jobId);
      state = state.copyWith(jobProgress: job.progress);
      if (job.status == 'completed' || job.status == 'failed') {
        _pollTimer?.cancel();
        _pollTimer = null;
        state = state.copyWith(isExporting: false, clearJobId: true);
        if (job.status == 'completed') await load();
      }
    } catch (_) { /* silent — keep polling */ }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }
}
```

### Pattern 3: AuthProviderDialog (modelled on _TierDialog)

```dart
// Source: lib/features/admin/ui/admin_subscriptions_screen.dart _TierDialog [VERIFIED]
// Key structural points:
// - ConsumerStatefulWidget (private, prefixed _)
// - TextEditingController per field, disposed in dispose()
// - GlobalKey<FormState> for validation
// - initState() pre-fills from existing object
// - _save() checks context.mounted before Navigator.pop()
// - Only pop on success (check sectionError == null after action)
// - AlertDialog with ConstrainedBox(maxWidth: 480)
// - cancel key (NOT commonCancel)
// - DropdownButtonFormField uses initialValue not value
```

### Pattern 4: AdminShell Navigation Expansion

```dart
// Source: lib/features/admin/ui/admin_shell.dart [VERIFIED]
// Current: indices 0–4 in both railDestinations and drawerItems
// Add to selectedIndex chain:
final selectedIndex = currentRoute.startsWith(AppRoutes.adminUnblockRequests)
    ? 1
    : currentRoute.startsWith(AppRoutes.adminSubscriptions)
        ? 2
        : currentRoute.startsWith(AppRoutes.adminCollections)
            ? 3
            : currentRoute.startsWith(AppRoutes.adminBranding)
                ? 4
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

// Drawer: Insert Divider BETWEEN index 4 and index 5:
// Divider(height: 1, indent: HoomiSpacing.md, endIndent: HoomiSpacing.md)
```

### Pattern 5: GoRoute Extension

```dart
// Source: lib/core/routing/app_router.dart [VERIFIED]
// Add 5 new sibling GoRoutes inside the ShellRoute for /admin:
GoRoute(path: AppRoutes.adminLandingPage, builder: (_, __) => const AdminLandingPageScreen()),
GoRoute(path: AppRoutes.adminAuth,        builder: (_, __) => const AdminAuthScreen()),
GoRoute(path: AppRoutes.adminAi,          builder: (_, __) => const AdminAiScreen()),
GoRoute(path: AppRoutes.adminBackup,      builder: (_, __) => const AdminBackupScreen()),
GoRoute(path: AppRoutes.adminModules,     builder: (_, __) => const AdminModulesScreen()),

// Add to AppRoutes:
static const adminLandingPage = '/admin/landing-page';
static const adminAuth        = '/admin/auth';
static const adminAi          = '/admin/ai';
static const adminBackup      = '/admin/backup';
static const adminModules     = '/admin/modules';

// _protectedPaths already handles all /admin/* via:
// path.startsWith('${AppRoutes.admin}/') — no new entries needed [VERIFIED]
```

### Anti-Patterns to Avoid

- **`commonCancel` l10n key:** Does not exist. Use `cancel`. [VERIFIED: Phase 26 STATE.md decision]
- **`DropdownButtonFormField(value: ...)` for new forms:** Use `initialValue` instead. Flutter 3.41.5 quirk. [VERIFIED: Phase 26 STATE.md decision]
- **`ref.watch` in controllers:** Use `ref.read(adminRepositoryProvider)` only. [VERIFIED: branding_controller.dart]
- **Forgetting `context.mounted` after async in dialog `_save()`:** Always check before `Navigator.pop()`. [VERIFIED: _TierDialog pattern]
- **Only pop TierDialog/AuthProviderDialog on success:** Check `sectionError == null` after action before popping. [VERIFIED: Phase 27 fix WR-01/CR-03]
- **Timer not cancelled:** `BackupController.dispose()` MUST call `_pollTimer?.cancel()`. Missing this causes setState-after-dispose errors.
- **AppBar in new screens:** AdminShell owns the outer AppBar. New screens must NOT have their own `AppBar`. [VERIFIED: admin_subscriptions_screen.dart — note it has an AppBar, but that's a Phase 27 special case with TabBar in bottom. Phase 28 backup screen also uses TabBar. Landing/Auth/AI/Modules should have no AppBar.]

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Backup file share/download | Custom HTTP download + file save | `share_plus` `ShareParams(fileNameOrUri: url)` | Already declared dep; handles platform differences |
| File picker for import | Custom file dialog | `file_picker` `FilePicker.platform.pickFiles()` | Already declared dep; cross-platform |
| Job polling | WebSocket / SSE | `Timer.periodic(Duration(seconds: 3), ...)` | Backend polling pattern; simpler, no new deps |
| Form validation | Custom validators | `TextFormField(validator: ...)` + `_formKey.currentState!.validate()` | Established pattern across all phases |
| Error display | Custom error widget | `AuthErrorBanner(message: state.sectionError!)` | Existing widget; matches all admin screens |
| Loading state | Custom spinner | `LoadingView()` | Existing core widget |
| Empty state | Custom empty UI | `EmptyStateView(icon:, title:, subtitle:)` | Existing core widget |

---

## New Models Required

All go in `lib/features/admin/models/admin_models.dart`. Run `build_runner` after adding.

| Model | Fields | Endpoint |
|-------|--------|----------|
| `LandingPageContent` | `content: String` | GET/PUT /admin/landing-page |
| `AuthProvider` | `id, name, clientId, clientSecret?, callbackUrl?, enabled: bool` | GET/POST/PUT/DELETE /admin/auth/providers |
| `AuthProviderInput` | `name, clientId, clientSecret, callbackUrl?, enabled: bool` | request body |
| `McpConfig` | dynamic fields (shape unknown — use `Map<String,dynamic>` or discover from API) | GET/PUT /admin/mcp/config |
| `BackupFile` | `id, filename, size: int, createdAt: DateTime, downloadUrl: String` | GET /admin/backups |
| `BackupJob` | `id, status: String, progress: double` | GET /admin/backups/jobs/{id} |
| `BackupExportRequest` | `modules: List<String>` | POST /admin/backups/export |
| `BackupImportStrategy` | enum or `String` values: `merge`, `replace` | POST /admin/backups/import |
| `BackupSchedule` | `id, label: String, cron: String, nextRun: DateTime?` | GET/POST/PUT/DELETE /backups/schedules |
| `BackupScheduleInput` | `label: String, cron: String` | request body |
| `AppModule` | `id, name: String, description: String, enabled: bool` | GET /modules/status |

**Note on McpConfig:** The exact field shape of `/admin/mcp/config` is not known from the codebase. The AI config screen should use a flexible approach — either `Map<String,dynamic>` with dynamic form generation, or discover fields at runtime. [ASSUMED — verify with backend team if specific fields are needed]

---

## New AdminRepository Methods

Extend `lib/features/admin/data/admin_repository.dart`:

```dart
// Landing page
Future<LandingPageContent> fetchLandingPage()
Future<void> saveLandingPage(String content)

// Auth providers
Future<List<AuthProvider>> fetchAuthProviders()
Future<AuthProvider> createAuthProvider(AuthProviderInput input)
Future<AuthProvider> updateAuthProvider(String id, AuthProviderInput input)
Future<void> deleteAuthProvider(String id)

// AI/MCP config
Future<McpConfig> fetchMcpConfig()
Future<void> saveMcpConfig(McpConfig config)

// Backups
Future<List<BackupFile>> fetchBackups()
Future<BackupJob> startExport(List<String> modules)
Future<void> importBackup(String filePath, String strategy)
Future<void> deleteBackup(String id)
Future<BackupJob> fetchBackupJob(String jobId)

// Schedules
Future<List<BackupSchedule>> fetchSchedules()
Future<BackupSchedule> createSchedule(BackupScheduleInput input)
Future<BackupSchedule> updateSchedule(String id, BackupScheduleInput input)
Future<void> deleteSchedule(String id)

// Modules
Future<List<AppModule>> fetchModules()
Future<void> toggleModule(String id, bool enabled)
```

Total: 16 new methods. All use existing `_guard()` pattern.

---

## New Controllers

| Controller | State fields | Key complexity |
|------------|-------------|----------------|
| `LandingPageController` | `content: AsyncValue<LandingPageContent>`, `isSubmitting`, `sectionError` | `PopScope` guard — dirty check in UI (controller holds loaded value for comparison) |
| `AuthProvidersController` | `providers: AsyncValue<List<AuthProvider>>`, `isSubmitting`, `deletingId: String?`, `sectionError` | Same pattern as `SubscriptionTiersController` |
| `AiConfigController` | `config: AsyncValue<McpConfig>`, `isSubmitting`, `sectionError` | Simplest controller |
| `BackupController` | `backups: AsyncValue<List<BackupFile>>`, `schedules: AsyncValue<List<BackupSchedule>>`, `isExporting: bool`, `jobId: String?`, `jobProgress: double`, `isImporting: bool`, `deletingId: String?`, `sectionError` | Timer polling — MUST cancel in dispose() |
| `ModulesController` | `modules: AsyncValue<List<AppModule>>`, `actionId: String?`, `sectionError` | Per-module in-flight via `actionId` (same as `deletingId` pattern) |

---

## L10n Keys

New keys for `app_en.arb` and `app_ar.arb`. Full list from UI-SPEC [VERIFIED: 28-UI-SPEC.md]:

| Key | English |
|-----|---------|
| `adminLandingPageTitle` | Landing Page |
| `adminLandingPageHtmlLabel` | HTML Content |
| `adminLandingPageHtmlHelper` | Enter HTML for the public landing page. Preview on the web frontend. |
| `adminLandingPageLoadError` | Failed to load landing page. Pull to retry. |
| `adminUnsavedTitle` | Unsaved changes |
| `adminUnsavedBody` | You have unsaved changes. Leave without saving? |
| `adminDiscard` | Discard |
| `adminAuthTitle` | Auth Providers |
| `adminAuthAddProvider` | Add Provider |
| `adminAuthEditProvider` | Edit Provider |
| `adminAuthEnabled` | Enabled |
| `adminAuthEmptyHeading` | No auth providers |
| `adminAuthEmptyBody` | Add an OIDC provider to enable SSO login. |
| `adminAuthLoadError` | Failed to load auth providers. |
| `adminAuthDeleteTitle` | Delete provider? |
| `adminAuthDeleteBody` | This will remove the OIDC provider. Users who signed in via this provider will not be able to log in. |
| `adminAiTitle` | AI / MCP |
| `adminAiLoadError` | Failed to load AI config. |
| `adminBackupTitle` | Backup |
| `adminBackupFilesTab` | Files |
| `adminBackupSchedulesTab` | Schedules |
| `adminBackupExport` | Export Backup |
| `adminBackupImport` | Import Backup |
| `adminBackupExporting` | Exporting… |
| `adminBackupDownload` | Download |
| `adminBackupImportTitle` | Import Backup |
| `adminBackupImportBody` | Select a backup file and choose a restore strategy. |
| `adminBackupSelectFile` | Select file… |
| `adminBackupStrategy` | Restore strategy |
| `adminBackupStartImport` | Start Import |
| `adminBackupEmptyHeading` | No backups yet |
| `adminBackupEmptyBody` | Export a backup to create your first snapshot. |
| `adminBackupDeleteTitle` | Delete backup? |
| `adminBackupDeleteBody` | This backup file will be permanently deleted. |
| `adminBackupAddSchedule` | Add Schedule |
| `adminBackupEditSchedule` | Edit Schedule |
| `adminBackupDeleteScheduleTitle` | Delete schedule? |
| `adminBackupDeleteScheduleBody` | This scheduled backup will be removed. |
| `adminModulesTitle` | Modules |
| `adminModulesEmptyHeading` | No modules |
| `adminModulesEmptyBody` | No configurable modules are available. |
| `adminModulesLoadError` | Failed to load modules. |
| `adminSave` | Save |

**Reused existing keys** (do NOT add duplicates):
- `adminSaveChanges` — already exists [VERIFIED: app_en.arb]
- `adminDelete` — already exists
- `cancel` — already exists (not `commonCancel`)

Total new keys: ~43

---

## Common Pitfalls

### Pitfall 1: Timer Not Cancelled in BackupController
**What goes wrong:** `Timer.periodic` fires after widget is disposed → `setState` on dead controller → `FlutterError` in tests and runtime crashes.
**Why it happens:** Forgot to override `dispose()` or forgot `_pollTimer?.cancel()`.
**How to avoid:** Override `dispose()` in `BackupController`, call `_pollTimer?.cancel()` before `super.dispose()`.
**Warning signs:** `"setState called after dispose"` in debug console.

### Pitfall 2: AppBar in New Screens
**What goes wrong:** Screen shows double AppBar (AdminShell outer + screen's own inner AppBar).
**Why it happens:** Copying pattern from `AdminSubscriptionsScreen` which has an AppBar for its `TabBar.bottom`. Phase 28 backup screen ALSO has a TabBar — but it should be inside the Scaffold body as a Column child, not in AppBar.bottom, to avoid a second AppBar title row.
**How to avoid:** AdminShell owns the AppBar title. New screens use `Scaffold(body: Column([TabBar(...), Expanded(TabBarView(...))]))` — no `appBar:` property.
**Warning signs:** Two title bars visible on screen.

### Pitfall 3: DropdownButtonFormField with `value` instead of `initialValue`
**What goes wrong:** Flutter 3.41.5 assertion error on `value` when the value isn't in the items list at build time.
**Why it happens:** Flutter 3.41.5 quirk — `value` requires the value to be present in `items` at build time.
**How to avoid:** Always use `initialValue` for `DropdownButtonFormField` in new forms.
**Warning signs:** `"There should be exactly one item with [DropdownButton]'s value"` assertion.

### Pitfall 4: commonCancel l10n Key
**What goes wrong:** `NoSuchMethodError` or missing translation at runtime.
**Why it happens:** Key `commonCancel` was removed/never existed. Only `cancel` exists.
**How to avoid:** Use `l10n.cancel` everywhere dialogs need a cancel button.

### Pitfall 5: Popping AuthProviderDialog on Error
**What goes wrong:** Dialog closes even when save failed, losing user form input.
**Why it happens:** Calling `Navigator.pop()` unconditionally after `await notifier.createProvider(...)`.
**How to avoid:** Check `ref.read(authProvidersControllerProvider).sectionError == null` before popping. [VERIFIED: Phase 27 fix CR-03]

### Pitfall 6: BackupScreen TabBar Inside vs. Outside Column
**What goes wrong:** `TabBar` and `TabBarView` sizing issues — unbounded height error or tab content doesn't scroll.
**Why it happens:** `TabBarView` needs a bounded height parent — must be inside `Expanded`.
**How to avoid:** Structure as `Column([if sectionError → AuthErrorBanner, TabBar(...), Expanded(child: TabBarView(...))])`.

### Pitfall 7: Forgetting build_runner After New @JsonSerializable Models
**What goes wrong:** `admin_models.freezed.dart` and `admin_models.g.dart` are stale — `fromJson` methods for new models are missing.
**Why it happens:** New classes added but `build_runner` not re-run.
**How to avoid:** Plan Wave 1 explicitly ends with `dart run build_runner build --delete-conflicting-outputs`.

---

## Code Examples

### AdminRepository _guard pattern (verified)

```dart
// Source: lib/features/admin/data/admin_repository.dart [VERIFIED]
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

### share_plus download pattern

```dart
// Source: 28-CONTEXT.md decisions + share_plus ^10.1.4 [VERIFIED: pubspec.yaml]
import 'package:share_plus/share_plus.dart';

await Share.shareUri(Uri.parse(file.downloadUrl));
// OR for file URI:
// await Share.share(ShareParams(fileNameOrUri: file.downloadUrl));
```

### file_picker import pattern

```dart
// Source: file_picker ^8.0.3 [VERIFIED: pubspec.yaml]; used in Phase 25 tools screen
final result = await FilePicker.platform.pickFiles(
  type: FileType.any,
  allowMultiple: false,
);
if (result != null && result.files.single.path != null) {
  final path = result.files.single.path!;
  // pass to controller
}
```

### SwitchListTile with actionId guard (modules pattern)

```dart
// Source: 28-UI-SPEC.md [VERIFIED]
Card(
  margin: EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.xs),
  child: SwitchListTile(
    title: Text(module.name, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
    subtitle: Text(module.description, style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
    secondary: Icon(Icons.extension_outlined, color: colorScheme.onSurfaceVariant),
    value: module.enabled,
    activeColor: colorScheme.primary,
    onChanged: state.actionId == module.id ? null : (v) => notifier.toggleModule(module.id, v),
    // Replace switch with spinner while in-flight:
    // Use a custom trailing + secondary approach if Switch replacement is needed
  ),
)
```

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| Phase 26: `commonCancel` key | Use `cancel` key only | All Phase 28 dialogs must use `l10n.cancel` |
| Phase 26: `DropdownButtonFormField(value:)` | Use `initialValue:` | Backup import strategy dropdown must use `initialValue` |
| Phase 27: pop dialog unconditionally | Check `sectionError == null` before pop | AuthProviderDialog and ScheduleDialog must guard pop |
| Phase 27: MultipartFile.fromFile (async) | MultipartFile.fromFileSync (sync) inside `_guard` lambda | Any multipart upload (backup import) uses sync variant |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | McpConfig fields are unknown — using `Map<String,dynamic>` or `TextFormField` per string key | New Models Required | If backend returns complex nested structure, form layout needs redesign |
| A2 | `/admin/backups/export` returns `{id: String}` job object; `/admin/backups/jobs/{id}` returns `{id, status, progress}` | New Models Required | Polling logic breaks if response shape differs |
| A3 | `/modules/status` returns a list of module objects with `id, name, description, enabled` | New Models Required | ModulesScreen layout breaks if shape differs |
| A4 | `share_plus` `ShareParams(fileNameOrUri: ...)` works for HTTP URLs (not just local file paths) | Don't Hand-Roll | Download flow may need adjustment if server requires auth headers |
| A5 | BackupScreen AppBar is owned by AdminShell (no own AppBar) — TabBar lives in body Column | Architecture Patterns | Double AppBar if wrong |

---

## Environment Availability

Step 2.6: SKIPPED — no new external dependencies. All tools (`share_plus`, `file_picker`, `dart:async`) are existing pubspec dependencies or SDK features. [VERIFIED: pubspec.yaml]

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail |
| Config file | none (flutter default) |
| Quick run | `flutter test test/features/admin/ --no-pub` |
| Full suite | `flutter test --no-pub` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command |
|--------|----------|-----------|-------------------|
| REPO28-01 | `fetchLandingPage()` returns `LandingPageContent` | unit | `flutter test test/features/admin/admin_repository_28_test.dart -x` |
| REPO28-02 | `saveLandingPage()` calls PUT /admin/landing-page | unit | same file |
| REPO28-03 | `fetchAuthProviders()` returns `List<AuthProvider>` | unit | same file |
| REPO28-04 | `createAuthProvider()` / `updateAuthProvider()` / `deleteAuthProvider()` | unit | same file |
| REPO28-05 | `fetchBackups()` / `startExport()` / `importBackup()` / `deleteBackup()` | unit | same file |
| REPO28-06 | `fetchSchedules()` / CRUD schedules | unit | same file |
| REPO28-07 | `fetchModules()` / `toggleModule()` | unit | same file |
| CTR28-01 | `LandingPageController.load()` sets `AsyncData` | unit | `flutter test test/features/admin/admin_controllers_28_test.dart -x` |
| CTR28-02 | `AuthProvidersController.createProvider()` / `deleteProvider()` | unit | same file |
| CTR28-03 | `BackupController.startExport()` sets `isExporting=true` | unit | same file |
| CTR28-04 | `ModulesController.toggleModule()` sets/clears `actionId` | unit | same file |

### Sampling Rate

- Per task commit: `flutter test test/features/admin/ --no-pub`
- Per wave merge: `flutter analyze --no-fatal-infos && flutter test --no-pub`
- Phase gate: full suite green before `/gsd-verify-work`

### Wave 0 Gaps

- [ ] `test/features/admin/admin_repository_28_test.dart` — REPO28-01..07 (RED stubs)
- [ ] `test/features/admin/admin_controllers_28_test.dart` — CTR28-01..04 (RED stubs)
- [ ] Stub source files for all 5 new controllers + 11 new models (so RED tests compile)

---

## Security Domain

Phase 28 is admin-only. No new auth patterns introduced. The existing superuser guard in `app_router.dart` (line 83–86) already redirects non-superusers away from all `/admin/*` routes. [VERIFIED: app_router.dart]

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V4 Access Control | yes | Existing superuser redirect in GoRouter `redirect` callback |
| V5 Input Validation | yes | `TextFormField(validator:)` — HTML content, OIDC form fields, cron expression |
| V6 Cryptography | no | Client secret field uses `obscureText: true` display only — not stored client-side |

**OIDC client secret handling:** The `AuthProviderDialog` renders client secret as `obscureText: true`. The secret is sent to the backend via Dio (HTTPS) and never stored locally. No additional client-side crypto needed. [ASSUMED — verify backend uses HTTPS in all environments]

---

## Sources

### Primary (HIGH confidence)
- `lib/features/admin/ui/admin_shell.dart` — verified current NavigationRail structure (5 destinations, exact selectedIndex chain)
- `lib/features/admin/data/admin_repository.dart` — verified `_guard()` pattern, all existing methods, Dio usage
- `lib/features/admin/models/admin_models.dart` — verified all existing @freezed models
- `lib/features/admin/controllers/branding_controller.dart` — verified StateNotifier pattern
- `lib/features/admin/ui/admin_subscriptions_screen.dart` — verified `_TierDialog` pattern (ConsumerStatefulWidget, initState, _save, context.mounted guard)
- `lib/features/admin/ui/widgets/tier_list_tile.dart` — verified PopupMenuButton + delete confirm pattern
- `lib/core/routing/app_router.dart` — verified ShellRoute structure, existing admin GoRoutes, `_protectedPaths`
- `lib/l10n/app_en.arb` — verified all existing `admin*` keys (no duplicates in Phase 28)
- `pubspec.yaml` — verified `share_plus: ^10.1.4`, `file_picker: ^8.0.3`
- `.planning/phases/28-admin-panel-landing-page-auth-backups-modules/28-CONTEXT.md` — locked decisions
- `.planning/phases/28-admin-panel-landing-page-auth-backups-modules/28-UI-SPEC.md` — verified full UI contract
- `.planning/STATE.md` — verified Phase 26/27 key decisions (cancel, initialValue, context.mounted, pop guard)

### Secondary (MEDIUM confidence)
- `dart:async Timer.periodic` — SDK built-in, well-understood polling pattern
- `share_plus` ShareParams usage — inferred from existing Phase 25 share_plus usage pattern in codebase

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture patterns: HIGH — verified directly from existing Phase 26/27 code
- New models: MEDIUM — shape verified from CONTEXT.md/UI-SPEC; McpConfig fields [ASSUMED]
- Pitfalls: HIGH — all sourced from real Phase 26/27 bugs in STATE.md
- L10n keys: HIGH — verified against existing app_en.arb, full list from UI-SPEC

**Research date:** 2026-05-17
**Valid until:** 2026-06-17 (stable stack; Phase 28 builds directly on verified Phase 27 code)
