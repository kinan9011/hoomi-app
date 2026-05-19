# Phase 25: Settings — Import/Export Tools and Subscription Management - Research

**Researched:** 2026-05-16
**Domain:** Flutter / Riverpod / Settings feature extension
**Confidence:** HIGH (all findings verified from codebase)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- New "Data" section header placed after Access Control, before Appearance in SettingsScreen
- Subscription tile goes in the Account section (after Change Password)
- ToolsScreen grouped sections with `_SectionHeader` — CSV, Backup, Utilities, Danger Zone
- Backup export module selection via bottom sheet with checkboxes + Export button
- Utility actions give snackbar feedback on complete
- Wipe inventory uses AlertDialog with typed "DELETE" confirmation
- New methods in SettingsRepository (not PaymentRepository) for subscription/usage/payments/cancel
- Usage meters displayed as LinearProgressIndicator per resource
- Billing history shows last 5 entries
- CSV export via `share_plus`; CSV import via `file_picker`
- Backup export delivered via share sheet
- Backup import strategy (merge/replace/skip) via radio list in bottom sheet before upload

### Claude's Discretion
- Exact API request/response field names for backup endpoints
- Trash endpoint field names
- l10n key naming follows existing camelCase pattern

### Deferred Ideas (OUT OF SCOPE)
- Full paginated billing history
- Deep-link to platform-native subscription management (App Store / Play Store)
- Trash bulk-select delete (restore-only in MVP)
</user_constraints>

---

## Summary

Phase 25 adds three settings sub-screens (ToolsScreen, SubscriptionScreen, TrashScreen) plus tiles in the existing SettingsScreen. All patterns are already established in the codebase — this phase is pure extension work.

`share_plus` (10.1.4) and `file_picker` (8.0.3) are already in `pubspec.yaml`. [VERIFIED: pubspec.yaml] The Phase 15 CSV import/export pattern in `items_list_screen.dart` is the exact template to replicate. [VERIFIED: items_list_screen.dart] The controller pattern is `StateNotifier<XState>` with a manual `copyWith` — no Freezed on state classes, Freezed only on model classes. [VERIFIED: roles_controller.dart, notifiers_controller.dart]

The paywall route is `/subscriptions` (`AppRoutes.subscriptions`). The `SubscriptionStatus` model and `SubscriptionTier` enum from `subscription_models.dart` are the types to reuse for current plan display in SubscriptionScreen. [VERIFIED: subscription_models.dart, app_router.dart]

**Primary recommendation:** Follow roles_controller → roles_screen → app_router → settings_screen → l10n as the exact five-file touch sequence for each new screen.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| CSV import/export | API / Backend | Frontend (file I/O) | Backend generates/parses CSV; Flutter handles file pick/share |
| Backup export/import | API / Backend | Frontend (share sheet) | Backend produces archive; Flutter shares via `share_plus` |
| Subscription status | API / Backend | Frontend cache | Single source of truth in server; cached in `SubscriptionStatusNotifier` |
| Usage meters | API / Backend | Frontend render | Backend computes used/max; Flutter renders `LinearProgressIndicator` |
| Billing history | API / Backend | — | Server-side payment records |
| Trash restore | API / Backend | — | Soft-delete records live on server |
| Utility actions | API / Backend | Frontend feedback | Fire-and-forget POST; frontend shows snackbar |
| Wipe inventory | API / Backend | Frontend guard | DELETE with typed confirmation; irreversible |

---

## A. Codebase Patterns

### A1. Screen Pattern (from RolesScreen / NotifiersScreen)
[VERIFIED: roles_screen.dart, notifiers_screen.dart]

```dart
class XyzScreen extends ConsumerWidget {
  const XyzScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(xyzControllerProvider);
    final controller = ref.read(xyzControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.xyzTitle)),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => controller.load(),
              child: state.data.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
                data: (items) { ... },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

### A2. _SectionHeader Widget (defined in settings_screen.dart)
[VERIFIED: settings_screen.dart lines 102-121]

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

ToolsScreen must define its own private `_SectionHeader` (same code) — it cannot access the private class from `settings_screen.dart`.

### A3. Controller State Pattern (from RolesController)
[VERIFIED: roles_controller.dart]

```dart
class XyzState {
  const XyzState({
    required this.data,
    this.isLoading = false,
    this.isSubmitting = false,
    this.sectionError,
  });

  const XyzState.initial()
    : data = const AsyncLoading(),
      isLoading = false,
      isSubmitting = false,
      sectionError = null;

  final AsyncValue<List<XyzItem>> data;
  final bool isLoading;
  final bool isSubmitting;
  final String? sectionError;

  XyzState copyWith({ ... }) { ... }
}

final xyzControllerProvider =
    StateNotifierProvider<XyzController, XyzState>((ref) {
  return XyzController(repository: ref.read(settingsRepositoryProvider))..load();
});

class XyzController extends StateNotifier<XyzState> {
  XyzController({required SettingsRepository repository})
    : _repository = repository,
      super(const XyzState.initial());
  ...
}
```

### A4. CSV Export Pattern (from items_list_screen.dart + bom_report_controller.dart)
[VERIFIED: items_list_screen.dart lines 438-457, bom_report_controller.dart lines 58-63]

```dart
Future<void> _onExportCsv(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  File? exportFile;
  try {
    final bytes = await ref.read(toolsControllerProvider.notifier).exportCsv();
    if (!mounted) return;
    final dir = await getTemporaryDirectory();
    exportFile = File('${dir.path}/hoomi-export.csv');
    await exportFile.writeAsBytes(bytes, flush: true);
    await Share.shareXFiles([XFile(exportFile.path)]);
  } catch (_) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.itemsExportError)),
    );
  } finally {
    try { await exportFile?.delete(); } catch (_) {}
  }
}
```

### A5. CSV Import Pattern (from items_list_screen.dart)
[VERIFIED: items_list_screen.dart lines 391-436]

```dart
Future<void> _onImportCsv(BuildContext context) async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv'],
  );
  if (result == null || result.files.isEmpty || result.files.single.path == null) return;
  final file = File(result.files.single.path!);
  if (!mounted) return;
  // Show progress dialog, call controller, dismiss, show snackbar
}
```

### A6. Share Bytes Helper (reusable pattern from BomReportController)
[VERIFIED: bom_report_controller.dart]

```dart
Future<void> _shareBytes(Uint8List bytes, String filename) async {
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$filename');
  await file.writeAsBytes(bytes);
  await Share.shareXFiles([XFile(file.path)]);
}
```

### A7. AlertDialog with Typed Confirmation (pattern from SecurityScreen account delete)
[VERIFIED: app_en.arb — `securityDeleteAccountConfirmLabel`, `securityDeleteAccount`]

The security screen already implements typed email confirmation before account deletion. The wipe inventory dialog follows the same pattern but with "DELETE" instead of email.

```dart
showDialog<void>(
  context: context,
  builder: (ctx) {
    final ctrl = TextEditingController();
    return StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(l10n.toolsWipeTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.toolsWipeBody),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: l10n.toolsWipeConfirmLabel),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          FilledButton(
            onPressed: ctrl.text == 'DELETE' ? () { ... } : null,
            child: Text(l10n.toolsWipeConfirm),
          ),
        ],
      ),
    );
  },
);
```

### A8. Snackbar Feedback Pattern for Utility Actions
[VERIFIED: notifiers_screen.dart — notifierTestSuccess/notifierTestFailed pattern]

```dart
try {
  await ref.read(toolsControllerProvider.notifier).runUtility(UtilityAction.ensureAssetIds);
  if (!mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(l10n.toolsUtilitySuccess)),
  );
} catch (_) {
  if (!mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(l10n.toolsUtilityError)),
  );
}
```

---

## B. Data Layer

### B1. Existing SettingsRepository._guard() Pattern
[VERIFIED: settings_repository.dart lines 285-295]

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

All new repository methods MUST use `_guard()`. Methods returning no body use `_dio.post<void>` / `_dio.delete<void>` (Pitfall: never use `<Map>` for 204 endpoints).

### B2. New SettingsRepository Methods Needed

```dart
// Subscription
Future<UserSubscriptionDetail> fetchSubscriptionDetail() async { ... }
// GET /api/v1/users/self/subscription

Future<UserUsage> fetchUsage() async { ... }
// GET /api/v1/users/self/usage

Future<List<PaymentEntry>> fetchPayments() async { ... }
// GET /api/v1/users/self/payments  (parse as list or {items:[...]})

Future<void> cancelSubscription() async { ... }
// POST /api/v1/subscription/cancel  (204 No Content → use <void>)

// Backup
Future<Uint8List> exportBackup(List<String> modules) async { ... }
// POST /api/v1/backups/export  (returns binary — use responseType: ResponseType.bytes)

Future<void> importBackup(File file, String strategy) async { ... }
// POST /api/v1/backups/import  (multipart/form-data)

// Trash
Future<List<TrashItem>> fetchTrash() async { ... }
// GET /api/v1/trash

Future<void> restoreTrashItem(String id) async { ... }
// POST /api/v1/trash/{id}/restore  (204 No Content)

// Utilities
Future<void> runUtility(String action) async { ... }
// POST /api/v1/utils/{action}  (204 No Content)
// actions: ensure-asset-ids | set-primary-photos | create-thumbnails | zero-datetimes

// Wipe
Future<void> wipeInventory() async { ... }
// DELETE /api/v1/items with data: {'confirm': 'DELETE'}
```

### B3. List Parsing Pattern (defensive, from existing fetchMembers/fetchRoles)
[VERIFIED: settings_repository.dart lines 87-93]

```dart
final data = r.data;
final items = data is List
    ? data
    : (data as Map<String, dynamic>)['items'] as List? ?? [];
return items.cast<Map<String, dynamic>>().map(XyzModel.fromJson).toList();
```

Apply this to `fetchTrash()` and `fetchPayments()`.

### B4. Backup Export — Binary Response
[ASSUMED] The backup endpoint returns raw bytes (zip/tar). Use Dio with `responseType: ResponseType.bytes`:

```dart
Future<Uint8List> exportBackup(List<String> modules) async {
  final r = await _guard(
    () => _dio.post<List<int>>(
      '/api/v1/backups/export',
      data: {'modules': modules},
      options: Options(responseType: ResponseType.bytes),
    ),
  );
  return Uint8List.fromList(r.data ?? []);
}
```

### B5. Backup Import — Multipart
[ASSUMED] The import endpoint accepts a file upload plus a strategy field:

```dart
Future<void> importBackup(File file, String strategy) async {
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(file.path, filename: 'backup.zip'),
    'strategy': strategy,  // 'merge' | 'replace' | 'skip'
  });
  await _guard(
    () => _dio.post<void>('/api/v1/backups/import', data: formData),
  );
}
```

### B6. Existing Models to Reuse

| Model | File | Reuse For |
|-------|------|-----------|
| `SubscriptionTier` (enum) | `subscription_models.dart` | Current plan badge in SubscriptionScreen |
| `SubscriptionStatus` | `subscription_models.dart` | Quick plan check (free/premium/selfHost) |
| `subscriptionStatusNotifierProvider` | `subscription_status_notifier.dart` | Watch current tier without extra fetch |

### B7. New Models Needed in settings_models.dart

```dart
// GET /api/v1/users/self/subscription
@freezed
class UserSubscriptionDetail with _$UserSubscriptionDetail {
  const factory UserSubscriptionDetail({
    required String tier,       // 'free' | 'premium' | 'selfHost'
    required bool isActive,
    String? expiresAt,
    String? renewsAt,
    String? cancelledAt,
  }) = _UserSubscriptionDetail;
  factory UserSubscriptionDetail.fromJson(Map<String, dynamic> json) => ...;
}

// GET /api/v1/users/self/usage
@freezed
class UserUsage with _$UserUsage {
  const factory UserUsage({
    required int itemsUsed,
    required int itemsMax,       // -1 = unlimited
    required int storageUsedMb,
    required int storageMaxMb,
    required int membersUsed,
    required int membersMax,
  }) = _UserUsage;
  factory UserUsage.fromJson(Map<String, dynamic> json) => ...;
}

// GET /api/v1/users/self/payments  (one entry)
@freezed
class PaymentEntry with _$PaymentEntry {
  const factory PaymentEntry({
    required String id,
    required String description,
    required double amount,
    required String currency,
    required String status,
    required DateTime paidAt,
  }) = _PaymentEntry;
  factory PaymentEntry.fromJson(Map<String, dynamic> json) => ...;
}

// GET /api/v1/trash  (one entry)
@freezed
class TrashItem with _$TrashItem {
  const factory TrashItem({
    required String id,
    required String name,
    required String type,        // 'item' | 'location' | etc.
    required DateTime deletedAt,
    String? locationName,
  }) = _TrashItem;
  factory TrashItem.fromJson(Map<String, dynamic> json) => ...;
}
```

All field names above tagged [ASSUMED] — verify against actual API response when server is available.

---

## C. Routing

### C1. AppRoutes Constants Location
[VERIFIED: app_router.dart lines 327-368]

`AppRoutes` is an `abstract final class` defined at the bottom of `lib/core/routing/app_router.dart`. Add three new constants:

```dart
static const settingsTools = '/settings/tools';
static const settingsSubscription = '/settings/subscription';
static const settingsTrash = '/settings/trash';
```

Also add all three to `_protectedPaths` set (lines 383-412) — all settings sub-paths are already covered by the wildcard `path.startsWith('${AppRoutes.settings}/')` check at line 433, so the set entries are technically optional but consistent with the existing explicit entries for other settings routes.

### C2. GoRoute Children Pattern
[VERIFIED: app_router.dart lines 142-179]

New routes are added as children of the `/settings` GoRoute. The pattern is relative path (no leading slash):

```dart
GoRoute(
  path: 'tools',
  builder: (context, state) => const ToolsScreen(),
),
GoRoute(
  path: 'subscription',
  builder: (context, state) => const SubscriptionScreen(),
),
GoRoute(
  path: 'trash',
  builder: (context, state) => const TrashScreen(),
),
```

### C3. Import Additions to app_router.dart

```dart
import '../../features/settings/ui/tools_screen.dart';
import '../../features/settings/ui/subscription_screen.dart';
import '../../features/settings/ui/trash_screen.dart';
```

### C4. Paywall Route for "Upgrade" Link
[VERIFIED: app_router.dart line 352]

```dart
AppRoutes.subscriptions  // = '/subscriptions'
// Navigate with:
context.push(AppRoutes.subscriptions)
```

---

## D. Dependencies

### D1. Already in pubspec.yaml
[VERIFIED: pubspec.yaml]

| Package | Version | Use |
|---------|---------|-----|
| `share_plus` | ^10.1.4 | Backup/CSV export via share sheet |
| `file_picker` | ^8.0.3 | CSV/backup import file selection |
| `path_provider` | ^2.1.5 | `getTemporaryDirectory()` for temp files |
| `dio` | ^5.7.0 | All API calls (supports multipart, ResponseType.bytes) |

**No new dependencies needed.** All required packages are already installed.

### D2. Imports for New Screen Files

```dart
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:dio/dio.dart';  // for FormData, MultipartFile, Options, ResponseType
```

---

## E. l10n

### E1. Key Naming Convention
[VERIFIED: app_en.arb]

- Feature prefix + noun/verb camelCase: `toolsTitle`, `toolsSectionCsv`, `toolsExportCsv`
- Section headers: `settingsSectionData` (matches `settingsSectionAccount`, `settingsSectionCollection`, `settingsSectionAccessControl`)
- Tile labels: `toolsTile`, `subscriptionTile`, `trashTile`
- Error/success messages: `toolsExportError`, `toolsExportSuccess`
- Dialog labels: `toolsWipeTitle`, `toolsWipeBody`, `toolsWipeConfirmLabel`, `toolsWipeConfirm`

### E2. Existing Keys to Reuse (no new keys needed for these)
[VERIFIED: app_en.arb]

| Key | Value | Use |
|-----|-------|-----|
| `cancel` | "Cancel" | All dialog cancel buttons |
| `save` | "Save" | Generic save |
| `delete` | "Delete" | Generic delete |
| `retry` | "Retry" | Error retry |
| `itemsImportCsv` | "Import CSV" | Reuse in ToolsScreen CSV section |
| `itemsExportCsv` | "Export CSV" | Reuse in ToolsScreen CSV section |
| `itemsImporting` | "Importing…" | Reuse progress dialog |
| `itemsImportSuccess` | "Import complete — {count} items added" | Reuse |
| `itemsImportError` | "Import failed. Check CSV format and try again." | Reuse |
| `itemsExportError` | "Export failed. Check your connection and try again." | Reuse |
| `payGuardUpgrade` | "Upgrade" | Upgrade CTA in SubscriptionScreen |

### E3. New l10n Keys to Add

**SettingsScreen:**
```
settingsSectionData            "Data"
toolsTile                      "Tools"
subscriptionTile               "Subscription"
trashTile                      "Trash"
```

**ToolsScreen:**
```
toolsTitle                     "Tools"
toolsSectionCsv                "CSV Import / Export"
toolsSectionBackup             "Backup"
toolsSectionUtilities          "Utilities"
toolsSectionDangerZone         "Danger Zone"
toolsBackupExport              "Export Backup"
toolsBackupImport              "Import Backup"
toolsBackupExporting           "Exporting backup…"
toolsBackupImporting           "Importing backup…"
toolsBackupExportSuccess       "Backup exported."
toolsBackupImportSuccess       "Backup imported."
toolsBackupExportError         "Backup export failed. Try again."
toolsBackupImportError         "Backup import failed. Try again."
toolsBackupSelectModules       "Select modules to export"
toolsBackupSelectAll           "Select All"
toolsBackupImportStrategy      "Import strategy"
toolsBackupStrategyMerge       "Merge (add new, keep existing)"
toolsBackupStrategyReplace     "Replace (overwrite existing)"
toolsBackupStrategySkip        "Skip duplicates"
toolsBackupImportCta           "Import"
toolsUtilityEnsureAssetIds     "Ensure Asset IDs"
toolsUtilitySetPrimaryPhotos   "Set Primary Photos"
toolsUtilityCreateThumbnails   "Create Thumbnails"
toolsUtilityZeroDatetimes      "Zero Datetimes"
toolsUtilityRunning            "Running…"
toolsUtilitySuccess            "Utility completed."
toolsUtilityError              "Utility failed. Try again."
toolsWipeTitle                 "Wipe Inventory"
toolsWipeBody                  "This will permanently delete all items, locations, and related data. This cannot be undone."
toolsWipeConfirmLabel          "Type DELETE to confirm"
toolsWipeConfirm               "Wipe Everything"
toolsWipeSuccess               "Inventory wiped."
toolsWipeError                 "Wipe failed. Try again."
```

**SubscriptionScreen:**
```
subscriptionTitle              "Subscription"
subscriptionCurrentPlan        "Current Plan"
subscriptionPlanFree           "Free"
subscriptionPlanPremium        "Premium"
subscriptionPlanSelfHost       "Self-Host"
subscriptionActive             "Active"
subscriptionInactive           "Inactive"
subscriptionExpiresLabel       "Expires"
subscriptionRenewsLabel        "Renews"
subscriptionCancelledLabel     "Cancelled"
subscriptionUsageSection       "Usage"
subscriptionUsageItems         "Items"
subscriptionUsageStorage       "Storage"
subscriptionUsageMembers       "Members"
subscriptionUsageUnlimited     "Unlimited"
subscriptionUsageValue         "{used} / {max}"   (placeholders: used String, max String)
subscriptionBillingSection     "Billing History"
subscriptionBillingEmpty       "No billing history."
subscriptionBillingViewAll     "View all"
subscriptionCancelTitle        "Cancel Subscription"
subscriptionCancelBody         "Are you sure you want to cancel? You will retain access until the end of the billing period."
subscriptionCancelConfirm      "Cancel Subscription"
subscriptionCancelSuccess      "Subscription cancelled."
subscriptionCancelError        "Could not cancel subscription. Try again."
subscriptionUpgradeCta         "Upgrade Plan"
subscriptionLoadError          "Could not load subscription details."
subscriptionRetry              "Retry"
```

**TrashScreen:**
```
trashTitle                     "Trash"
trashEmpty                     "Trash is empty."
trashEmptyHint                 "Deleted items appear here and can be restored."
trashRestore                   "Restore"
trashRestoreSuccess            "Item restored."
trashRestoreError              "Could not restore item. Try again."
trashRestoreAll                "Restore All"
trashRestoreAllConfirmTitle    "Restore All Items?"
trashRestoreAllConfirmBody     "All items in trash will be restored to inventory."
trashRestoreAllConfirm         "Restore All"
trashLoadError                 "Could not load trash."
trashRetry                     "Retry"
```

Arabic (`app_ar.arb`) requires matching keys with Arabic translations — the same set of keys, right-to-left strings.

---

## F. API Shapes

### F1. GET /api/v1/users/self/subscription
[ASSUMED — reasonable REST convention]
```json
{
  "tier": "premium",
  "isActive": true,
  "expiresAt": "2026-06-15T00:00:00Z",
  "renewsAt": "2026-06-15T00:00:00Z",
  "cancelledAt": null
}
```

### F2. GET /api/v1/users/self/usage
[ASSUMED]
```json
{
  "itemsUsed": 247,
  "itemsMax": 500,
  "storageUsedMb": 128,
  "storageMaxMb": 1024,
  "membersUsed": 3,
  "membersMax": 5
}
```
`-1` or absent `Max` field = unlimited. Model should handle `null` → treat as unlimited.

### F3. GET /api/v1/users/self/payments
[ASSUMED — may be `{"items": [...]}` or bare array; use defensive list parsing]
```json
{
  "items": [
    {
      "id": "pay_123",
      "description": "Premium — Monthly",
      "amount": 4.99,
      "currency": "USD",
      "status": "paid",
      "paidAt": "2026-05-01T12:00:00Z"
    }
  ]
}
```

### F4. POST /api/v1/subscription/cancel
[ASSUMED — returns 204 No Content]
```
Request body: {} (empty)
Response: 204 No Content
```
Use `_dio.post<void>`.

### F5. POST /api/v1/backups/export
[ASSUMED — returns binary zip]
```
Request: { "modules": ["items", "locations", "maintenance", "templates", "custom_fields"] }
Response: binary bytes (application/zip or application/octet-stream)
```
Use `Options(responseType: ResponseType.bytes)`.

### F6. POST /api/v1/backups/import
[ASSUMED — multipart form]
```
Content-Type: multipart/form-data
Fields: file (binary), strategy ("merge" | "replace" | "skip")
Response: 204 No Content or { "imported": 247 }
```

### F7. GET /api/v1/trash
[ASSUMED]
```json
{
  "items": [
    {
      "id": "abc123",
      "name": "Sony TV",
      "type": "item",
      "deletedAt": "2026-05-10T14:30:00Z",
      "locationName": "Living Room"
    }
  ]
}
```

### F8. POST /api/v1/trash/{id}/restore
[ASSUMED — 204 No Content]
```
Response: 204 No Content
```
Use `_dio.post<void>`.

### F9. POST /api/v1/utils/{action}
[ASSUMED — 204 No Content for all utility actions]
```
actions: ensure-asset-ids | set-primary-photos | create-thumbnails | zero-datetimes
Request body: {} (empty)
Response: 204 No Content
```

### F10. DELETE /api/v1/items (wipe)
[ASSUMED — requires confirmation payload]
```
Request: { "confirm": "DELETE" }
Response: 204 No Content
```
Use `_dio.delete<void>('/api/v1/items', data: {'confirm': 'DELETE'})`.

---

## G. Pitfalls

### Pitfall 1: PUT/POST 204 → Never parse body
[VERIFIED: settings_repository.dart — changePassword, updateGroup, updateMemberRole, deleteRole, etc.]

**What goes wrong:** Using `_dio.post<Map<String, dynamic>>` on an endpoint that returns 204 causes a Dio parse exception on the empty body.
**Rule:** Any endpoint returning 204 must use `<void>` type parameter: `_dio.post<void>`, `_dio.delete<void>`, `_dio.put<void>`.
**Applies to:** cancelSubscription, importBackup (if 204), restoreTrashItem, all utility actions, wipeInventory.

### Pitfall 2: Binary Response Type for Backup Export
[ASSUMED based on BomReportController pattern — VERIFIED pattern exists]

**What goes wrong:** Default `ResponseType.json` will attempt to decode binary bytes as JSON → malformed response.
**Rule:** Always pass `Options(responseType: ResponseType.bytes)` when the response is a file download.

### Pitfall 3: Private _SectionHeader Not Accessible Cross-File
[VERIFIED: settings_screen.dart line 102 — `class _SectionHeader`]

**What goes wrong:** Trying to import `_SectionHeader` from `settings_screen.dart` in `tools_screen.dart` → compile error (private class).
**Rule:** Each screen that needs section headers must define its own `_SectionHeader` widget with the same implementation. Consider promoting to a shared widget in `core/widgets/` if used in 3+ files.

### Pitfall 4: List Response Shape Variance
[VERIFIED: fetchMembers pattern in settings_repository.dart lines 87-89]

**What goes wrong:** Backend may return either a bare `List` or `{"items": [...]}`. Assuming one format causes a cast exception at runtime.
**Rule:** Always use the defensive pattern: `data is List ? data : (data as Map)['items'] as List? ?? []`

### Pitfall 5: Mounted Check After Async in ConsumerWidget
[VERIFIED: items_list_screen.dart lines 381, 403, 429]

**What goes wrong:** Calling `ScaffoldMessenger.of(context)` or `Navigator.pop(context)` after `await` in a `StatefulWidget` or `ConsumerStatefulWidget` when the widget has been disposed.
**Rule:** Always check `if (!mounted) return;` after every `await` that is followed by UI interaction. For `ConsumerWidget` (stateless), use `if (context.mounted) ...`.

### Pitfall 6: FilePicker on Web/Desktop — path May Be Null
[VERIFIED: items_list_screen.dart line 396 — null check on path]

**What goes wrong:** On web, `result.files.single.path` is null (use `bytes` instead). On desktop, path is available.
**Rule:** Always null-check `.path` after FilePicker returns. For cross-platform MVP, the existing pattern (`if (result.files.single.path == null) return;`) is sufficient for mobile/desktop targets.

### Pitfall 7: getTemporaryDirectory Not Available on Web
[ASSUMED — known Flutter limitation]

**What goes wrong:** `getTemporaryDirectory()` throws on web platform.
**Mitigation:** Current targets are mobile/desktop (not web). If web is added later, use `XFile.fromData(bytes)` directly instead of writing to temp file.

### Pitfall 8: SubscriptionStatus Endpoint Path Mismatch
[VERIFIED: payment_repository.dart line 107 — uses `/subscription/status` not `/api/v1/users/self/subscription`]

The existing `PaymentRepository.fetchSubscriptionStatus()` calls `/subscription/status` (no `/api/v1` prefix — uses base URL). New SettingsRepository methods call `/api/v1/users/self/subscription`. These are different endpoints with different shapes. Do NOT reuse `fetchSubscriptionStatus()` for the SubscriptionScreen detail view — call the new endpoint separately.

### Pitfall 9: Backup File Extension for Share Sheet
[ASSUMED]

**What goes wrong:** Share sheet on iOS requires a UTI-compatible extension. Using `.bin` may prevent apps from recognizing the file.
**Rule:** Use `.zip` extension for backup archives: `hoomi-backup.zip`. Most file manager and cloud apps handle `.zip`.

---

## H. Open Questions

1. **Backup endpoint response format** — RESOLVED as ASSUMED: binary zip, `ResponseType.bytes`. Verify against server before implementing import.

2. **cancelSubscription request body** — RESOLVED as ASSUMED: empty body `{}`. May need `{'reason': string}` — verify with backend.

3. **Wipe endpoint confirmation key** — RESOLVED as ASSUMED: `{'confirm': 'DELETE'}`. Verify exact field name with backend.

4. **Usage itemsMax = -1 vs null for unlimited** — OPEN: model should handle both. Use `int?` for max fields and treat `null` or `-1` as unlimited in the UI.

5. **Trash restore returns item data or 204?** — RESOLVED as ASSUMED: 204. Use `<void>`.

6. **Backup modules list** — OPEN: exact module string identifiers (`"items"`, `"locations"`, `"custom_fields"`, etc.) must be confirmed with backend. Use reasonable strings in MVP.

7. **SubscriptionScreen — cancel button visibility** — OPEN: should "Cancel Subscription" be hidden for free tier users? Decision left to planner (recommend: hide when `tier == free` or `!isActive`).

---

## Standard Stack

### Core (all already in pubspec.yaml)
[VERIFIED: pubspec.yaml]

| Library | Version | Purpose |
|---------|---------|---------|
| `flutter_riverpod` | ^2.6.1 | State management — `StateNotifierProvider` |
| `go_router` | ^14.8.1 | Routing — GoRoute children under `/settings` |
| `dio` | ^5.7.0 | HTTP — includes FormData, MultipartFile, ResponseType |
| `freezed_annotation` | ^2.4.4 | Immutable models |
| `json_annotation` | ^4.9.0 | JSON serialization |
| `share_plus` | ^10.1.4 | Export via share sheet |
| `file_picker` | ^8.0.3 | Import file selection |
| `path_provider` | ^2.1.5 | Temp directory for share |

### No New Dependencies Required

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail ^1.0.5 |
| Config file | none (standard Flutter test runner) |
| Quick run command | `flutter test test/features/settings/ -x` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req | Behavior | Test Type | Automated Command |
|-----|----------|-----------|-------------------|
| R1 | ToolsScreen renders sections | Widget | `flutter test test/features/settings/tools_screen_test.dart` |
| R2 | Wipe dialog disables confirm until "DELETE" typed | Widget | same file |
| R3 | SubscriptionScreen shows usage meters | Widget | `flutter test test/features/settings/subscription_screen_test.dart` |
| R4 | TrashScreen renders empty state | Widget | `flutter test test/features/settings/trash_screen_test.dart` |
| R5 | TrashScreen restore calls repository | Widget | same file |
| R6 | SettingsRepository.fetchSubscriptionDetail parses JSON | Unit | `flutter test test/features/settings/settings_repository_test.dart` |
| R7 | SettingsRepository.fetchTrash parses list | Unit | same file |
| R8 | SettingsRepository.cancelSubscription sends POST void | Unit | same file |
| R9 | AppRoutes constants defined correctly | Unit | `flutter test test/core/routing/app_routes_test.dart` |

### Wave 0 Gaps
- [ ] `test/features/settings/tools_screen_test.dart` — covers R1, R2
- [ ] `test/features/settings/subscription_screen_test.dart` — covers R3
- [ ] `test/features/settings/trash_screen_test.dart` — covers R4, R5
- [ ] `test/features/settings/settings_repository_test.dart` — covers R6, R7, R8 (extend existing file if present)

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Backup export returns binary zip (`ResponseType.bytes`) | B4, F5 | Wrong response type → Dio parse error |
| A2 | Backup import accepts multipart/form-data with `file` + `strategy` fields | B5, F6 | Upload fails or server rejects |
| A3 | cancelSubscription is `POST /api/v1/subscription/cancel` returning 204 | B2, F4 | Wrong path or method → 404/405 |
| A4 | Wipe endpoint accepts `DELETE /api/v1/items` with `{"confirm": "DELETE"}` | B2, F10 | Server requires different payload |
| A5 | Trash restore returns 204 No Content | B2, F8 | If returns body, parse code needed |
| A6 | Usage `itemsMax = -1` or `null` means unlimited | B7, F2 | Display shows "-1 / 500" |
| A7 | Backup module strings: `"items"`, `"locations"`, `"maintenance"`, `"templates"` | F5 | Server rejects unknown module names |
| A8 | UserSubscriptionDetail fields: tier, isActive, expiresAt, renewsAt, cancelledAt | B7, F1 | Model parsing fails |
| A9 | PaymentEntry fields: id, description, amount, currency, status, paidAt | B7, F3 | Model parsing fails |
| A10 | TrashItem fields: id, name, type, deletedAt, locationName | B7, F7 | Model parsing fails |

---

## Sources

### Primary (HIGH confidence — verified from codebase)
- `lib/features/settings/data/settings_repository.dart` — `_guard()` pattern, existing methods
- `lib/features/settings/models/settings_models.dart` — Freezed model pattern
- `lib/features/settings/ui/settings_screen.dart` — `_SectionHeader`, section/tile structure
- `lib/features/settings/ui/roles_screen.dart` — screen/dialog pattern
- `lib/features/settings/ui/notifiers_screen.dart` — screen/dialog pattern
- `lib/features/settings/controllers/roles_controller.dart` — `StateNotifier` controller pattern
- `lib/core/routing/app_router.dart` — GoRoute children, `AppRoutes` class, `_protectedPaths`
- `lib/features/payments/models/subscription_models.dart` — `SubscriptionTier`, `SubscriptionStatus`
- `lib/features/payments/data/payment_repository.dart` — existing subscription endpoint path
- `lib/features/payments/data/subscription_status_notifier.dart` — provider to reuse
- `lib/features/items/ui/items_list_screen.dart` — Phase 15 CSV import/export pattern
- `lib/features/reports/ui/controllers/bom_report_controller.dart` — `_shareBytes` helper
- `pubspec.yaml` — confirmed `share_plus: ^10.1.4`, `file_picker: ^8.0.3`
- `lib/l10n/app_en.arb` — all existing key names and naming convention

### Tertiary (LOW confidence — assumptions flagged)
- API shapes (F1–F10): reasonable REST conventions, not verified against server
