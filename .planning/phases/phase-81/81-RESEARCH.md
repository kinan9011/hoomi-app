# Phase 81: Expenses Foundation - Research

**Researched:** 2026-06-20
**Domain:** Flutter feature module — data layer, Riverpod controllers, GoRouter routes, l10n
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- Currency stored as ISO 4217 string (`"USD"`, `"EUR"`, `"SYP"`) — no enum
- Running balance is server-computed; `WalletOut.balance` is read-only
- Archive state: `is_archived: bool` field
- No color field on wallets
- Single-level parent/child hierarchy: `parent_id: String?`
- Category color: HEX string (`"#FF5733"`)
- Category icon: Material icon name string (`"shopping_cart"`)
- Delete guard: warning dialog if category has transactions; user confirms; transactions become uncategorized
- Wallet list: card-based layout (HoomiCard), Active / Archived tabs
- Wallet create/edit: full-screen route
- Archive action: button in wallet detail screen action area
- Category list: flat list, 16dp left padding for child categories
- Color picker: preset swatch grid (16 curated Material-palette colors) — no extra dependency
- Icon picker: predefined grid of ~30 Material icons grouped by expense type

### Claude's Discretion
- Exact set of 16 color swatches and 30 icon choices (defined in UI-SPEC)
- Naming conventions for routes and provider files
- Error/empty state copy (defined in UI-SPEC copywriting contract)

### Deferred Ideas (OUT OF SCOPE)
- Transactions, budgets, recurring rules, CSV, dashboard widget (phases 82–84)
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| EXP-01 | User can create, edit, archive, and restore wallets; each wallet shows currency and running balance; archived wallets hidden from transaction entry but viewable in separate list | WalletCreate/Update/Out models + WalletRepository + WalletListController + WalletDetailController + WalletFormController + S1/S2/S3 screens |
| EXP-02 | User can create, rename, recolor, and delete expense categories; each category can have icon, color, and optional parent category forming hierarchy | CategoryCreate/Update/Out models + CategoryRepository + CategoryListController + CategoryFormController + S4/S5 screens |
| EXP-13 | All Expenses UI text renders correctly in English and Arabic, RTL layout in Arabic mode | 76 l10n keys (wallet + category sets) added to app_en.arb + app_ar.arb; RTL handled via EdgeInsetsDirectional |
</phase_requirements>

---

## Summary

Phase 81 is a pure feature-module build with no new third-party dependencies. The entire implementation follows the utilities module pattern exactly: `@freezed` Create/Update/Out triads in `expenses_models.dart`, a single `ExpensesRepository` (Dio-based), five `StateNotifier` controllers, five UI screens, route wiring in `app_router.dart`, and 76 l10n keys in both ARBs.

The existing `expenses_api_paths.dart` stub must be extended with wallets and categories paths. No expenses feature files exist yet — the entire `lib/features/expenses/` directory tree is new. The router has no `/expenses/*` routes; they must be added. No expenses l10n keys exist; all 76 are net-new.

The UI-SPEC is comprehensive and prescriptive — screen layouts, spacing, typography, color tokens, icon sets, and copywriting are fully defined. The planner can derive tasks directly from UI-SPEC sections.

**Primary recommendation:** Follow utilities module structure exactly. One task per logical unit: models → API paths → repository → controllers (5) → screens (5) → router → l10n.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Wallet CRUD | API / Backend | — | Server computes balance; all mutations go through Dio |
| Category CRUD + hierarchy | API / Backend | — | Parent validation is client-side guard only (disable self in dropdown) |
| Archive / unarchive wallet | API / Backend | — | `PATCH /wallets/:id/archive` + `unarchive` — state lives on server |
| List filtering (active vs archived) | Frontend (controller state) | — | Controller splits `WalletOut` list by `is_archived`; no separate API call |
| Category flattening for display | Frontend (UI helper) | — | Parent-first sort + child indent done in `_CategoryList` widget |
| Color / icon picker | Browser / Client | — | Pure local state; no server round-trip during selection |
| RTL layout | Browser / Client | — | Flutter handles via `EdgeInsetsDirectional` + `Directionality` widget |
| l10n | Frontend Server (build-time) | — | ARB files compiled by `flutter gen-l10n` |

---

## Standard Stack

### Core (no new packages — all already in pubspec)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `freezed` | `^2.5.7` | Immutable models with copyWith + JSON | Project standard for all models |
| `freezed_annotation` | `^2.4.4` | Annotation for `@freezed` | Required companion to freezed |
| `json_serializable` | `^6.8.0` | JSON fromJson/toJson generation | Project standard |
| `riverpod` / `flutter_riverpod` | `^2.6.1` | State management | Project standard |
| `dio` | `^5.7.0` | HTTP client | Project standard via `dioProvider` |
| `go_router` | `^14.6.2` | Navigation | Project standard |

**No new packages required for Phase 81.** [VERIFIED: pubspec.yaml in project]

### Supporting Assets (existing project infrastructure)

| Asset | Location | Used For |
|-------|----------|---------|
| `HoomiColors` | `lib/core/theme/hoomi_colors.dart` | All color tokens |
| `HoomiSpacing` | `lib/core/theme/hoomi_spacing.dart` | All spacing tokens |
| `LoadingView` | `lib/core/widgets/loading_view.dart` | Async loading state |
| `ErrorView` | `lib/core/widgets/error_view.dart` | Async error state with retry |
| `ApiErrorMapper` | `lib/core/api/api_error_mapper.dart` | Dio error → app error |
| `dioProvider` | `lib/core/api/dio_provider.dart` | Riverpod Dio instance |
| `printError` | `lib/core/logging/logs.dart` | Structured error logging |

---

## Package Legitimacy Audit

> No new packages are installed in Phase 81. All libraries are already present in pubspec.yaml.

**Packages removed due to slopcheck [SLOP] verdict:** none
**Packages flagged as suspicious [SUS]:** none

---

## Architecture Patterns

### System Architecture Diagram

```
User action (FAB / row tap / form submit)
        |
        v
[UI Screen: ConsumerWidget / ConsumerStatefulWidget]
        |  ref.watch(controllerProvider)
        v
[StateNotifier Controller]  ──load()─→  [ExpensesRepository]
        |                                       |
        |  state: AsyncValue / custom State     |  Dio._guard()
        v                                       v
[UI: AsyncValue.when(data/loading/error)]  [Backend API]
                                           /api/v1/expenses/wallets/*
                                           /api/v1/expenses/categories/*
```

### Recommended Project Structure

```
lib/features/expenses/
├── models/
│   └── expenses_models.dart          # @freezed triads for Wallet + Category
├── data/
│   ├── expenses_repository.dart      # ExpensesRepository (Dio) + Provider
│   ├── wallet_list_controller.dart   # WalletListController + State
│   ├── wallet_detail_controller.dart # WalletDetailController (family)
│   ├── wallet_form_controller.dart   # WalletFormController (family)
│   ├── category_list_controller.dart # CategoryListController + State
│   └── category_form_controller.dart # CategoryFormController (family)
└── ui/
    ├── expenses_wallet_list_screen.dart
    ├── expenses_wallet_detail_screen.dart
    ├── expenses_wallet_form_screen.dart
    ├── expenses_category_list_screen.dart
    └── expenses_category_form_screen.dart
```

### Pattern 1: @freezed Create/Update/Out Triad

Exact pattern from `utilities_models.dart` [VERIFIED: read codebase]:

```dart
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'expenses_models.freezed.dart';
part 'expenses_models.g.dart';

@freezed
class WalletCreate with _$WalletCreate {
  const factory WalletCreate({
    required String name,
    required String currency,   // ISO 4217, e.g. "USD"
    @Default('') String notes,
  }) = _WalletCreate;
  factory WalletCreate.fromJson(Map<String, dynamic> json) =>
      _$WalletCreateFromJson(json);
}

@freezed
class WalletUpdate with _$WalletUpdate {
  const factory WalletUpdate({
    String? name,
    String? currency,
    String? notes,
  }) = _WalletUpdate;
  factory WalletUpdate.fromJson(Map<String, dynamic> json) =>
      _$WalletUpdateFromJson(json);
}

@freezed
class WalletOut with _$WalletOut {
  const factory WalletOut({
    required String id,
    required String name,
    required String currency,
    @Default(0.0) double balance,     // server-computed, read-only
    @Default(false) bool isArchived,
    @Default('') String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _WalletOut;
  factory WalletOut.fromJson(Map<String, dynamic> json) =>
      _$WalletOutFromJson(json);
}

@freezed
class CategoryCreate with _$CategoryCreate {
  const factory CategoryCreate({
    required String name,
    String? parentId,
    @Default('#F44336') String color,   // HEX string
    @Default('category_outlined') String icon,  // Material icon name
  }) = _CategoryCreate;
  factory CategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$CategoryCreateFromJson(json);
}

@freezed
class CategoryUpdate with _$CategoryUpdate {
  const factory CategoryUpdate({
    String? name,
    String? parentId,
    String? color,
    String? icon,
  }) = _CategoryUpdate;
  factory CategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$CategoryUpdateFromJson(json);
}

@freezed
class CategoryOut with _$CategoryOut {
  const factory CategoryOut({
    required String id,
    required String name,
    String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _CategoryOut;
  factory CategoryOut.fromJson(Map<String, dynamic> json) =>
      _$CategoryOutFromJson(json);
}

// Copy _nullableDateTimeFromJson / _nullableDateTimeToJson from utilities_models.dart verbatim
```

### Pattern 2: StateNotifier Controller

From `UtilitiesMetersController` [VERIFIED: read codebase]:

```dart
// Wallet list splits by isArchived — no separate API endpoint needed
class WalletListState {
  const WalletListState({required this.status, required this.wallets, this.error});
  const WalletListState.initial() : status = WalletListStatus.initial,
      wallets = const [], error = null;

  final WalletListStatus status;
  final List<WalletOut> wallets;
  final Object? error;

  List<WalletOut> get activeWallets => wallets.where((w) => !w.isArchived).toList();
  List<WalletOut> get archivedWallets => wallets.where((w) => w.isArchived).toList();
  WalletListState copyWith({...}) => ...;
}

final walletListControllerProvider =
    StateNotifierProvider<WalletListController, WalletListState>((ref) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return WalletListController(
    repository: ref.read(expensesRepositoryProvider),
    cancelToken: cancelToken,
  )..load();
});
```

### Pattern 3: Repository

Exactly mirrors `UtilitiesRepository` [VERIFIED: read codebase]:

```dart
final expensesRepositoryProvider = Provider<ExpensesRepository>((ref) {
  return ExpensesRepository(ref.watch(dioProvider));
});

class ExpensesRepository {
  const ExpensesRepository(this._dio);
  final Dio _dio;

  // Wallets
  Future<List<WalletOut>> fetchWallets({CancelToken? cancelToken}) async { ... }
  Future<WalletOut> fetchWallet(String id, {CancelToken? cancelToken}) async { ... }
  Future<WalletOut> createWallet(WalletCreate req, {CancelToken? cancelToken}) async { ... }
  Future<WalletOut> updateWallet(String id, WalletUpdate req, {CancelToken? cancelToken}) async { ... }
  Future<void> archiveWallet(String id, {CancelToken? cancelToken}) async { ... }
  Future<void> unarchiveWallet(String id, {CancelToken? cancelToken}) async { ... }
  Future<void> deleteWallet(String id, {CancelToken? cancelToken}) async { ... }

  // Categories
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async { ... }
  Future<CategoryOut> fetchCategory(String id, {CancelToken? cancelToken}) async { ... }
  Future<CategoryOut> createCategory(CategoryCreate req, {CancelToken? cancelToken}) async { ... }
  Future<CategoryOut> updateCategory(String id, CategoryUpdate req, {CancelToken? cancelToken}) async { ... }
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async { ... }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async { ... }
}
```

### Pattern 4: API Paths Extension

Extend existing `expenses_api_paths.dart` [VERIFIED: read file]:

```dart
abstract final class ExpensesApiPaths {
  // Existing (keep)
  static const String expenses = '/api/v1/expenses';
  static String expense(String id) => '/api/v1/expenses/$id';

  // Wallets (new)
  static const String wallets = '/api/v1/expenses/wallets';
  static String wallet(String id) => '/api/v1/expenses/wallets/$id';
  static String walletArchive(String id) => '/api/v1/expenses/wallets/$id/archive';
  static String walletUnarchive(String id) => '/api/v1/expenses/wallets/$id/unarchive';

  // Categories (new)
  static const String categories = '/api/v1/expenses/categories';
  static String category(String id) => '/api/v1/expenses/categories/$id';
}
```

### Pattern 5: GoRouter — Expenses Shell Routes

Follows utilities GoRoute nesting pattern [VERIFIED: read app_router.dart lines 548–626]:

```dart
// In AppRoutes class — add after utilities constants (line ~1040):
static const expenses = '/expenses';
static const expensesWallets = '/expenses/wallets';
static const expensesWalletCreate = '/expenses/wallets/create';
static String expensesWalletDetail(String id) => '/expenses/wallets/$id';
static String expensesWalletEdit(String id) => '/expenses/wallets/$id/edit';
static const expensesCategories = '/expenses/categories';
static const expensesCategoryCreate = '/expenses/categories/create';
static String expensesCategoryEdit(String id) => '/expenses/categories/$id/edit';

// In routes list — new GoRoute block (after subscriptionTracker block):
GoRoute(
  path: AppRoutes.expensesWallets,
  builder: (c, s) => const ExpensesWalletListScreen(),
  routes: [
    GoRoute(path: 'create', builder: (c, s) => const ExpensesWalletFormScreen()),
    GoRoute(
      path: ':id',
      builder: (c, s) => ExpensesWalletDetailScreen(walletId: s.pathParameters['id']!),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (c, s) => ExpensesWalletFormScreen(walletId: s.pathParameters['id']!),
        ),
      ],
    ),
  ],
),
GoRoute(
  path: AppRoutes.expensesCategories,
  builder: (c, s) => const ExpensesCategoryListScreen(),
  routes: [
    GoRoute(path: 'create', builder: (c, s) => const ExpensesCategoryFormScreen()),
    GoRoute(
      path: ':id/edit',
      builder: (c, s) => ExpensesCategoryFormScreen(categoryId: s.pathParameters['id']!),
    ),
  ],
),
```

Also add `AppRoutes.expensesWallets` and `AppRoutes.expensesCategories` to `_protectedPaths` set.

### Pattern 6: Icon Name ↔ IconData Lookup

Required by both `_CategoryRow` (S4) and `_IconPickerGrid` (S5):

```dart
// Private helper function in both UI files (or extract to shared location)
IconData _materialIconFromName(String name) {
  const map = <String, IconData>{
    'restaurant_outlined': Icons.restaurant_outlined,
    'local_cafe_outlined': Icons.local_cafe_outlined,
    // ... all 30 icons from UI-SPEC
    'category_outlined': Icons.category_outlined,
  };
  return map[name] ?? Icons.category_outlined;
}
```

### Pattern 7: HEX → Color Conversion

```dart
Color _hexToColor(String hex) {
  final cleaned = hex.replaceFirst('#', '');
  return Color(int.parse('FF$cleaned', radix: 16));
}
```

### Anti-Patterns to Avoid

- **Separate API calls for active vs archived wallets:** The controller filters `WalletOut.isArchived` client-side — one fetch, two getters.
- **Using `EdgeInsets.only(left: ...)` for category indent:** Use `EdgeInsetsDirectional.only(start: HoomiSpacing.md)` for proper RTL support.
- **`@riverpod` annotation on controllers:** This project uses manual `StateNotifierProvider` declarations (not `@riverpod` codegen). Match the utilities pattern exactly.
- **Family provider for list controller:** List controllers are non-family (singleton per feature). Detail/form controllers that need an ID use `.family`.
- **Separate archive vs unarchive endpoint assumptions:** Define both `walletArchive` and `walletUnarchive` path helpers — backend may use POST to each or PATCH with body; confirm with backend or default to POST.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| JSON serialization | Manual `toJson`/`fromJson` | `@freezed` + `json_serializable` | Edge cases in null handling, type coercion |
| DateTime null handling | Custom parser | `_nullableDateTimeFromJson` helper (copy from utilities_models.dart) | Already handles zero-value sentinel dates from backend |
| HTTP error mapping | Custom switch on status code | `ApiErrorMapper.map(e)` | Already maps Dio errors to domain errors |
| Color parsing | `int.parse` inline | `_hexToColor()` helper | One place to fix if format varies |
| Icon resolution | `switch` statements | `Map<String, IconData>` lookup with fallback | Extensible, no compile-time switch exhaustion |

---

## Common Pitfalls

### Pitfall 1: build_runner after model changes
**What goes wrong:** App fails to compile — `.freezed.dart` and `.g.dart` files are stale.
**Why it happens:** `@freezed` models require code generation; the generated files are not written by hand.
**How to avoid:** Every task that creates or edits `expenses_models.dart` must be followed immediately by `flutter pub run build_runner build --delete-conflicting-outputs`.
**Warning signs:** `_$WalletCreate` undefined, `_$WalletCreateFromJson` not found.

### Pitfall 2: Route path collision — `/expenses/wallets/create` vs `/expenses/wallets/:id`
**What goes wrong:** GoRouter matches `:id` before `create`, treating the literal string "create" as a wallet ID.
**Why it happens:** GoRouter evaluates child routes in declaration order.
**How to avoid:** Declare `path: 'create'` BEFORE `path: ':id'` in the routes list. See utilities pattern — `meters/create` before `meters/:id`.

### Pitfall 3: Category parent dropdown includes self
**What goes wrong:** User selects current category as its own parent, creating circular reference.
**How to avoid:** Filter `parentCandidates` in S5 to exclude `category.id` and any categories that already have `parentId == category.id`. Disable them or remove from list.

### Pitfall 4: Missing l10n key `expensesCategoryChildCount` plural
**What goes wrong:** The key `expensesCategoryChildCount` takes a `count` parameter (ICU plural).
**How to avoid:** In ARB files, define as ICU plural message with `{count}` placeholder, not a plain string. Example:
```json
"expensesCategoryChildCount": "{count} subcategories",
"@expensesCategoryChildCount": {
  "placeholders": { "count": { "type": "int" } }
}
```

### Pitfall 5: WalletDetailController needs .family
**What goes wrong:** Non-family provider cannot accept `walletId` parameter; all detail screens share the same cached state.
**How to avoid:** `walletDetailControllerProvider` and `walletFormControllerProvider` (edit mode) must be `.family(String walletId)`. Similarly `categoryFormControllerProvider` for edit mode.

### Pitfall 6: SnackBar after `context.pop()`
**What goes wrong:** Showing SnackBar on the detail screen after popping to the list screen — `context` is unmounted.
**How to avoid:** Use the pattern from utilities — pass result back via `context.pop(result)` and show SnackBar in the parent screen on `result != null` check, or use a global SnackBar messenger key.

---

## Code Examples

### Controller Family Pattern (for detail/form screens)

```dart
// Source: utilities_meter_form_controller.dart (project codebase)
final walletDetailControllerProvider =
    StateNotifierProvider.family<WalletDetailController, AsyncValue<WalletOut>, String>(
  (ref, walletId) {
    final cancelToken = CancelToken();
    ref.onDispose(cancelToken.cancel);
    return WalletDetailController(
      repository: ref.read(expensesRepositoryProvider),
      walletId: walletId,
      cancelToken: cancelToken,
    )..load();
  },
);
```

### AsyncValue.when in ConsumerWidget

```dart
// Standard project pattern — source: utilities screens
ref.watch(walletListControllerProvider).when(
  loading: () => const LoadingView(),
  error: (e, _) => ErrorView(
    message: l10n.expensesWalletsLoadError,
    onRetry: () => ref.read(walletListControllerProvider.notifier).load(),
  ),
  data: (state) => state.activeWallets.isEmpty
      ? const _WalletEmptyState()
      : ListView.separated(...),
);
```

Note: `WalletListController` wraps state in a **custom State class** (not `AsyncValue`) like `UtilitiesMetersController`. Use `AsyncValue<WalletOut>` only for detail/form family providers that fetch a single item.

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| Manual `toJson` maps | `@freezed` + `json_serializable` | Already in use — continue |
| `ChangeNotifier` | `StateNotifier` + Riverpod | Already in use — continue |
| `Navigator.push` | `context.push()` (GoRouter) | Already in use — continue |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Archive/unarchive endpoints are `POST /wallets/:id/archive` and `POST /wallets/:id/unarchive` | API Paths | Backend may use `PATCH /wallets/:id` with `{is_archived: true}` body — path helpers would be wrong |
| A2 | Categories list endpoint returns all categories (no pagination) in a flat `List<CategoryOut>` | Repository | If paginated, repository fetch method needs page loop |
| A3 | Wallets list endpoint returns all wallets (no pagination) | Repository | Same risk as A2 |
| A4 | `WalletOut.balance` field name is `balance` in JSON | Models | Backend may use `current_balance` or `running_balance` — `@JsonKey(name: ...)` needed |
| A5 | `CategoryOut.parentId` field name is `parent_id` in JSON (snake_case) | Models | `json_serializable` handles snake→camel by default; if backend sends `parentId` camelCase, no issue |
| A6 | Expenses section already has a nav entry point (not visible in router scan) | Router | If `/expenses` root route does not exist in the nav shell, a parent GoRoute may be needed |

---

## Open Questions

1. **Archive endpoint shape**
   - What we know: API path constants define `walletArchive` and `walletUnarchive`
   - What's unclear: POST with empty body, or PATCH with `{is_archived: bool}` body?
   - Recommendation: Default to `POST` with empty body; add note in task for implementer to verify

2. **Expenses nav entry point**
   - What we know: No `/expenses` or `/expenses/wallets` route exists in current router
   - What's unclear: Is there a nav destination already defined for "Expenses" in the bottom nav / more menu?
   - Recommendation: Check `navigation_destinations.dart` — if no entry, the plan must include adding one or confirming it's deferred

3. **Category delete: `has_transactions` flag**
   - What we know: UI-SPEC shows two different delete body texts based on `hasTransactions`
   - What's unclear: Does `CategoryOut` include a `transactionCount` field, or is this a separate API call?
   - Recommendation: Add `@Default(0) int transactionCount` to `CategoryOut`; if backend doesn't send it, defaults to 0 (shows simpler body)

---

## Environment Availability

> Step 2.6: No external dependencies beyond the project's own packages. All required tools verified:

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| Flutter SDK | All | ✓ | 3.41.5 (from CLAUDE.md) | — |
| build_runner | Code gen | ✓ | ^2.4.13 (pubspec) | — |
| freezed | Models | ✓ | ^2.5.7 (pubspec) | — |

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none — uses `flutter test` directly |
| Quick run command | `flutter test test/app_smoke_test.dart` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| EXP-01 | WalletListController splits active/archived correctly | unit | `flutter test test/features/expenses/wallet_list_controller_test.dart` | ❌ Wave 0 |
| EXP-01 | WalletOut.fromJson parses balance and isArchived | unit | `flutter test test/features/expenses/expenses_models_test.dart` | ❌ Wave 0 |
| EXP-02 | CategoryOut.fromJson parses parentId, color, icon | unit | `flutter test test/features/expenses/expenses_models_test.dart` | ❌ Wave 0 |
| EXP-13 | App smoke test launches without l10n errors | smoke | `flutter test test/app_smoke_test.dart` | ✅ |
| EXP-13 | ARB keys compile without missing key errors | build | `flutter pub run build_runner build` | ✅ (infra exists) |

### Sampling Rate

- **Per task commit:** `flutter test test/app_smoke_test.dart`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green + `flutter analyze` 0 errors before `/gsd:verify-work`

### Wave 0 Gaps

- [ ] `test/features/expenses/expenses_models_test.dart` — covers EXP-01, EXP-02 model parsing
- [ ] `test/features/expenses/wallet_list_controller_test.dart` — covers EXP-01 active/archived split

---

## Security Domain

> `security_enforcement` not explicitly set in config — treated as enabled.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Auth handled by existing auth module + Dio interceptor |
| V3 Session Management | no | Existing token refresh interceptor |
| V4 Access Control | no | Server enforces tenant isolation; client reads what server returns |
| V5 Input Validation | yes | Currency: regex `[A-Z]{3}` client-side; name: non-empty trim; parent: exclude self from dropdown |
| V6 Cryptography | no | No cryptographic operations in this phase |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Path traversal via wallet/category ID | Tampering | GoRouter extracts `pathParameters['id']` — no user-constructed URL concatenation outside `AppRoutes.*` helpers |
| HEX color injection | Tampering | `_hexToColor()` uses `int.parse` with radix — invalid input throws; wrap in try/catch with fallback |
| Currency field injection | Tampering | Regex validation `[A-Z]{3}` before submit; server validates independently |

---

## Sources

### Primary (HIGH confidence)
- Project codebase: `lib/features/utilities/` — all patterns verified by direct file read
- Project codebase: `lib/core/routing/app_router.dart` — route structure verified lines 548–626, 1000–1088
- Project codebase: `lib/core/api/expenses_api_paths.dart` — existing stub verified
- `.planning/phases/phase-81/81-UI-SPEC.md` — comprehensive UI contract verified

### Secondary (MEDIUM confidence)
- `.planning/phases/phase-81/81-CONTEXT.md` — locked decisions from discuss-phase

### Tertiary (LOW confidence — see Assumptions Log)
- API endpoint shapes (archive/unarchive, pagination) — [ASSUMED] based on REST conventions

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — no new packages; all existing dependencies verified in pubspec
- Architecture: HIGH — directly mirrors utilities module, verified by reading source files
- API paths: MEDIUM — path structure assumed from REST conventions (see A1–A5)
- Pitfalls: HIGH — derived from code patterns observed in utilities module

**Research date:** 2026-06-20
**Valid until:** 2026-07-20 (stable module — no fast-moving dependencies)
