# Phase 9: Payments and Subscriptions - Pattern Map

**Mapped:** 2026-05-14
**Files analyzed:** 11 (6 new, 5 modified)
**Analogs found:** 10 / 11

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/payments/models/subscription_models.dart` | model | CRUD | `lib/features/settings/models/settings_models.dart` | exact |
| `lib/features/payments/data/payment_repository.dart` | repository + notifier | request-response | `lib/features/settings/data/settings_repository.dart` + `lib/features/profile/data/profile_controller.dart` | exact |
| `lib/features/payments/data/subscription_status_notifier.dart` | notifier | request-response | `lib/features/profile/data/profile_controller.dart` | exact |
| `lib/features/payments/data/self_host_purchase_controller.dart` | notifier | event-driven | `lib/features/profile/data/profile_controller.dart` | role-match |
| `lib/features/payments/ui/widgets/subscription_guard.dart` | widget | request-response | `lib/features/profile/ui/profile_screen.dart` (AsyncValue.when) | role-match |
| `lib/features/payments/ui/screens/paywall_screen.dart` | screen | request-response | `lib/features/profile/ui/profile_screen.dart` | exact |
| `lib/features/payments/ui/screens/self_host_purchase_screen.dart` | screen (wizard) | event-driven | `lib/features/settings/ui/change_password_screen.dart` | role-match |
| `lib/features/payments/payments_providers.dart` | providers | — | provider declarations in `profile_controller.dart`, `settings_repository.dart` | exact |
| `lib/features/settings/ui/widgets/server_url_stub_tile.dart` | widget (modify) | request-response | itself (already read) | self |
| `lib/shared/navigation/navigation_destinations.dart` | config (modify) | — | `lib/core/routing/navigation_destinations.dart` | self (same file — note: actual path is `lib/core/routing/navigation_destinations.dart`) |
| `lib/core/routing/app_router.dart` | router (modify) | — | itself | self |

---

## Pattern Assignments

### `lib/features/payments/models/subscription_models.dart` (model, CRUD)

**Analog:** `lib/features/settings/models/settings_models.dart`

**Imports pattern** (lines 1–6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_models.freezed.dart';
part 'subscription_models.g.dart';
```

**Core Freezed pattern** (lines 8–19 of analog):
```dart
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

**Apply to subscription_models.dart as:**
```dart
enum SubscriptionTier { free, premium, selfHost }

@freezed
class SubscriptionStatus with _$SubscriptionStatus {
  const factory SubscriptionStatus({
    required SubscriptionTier tier,
    required bool isActive,
    String? expiresAt,
  }) = _SubscriptionStatus;

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusFromJson(json);

  factory SubscriptionStatus.free() =>
      const SubscriptionStatus(tier: SubscriptionTier.free, isActive: true);
}
```

**Note:** `item_models.dart` shows `@Default(false)` and `@JsonKey(fromJson:)` decorator patterns for optional fields — use if backend JSON field names differ from Dart names.

---

### `lib/features/payments/data/payment_repository.dart` (repository, request-response)

**Analog:** `lib/features/settings/data/settings_repository.dart`

**Imports + provider pattern** (lines 1–11):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepository(ref.read(dioProvider));
});
```

**Constructor pattern** (lines 13–16):
```dart
class PaymentRepository {
  const PaymentRepository(this._dio);
  final Dio _dio;
```

**GET method pattern** (lines 19–24):
```dart
Future<AuthUser> fetchProfile() async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
  );
  return WrappedAuthUser.fromJson(response.data ?? const {}).item;
}
```

**POST method pattern** (lines 29–37):
```dart
await _guard(
  () => _dio.put<Map<String, dynamic>>(
    '/api/v1/users/self',
    data: request.toJson(),
  ),
);
```

**`_guard` pattern** (lines 55–65) — copy verbatim:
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

**Health-check note:** Create a separate bare `Dio()` instance (no auth interceptor) for the server URL health-check. Do NOT use `dioProvider` — that Dio has auth headers that must not be sent to a user-entered URL (security: V5).

---

### `lib/features/payments/data/subscription_status_notifier.dart` (notifier, request-response)

**Analog:** `lib/features/profile/data/profile_controller.dart`

**Provider declaration pattern** (lines 8–16):
```dart
final profileControllerProvider =
    StateNotifierProvider<ProfileController, AsyncValue<AuthUser>>(
  (ref) {
    return ProfileController(
      repository: ref.read(settingsRepositoryProvider),
      authController: ref.read(authControllerProvider.notifier),
    )..load();
  },
);
```

**Apply as:**
```dart
final subscriptionStatusNotifierProvider =
    StateNotifierProvider<SubscriptionStatusNotifier, AsyncValue<SubscriptionStatus>>(
  (ref) => SubscriptionStatusNotifier(ref.read(paymentRepositoryProvider))..load(),
);
```

**StateNotifier class pattern** (lines 18–37):
```dart
class ProfileController extends StateNotifier<AsyncValue<AuthUser>> {
  ProfileController({required SettingsRepository repository, ...})
      : _repository = repository,
        super(const AsyncLoading());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final user = await _repository.fetchProfile();
      state = AsyncData(user);
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }
}
```

**`refresh()` pattern:** Add `Future<void> refresh() => load();` — called on deep link return and post-IAP purchase.

---

### `lib/features/payments/data/self_host_purchase_controller.dart` (notifier, event-driven)

**Analog:** `lib/features/profile/data/profile_controller.dart` (role-match — no wizard StateNotifier exists)

**Pattern to follow:** Use `ConsumerStatefulWidget` on the screen side (`change_password_screen.dart` pattern) with a local `_step` int and `_isSubmitting` bool managed via `setState`, OR a dedicated `StateNotifier<SelfHostWizardState>` following `ProfileController`. Research recommends a dedicated `StateNotifier` to keep wizard step state out of the widget.

**Wizard state pattern (adapt from ProfileController):**
```dart
class SelfHostWizardState {
  const SelfHostWizardState({this.step = 0, this.isLoading = false, this.error});
  final int step;       // 0 = purchase, 1 = URL entry, 2 = health-check
  final bool isLoading;
  final String? error;
}

class SelfHostPurchaseController extends StateNotifier<SelfHostWizardState> {
  SelfHostPurchaseController(this._repo) : super(const SelfHostWizardState());
  final PaymentRepository _repo;

  Future<void> advanceToUrlEntry() async { ... }
  Future<void> checkHealth(String url) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final ok = await _repo.checkServerHealth(url);
      if (ok) { state = state.copyWith(step: 2, isLoading: false); }
      else { state = state.copyWith(isLoading: false, error: 'unreachable'); }
    } catch (_) { state = state.copyWith(isLoading: false, error: 'error'); }
  }
}
```

---

### `lib/features/payments/ui/widgets/subscription_guard.dart` (widget, request-response)

**Analog:** `lib/features/profile/ui/profile_screen.dart` — `ConsumerWidget` + `AsyncValue.when` pattern

**ConsumerWidget pattern** (lines 13–37 of profile_screen.dart):
```dart
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileControllerProvider);

    return state.when(
      loading: () => ...,
      error: (e, _) => ...,
      data: (user) => _ProfileBody(user: user),
    );
  }
}
```

**Apply to SubscriptionGuard:**
```dart
class SubscriptionGuard extends ConsumerWidget {
  const SubscriptionGuard({
    super.key,
    required this.requiredTier,
    required this.child,
    this.featureName,
  });

  final SubscriptionTier requiredTier;
  final Widget child;
  final String? featureName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statusAsync = ref.watch(subscriptionStatusNotifierProvider);

    return statusAsync.when(
      loading: () => const SizedBox.shrink(),   // D-06: no spinner
      error: (_, __) => child,                  // fail-open
      data: (status) {
        if (status.hasAccess(requiredTier)) return child;
        return _UpgradePrompt(requiredTier: requiredTier, featureName: featureName);
      },
    );
  }
}
```

---

### `lib/features/payments/ui/screens/paywall_screen.dart` (screen, request-response)

**Analog:** `lib/features/profile/ui/profile_screen.dart`

**Scaffold + SafeArea + SingleChildScrollView pattern** (lines 50–65):
```dart
Scaffold(
  appBar: AppBar(title: Text(l10n.someTitle)),
  body: SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [ ... ],
      ),
    ),
  ),
);
```

**l10n access pattern** (line 19):
```dart
final l10n = AppLocalizations.of(context)!;
```

**Theme access pattern** (line 48):
```dart
final theme = Theme.of(context);
```

**Navigation pattern** (line 57):
```dart
context.push('/self-host-purchase');  // GoRouter push
context.go('/');                      // GoRouter go (replace stack)
```

---

### `lib/features/payments/ui/screens/self_host_purchase_screen.dart` (screen wizard, event-driven)

**Analog:** `lib/features/settings/ui/change_password_screen.dart`

**ConsumerStatefulWidget pattern** (lines 11–17):
```dart
class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}
```

**In-flight submit guard pattern** (lines 38–68):
```dart
bool _isSubmitting = false;

Future<void> _submit() async {
  setState(() => _isSubmitting = true);
  try {
    await ref.read(settingsRepositoryProvider).changePassword(...);
    if (mounted) { Navigator.of(context).pop(); ... }
  } catch (_) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(...);
      setState(() => _isSubmitting = false);
    }
  }
}
```

**Disabled button while loading** (line 163):
```dart
FilledButton(
  onPressed: _isSubmitting ? null : _submit,
  child: _isSubmitting
      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
      : Text(l10n.someAction),
),
```

**Wizard step rendering:** Use an `IndexedStack` or conditional rendering on a local `_step` int, switching between step widgets within the same screen. Keep each step as a private `_StepN` widget or method returning `Widget`.

---

### `lib/features/payments/payments_providers.dart` (providers config)

**Analog:** Provider declarations are co-located with their class files in this project (see `settings_repository.dart` lines 9–11, `profile_controller.dart` lines 8–16). There is no separate `*_providers.dart` file pattern in the codebase.

**Decision:** Follow existing project convention — declare each provider at the top of the file that defines its class. Do NOT create a separate `payments_providers.dart` barrel file unless the planner explicitly requires it for cross-feature imports. If a barrel is needed, re-export using:
```dart
export 'data/payment_repository.dart' show paymentRepositoryProvider;
export 'data/subscription_status_notifier.dart' show subscriptionStatusNotifierProvider;
```

---

### `lib/features/settings/ui/widgets/server_url_stub_tile.dart` (modify)

**Current state** (full file read — 59 lines): `ConsumerStatefulWidget` with `initState` async load, renders a disabled `TextFormField`. Phase 9 replaces `enabled: false` and `readOnly: true` with an editable field, wrapped in `SubscriptionGuard(requiredTier: SubscriptionTier.selfHost, child: ...)`.

**Existing provider read pattern** (line 29):
```dart
final store = ref.read(serverPreferencesStoreProvider);
```

**Existing decoration pattern** (lines 51–54):
```dart
decoration: InputDecoration(
  labelText: l10n.serverUrl,
  helperText: l10n.serverUrlStubCaption,
  prefixIcon: const Icon(Icons.lock_outline),
),
```

**Modification scope:** Change `enabled: false` → `enabled: true`, add save/validate logic on submit, wrap the whole `Padding(...)` return with `SubscriptionGuard`.

---

### `lib/core/routing/navigation_destinations.dart` (modify)

**Current state** (full file read — 277 lines): Pure Dart `const` data file. `allModuleDestinations` list at line 121 contains entries for `pantry`, `shopping`, `recipes`, `threeDPrinting`, `subscriptions`, `chores`, etc.

**INTG-04 scope:** The drawer rendering widget (not this file) wraps module destination tiles with `SubscriptionGuard`. This file provides the destination data; the guard wraps the rendered `ListTile` in `AdaptiveShell` or wherever modules are rendered. No change to this file's data structure is needed — the guard is applied at render time in the shell widget.

**If a `requiresPremium` field is needed:** Add `final bool requiresPremium;` to `HoomiNavigationDestination` (line 7) and set `requiresPremium: true` on `pinnedModuleDestinations` and `allModuleDestinations` entries. Then in the shell, check `destination.requiresPremium` to conditionally wrap.

---

### `lib/core/routing/app_router.dart` (modify)

**Subscriptions placeholder** (lines 164–168 — read):
```dart
GoRoute(
  path: AppRoutes.subscriptions,
  builder: (context, state) =>
      _buildPlaceholderScreen(context, AppRoutes.subscriptions),
),
```

**Replace with:**
```dart
GoRoute(
  path: AppRoutes.subscriptions,
  builder: (context, state) => const PaywallScreen(),
  routes: [
    GoRoute(
      path: 'self-host-purchase',
      builder: (context, state) => const SelfHostPurchaseScreen(),
    ),
  ],
),
```

**New route pattern** — copy the nested `routes:` pattern from settings (lines 128–143):
```dart
GoRoute(
  path: AppRoutes.settings,
  builder: (context, state) => const SettingsScreen(),
  routes: [
    GoRoute(
      path: 'change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    ...
  ],
),
```

---

## Shared Patterns

### AsyncValue.when (error/loading/data)
**Source:** `lib/features/profile/ui/profile_screen.dart` lines 21–37
**Apply to:** `SubscriptionGuard`, `PaywallScreen`, `ProfileScreen` tier badge
```dart
return state.when(
  loading: () => LoadingView(...),          // or SizedBox.shrink() in guard
  error: (e, _) => ErrorView(onRetry: ...), // or fail-open (child) in guard
  data: (value) => ...,
);
```

### Dio `_guard` Error Mapping
**Source:** `lib/features/settings/data/settings_repository.dart` lines 55–65
**Apply to:** `PaymentRepository` — copy verbatim. All Dio calls go through `_guard`.

### `mounted` Check Before setState/SnackBar
**Source:** `lib/features/settings/ui/change_password_screen.dart` lines 49–66
**Apply to:** `SelfHostPurchaseScreen`, any screen with async submit
```dart
if (mounted) {
  ScaffoldMessenger.of(context).showSnackBar(...);
  setState(() => _isSubmitting = false);
}
```

### SnackBar Success Toast
**Source:** `lib/features/settings/ui/change_password_screen.dart` lines 51–55
**Apply to:** Post-purchase confirmation (D-11), post-health-check success
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(l10n.someSuccessMessage)),
);
```

### Provider co-location
**Source:** `lib/features/settings/data/settings_repository.dart` line 9; `lib/features/profile/data/profile_controller.dart` line 8
**Apply to:** All payment providers — declare `final xyzProvider = ...` at top of the file defining the class. No separate barrel file needed unless cross-feature imports require it.

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `linux/my_application.cc` (patch) | native config | — | No existing GTK/GLib patches in codebase; use RESEARCH.md `app_links` Linux patch spec verbatim |

---

## Key Observations for Planner

1. **No `*_providers.dart` barrel files exist.** All providers are declared at the top of their class file. If RESEARCH.md's recommended structure places providers in a separate `payments_providers.dart`, the planner should note this is a new convention and document why it diverges.

2. **`navigation_destinations.dart` is a pure `const` data file with no Riverpod.** The `SubscriptionGuard` wrapping for INTG-04 must happen in the drawer/shell rendering widget (`AdaptiveShell` or equivalent), not in this file. The planner should identify which widget renders the module `ListTile`s.

3. **Wizard screen best analog is `ChangePasswordScreen`** (ConsumerStatefulWidget + `_isSubmitting` bool). For the 3-step wizard, a local `_step` int managed via `setState` is the simplest approach consistent with existing patterns. A dedicated `StateNotifier` is also valid but has no existing project analog.

4. **`StateNotifier` + `StateNotifierProvider` exclusively.** No `@riverpod` codegen anywhere in the codebase. All new providers must use the manual `StateNotifierProvider<..., ...>((ref) => ...)` form.

5. **`AppRoutes.subscriptions` constant already exists** (line 165 of app_router.dart). Do not redefine. Add `AppRoutes.selfHostPurchase` as a new constant following the same pattern.

---

## Metadata

**Analog search scope:** `lib/features/`, `lib/core/routing/`
**Files scanned:** 12
**Pattern extraction date:** 2026-05-14
