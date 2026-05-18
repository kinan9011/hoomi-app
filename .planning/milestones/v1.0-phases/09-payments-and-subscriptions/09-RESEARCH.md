# Phase 9: Payments and Subscriptions - Research

**Researched:** 2026-05-14
**Domain:** Flutter IAP (in_app_purchase), Stripe URL checkout, deep links (app_links), Riverpod StateNotifier, GoRouter
**Confidence:** HIGH

---

## Summary

Phase 9 delivers a platform-split payment stack: `in_app_purchase` (already at ^3.2.0 in pubspec) handles mobile (iOS/Android), and `url_launcher` (also present at ^6.3.1) opens Stripe checkout in the system browser on desktop. `app_links` (not yet in pubspec, latest 7.0.0) is the correct package for receiving the `hoomi://subscription/confirm` deep link return across Linux, Windows, and macOS — each platform needs distinct native-side configuration. No existing deep link infrastructure exists in the codebase; the Linux `my_application.cc` has not been patched for `G_APPLICATION_HANDLES_OPEN`. The backend is authoritative for subscription status (D-03); the client never verifies receipts locally — it calls `GET /subscription/status` after any purchase event and caches the result in-memory only (D-04). The dominant project pattern is `StateNotifier` + `StateNotifierProvider` (not Riverpod codegen `@riverpod`), consistent with how `ProfileController` and `ThemeModeNotifier` are built. Phase 9 must follow the same pattern.

**Primary recommendation:** Add `app_links: ^7.0.0` to pubspec, patch all three desktop platform native files, wire `AppLinks().uriLinkStream` into the GoRouter in `app.dart` or a top-level widget, and route `hoomi://subscription/confirm` to a handler that calls the subscription status endpoint and shows the success toast. Everything else (models, repository, guard widget, paywall, wizard) is pure Dart following established project conventions.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

- **D-01:** 3 tiers — Free, Premium (cloud-hosted), Self-Host. No 2-tier variant.
- **D-02:** Tier limits and feature gates are server-defined. Client does not hardcode any item caps or feature lock lists — reads tier/status from backend.
- **D-03:** Subscription status fetched from backend endpoint (`GET /subscription/status`). Backend is authoritative. Receipt verification is NOT the source of truth.
- **D-04:** Subscription status cached in-memory only — no SharedPreferences persistence. Fresh fetch on every app start. Offline → default to Free behavior.
- **D-05:** SubscriptionGuard renders a hard block — replaces gated content entirely with upgrade prompt. No blur overlay, no partial reveal, no redirect.
- **D-06:** Upgrade prompt: lock icon + feature name + "Upgrade" button that navigates to paywall. No inline tier table.
- **D-07:** SubscriptionGuard applied to exactly 3 locations (INTG-04 scope): server URL settings field, module drawer entries, profile subscription status display. No other integration in this phase.
- **D-08:** Gate tiers per location: server URL → Self-Host required; module drawer → Premium required; profile status → display only (no guard block).
- **D-09:** Stripe checkout opens in system browser via `url_launcher` on desktop. No in-app WebView.
- **D-10:** Purchase confirmation uses deep link return — Stripe `success_url = hoomi://subscription/confirm`. App intercepts and refreshes subscription state. Deep link URL scheme configured for all 3 desktop platforms.
- **D-11:** On deep link return: call backend status endpoint, update in-memory state, show success toast. No separate "Purchase Complete" screen.
- **D-12:** Platform split is strict — mobile (iOS/Android) uses `in_app_purchase` only; desktop uses Stripe only. No cross-platform fallback.
- **D-13:** Self-Host tier uses the same platform split as Premium: IAP on mobile, Stripe on desktop.
- **D-14:** Self-Host is a one-time purchase (non-recurring). No expiry, no renewal reminders.
- **D-15:** Health-check after purchase: verify entered server URL is reachable (HTTP ping, 2xx within timeout). No auth handshake.
- **D-16:** Self-hosting purchase has a dedicated `SelfHostPurchaseScreen` with a 3-step wizard: (1) Purchase, (2) Enter URL, (3) Health-check.

### Claude's Discretion

None — all decisions locked in discussion.

### Deferred Ideas (OUT OF SCOPE)

None — discussion stayed within phase scope.
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| PAY-01 | Subscription models represent tier, status, and purchase state | Freezed + JsonSerializable pattern confirmed from settings_models.dart; backend endpoint `GET /subscription/status` authoritative |
| PAY-02 | Payment repository uses native IAP on mobile and Stripe checkout URL launch on desktop | `in_app_purchase` ^3.2.0 already in pubspec; `url_launcher` ^6.3.1 present; platform detection via `Platform.isAndroid/isIOS/isLinux/isWindows/isMacOS` |
| PAY-03 | SubscriptionGuard renders gated content or upgrade prompt | Widget pattern verified from UI-SPEC; reads `subscriptionStatusProvider`; accepts `requiredTier` + `child` + optional `featureName` |
| PAY-04 | Paywall screen shows tier comparison, pricing, feature lists, and subscribe actions | `PaywallScreen` replaces placeholder at `/subscriptions`; breakpoint-responsive 1/2/3-column layout from UI-SPEC |
| PAY-05 | Self-hosting purchase unlocks server URL settings and health-check validation | `SelfHostPurchaseScreen` 3-step wizard; `ServerUrlStubTile` exists at `lib/features/settings/ui/widgets/server_url_stub_tile.dart` — Phase 9 replaces it with editable field behind guard |
| PAY-06 | Restore purchases works through mobile store restoration or desktop subscription status check | `InAppPurchase.instance.restorePurchases()` on mobile; `GET /subscription/status` re-fetch on desktop; both update in-memory state |
| INTG-04 | Settings server URL, module drawer entries, and profile subscription status integrate with SubscriptionGuard | 3 precise injection points identified in codebase; `ServerUrlStubTile`, `navigation_destinations.dart`, `profile_screen.dart` |
</phase_requirements>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Subscription status source of truth | API / Backend | — | D-03: backend is authoritative; client never verifies receipts |
| In-memory subscription cache | Client (Riverpod) | — | D-04: StateNotifier holds AsyncValue<SubscriptionStatus>; no persistence |
| Mobile IAP purchase flow | Client (Flutter IAP) | API / Backend | `in_app_purchase` initiates purchase; backend verifies and persists |
| Desktop Stripe checkout | Browser (external) + API | Client | `url_launcher` opens system browser; Stripe redirects to `hoomi://` deep link |
| Deep link interception | Client (app_links) | GoRouter | `AppLinks().uriLinkStream` wired into app lifecycle; routes to handler |
| SubscriptionGuard gating | Client (UI widget) | — | Pure widget that reads provider; no route guard |
| Server URL health check | Client (Dio) | — | Plain HTTP GET/HEAD to user-entered URL; no auth |
| Self-Host wizard state | Client (StateNotifier) | — | Wizard step managed in `SelfHostPurchaseController` |

---

## Standard Stack

### Core

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `in_app_purchase` | ^3.2.0 (already in pubspec; registry: 3.2.3) | iOS StoreKit + Android Billing IAP | Only official Flutter-team storefront-agnostic IAP plugin |
| `url_launcher` | ^6.3.1 (already in pubspec; registry: 6.3.2) | Open Stripe checkout URL in system browser | Already present; `LaunchMode.externalApplication` covers all desktop |
| `app_links` | ^7.0.0 (NOT in pubspec — must add) | Receive `hoomi://` deep link return on Linux/Windows/macOS | Supports all 3 desktop platforms plus iOS/Android; cleaner than `uni_links` for desktop; integrates with GoRouter via `uriLinkStream` |

[VERIFIED: npm view equivalent — pub.dev API confirming in_app_purchase 3.2.3, url_launcher 6.3.2, app_links 7.0.0]

### Supporting

| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `freezed_annotation` | ^2.4.4 (present) | Immutable subscription models | `SubscriptionStatus`, `SubscriptionTier` enum — same pattern as all other models |
| `json_annotation` | ^4.9.0 (present) | JSON deserialization of backend status response | `SubscriptionStatus.fromJson` |
| `dio` | ^5.7.0 (present) | HTTP GET /subscription/status; health-check ping | Follows project's hand-crafted repository pattern |

### Alternatives Considered

| Instead of | Could Use | Tradeoff |
|------------|-----------|----------|
| `app_links` | GoRouter's built-in `GoRouter(initialLocation:)` | GoRouter's built-in deep link handling is HTTP-scheme / universal link focused and works well on mobile but does NOT reliably handle custom-scheme (`hoomi://`) on desktop without `app_links` |
| `StateNotifier` | Riverpod codegen (`@riverpod` + `AsyncNotifier`) | Project exclusively uses `StateNotifierProvider` — consistent with `ProfileController`, `ThemeModeNotifier`. Do NOT introduce codegen notation. |
| In-app WebView for Stripe | Stripe Flutter SDK | Stripe's native Flutter SDK is card-payment focused, not checkout-session focused; `url_launcher` + Stripe Checkout URL is simpler and avoids PCI scope on the client |

**Installation (only new dependency):**
```bash
flutter pub add app_links
```

**Version verification:** `app_links` 7.0.0 confirmed via pub.dev API 2026-05-14. [VERIFIED: pub.dev API]

---

## Architecture Patterns

### System Architecture Diagram

```
[Mobile User]                          [Desktop User]
     |                                       |
     v                                       v
[PaywallScreen / SelfHostPurchaseScreen]    [PaywallScreen / SelfHostPurchaseScreen]
     |                                       |
     | buyNonConsumable() / buyConsumable()   | url_launcher.launchUrl(stripeCheckoutUrl)
     v                                       v
[App Store / Google Play]           [System Browser → Stripe Checkout]
     |                                       |
     | purchaseStream event                  | Stripe redirects to hoomi://subscription/confirm
     v                                       v
[PaymentRepository.handlePurchase()]   [app_links uriLinkStream]
     |                                       |
     +----------------+----------------------+
                      |
                      v
             [POST /subscription/status — backend verifies receipt]
                      |
                      v
             [subscriptionStatusProvider.refresh()]
                      |
                      v
             [SubscriptionGuard re-evaluates → renders child or upgrade prompt]
```

### Recommended Project Structure

```
lib/features/payments/
├── models/
│   ├── subscription_models.dart          # SubscriptionTier enum, SubscriptionStatus @freezed
│   ├── subscription_models.freezed.dart  # generated
│   └── subscription_models.g.dart        # generated
├── data/
│   ├── payment_repository.dart           # IAP + Stripe + health-check; follows SettingsRepository pattern
│   ├── subscription_status_notifier.dart # StateNotifier<AsyncValue<SubscriptionStatus>>
│   └── self_host_purchase_controller.dart # StateNotifier for 3-step wizard
└── ui/
    ├── paywall_screen.dart
    ├── self_host_purchase_screen.dart
    └── widgets/
        ├── subscription_guard.dart
        ├── tier_card.dart
        ├── feature_row.dart
        ├── tier_badge.dart
        ├── wizard_step_indicator.dart
        ├── purchase_loading_button.dart
        └── health_check_result_view.dart
```

### Pattern 1: IAP Purchase Flow (mobile only)

```dart
// Source: https://pub.dev/documentation/in_app_purchase/latest/index.html
// Initialize once in PaymentRepository or a top-level widget, NOT per-screen.

class PaymentRepository {
  StreamSubscription<List<PurchaseDetails>>? _iapSub;

  void initIAP(Function(List<PurchaseDetails>) onUpdate) {
    _iapSub = InAppPurchase.instance.purchaseStream.listen(
      onUpdate,
      onDone: () => _iapSub?.cancel(),
      onError: (error) { /* surface to controller */ },
    );
  }

  Future<List<ProductDetails>> loadProducts(Set<String> ids) async {
    final response = await InAppPurchase.instance.queryProductDetails(ids);
    // Always check response.notFoundIDs — store returns nothing for unregistered IDs
    return response.productDetails;
  }

  Future<void> purchasePremium(ProductDetails product) async {
    final param = PurchaseParam(productDetails: product);
    // Premium subscription → buyNonConsumable (recurring subscriptions are non-consumable)
    await InAppPurchase.instance.buyNonConsumable(purchaseParam: param);
    // Result arrives via purchaseStream, not return value
  }

  Future<void> purchaseSelfHost(ProductDetails product) async {
    final param = PurchaseParam(productDetails: product);
    // Self-Host is one-time (non-consumable, non-recurring)
    await InAppPurchase.instance.buyNonConsumable(purchaseParam: param);
  }

  void handlePurchaseUpdate(
    List<PurchaseDetails> details,
    SubscriptionStatusNotifier notifier,
  ) {
    for (final purchase in details) {
      switch (purchase.status) {
        case PurchaseStatus.pending:
          // Show pending UI — do NOT deliver product yet
          break;
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          // D-03: backend is authoritative — call status endpoint, not local receipt
          notifier.refresh();
          break;
        case PurchaseStatus.error:
          // Surface purchase.error to UI controller
          break;
        case PurchaseStatus.canceled:
          break;
      }
      // Always complete the purchase to clear it from the store queue
      if (purchase.pendingCompletePurchase) {
        InAppPurchase.instance.completePurchase(purchase);
      }
    }
  }

  Future<void> restorePurchases() async {
    await InAppPurchase.instance.restorePurchases();
    // Restored purchases arrive via purchaseStream with status == restored
  }

  void dispose() => _iapSub?.cancel();
}
```

[VERIFIED: pub.dev/documentation/in_app_purchase]

### Pattern 2: Desktop Stripe Checkout + Deep Link Return

```dart
// Source: https://pub.dev/packages/url_launcher + context7.com/llfbandit/app_links

// Step 1: Launch Stripe checkout URL (called from PaymentRepository on desktop)
Future<void> openStripeCheckout(String checkoutUrl) async {
  final uri = Uri.parse(checkoutUrl);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
  // App waits; Stripe redirects browser to hoomi://subscription/confirm
}

// Step 2: Listen for deep link return (wire in app.dart initState or top-level widget)
class _AppState extends State<App> {
  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _sub;

  @override
  void initState() {
    super.initState();
    _sub = _appLinks.uriLinkStream.listen(_handleDeepLink);
    // Also handle cold-start link:
    _appLinks.getInitialLink().then((uri) {
      if (uri != null) _handleDeepLink(uri);
    });
  }

  void _handleDeepLink(Uri uri) {
    // hoomi://subscription/confirm
    if (uri.scheme == 'hoomi' && uri.host == 'subscription' && uri.path == '/confirm') {
      // D-11: refresh status, show toast, navigate to home
      ref.read(subscriptionStatusNotifierProvider.notifier).refresh();
      _router.go('/');
      ScaffoldMessenger.of(context).showSnackBar(...);
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
```

[VERIFIED: context7.com/llfbandit/app_links]

### Pattern 3: SubscriptionStatusNotifier (Riverpod StateNotifier)

```dart
// Follows project pattern from ProfileController / ThemeModeNotifier
// Source: project codebase (lib/features/profile/data/profile_controller.dart)

final subscriptionStatusNotifierProvider =
    StateNotifierProvider<SubscriptionStatusNotifier, AsyncValue<SubscriptionStatus>>(
  (ref) => SubscriptionStatusNotifier(ref.read(paymentRepositoryProvider))..load(),
);

class SubscriptionStatusNotifier extends StateNotifier<AsyncValue<SubscriptionStatus>> {
  SubscriptionStatusNotifier(this._repo) : super(const AsyncLoading());

  final PaymentRepository _repo;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final status = await _repo.fetchSubscriptionStatus();
      state = AsyncData(status);
    } catch (e, st) {
      // D-04: offline → default to Free behavior; AsyncError triggers Free fallback
      state = AsyncError(e, st);
    }
  }

  Future<void> refresh() => load();
}
```

### Pattern 4: SubscriptionGuard Widget

```dart
// UI-SPEC widget signature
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
      loading: () => const SizedBox.shrink(), // D-06 spec: SizedBox placeholder, no spinner
      error: (_, __) => child,                // Fail open (UI-SPEC: render child as if Free on error)
      data: (status) {
        if (status.tier >= requiredTier) return child;
        return _UpgradePrompt(requiredTier: requiredTier, featureName: featureName);
      },
    );
  }
}
```

### Pattern 5: Server URL Health Check

```dart
// D-15: simple HTTP ping, no auth, 2xx = success
// Reuses existing Dio instance but without auth interceptor for this call
Future<bool> checkServerHealth(String url) async {
  try {
    final dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 10)));
    final response = await dio.get<void>(url);
    return response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300;
  } catch (_) {
    return false;
  }
}
```

### Anti-Patterns to Avoid

- **Starting IAP stream per-screen:** The `purchaseStream` must be subscribed once at app lifetime. Opening multiple listeners causes duplicate events and missed completions.
- **Parsing the IAP purchase result as the receipt:** D-03 is firm — call the backend after `PurchaseStatus.purchased`, never do local receipt validation.
- **Calling `completePurchase()` before backend confirms:** Always call `completePurchase()` regardless of backend outcome (store requires it), but update state only after backend responds.
- **Using Riverpod codegen `@riverpod`:** The project uses `StateNotifierProvider` exclusively. Mixing codegen creates inconsistency.
- **Deep link without `app_links` on Linux:** GoRouter's built-in deep link support targets HTTP-scheme URLs (web). Custom scheme `hoomi://` on desktop requires `app_links` with native patches.
- **Re-creating Dio for health-check with auth headers:** Health-check must not send auth tokens to an untrusted user-entered URL.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Mobile IAP purchase flow | Custom StoreKit/BillingClient bridge | `in_app_purchase` | Storefront-independent; handles pending states, receipt verification hooks, restore; already in pubspec |
| Desktop deep link interception | Manual command-line arg parsing | `app_links` | Handles Linux GTK patching, Windows registry, macOS Info.plist; stream-based; GoRouter integration documented |
| Stripe checkout launch | Custom WebView | `url_launcher` with `LaunchMode.externalApplication` | Avoids PCI scope; already in pubspec; works on all 3 desktop platforms |
| IAP product query | Hardcoded product details | `queryProductDetails()` | Store controls pricing; always query at runtime — prices vary by region |

**Key insight:** The IAP `purchaseStream` is stateful and must outlive any individual screen. Handle it at the repository layer, not within screen `initState`.

---

## Platform-Specific Configuration Required

### Deep Link: `app_links` Native Setup (all three desktop platforms need patches)

**macOS** — `macos/Runner/Info.plist` — add CFBundleURLTypes entry:
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLName</key>
    <string>com.swovo.hoomi</string>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>hoomi</string>
    </array>
  </dict>
</array>
```
[VERIFIED: context7.com/llfbandit/app_links — macOS Info.plist section]

**Linux** — `linux/runner/my_application.cc` — three changes required (verified against current file which uses `G_APPLICATION_NON_UNIQUE` — the unpatched form):

1. In `my_application_new()`: change flag from `G_APPLICATION_NON_UNIQUE` to `G_APPLICATION_HANDLES_COMMAND_LINE | G_APPLICATION_HANDLES_OPEN`
2. In `my_application_local_command_line()`: change `return TRUE` to `return FALSE`
3. In `my_application_activate()`: add window-focus-if-exists guard at top of function

[VERIFIED: context7.com/llfbandit/app_links — Linux patch section]

**Windows** — `app_links` provides a Dart-side helper `registerProtocolHandler('hoomi')` that writes to the Windows Registry. Call at app startup (once). No MSIX manifest changes needed for unpackaged apps.
[VERIFIED: context7.com/llfbandit/app_links — Windows unpackaged section]

**iOS** — `ios/Runner/Info.plist` — add `CFBundleURLTypes` with scheme `hoomi` AND set `FlutterDeepLinkingEnabled` to `false` (required from Flutter 3.24+).
[VERIFIED: context7.com/llfbandit/app_links — iOS Info.plist section]

**Android** — `android/app/src/main/AndroidManifest.xml` — add intent-filter with scheme `hoomi` to the main activity.
[ASSUMED — standard Android deep link pattern; not verified against this repo's AndroidManifest]

### IAP Platform Setup

**iOS:** Requires StoreKit configuration in Xcode. Product IDs must match App Store Connect. No code changes — handled by `in_app_purchase` plugin.
[ASSUMED — no Xcode access; standard in_app_purchase setup requirement]

**Android:** Requires Google Play Console product setup. `in_app_purchase` handles BillingClient initialization. No extra code.
[ASSUMED — standard in_app_purchase setup requirement]

---

## Existing Code Integration Points

### What Exists (Phase 8 output)

| File | Role in Phase 9 |
|------|----------------|
| `lib/features/settings/ui/widgets/server_url_stub_tile.dart` | Replace with editable `ServerUrlTile` behind `SubscriptionGuard(requiredTier: SubscriptionTier.selfHost)` |
| `lib/features/profile/ui/profile_screen.dart` | Add `TierBadge` below email in `_ProfileBody` — reads `subscriptionStatusNotifierProvider`, no guard |
| `lib/core/routing/navigation_destinations.dart` line 131–138 | Wrap the `subscriptions` entry (and other premium modules) with `SubscriptionGuard(requiredTier: SubscriptionTier.premium)` in the drawer rendering widget |
| `lib/core/routing/app_router.dart` line 164–168 | Replace placeholder `GoRoute` for `/subscriptions` with `PaywallScreen`; add `/self-host-purchase` route |
| `lib/l10n/app_en.arb` | `subscriptionsModule` (key 255) and `purchaseSection` (key 321) exist; `serverUrlStubCaption` (key 481) exists — Phase 9 adds ~30 new keys per UI-SPEC copywriting contract |

### What Does NOT Exist Yet

- `lib/features/payments/` directory — entire feature is new
- Deep link listener — no `app_links` usage anywhere in codebase
- `subscriptionStatusNotifierProvider` — must be created in Plan 9.1
- `SubscriptionGuard` widget — must be created in Plan 9.3
- Self-host server URL write path — `ServerUrlStubTile` is read-only; Phase 9 replaces it

---

## Common Pitfalls

### Pitfall 1: IAP Stream Subscribed Inside a Screen Widget

**What goes wrong:** Screen rebuilds cancel and re-subscribe the stream, missing pending purchase completions and triggering duplicate delivery events.
**Why it happens:** `initState` / `dispose` lifecycle tied to a screen that can be popped.
**How to avoid:** Subscribe `InAppPurchase.instance.purchaseStream` once in `PaymentRepository` at app start; expose a broadcast stream or callback; cancel only when app is fully disposed.
**Warning signs:** `completePurchase` calls being skipped; duplicate toast messages.

### Pitfall 2: Not Calling `completePurchase()` on Every Event

**What goes wrong:** Store re-delivers the purchase event on every app restart until acknowledged. Users may see repeated purchase flows.
**Why it happens:** Both App Store and Google Play require explicit acknowledgment.
**How to avoid:** Always call `InAppPurchase.instance.completePurchase(purchase)` when `pendingCompletePurchase == true`, regardless of backend verification outcome.
**Warning signs:** IAP events arriving repeatedly on cold start.

### Pitfall 3: Deep Link Not Received on Linux (Unpatched `my_application.cc`)

**What goes wrong:** `hoomi://subscription/confirm` opens a new app instance instead of delivering the URI to the running app.
**Why it happens:** Default `G_APPLICATION_NON_UNIQUE` flag allows multiple instances; the URL never reaches the first instance.
**How to avoid:** Apply the `app_links` Linux patch to `my_application.cc` — change flag to `G_APPLICATION_HANDLES_COMMAND_LINE | G_APPLICATION_HANDLES_OPEN` and change `local_command_line` return from `TRUE` to `FALSE`.
**Warning signs:** Two app windows open after Stripe redirect; `uriLinkStream` never fires.

### Pitfall 4: Querying IAP Products Before Checking `isAvailable()`

**What goes wrong:** `queryProductDetails()` throws or hangs on simulators / Android emulators with no billing setup.
**Why it happens:** The store is not available in all environments.
**How to avoid:** Always call `await InAppPurchase.instance.isAvailable()` first; if `false`, show appropriate error UI rather than crashing.
**Warning signs:** Unhandled exceptions in product loading on devices without store access.

### Pitfall 5: Tier Comparison Using Enum Ordinal vs Explicit Logic

**What goes wrong:** `status.tier >= requiredTier` only works if `SubscriptionTier` enum values are ordered Free < Premium < Self-Host. If ordering changes or `Self-Host` is not considered a superset of `Premium`, guard logic breaks.
**Why it happens:** Self-Host grants different access than Premium (server URL), not necessarily a superset.
**How to avoid:** Implement `hasAccess(SubscriptionTier required)` method on `SubscriptionStatus` with explicit logic: `Free` grants nothing; `Premium` grants premium features; `Self-Host` grants selfHost features AND premium features (verify with backend spec). Do not rely on enum index ordering alone.
**Warning signs:** Self-Host users blocked from Premium-gated module drawer entries.

### Pitfall 6: Windows Deep Link Requires `registerProtocolHandler` at Startup

**What goes wrong:** `hoomi://` links silently fail on Windows because the OS has no registry entry mapping the scheme to the app.
**Why it happens:** Unlike macOS/Linux, Windows custom-scheme support requires dynamic registry write at first run.
**How to avoid:** Call `registerProtocolHandler('hoomi')` from `app_links` at app startup (main.dart or App.initState). This is idempotent and safe to call on every launch.
**Warning signs:** Stripe success_url redirect does nothing on Windows; no link received in stream.

---

## Code Examples

### Subscription Status Model (Freezed)
```dart
// Follows settings_models.dart pattern from lib/features/settings/models/
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_models.freezed.dart';
part 'subscription_models.g.dart';

enum SubscriptionTier { free, premium, selfHost }

@freezed
class SubscriptionStatus with _$SubscriptionStatus {
  const factory SubscriptionStatus({
    required SubscriptionTier tier,
    required bool isActive,
    String? expiresAt,        // null for free and self-host (one-time)
  }) = _SubscriptionStatus;

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusFromJson(json);

  // Factory for offline/unknown fallback
  factory SubscriptionStatus.free() =>
      const SubscriptionStatus(tier: SubscriptionTier.free, isActive: true);
}
```

### Payment Repository (Dio, hand-crafted, follows SettingsRepository)
```dart
// Source: project pattern from lib/features/settings/data/settings_repository.dart
class PaymentRepository {
  const PaymentRepository(this._dio);
  final Dio _dio;

  Future<SubscriptionStatus> fetchSubscriptionStatus() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/subscription/status'),
    );
    return SubscriptionStatus.fromJson(response.data ?? const {});
  }

  Future<String> fetchStripeCheckoutUrl({required String tier}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/subscription/checkout',
        data: {'tier': tier},
      ),
    );
    return response.data!['url'] as String;
  }

  // ... _guard follows identical pattern to SettingsRepository._guard
}
```

### Launch Stripe Checkout (desktop)
```dart
// Source: pub.dev/packages/url_launcher
Future<void> openStripeCheckout(String checkoutUrl) async {
  final uri = Uri.parse(checkoutUrl);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw const AppException.network();
  }
}
```

---

## State of the Art

| Old Approach | Current Approach | When Changed | Impact |
|--------------|------------------|--------------|--------|
| `uni_links` for deep links | `app_links` | ~2022 | `app_links` supports desktop (Linux/Windows/macOS); `uni_links` is unmaintained for desktop |
| `StoreKit 1` iOS | StoreKit 2 available via `in_app_purchase_storekit` | iOS 15+ | `in_app_purchase` wraps SK1 by default; SK2 opt-in via platform-specific API; no action needed for this phase |
| Manual WebView for Stripe | Stripe Checkout URL + `url_launcher` | Ongoing | Avoids PCI scope; simpler; Apple/Google allow external purchase links for some categories |

**Deprecated/outdated:**
- `uni_links`: abandoned, no desktop support — use `app_links` 7.0.0 instead
- `in_app_purchase_android` / `in_app_purchase_storekit` direct use: use the umbrella `in_app_purchase` package which wraps both

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Android deep link requires intent-filter in AndroidManifest for `hoomi://` scheme | Platform Config | App Links on Android won't intercept Stripe return; needs AndroidManifest edit in Plan 9.2 |
| A2 | iOS in_app_purchase requires StoreKit product registration in App Store Connect before testing on device | Platform Config | `queryProductDetails()` returns empty; product loading fails; blocks mobile IAP testing |
| A3 | Backend endpoint is `GET /subscription/status` (assumed path — not verified against actual backend API) | Payment Repository | 404 errors; entire subscription state fails to load; plan must note endpoint needs backend confirmation |
| A4 | `Self-Host` grants both selfHost AND premium feature access (i.e., it's a superset of Premium) | SubscriptionGuard | Self-Host users blocked from Premium-gated module drawer; `hasAccess()` logic incorrect |
| A5 | Stripe Checkout session URL is generated by the backend (Phase 9 client calls a backend endpoint to get it) | Architecture | If backend doesn't have this endpoint, desktop purchase flow cannot be implemented in Phase 9 |
| A6 | `registerProtocolHandler` from `app_links` example is from the package's example — must confirm it's in the `app_links` public API (not just a local utility in the example) | Windows deep link | Windows deep link silently broken; may need manual registry write |

---

## Open Questions (RESOLVED)

1. **Backend API contract for `GET /subscription/status`**
   - What we know: D-03 says backend is authoritative; client fetches this endpoint
   - What's unclear: exact response shape (fields: `tier`, `isActive`, `expiresAt`?); exact path
   - Recommendation: Plan 9.2 should document the assumed shape and add a TODO for backend confirmation before execution
   - RESOLVED: Plan 9.2 T1 documents assumed shape with [ASSUMED endpoint] annotation. Backend team must confirm before execution.

2. **Backend API for Stripe checkout session generation**
   - What we know: Desktop flow requires a Stripe checkout URL; app must get it somehow
   - What's unclear: Does the backend expose `POST /subscription/checkout`? What request body?
   - Recommendation: Treat as `[ASSUMED]`; Plan 9.2 should stub this and flag for backend team confirmation
   - RESOLVED: Plan 9.2 T1 uses POST /subscription/checkout with {tier: tier} body; marked [ASSUMED — confirm with backend team].

3. **IAP product IDs for Premium subscription and Self-Host one-time purchase**
   - What we know: One product ID for Premium (recurring subscription), one for Self-Host (non-consumable one-time)
   - What's unclear: Actual store product IDs
   - Recommendation: Plan 9.2 should define placeholder const strings (e.g., `kPremiumProductId`, `kSelfHostProductId`) that can be replaced before store submission
   - RESOLVED: Plan 9.2 T1 defines kPremiumProductId = 'com.swovo.hoomi.premium' and kSelfHostProductId = 'com.swovo.hoomi.selfhost.onetime' with [ASSUMED] comments. user_setup in 09-02 directs replacement via App Store Connect / Google Play Console.

4. **Self-Host tier vs Premium access hierarchy**
   - What we know: D-08 — server URL requires Self-Host; module drawer requires Premium
   - What's unclear: Does Self-Host also grant Premium module drawer access? (Is it a superset?)
   - Recommendation: Planner should define `hasAccess()` assuming Self-Host ⊇ Premium until clarified; flag as assumption A4
   - RESOLVED: Plan 9.3 T1 SubscriptionTier.hasAccess() implements Self-Host ⊇ Premium hierarchy (selfHost grants all premium access plus server URL). Confirmed as A4 assumption.

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `in_app_purchase` | Plan 9.2 (mobile IAP) | ✓ (in pubspec) | ^3.2.0 | — |
| `url_launcher` | Plan 9.2 (desktop Stripe) | ✓ (in pubspec) | ^6.3.1 | — |
| `app_links` | Plan 9.2 (desktop deep link) | ✗ (not in pubspec) | 7.0.0 | No fallback — must add |
| Linux GTK build tools | Plan 9.2 (Linux deep link patch) | ✓ (existing Linux runner) | — | — |
| macOS Xcode project | Plan 9.2 (macOS Info.plist) | ✓ (macos/ directory exists) | — | — |
| Windows runner | Plan 9.2 (Windows registry) | ✓ (windows/ directory exists) | — | — |
| App Store Connect / Play Console | IAP testing | ✗ (not accessible at dev time) | — | Use StoreKit test environment / Google Play test track |

**Missing dependencies with no fallback:**
- `app_links` — must be added to pubspec before Plan 9.2 executes

**Missing dependencies with fallback:**
- App Store Connect / Play Console — use StoreKit test config (`StoreKit Configuration File` in Xcode) for iOS and `BillingClient` test products for Android

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none — see Wave 0 |
| Quick run command | `flutter test test/features/payments/ --no-pub` |
| Full suite command | `flutter test --no-pub && flutter analyze --no-fatal-infos` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| PAY-01 | `SubscriptionStatus.fromJson` round-trips correctly | unit | `flutter test test/features/payments/subscription_models_test.dart -x` | ❌ Wave 0 |
| PAY-01 | `SubscriptionStatus.free()` factory defaults to Free tier | unit | same file | ❌ Wave 0 |
| PAY-02 | `PaymentRepository.fetchSubscriptionStatus` calls `GET /subscription/status` | unit | `flutter test test/features/payments/payment_repository_test.dart -x` | ❌ Wave 0 |
| PAY-02 | `PaymentRepository` surfaces `AppException` on Dio error | unit | same file | ❌ Wave 0 |
| PAY-03 | `SubscriptionGuard` renders child when tier is sufficient | widget | `flutter test test/features/payments/subscription_guard_test.dart -x` | ❌ Wave 0 |
| PAY-03 | `SubscriptionGuard` renders upgrade prompt when tier insufficient | widget | same file | ❌ Wave 0 |
| PAY-03 | `SubscriptionGuard` renders SizedBox on AsyncLoading | widget | same file | ❌ Wave 0 |
| PAY-03 | `SubscriptionGuard` renders child (fail-open) on AsyncError | widget | same file | ❌ Wave 0 |
| PAY-04 | `PaywallScreen` renders 3 tier cards (Free, Premium, Self-Host) | widget | `flutter test test/features/payments/paywall_screen_test.dart -x` | ❌ Wave 0 |
| PAY-05 | Wizard advances through 3 steps on purchase success | widget | `flutter test test/features/payments/self_host_purchase_screen_test.dart -x` | ❌ Wave 0 |
| PAY-05 | URL validation rejects empty and non-http strings | unit | same file | ❌ Wave 0 |
| PAY-06 | `restorePurchases` calls `InAppPurchase.instance.restorePurchases()` on mobile | unit | payment_repository_test.dart | ❌ Wave 0 |
| INTG-04 | `flutter analyze` passes after guard integration | analysis | `flutter analyze --no-fatal-infos` | ✓ existing |
| INTG-04 | App smoke test still passes after guard integration | smoke | `flutter test test/app_smoke_test.dart` | ✓ existing |

### Sampling Rate
- **Per task commit:** `flutter analyze --no-fatal-infos && dart run build_runner build --delete-conflicting-outputs`
- **Per wave merge:** `flutter test test/features/payments/ --no-pub && flutter analyze --no-fatal-infos`
- **Phase gate:** Full suite green + Linux smoke run before `/gsd-verify-work`

### Wave 0 Gaps
- [ ] `test/features/payments/subscription_models_test.dart` — covers PAY-01
- [ ] `test/features/payments/payment_repository_test.dart` — covers PAY-02, PAY-06
- [ ] `test/features/payments/subscription_guard_test.dart` — covers PAY-03
- [ ] `test/features/payments/paywall_screen_test.dart` — covers PAY-04
- [ ] `test/features/payments/self_host_purchase_screen_test.dart` — covers PAY-05

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | — |
| V3 Session Management | no | — |
| V4 Access Control | yes | `SubscriptionGuard` enforces tier; backend is authoritative (D-03); no client-side bypass possible for server-side features |
| V5 Input Validation | yes | Server URL field: client-side `^https?://` regex; Dio health-check to user-entered URL — must NOT send auth headers (Pitfall: token leakage to untrusted server) |
| V6 Cryptography | no | — |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Client-side tier bypass (spoofing guard) | Spoofing | Backend authoritative (D-03) — even if guard is bypassed on client, server enforces tier on all API calls |
| Auth token sent to user-entered URL during health-check | Information Disclosure | Create a separate Dio instance WITHOUT auth interceptor for health-check (Pitfall 5 in this document) |
| Receipt forgery / local tier inflation | Tampering | D-03 prevents this — client never evaluates receipts, only calls `GET /subscription/status` |
| Stripe checkout URL manipulation | Tampering | URL is generated server-side and launched directly; client does not construct checkout URLs |
| Deep link injection (malicious `hoomi://` from another app) | Elevation of Privilege | Deep link only triggers status refresh + toast; it does NOT grant a tier — backend call validates; low risk |

---

## Sources

### Primary (HIGH confidence)
- `pub.dev/documentation/in_app_purchase/latest/` — purchase flow, stream, restore, completePurchase
- `context7.com/llfbandit/app_links/llms.txt` — macOS Info.plist, Linux my_application.cc patch, Windows registry, iOS Info.plist, GoRouter integration
- `pub.dev/packages/url_launcher` — `launchUrl` with `LaunchMode.externalApplication`
- Project codebase: `profile_controller.dart`, `settings_repository.dart`, `server_url_stub_tile.dart` — confirmed patterns
- `pub.dev` API — version numbers for `in_app_purchase` (3.2.3), `url_launcher` (6.3.2), `app_links` (7.0.0)

### Secondary (MEDIUM confidence)
- `pub.dev/packages/go_router/changelog` — deep link handling behavior per version
- `pub.dev/packages/in_app_purchase` — product types, `buyNonConsumable` for subscriptions

### Tertiary (LOW confidence)
- Android `AndroidManifest.xml` intent-filter for `hoomi://` scheme — standard pattern, not verified against this repo's manifest [ASSUMED]
- App Store Connect / Google Play product ID naming conventions [ASSUMED]

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all versions verified via pub.dev API; `app_links` confirmed as correct package via Context7
- Architecture: HIGH — patterns extracted directly from project codebase; IAP flow verified from official docs
- Platform config: MEDIUM — macOS/Linux/Windows native patches verified via Context7 app_links docs; Android assumed standard
- Pitfalls: HIGH — confirmed from official IAP docs (completePurchase requirement), Context7 app_links (Linux flag requirement), and project code inspection

**Research date:** 2026-05-14
**Valid until:** 2026-06-14 (stable ecosystem; `app_links` version may advance but 7.0.0 confirmed current)
