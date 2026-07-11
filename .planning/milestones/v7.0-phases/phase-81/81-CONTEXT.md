# Phase 81: Expenses Foundation - Context

**Gathered:** 2026-06-20
**Status:** Ready for planning

<domain>
## Phase Boundary

The Expenses module data layer and core entity management are live. This phase delivers:
- `@freezed` models for wallets and categories (Create/Update/Out triads)
- API path constants for wallets and categories
- Repository layer (WalletRepository, CategoryRepository)
- StateNotifier controllers (WalletController, CategoryController)
- UI screens: wallet list (with archived tab), wallet detail, wallet form, category list, category form
- Full English + Arabic l10n for all new strings
- `flutter analyze` 0 errors after `build_runner`

Out of scope: transactions, budgets, recurring rules, CSV, dashboard widget (phases 82-84).

</domain>

<decisions>
## Implementation Decisions

### Wallet Data Model
- Currency stored as ISO 4217 string code (`"USD"`, `"EUR"`, `"SYP"`) — flexible, no enum churn
- Running balance is server-computed — `WalletOut` carries read-only `balance` field; client does not recompute
- Archive state: `is_archived: bool` field — simple, matches pattern used in other modules
- No color field on wallets — name + currency + balance is sufficient display data

### Category Data Model
- Single-level parent/child hierarchy only — `parent_id: String?` optional foreign key; no recursive nesting
- Color stored as HEX string (`"#FF5733"`) — human-readable, easy to validate and display
- Icon stored as material icon name string (`"shopping_cart"`) — flexible, no enum churn
- Delete guard: warning dialog if category has transactions; user can still confirm delete; transactions become uncategorized

### Wallet UI Screens
- Wallet list: card-based layout (HoomiCard) with balance prominently displayed — matches meters pattern
- Wallet create/edit form: full-screen route (more fields: name, currency, notes)
- Archive action: button in wallet detail screen action area — explicit and discoverable
- Archived wallets: separate tab in wallet list screen (DefaultTabController with Active / Archived tabs)

### Category UI Screens
- Category list: flat list with indented sub-categories (16dp left padding for children) — simple, visible hierarchy
- Color picker: preset swatch grid (16 curated Material-palette colors) — fast, consistent, no extra dependency
- Icon picker: predefined grid of ~30 Material icons grouped by expense type (food, transport, home, health, etc.)
- Delete: warning dialog if category has transactions; user confirms; transactions become uncategorized

### Claude's Discretion
- Exact set of 16 color swatches and 30 icon choices
- Naming conventions for routes and provider files
- Error/empty state copy

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `HoomiCard`, `HoomiColors`, `HoomiSpacing` — all design tokens; use throughout
- `ErrorView`, `LoadingView` — shared widgets for async state handling
- `utilities_models.dart` — reference for `@freezed` Create/Update/Out triad + `_nullableDateTimeFromJson` helper
- `UtilitiesMeterListController` / `UtilitiesContractListController` — StateNotifier pattern reference
- `SubscriptionTrackerWidget` — dashboard card pattern for future expenses widget (phase 84)
- `expenses_api_paths.dart` — exists with stub `/api/v1/expenses`; extend with wallets and categories paths
- `AppRoutes` — add route constants for expenses screens
- GoRouter `app_router.dart` — add shell routes under expenses section

### Established Patterns
- `@freezed` models with `Create/Update/Out` triad; `_nullableDateTimeFromJson`/`_nullableDateTimeToJson` for DateTime fields
- `StateNotifier` + `@riverpod` annotation + `.autoDispose` for list controllers
- Repository interface (`abstract class`) + `DioExpensesRepository` concrete implementation
- `ConsumerWidget` / `ConsumerStatefulWidget` screens
- `ref.watch(provider)` with `AsyncValue.when(data:, loading:, error:)` pattern

### Integration Points
- `lib/core/api/expenses_api_paths.dart` — extend with wallet and category paths
- `lib/core/routing/app_router.dart` — add expenses shell routes
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` — add all new string keys
- `lib/features/expenses/models/expenses_models.dart` — create (wallets + categories)
- `lib/features/expenses/data/` — wallet_controller, category_controller, expenses_repository

</code_context>

<specifics>
## Specific Ideas

No specific requirements — open to standard approaches following utilities module conventions.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
