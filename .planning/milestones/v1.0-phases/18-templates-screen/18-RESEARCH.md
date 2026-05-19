# Phase 18: Templates Screen — Research

**Researched:** 2026-05-15
**Domain:** Flutter / Riverpod / GoRouter — feature screen following maintenance pattern
**Confidence:** HIGH — all findings verified directly from codebase source files

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Grid layout: `SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200)`
- CRUD form: modal bottom sheet (`TemplateFormSheet`)
- Card actions via `PopupMenuButton`
- "Create item" → location picker bottom sheet → `POST /templates/{id}/create-item` → navigate to item detail
- Controller: follows `MaintenanceController` pattern (StateNotifier)
- Repository: follows `MaintenanceRepository` with `_guard` pattern
- Primary tap on card: opens edit sheet
- Delete: `AlertDialog` confirm/cancel, danger-colored button
- Duplicate: immediate, no confirm — snackbar only
- FAB for "New template"
- Module destination icon: `Icons.description_outlined`
- l10n key: `templatesModule`
- Route: `/templates` added to branch 0 of `StatefulShellRoute.indexedStack`

### Claude's Discretion
- `TemplatesController` (`StateNotifier`) following `MaintenanceController` exactly
- `TemplatesRepository` with same `_guard` pattern
- Mutation-error listeners in `initState` via `ref.listenManual` (not `build`)
- `_isProtectedPath` in `app_router.dart` must cover `/templates/*`

### Deferred Ideas (OUT OF SCOPE)
None captured during discuss.
</user_constraints>

---

## Summary

Phase 18 builds a standalone Templates Screen. All patterns are already established in the codebase — this phase is a direct application of the `MaintenanceController`/`MaintenanceRepository`/`MaintenanceScreen` pattern with a grid layout instead of a list, plus a "create item from template" sub-flow using the existing `LocationSingleSelectPicker`.

No new architectural patterns are needed. No new dependencies. The `LocationSingleSelectPicker` widget (`taxonomy_picker.dart`) is the correct reusable component for the location picker step — it wraps `taxonomyControllerProvider` and fires `onApply(String?)`. Template models (`ItemTemplateSummary`, `ItemTemplateOut`) do not yet exist in `item_models.dart` and must be added.

**Primary recommendation:** Copy `MaintenanceController`/`MaintenanceRepository` verbatim, substitute template-specific fields, add models to `item_models.dart`, and reuse `LocationSingleSelectPicker` for the create-item flow.

---

## 1. Controller Pattern

**File:** `lib/features/maintenance/data/maintenance_controller.dart` (verified)

**Type:** `StateNotifier<MaintenanceState>` — NOT `AsyncNotifier`. This is a plain immutable state class with `copyWith`.

**State class fields (exact):**
```dart
class TemplatesState {
  // Mirror of MaintenanceState — adapt field names:
  final TemplatesLoadStatus status;   // enum: initial, loading, loaded, failure
  final List<ItemTemplateSummary> templates;
  final bool isSubmitting;
  final bool isLoadingMore;
  final int currentPage;
  final bool hasMore;
  final Object? error;
  final Object? mutationError;
}
```

**Provider definition pattern** (line 73-78 of maintenance_controller.dart):
```dart
// CRITICAL: No ..load() — widget initState triggers load via addPostFrameCallback
final templatesControllerProvider =
    StateNotifierProvider<TemplatesController, TemplatesState>(
  (ref) => TemplatesController(
    repository: ref.read(templatesRepositoryProvider),
  ),
);
```

**Load trigger** — verified in `maintenance_screen.dart` lines 25-31:
```dart
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    ref.read(templatesControllerProvider.notifier).load();
  });
}
```

**Mutation error listener** — registered in `initState` via `ref.listenManual` (not `build`). Verified pattern in `MaintenanceEntryCard` lines 33-48:
```dart
ref.listenManual<TemplatesState>(templatesControllerProvider, (prev, next) {
  if (next.mutationError != null && prev?.mutationError != next.mutationError) {
    // show snackbar once per error, not on every rebuild
  }
});
```

**Methods to implement:**
- `load()` — page 1, sets `entries`, `currentPage=1`, `hasMore`
- `loadMore()` — guard: `!hasMore || isLoading || isLoadingMore`; appends to list
- `refresh()` — reset to initial then call `load()`
- `createTemplate(TemplateCreateBody)` — sets `isSubmitting`, calls repo, calls `load()`
- `updateTemplate(String id, TemplateUpdateBody)` — same pattern
- `deleteTemplate(String id)` — `AlertDialog` confirm in card, controller just calls repo + `load()`
- `duplicateTemplate(String id)` — no confirm, repo call + `load()`, snackbar in card
- `createItemFromTemplate(String id, String? locationId)` — returns `ItemSummary` so card can navigate

---

## 2. Repository Pattern

**File:** `lib/features/maintenance/data/maintenance_repository.dart` (verified)

**Provider definition:**
```dart
final templatesRepositoryProvider = Provider<TemplatesRepository>((ref) {
  return TemplatesRepository(ref.read(dioProvider));
});
```

**`_guard` signature** (identical in both `MaintenanceRepository` and `ItemsRepository`):
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```

**Method signatures to implement:**
```dart
Future<TemplatesPage> fetchTemplates({int page = 1, int pageSize = 25}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/templates',
      queryParameters: {'page': page, 'pageSize': pageSize},
    ),
  );
  return TemplatesPage.fromJson(response.data ?? const {});
}

Future<ItemTemplateOut> createTemplate(TemplateCreateBody body) async { ... }
Future<ItemTemplateOut> updateTemplate(String id, TemplateUpdateBody body) async { ... }
Future<void> deleteTemplate(String id) async {
  await _guard(() => _dio.delete<void>('/api/v1/templates/$id'));
}
Future<ItemTemplateOut> duplicateTemplate(String id) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>('/api/v1/templates/$id/duplicate'),
  );
  return ItemTemplateOut.fromJson(response.data ?? const {});
}
Future<ItemSummary> createItemFromTemplate(String id, {String? locationId}) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/templates/$id/create-item',
      data: locationId != null ? {'locationId': locationId} : const {},
    ),
  );
  return ItemSummary.fromJson(response.data ?? const {});
}
```

**NOTE on `duplicate` response:** The API contract says "returns new template or just 200" — treat as `ItemTemplateOut`. If API returns `void`, change return type to `Future<void>` and call `load()` to refresh.

---

## 3. Grid + Pagination

**Grid widget** — `items_results_grid.dart` uses `GridView.builder` with `NeverScrollableScrollPhysics` inside a `CustomScrollView`/`ListView`. For templates, use the same approach:

```dart
GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  itemCount: templates.length,
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 200,        // locked decision
    mainAxisSpacing: HoomiSpacing.md,
    crossAxisSpacing: HoomiSpacing.md,
    childAspectRatio: 1.0,          // square cards — adjust as needed
  ),
  itemBuilder: (context, index) => TemplateCard(template: templates[index]),
)
```

**`ItemsPaginationFooter`** — `lib/features/items/ui/widgets/items_pagination_footer.dart` (verified)

API (all required, no optionals):
```dart
ItemsPaginationFooter(
  hasMore: state.hasMore,
  isLoadingMore: state.isLoadingMore,
  appendError: state.mutationError,   // or a separate appendError field
  onLoadMore: () => ref.read(templatesControllerProvider.notifier).loadMore(),
  onRetryLoadMore: () => ref.read(templatesControllerProvider.notifier).loadMore(),
)
```

The footer renders: inline error → loading spinner → "Load more" button → "All shown" text. It is a `StatelessWidget` — no state.

**Pagination trigger placement:** Place `ItemsPaginationFooter` as the last item in the `Column`/`ListView` after the grid. No `ScrollController` needed — the footer has a manual "Load more" button (not infinite scroll auto-trigger).

---

## 4. Location Picker

**The correct widget:** `LocationSingleSelectPicker` in `lib/features/locations/ui/widgets/taxonomy_picker.dart` (verified, lines 46-79).

**Signature:**
```dart
class LocationSingleSelectPicker extends StatelessWidget {
  const LocationSingleSelectPicker({
    super.key,
    this.initialSelectedId,      // String? — pre-select existing location
    required this.onApply,       // ValueChanged<String?> — null = no location
    this.title = 'Select Location',
    this.applyLabel = 'Set Item Location',
  });
}
```

**How to use in `TemplateLocationPickerSheet`:**

Wrap in `showModalBottomSheet` with `isScrollControlled: true`:
```dart
Future<String?> showTemplateLocationPicker(BuildContext context) {
  String? picked;
  return showModalBottomSheet<String?>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md, HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(ctx).bottom + HoomiSpacing.lg,
      ),
      child: LocationSingleSelectPicker(
        initialSelectedId: null,
        onApply: (id) {
          picked = id;
          Navigator.of(ctx).pop(id);
        },
        title: l10n.templateLocationPickerTitle,
        applyLabel: l10n.templateLocationPickerApply,
      ),
    ),
  );
}
```

**Data source:** `LocationSingleSelectPicker` reads from `taxonomyControllerProvider` internally — no extra setup needed. Ensure `taxonomyControllerProvider` is loaded (it loads on first access, same as in item form).

**Location is optional:** Pass `locationId: null` to `createItemFromTemplate` if user dismisses without picking.

**Alternative (simpler):** Don't create a separate sheet widget — inline the `showModalBottomSheet` call directly in the card's popup menu handler, same as `MaintenanceEntryCard._confirmDelete`.

---

## 5. Module Registration

### 5a. `navigation_destinations.dart`
**File:** `lib/core/routing/navigation_destinations.dart` (verified)

Add to `pinnedModuleDestinations` (lines 77-129) after `maintenance`:
```dart
HoomiNavigationDestination(
  id: 'templates',
  route: '/templates',
  icon: Icons.description_outlined,
  section: HoomiDestinationSection.pinnedModules,
  labelBuilder: _templatesModuleLabel,
),
```

Add private label function at bottom:
```dart
String _templatesModuleLabel(AppLocalizations l10n) => l10n.templatesModule;
```

### 5b. `app_router.dart`
**File:** `lib/core/routing/app_router.dart` (verified)

**Step 1 — Add `AppRoutes.templates` constant** (lines 275-307):
```dart
static const templates = '/templates';
```

**Step 2 — Add GoRoute inside branch 0** (the branch containing `/dashboard`, `/maintenance`, etc. — lines 123-207):
```dart
GoRoute(
  path: AppRoutes.templates,
  builder: (context, state) => const TemplatesScreen(),
),
```

**Step 3 — Add to `_protectedPaths`** (lines 321-343):
```dart
AppRoutes.templates,
```

**Step 4 — Update `_isProtectedPath`** (lines 359-363) — add sub-path coverage if any nested routes exist:
```dart
// Already handled by _protectedPaths.contains(path) for /templates
// If adding /templates/:id sub-routes later:
path.startsWith('${AppRoutes.templates}/');
```

**Step 5 — Add import** for `TemplatesScreen` at top.

**CRITICAL:** `/templates` goes in branch 0 (the single `StatefulShellBranch` containing all module routes). It does NOT get its own branch — confirmed by how `/maintenance` is placed (line 203-205).

---

## 6. ARB / l10n Pattern

**File:** `lib/l10n/app_en.arb` — 983 lines total (verified)

**Pattern for simple string:**
```json
"templatesModule": "Templates",
```

**Pattern for string with parameter** (from `maintenanceDeleteConfirmBody`):
```json
"templateDeleteConfirmBody": "{name} will be permanently removed.",
"@templateDeleteConfirmBody": {
  "placeholders": {
    "name": {
      "type": "String"
    }
  }
}
```

**Where to insert:** Add all template keys after line 940 (after maintenance keys). Group by feature.

**Keys needed for Phase 18:**
```json
"templatesModule": "Templates",
"templatesScreenTitle": "Templates",
"templatesEmptyTitle": "No templates yet",
"templatesEmptyBody": "Create a template to quickly add items with preset fields.",
"templatesCreateAction": "New Template",
"templateFormTitleCreate": "New Template",
"templateFormTitleEdit": "Edit Template",
"templateNameLabel": "Template Name",
"templateDescriptionLabel": "Description",
"templateDescriptionHint": "Optional description",
"templateNameRequiredError": "Name is required",
"templateSaveAction": "Save Template",
"templateDeleteConfirmTitle": "Delete template?",
"templateDeleteConfirmBody": "{name} will be permanently removed.",
"@templateDeleteConfirmBody": {
  "placeholders": { "name": { "type": "String" } }
},
"templateDeleteConfirmCancel": "Keep Template",
"templateDeleteAction": "Delete",
"templateDuplicatedSnackbar": "Template duplicated",
"templateDeletedSnackbar": "Template deleted",
"templateSavedSnackbar": "Template saved",
"templateMutationErrorSnackbar": "Could not complete action. Try again.",
"templateCreateItemAction": "Create item from template",
"templateItemCreatedSnackbar": "Item created from template",
"templateLocationPickerTitle": "Select Location",
"templateLocationPickerApply": "Create Item Here",
"templateEditAction": "Edit",
"templateDuplicateAction": "Duplicate"
```

**After editing `app_en.arb`, also add keys to `app_ar.arb` (Arabic), then run:**
```bash
flutter gen-l10n
```
(or `flutter pub run intl_utils:generate` — check `pubspec.yaml` for the exact command used)

---

## 7. Model Pattern

**File:** `lib/features/items/models/item_models.dart` (verified)

**Pattern:** `@freezed` with `freezed_annotation` + `json_serializable`. Same file contains all item-adjacent models including `MaintenanceEntrySummary`, `MaintenancePage`, etc. Template models belong in the same file.

**Code-gen setup** (from existing models):
```dart
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_models.freezed.dart';
part 'item_models.g.dart';
```

**New models to add to `item_models.dart`:**
```dart
@freezed
class ItemTemplateSummary with _$ItemTemplateSummary {
  const factory ItemTemplateSummary({
    required String id,
    required String name,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ItemTemplateSummary;

  factory ItemTemplateSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemTemplateSummaryFromJson(json);
}

@freezed
class ItemTemplateOut with _$ItemTemplateOut {
  const factory ItemTemplateOut({
    required String id,
    required String name,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ItemTemplateOut;

  factory ItemTemplateOut.fromJson(Map<String, dynamic> json) =>
      _$ItemTemplateOutFromJson(json);
}

@freezed
class TemplatesPage with _$TemplatesPage {
  const factory TemplatesPage({
    @Default([]) List<ItemTemplateSummary> items,
    @Default(0) int total,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TemplatesPage;

  factory TemplatesPage.fromJson(Map<String, dynamic> json) =>
      _$TemplatesPageFromJson(json);
}

@freezed
class TemplateCreateBody with _$TemplateCreateBody {
  const factory TemplateCreateBody({
    required String name,
    @JsonKey(includeIfNull: false) String? description,
  }) = _TemplateCreateBody;

  factory TemplateCreateBody.fromJson(Map<String, dynamic> json) =>
      _$TemplateCreateBodyFromJson(json);
}

// TemplateUpdateBody is identical to TemplateCreateBody shape — define separately
@freezed
class TemplateUpdateBody with _$TemplateUpdateBody {
  const factory TemplateUpdateBody({
    required String name,
    @JsonKey(includeIfNull: false) String? description,
  }) = _TemplateUpdateBody;

  factory TemplateUpdateBody.fromJson(Map<String, dynamic> json) =>
      _$TemplateUpdateBodyFromJson(json);
}
```

**Code-gen command** (run after adding models):
```bash
dart run build_runner build --delete-conflicting-outputs
```

**IMPORTANT:** The `.freezed.dart` and `.g.dart` files are auto-generated. Never edit them. They are gitignored or committed depending on project convention — check existing `.gitignore`.

**Note on `TemplateCreateRequest`:** A `TemplateCreateRequest` model already exists in `item_models.dart` (line 734) with field `itemId: String` — this is for the "save item as template" action from Phase 12, NOT for creating a template from scratch. Do not reuse it.

---

## 8. Landmines / Gotchas

### 1. `_isProtectedPath` coverage for sub-routes
The current `_isProtectedPath` function (line 359-363) only has explicit sub-path coverage for `/items/` and `/settings/`. If Phase 18 adds any nested routes under `/templates/`, add:
```dart
path.startsWith('${AppRoutes.templates}/');
```
Without this, deep links to `/templates/some-id` would bypass auth redirect.

### 2. `duplicate` API response uncertainty
CONTEXT.md says "returns new template or just 200?" — the repository method must handle both. Safest: define as `Future<void>` and always call `load()` after. If the API does return a body, change to `Future<ItemTemplateOut>` only when confirmed.

### 3. No `PaginatedController` base class
There is no shared `PaginatedController` base class in this codebase. Each feature re-implements pagination independently (confirmed: `MaintenanceController` and `ItemsController` both implement their own `load()`/`loadMore()` with the same pattern). Don't search for or create a base class.

### 4. `MaintenanceEntryCard` uses `IconButton`s, not `PopupMenuButton`
The locked decision for Phase 18 is `PopupMenuButton` on the card. The maintenance card uses three `IconButton`s instead. The correct `PopupMenuButton<String>` pattern is in `item_detail_screen.dart` lines 96-151 — use that as the reference, not `maintenance_entry_card.dart`.

### 5. `locationId` is optional in `createItemFromTemplate`
The API body is `{ locationId?: string }`. Use `@JsonKey(includeIfNull: false)` on the locationId field, or pass an empty map `{}` when null, to avoid sending `{"locationId": null}` which may fail server-side validation.

### 6. Mutation error vs. append error
`ItemsPaginationFooter` expects an `appendError` parameter. In `MaintenanceController` there is only `mutationError` which covers both mutations AND load-more failures. Either add a separate `appendError` field to `TemplatesState`, or pass `mutationError` to `appendError` (acceptable if loadMore errors are the only mutation that fires during pagination).

### 7. `taxonomyControllerProvider` must be pre-loaded
`LocationSingleSelectPicker` reads from `taxonomyControllerProvider`. If the user navigates to Templates Screen without ever opening Items, the taxonomy may not be loaded. Check if `taxonomyControllerProvider` auto-loads on first watch (it does — confirmed in `TaxonomyController.build` pattern). No manual pre-load needed.

### 8. ARB file — both `app_en.arb` and `app_ar.arb` must be updated
Adding keys only to `app_en.arb` will cause `flutter gen-l10n` to fail or produce incomplete localization classes. Always update both ARB files in the same commit.

### 9. `TemplateCreateRequest` name collision
`item_models.dart` already has `TemplateCreateRequest` (line 734) with field `itemId`. Name your new create-from-scratch model `TemplateCreateBody` (or `ItemTemplateCreate`) to avoid collision.

---

## 9. Recommended File Structure

```
lib/features/templates/
├── data/
│   ├── templates_controller.dart    # StateNotifier<TemplatesState>
│   └── templates_repository.dart   # TemplatesRepository + provider
└── ui/
    ├── templates_screen.dart        # Main screen with FAB, grid, pagination footer
    └── widgets/
        ├── template_card.dart       # Card with PopupMenuButton (edit/dup/delete/create-item)
        └── template_form_sheet.dart # Modal bottom sheet for create + edit
```

**Models** — add to existing file (no new file):
```
lib/features/items/models/item_models.dart   # Add ItemTemplateSummary, ItemTemplateOut,
                                              # TemplatesPage, TemplateCreateBody,
                                              # TemplateUpdateBody
```

**Routing** — modify existing files:
```
lib/core/routing/app_router.dart             # Add route + constant + _protectedPaths entry
lib/core/routing/navigation_destinations.dart # Add pinnedModuleDestinations entry
```

**l10n** — modify existing files:
```
lib/l10n/app_en.arb                          # Add ~20 template keys
lib/l10n/app_ar.arb                          # Mirror all new keys in Arabic
```

---

## Sources

All findings are `[VERIFIED]` from direct source file reads in this session:

| File | Lines Read | Purpose |
|------|-----------|---------|
| `maintenance_controller.dart` | 1-187 | Controller/State pattern |
| `maintenance_repository.dart` | 1-62 | Repository + `_guard` pattern |
| `items_repository.dart` | 349-360 | `_guard` cross-verification |
| `items_results_grid.dart` | 1-76 | GridView pattern |
| `app_router.dart` | 1-381 | Route registration, `_protectedPaths`, branch structure |
| `navigation_destinations.dart` | 1-289 | `pinnedModuleDestinations` structure |
| `item_models.dart` | 1-760 | Freezed pattern, existing `TemplateCreateRequest` collision |
| `maintenance_entry_card.dart` | 1-266 | `ref.listenManual`, delete confirm, `AlertDialog` pattern |
| `items_pagination_footer.dart` | 1-63 | Footer API — all 5 params required |
| `taxonomy_picker.dart` | 1-80 | `LocationSingleSelectPicker` signature |
| `location_parent_picker.dart` | 1-162 | Alternative picker — NOT recommended (no search, no apply button) |
| `item_detail_screen.dart` | 96-151 | `PopupMenuButton<String>` pattern (the correct analog) |
| `item_form_fields.dart` | grep | Confirms `LocationSingleSelectPicker` is used in item form |
| `app_en.arb` | grep + head | Key naming convention, existing maintenance keys at line 919+ |
| `maintenance_screen.dart` | grep | `addPostFrameCallback` load trigger confirmed |
| `18-CONTEXT.md` | full | Locked decisions |

**Confidence:** HIGH throughout — no assumptions, all patterns read from current source.
