# Phase 64: Subscription Tracker Models & Data - Research

**Researched:** 2026-05-22
**Domain:** Flutter data layer (Freezed models, Riverpod controllers, Dio repository, GoRouter routes)
**Confidence:** HIGH

## Summary

Phase 64 builds the complete data layer for the Subscription Tracker module -- a household recurring-expense tracker (Netflix, gym, insurance) that is explicitly NOT the app's IAP/Stripe payment system (`lib/features/payments/`). The Go backend has 13 API endpoints fully implemented across CRUD, lifecycle actions (cancel/reactivate/pause/resume), stats, categories, upcoming renewals, and monthly history.

The Flutter app has mature, identical patterns from the 3D Printing module (Phase 62) and Pantry modules (Phases 49-61) that map directly. The work is mechanical: replicate the printing module's structure (API paths file, single Freezed models file, repository, 3 controllers, stats provider) while mapping to the subscription tracker backend's Go struct JSON tags.

Key distinction from printing: the subscription tracker has lifecycle actions (cancel/reactivate/pause/resume) on the detail controller instead of weight adjustment/job CRUD. The list controller needs category + active/cancelled/paused status filters instead of archived filter. Stats use 4 separate `FutureProvider.autoDispose` instances per D-07.

**Primary recommendation:** Copy the Phase 62 (printing) module structure verbatim, substituting subscription-tracker-domain fields. Use the Go repo DTOs as the canonical source of truth for JSON keys and types.

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **D-01:** Feature directory: `lib/features/subscription_tracker/`. Route: `/subscription-tracker`. Avoids collision with existing `/subscriptions` (PaywallScreen) and `lib/features/payments/` (IAP system).
- **D-02:** Model prefix: `TrackedSubscription` (not `Subscription`) to avoid name collision with payment system's `SubscriptionStatus`/`SubscriptionTier`.
- **D-03:** Localization key prefix: `subTracker*` to avoid collision with existing `subscription*` keys.
- **D-04:** Update existing `subscriptions` destination in `navigation_destinations.dart` (line 154-162) -- change `id` to `subscriptionTracker`, `route` to `/subscription-tracker`, keep `Icons.receipt_long_outlined`, add `requiresPremium: true`. PaywallScreen is reached via redirect, not via module drawer.
- **D-05:** ListController uses filter pattern from `food_controller.dart` with category and active/cancelled/paused status filters.
- **D-06:** DetailController has lifecycle action methods: `cancel()`, `reactivate()`, `pause(DateTime? until)`, `resume()` -- each calls repository then reloads detail.
- **D-07:** Stats use `FutureProvider.autoDispose` (4 separate providers for stats, upcoming, monthlyHistory, categories).

### Claude's Discretion
- Billing cycle `monthlyAmount` computation: weekly x 4.33, quarterly / 3, yearly / 12, custom -> (amount / customDays) * 30.44
- `isPaused` getter: `pausedAt != null && cancelledAt == null`
- `isCancelled` getter: `cancelledAt != null`
- `isActive` getter: `!isPaused && !isCancelled`
- DateTime/num nullable handling: same converters as food/supplies models

### Deferred Ideas (OUT OF SCOPE)
None specified.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SUBT-01 | App defines all Freezed models for subscription tracking (TrackedSubscription, stats DTOs, CategoryTotal, CurrencyTotal, MonthlySpend) matching backend schemas | Go repo DTOs fully mapped; 7 Freezed classes needed (TrackedSubscriptionCreate, TrackedSubscriptionUpdate, TrackedSubscriptionOut, SubscriptionTrackerStats, CategoryTotal, CurrencyTotal, MonthlySpend) plus TrackedSubscriptionPauseInput and TrackedSubscriptionQuery |
| SUBT-02 | App provides a SubscriptionTrackerRepository with typed methods for all 13+ subscription tracker API endpoints | 13 endpoints mapped from Go routes file; repository follows printing_repository.dart pattern |
| SUBT-03 | App provides Riverpod controllers for subscription list (filterable), subscription detail (family, lifecycle), and stats FutureProviders | 3 controller files + 1 stats provider file; patterns from printing module Phase 62 |
| SUBT-04 | Routes registered in GoRouter with premium gate | 5 routes: dashboard, /all, /create, /expenses, /:id; premium redirect pattern from printing module |
</phase_requirements>

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Subscription CRUD | API / Backend | -- | All data persisted on backend; Flutter is a thin client |
| Lifecycle actions (cancel/pause/resume/reactivate) | API / Backend | -- | State mutations happen server-side; client calls POST then reloads |
| Stats computation (monthly/yearly totals, by-category) | API / Backend | -- | Backend computes aggregations; client displays |
| Monthly history reconstruction | API / Backend | -- | Backend scans all subscriptions, computes per-month totals |
| `monthlyAmount` computation | API / Backend | Frontend (display) | Backend computes `monthlyAmount` in `mapSubscriptionOut`; Flutter model receives it as a field but also has local getters for UI convenience |
| List filtering (category/status) | API / Backend | Frontend (local) | `active` filter sent as query param; category filter also query param. Local search on client for name matching |
| Route guarding (premium gate) | Frontend Server (GoRouter) | -- | GoRouter redirect checks subscription tier before rendering |
| Navigation destination | Browser / Client | -- | Static config in navigation_destinations.dart |
| Localization | Browser / Client | -- | ARB files with `subTracker*` prefix |

## Standard Stack

### Core
| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| freezed + freezed_annotation | existing | Immutable data classes with JSON serialization | Already used by all modules in project [VERIFIED: codebase] |
| json_annotation + json_serializable | existing | JSON codegen | Already used by all modules [VERIFIED: codebase] |
| flutter_riverpod | existing | State management (StateNotifier + FutureProvider) | Project standard [VERIFIED: codebase] |
| dio | existing | HTTP client | Project standard [VERIFIED: codebase] |
| go_router | existing | Routing | Project standard [VERIFIED: codebase] |

### Supporting
| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| build_runner | existing | Code generation for Freezed | Run after model changes [VERIFIED: codebase] |

**No new packages needed.** This phase uses only existing project dependencies.

## Package Legitimacy Audit

No new packages to install. All dependencies already exist in the project. Audit not applicable.

## Architecture Patterns

### System Architecture Diagram

```
User Action (list/detail/create/lifecycle)
    |
    v
[GoRouter] --premium-gate--> [PaywallScreen] (if not premium)
    |
    v
[UI Screen] (Phase 65, not this phase)
    |
    v
[Riverpod Controller] (StateNotifier / FutureProvider)
    |
    v
[SubscriptionTrackerRepository] (Dio HTTP)
    |
    v
[Backend API: /api/v1/subscriptions/*] (13 endpoints)
    |
    v
[Ent ORM / PostgreSQL]
```

### Recommended Project Structure
```
lib/
  core/
    api/
      subscription_tracker_api_paths.dart   # NEW: API path constants
    routing/
      app_router.dart                       # MODIFY: add /subscription-tracker routes
      navigation_destinations.dart          # MODIFY: update subscriptions entry
  features/
    subscription_tracker/                   # NEW: feature directory
      models/
        subscription_tracker_models.dart    # NEW: all Freezed models
        subscription_tracker_models.freezed.dart  # GENERATED
        subscription_tracker_models.g.dart        # GENERATED
      data/
        subscription_tracker_repository.dart       # NEW: 13 endpoint methods
        subscription_tracker_list_controller.dart   # NEW: list + filters + create
        subscription_tracker_detail_controller.dart # NEW: family provider + lifecycle
        subscription_tracker_stats_provider.dart    # NEW: 4 FutureProviders
  l10n/
    app_en.arb                              # MODIFY: add ~45 subTracker* keys
    app_ar.arb                              # MODIFY: add ~45 subTracker* keys
```

### Pattern 1: API Path Constants
**What:** Static abstract final class with string constants for all API paths
**When to use:** Every new module
**Example:**
```dart
// Source: lib/core/api/printing_api_paths.dart (verified in codebase)
abstract final class SubscriptionTrackerApiPaths {
  static const String subscriptions = '/api/v1/subscriptions';
  static String subscription(String id) => '/api/v1/subscriptions/$id';
  static String cancel(String id) => '/api/v1/subscriptions/$id/cancel';
  static String reactivate(String id) => '/api/v1/subscriptions/$id/reactivate';
  static String pause(String id) => '/api/v1/subscriptions/$id/pause';
  static String resume(String id) => '/api/v1/subscriptions/$id/resume';
  static const String categories = '/api/v1/subscriptions/categories';
  static const String stats = '/api/v1/subscriptions/stats';
  static const String upcoming = '/api/v1/subscriptions/upcoming';
  static const String monthlyHistory = '/api/v1/subscriptions/monthly-history';
}
```

### Pattern 2: Freezed Model with Go Zero-Value DateTime Handling
**What:** DateTime fields from Go backend send `0001-01-01T00:00:00Z` instead of null
**When to use:** All nullable DateTime fields from Go APIs
**Example:**
```dart
// Source: lib/features/printing/models/printing_models.dart (verified in codebase)
@freezed
class TrackedSubscriptionOut with _$TrackedSubscriptionOut {
  const factory TrackedSubscriptionOut({
    required String id,
    required String name,
    // ... other required fields ...
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelledAt,
    // ... etc
  }) = _TrackedSubscriptionOut;

  factory TrackedSubscriptionOut.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionOutFromJson(json);
}
```

### Pattern 3: Repository with _guard Error Mapping
**What:** All Dio calls wrapped in `_guard` that catches DioException and maps to AppException
**When to use:** Every repository method
**Example:**
```dart
// Source: lib/features/printing/data/printing_repository.dart (verified in codebase)
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    printError(error, error.stackTrace, '[SubscriptionTrackerRepository] request failed');
    throw ApiErrorMapper.map(error);
  }
}
```

### Pattern 4: Family StateNotifier for Detail + Lifecycle Actions
**What:** `StateNotifierProvider.family<Controller, State, String>` keyed by ID
**When to use:** Detail controllers with mutation actions
**Example:**
```dart
// Source: lib/features/printing/data/printing_spool_detail_controller.dart (verified in codebase)
final subscriptionTrackerDetailControllerProvider = StateNotifierProvider.family<
    SubscriptionTrackerDetailController,
    SubscriptionTrackerDetailState,
    String>((ref, subscriptionId) {
  return SubscriptionTrackerDetailController(
    subscriptionId: subscriptionId,
    repository: ref.read(subscriptionTrackerRepositoryProvider),
  )..load();
});
```

### Pattern 5: Stats FutureProvider.autoDispose
**What:** Lightweight auto-disposing future providers for read-only data
**When to use:** Dashboard stats, upcoming list, categories list, monthly history
**Example:**
```dart
// Source: lib/features/food/data/food_stats_provider.dart (verified in codebase)
final subscriptionTrackerStatsProvider =
    FutureProvider.autoDispose<SubscriptionTrackerStats>((ref) {
  return ref.watch(subscriptionTrackerRepositoryProvider).fetchStats();
});
```

### Pattern 6: Premium Gate Redirect
**What:** GoRouter redirect checking subscription tier before rendering module
**When to use:** Premium-only modules
**Example:**
```dart
// Source: lib/core/routing/app_router.dart:440-447 (verified in codebase)
GoRoute(
  path: AppRoutes.subscriptionTracker,
  redirect: (context, state) {
    final container = ProviderScope.containerOf(context, listen: false);
    final tier = container.read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
    if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
      return AppRoutes.subscriptions;  // existing paywall route
    }
    return null;
  },
  builder: (context, state) => _buildPlaceholderScreen(context, AppRoutes.subscriptionTracker),
  routes: [ /* nested routes */ ],
),
```

### Anti-Patterns to Avoid
- **Using `Subscription` as model prefix:** Collides with existing `SubscriptionStatus`, `SubscriptionTier` in payments module. Always use `TrackedSubscription` prefix (D-02).
- **Putting route at `/subscriptions`:** Already taken by PaywallScreen. Must use `/subscription-tracker` (D-01).
- **Using `subscription*` l10n keys:** Already exist for IAP/billing. Must use `subTracker*` prefix (D-03).
- **Hand-rolling monthlyAmount in Flutter:** Backend already computes it in `mapSubscriptionOut` and sends it as a JSON field. The model just stores the server value. Local getters are for UI convenience only.

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Go zero-value DateTime handling | Custom DateTime parsing | `_nullableDateTimeFromJson` helper (copy from printing_models.dart) | Handles `0001-01-01T00:00:00Z` and empty strings |
| HTTP error mapping | Custom error handling | `_guard` + `ApiErrorMapper.map` (copy from printing_repository.dart) | Consistent error types across app |
| JSON serialization | Manual toJson/fromJson | Freezed + json_serializable codegen | Type-safe, no runtime bugs |
| State management boilerplate | Custom state classes | StateNotifier copyWith pattern (copy from printing controllers) | Proven pattern across 15+ controllers in app |

## Backend API Contract (Authoritative Reference)

### Endpoints (all under /api/v1/)

| # | Method | Path | Request Body | Response | Notes |
|---|--------|------|-------------|----------|-------|
| 1 | GET | `/subscriptions` | -- | `List<TrackedSubscriptionOut>` | Query params: `?category=X&active=bool` |
| 2 | POST | `/subscriptions` | `TrackedSubscriptionCreate` | `TrackedSubscriptionOut` | Status 201 |
| 3 | GET | `/subscriptions/{id}` | -- | `TrackedSubscriptionOut` | -- |
| 4 | PUT | `/subscriptions/{id}` | `TrackedSubscriptionUpdate` | `TrackedSubscriptionOut` | All fields optional |
| 5 | DELETE | `/subscriptions/{id}` | -- | -- | Status 204 |
| 6 | POST | `/subscriptions/{id}/cancel` | -- | `TrackedSubscriptionOut` | Sets cancelledAt, autoRenew=false |
| 7 | POST | `/subscriptions/{id}/reactivate` | -- | `TrackedSubscriptionOut` | Clears cancelledAt, autoRenew=true |
| 8 | POST | `/subscriptions/{id}/pause` | `{pauseUntil?: DateTime}` | `TrackedSubscriptionOut` | Sets pausedAt=now, optional pauseUntil |
| 9 | POST | `/subscriptions/{id}/resume` | -- | `TrackedSubscriptionOut` | Clears pausedAt + pausedUntil |
| 10 | GET | `/subscriptions/categories` | -- | `List<String>` | Distinct categories for group |
| 11 | GET | `/subscriptions/stats` | -- | `SubscriptionTrackerStats` | Aggregated stats |
| 12 | GET | `/subscriptions/upcoming` | -- | `List<TrackedSubscriptionOut>` | Next 7 days renewals |
| 13 | GET | `/subscriptions/monthly-history` | -- | `List<MonthlySpend>` | Last 12 months |

### Data Models (from Go repo DTOs)

**TrackedSubscriptionCreate** (maps to `repo.SubscriptionCreate`):
```
name: String (required, max 255)
provider: String (default "")
url: String? (nullable)
icon: String? (nullable)
category: String (required)
amount: double (required, > 0)
currency: String (required, max 3)
billingCycle: String (required) -- "weekly"|"monthly"|"quarterly"|"yearly"|"custom"
customDays: int? (nullable)
nextBilling: DateTime (required)
startedAt: DateTime (required)
autoRenew: bool (default true)
paymentMethod: String? (nullable)
contractDuration: String (default "")
cancelBy: DateTime? (nullable)
notes: String (default "")
visibility: String (default "home")
```

**TrackedSubscriptionUpdate** (maps to `repo.SubscriptionUpdate`) -- all fields nullable/optional:
```
Same fields as Create but all optional (nullable pointers in Go)
```

**TrackedSubscriptionOut** (maps to `repo.SubscriptionOut`):
```
id: String (UUID)
name: String
provider: String
url: String? (nullable)
icon: String? (nullable)
category: String
amount: double
currency: String
billingCycle: String
customDays: int? (nullable)
nextBilling: DateTime
startedAt: DateTime
cancelledAt: DateTime? (nullable)
pausedAt: DateTime? (nullable)
pausedUntil: DateTime? (nullable)
isPaused: bool (computed server-side)
autoRenew: bool
paymentMethod: String? (nullable)
contractDuration: String
cancelBy: DateTime? (nullable)
notes: String
visibility: String
monthlyAmount: double (computed server-side)
createdAt: DateTime
updatedAt: DateTime
```

**TrackedSubscriptionPauseInput:**
```
pauseUntil: DateTime? (nullable)
```

**SubscriptionTrackerStats:**
```
monthlyTotal: double
yearlyTotal: double
lastMonthTotal: double
nextPayment: TrackedSubscriptionOut? (nullable -- nested object)
byCategory: List<CategoryTotal>
byCurrency: List<CurrencyTotal>
activeCount: int
cancelledCount: int
```

**CategoryTotal:**
```
category: String
monthlyTotal: double
count: int
```

**CurrencyTotal:**
```
currency: String
monthlyTotal: double
count: int
```

**MonthlySpend:**
```
month: String (format "2006-01")
total: double
```

### JSON Key Mapping (Go tags -> Dart fields)

All Go JSON tags use camelCase which maps directly to Dart field names. No transformation needed. Key examples:
- `billingCycle` (not `billing_cycle`)
- `nextBilling` (not `next_billing`)
- `cancelledAt` (not `cancelled_at`)
- `monthlyAmount` (not `monthly_amount`)
- `autoRenew` (not `auto_renew`)
- `paymentMethod` (not `payment_method`)
- `contractDuration` (not `contract_duration`)
- `pausedUntil` (not `paused_until`)
- `customDays` (not `custom_days`)

### Billing Cycle Monthly Normalization (Backend Reference)

From Go `normalizeToMonthly()`:
- `weekly`: amount * 4.333
- `monthly`: amount
- `quarterly`: amount / 3.0
- `yearly`: amount / 12.0
- `custom`: amount * (30.0 / customDays) -- falls back to amount if customDays is nil or 0

Note: The backend already computes `monthlyAmount` and sends it in `SubscriptionOut`. The Flutter model receives it as a field. D-discretion local getters are for UI convenience when creating/editing (before server response).

### isPaused Logic (Backend Reference)

From Go `mapSubscriptionOut()`:
```go
isPaused := sub.PausedAt != nil && (sub.PausedUntil == nil || sub.PausedUntil.After(time.Now()))
```

This is slightly different from D-discretion (`pausedAt != null && cancelledAt == null`). The backend's actual logic: paused if `pausedAt` is set AND either no `pausedUntil` or `pausedUntil` is in the future. The `isPaused` field comes from the server, so the Flutter model just stores it. Local getters for convenience should match the backend logic.

## Common Pitfalls

### Pitfall 1: Name Collision with Payment System
**What goes wrong:** Using `Subscription` class name or `/subscriptions` route conflicts with existing IAP payment system
**Why it happens:** The app already has `SubscriptionStatus`, `SubscriptionTier`, `SubscriptionStatusNotifier` in `lib/features/payments/` and `/subscriptions` route points to PaywallScreen
**How to avoid:** Always use `TrackedSubscription` prefix for models, `subscription_tracker` for files/directories, `/subscription-tracker` for routes, `subTracker*` for l10n keys (D-01, D-02, D-03)
**Warning signs:** Import conflicts, route shadowing, l10n key overrides

### Pitfall 2: Navigation Destination Update Breaking Existing Flow
**What goes wrong:** Changing the `subscriptions` destination without adding `requiresPremium: true` means non-premium users navigate to subscription-tracker instead of paywall
**Why it happens:** The existing destination at line 154-162 has no `requiresPremium` flag; the premium gate is on the route redirect
**How to avoid:** Per D-04: update id to `subscriptionTracker`, route to `/subscription-tracker`, AND add `requiresPremium: true`. The GoRouter premium gate redirect handles non-premium users.
**Warning signs:** Non-premium users seeing a "subscription tracker" placeholder instead of paywall

### Pitfall 3: Go Zero-Value DateTime Serialization
**What goes wrong:** Go sends `0001-01-01T00:00:00Z` for null DateTime fields; Dart DateTime.parse succeeds but produces year 0001
**Why it happens:** Go's zero value for time.Time is not JSON null
**How to avoid:** Use `_nullableDateTimeFromJson` helper on all optional DateTime fields (cancelledAt, pausedAt, pausedUntil, cancelBy)
**Warning signs:** Dates showing as "January 1, 0001" in UI

### Pitfall 4: Update Endpoint Uses PUT Not PATCH
**What goes wrong:** Sending PATCH request to update endpoint fails
**Why it happens:** Go backend uses `PUT /subscriptions/{id}` not PATCH (confirmed in routes file)
**How to avoid:** Repository must use `_dio.put` for updates, not `_dio.patch`
**Warning signs:** 405 Method Not Allowed errors

### Pitfall 5: Stats nextPayment is Nested Full Object
**What goes wrong:** `nextPayment` in SubscriptionTrackerStats is a full `TrackedSubscriptionOut` object, not just an ID or summary
**Why it happens:** Go serializes the entire SubscriptionOut struct inline
**How to avoid:** The `SubscriptionTrackerStats` Freezed class must declare `TrackedSubscriptionOut? nextPayment` (nullable), not `String?`
**Warning signs:** JSON deserialization error on stats endpoint

### Pitfall 6: List Controller Status Filter Semantics
**What goes wrong:** Sending wrong query params for filtering by status
**Why it happens:** The backend `active` query param is a bool: `true` = active (cancelledAt IS NULL), `false` = cancelled (cancelledAt NOT NULL). There is no explicit "paused" filter on the backend -- paused subscriptions are a subset of active ones.
**How to avoid:** For "all active": `?active=true`. For "cancelled": `?active=false`. For "paused": fetch active then filter locally where `isPaused == true`.
**Warning signs:** Paused subscriptions not showing in paused filter

## Code Examples

### Freezed Model for TrackedSubscriptionOut
```dart
// Source: Go repo SubscriptionOut struct + printing_models.dart pattern
@freezed
class TrackedSubscriptionOut with _$TrackedSubscriptionOut {
  const factory TrackedSubscriptionOut({
    required String id,
    required String name,
    @Default('') String provider,
    String? url,
    String? icon,
    required String category,
    required double amount,
    @Default('usd') String currency,
    @Default('monthly') String billingCycle,
    int? customDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime nextBilling,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? pausedUntil,
    @Default(false) bool isPaused,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? cancelBy,
    @Default('') String notes,
    @Default('home') String visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _TrackedSubscriptionOut;

  factory TrackedSubscriptionOut.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionOutFromJson(json);
}
```

### Repository Lifecycle Method
```dart
// Source: Go handler HandleSubscriptionItemCancel + printing_repository.dart pattern
Future<TrackedSubscriptionOut> cancelSubscription(String id) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      SubscriptionTrackerApiPaths.cancel(id),
    ),
  );
  return TrackedSubscriptionOut.fromJson(response.data ?? const {});
}
```

### Detail Controller with Lifecycle Actions
```dart
// Source: printing_spool_detail_controller.dart pattern + D-06
Future<void> cancel() async {
  state = state.copyWith(
    mutationStatus: SubscriptionTrackerMutationStatus.submitting,
    clearError: true,
  );
  try {
    final updated = await _repository.cancelSubscription(state.subscriptionId);
    if (!mounted) return;
    state = state.copyWith(
      detail: updated,
      mutationStatus: SubscriptionTrackerMutationStatus.success,
    );
  } catch (error) {
    if (!mounted) return;
    printError(error, null, '[SubscriptionTrackerDetailController] cancel failed');
    state = state.copyWith(
      mutationStatus: SubscriptionTrackerMutationStatus.failure,
      error: error,
    );
  }
}
```

### List Controller with Category + Status Filters
```dart
// Source: food_controller.dart filter pattern + D-05
// Note: "paused" filter is client-side; backend only supports active=true/false

Future<void> applyFilters({
  String? category,
  bool? active,       // true = active, false = cancelled, null = all
  bool? pausedOnly,   // client-side filter
}) async {
  final newCategory = category ?? state.categoryFilter;
  final newActive = active ?? state.activeFilter;
  final newPausedOnly = pausedOnly ?? state.pausedOnly;
  state = state.copyWith(
    categoryFilter: newCategory,
    activeFilter: newActive,
    pausedOnly: newPausedOnly,
  );
  await load();
}
```

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| Manual state classes | Freezed immutable classes | Project convention since Phase 1 | All new models use Freezed |
| ChangeNotifier | StateNotifier (Riverpod) | Project convention since Phase 1 | All controllers use StateNotifier |
| Navigator 1.0 | GoRouter declarative routing | Project convention since Phase 3 | All routes use GoRouter |

**No deprecated patterns apply.** The project stack is consistent and current.

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none -- standard Flutter test setup |
| Quick run command | `flutter test test/features/subscription_tracker/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements -> Test Map
| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| SUBT-01 | Freezed models serialize/deserialize correctly with Go JSON | unit | `flutter test test/features/subscription_tracker/models/subscription_tracker_models_test.dart -x` | Wave 0 |
| SUBT-02 | Repository methods call correct API paths with correct HTTP methods | unit | `flutter test test/features/subscription_tracker/data/subscription_tracker_repository_test.dart -x` | Wave 0 |
| SUBT-03 | Controllers manage state transitions correctly | unit | `flutter test test/features/subscription_tracker/data/ -x` | Wave 0 |
| SUBT-04 | Routes registered and premium gate redirects | manual-only | Manual: navigate to /subscription-tracker as free/premium user | N/A -- GoRouter integration test requires device |

### Sampling Rate
- **Per task commit:** `flutter analyze --no-pub && dart run build_runner build --delete-conflicting-outputs`
- **Per wave merge:** `flutter test --no-pub`
- **Phase gate:** Full suite green before `/gsd:verify-work`

### Wave 0 Gaps
- [ ] `test/features/subscription_tracker/models/subscription_tracker_models_test.dart` -- covers SUBT-01 (JSON round-trip)
- [ ] `test/features/subscription_tracker/data/subscription_tracker_repository_test.dart` -- covers SUBT-02 (mock Dio)
- [ ] Framework install: none needed -- flutter_test is built-in

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | Handled by existing auth layer (all endpoints require Bearer token) |
| V3 Session Management | no | Handled by existing session/token infrastructure |
| V4 Access Control | yes (implicitly) | Backend enforces group-scoped access (groupID from auth context); no client-side enforcement needed |
| V5 Input Validation | yes | Freezed model constraints + backend validation (`validate:"required,max=255"` etc.) |
| V6 Cryptography | no | No crypto operations in this module |

### Known Threat Patterns for Flutter + REST API

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| IDOR on subscription ID | Tampering | Backend scopes all queries by groupID; client sends only subscription ID |
| Amount tampering | Tampering | Backend validates `amount > 0`; monthlyAmount computed server-side |
| Currency injection | Tampering | Backend validates `max=3`; no currency code execution on client |

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `nextBilling` and `startedAt` are required (non-nullable) DateTime in TrackedSubscriptionOut despite using Go time.Time | Data Models | If backend can send zero-value for these, model parse fails. Mitigated: these are required fields in SubscriptionCreate, so backend always has real values. |
| A2 | Paused filter is client-side only (no `?paused=true` backend query param) | Pitfall 6 | If backend adds paused filter param later, we'd want to use it. Current approach works but is less efficient for large lists. |

## Open Questions

1. **Dashboard widget route for Phase 65**
   - What we know: Phase 65 will build the UI screens including a dashboard widget
   - What's unclear: Whether the dashboard widget needs any data layer hooks beyond what the stats providers expose
   - Recommendation: The 4 FutureProvider.autoDispose instances (stats, upcoming, monthlyHistory, categories) should cover all dashboard widget needs. No action needed in Phase 64.

## Environment Availability

Step 2.6: SKIPPED (no external dependencies -- code/config-only changes using existing Flutter toolchain)

## Project Constraints (from CLAUDE.md)

No project-level CLAUDE.md exists. No additional constraints beyond GSD framework conventions.

## Sources

### Primary (HIGH confidence)
- Go backend source: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/subscriptions/backend/` -- schema, handlers, repo, routes (all files read)
- Existing Flutter codebase patterns: `printing_models.dart`, `printing_repository.dart`, `printing_spools_controller.dart`, `printing_spool_detail_controller.dart`, `printing_stats_provider.dart`, `printing_analytics_controller.dart`, `food_controller.dart`, `food_stats_provider.dart`, `supplies_detail_controller.dart`, `app_router.dart`, `navigation_destinations.dart`
- Frontend TypeScript types: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/subscriptions/frontend/types/subscriptions.ts`

### Secondary (MEDIUM confidence)
- Frontend API client: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/subscriptions/frontend/api/subscriptions-tracker.ts` -- confirms endpoint signatures

### Tertiary (LOW confidence)
None -- all claims verified against codebase.

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH -- identical to Phase 62 printing module, all libraries already in project
- Architecture: HIGH -- exact same patterns as printing module, just different fields
- Pitfalls: HIGH -- name collision and Go zero-value issues are well-documented in project history

**Research date:** 2026-05-22
**Valid until:** 2026-06-22 (stable -- no moving parts, all backend APIs finalized)
