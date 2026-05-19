# Phase 9: Payments and Subscriptions - Context

**Gathered:** 2026-05-14
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 9 delivers the full subscription and payments stack: subscription models (3 tiers: Free, Premium, Self-Host), a payment repository with platform-split purchase flows (IAP on mobile, Stripe on desktop), a SubscriptionGuard widget that hard-blocks gated features, a paywall comparison screen, a 3-step self-hosting purchase wizard, and restore purchases. Backend status fetch wires the subscription state into Riverpod. INTG-04 integration applies the guard to 3 locations in Phase 8 screens.

Phase 9 does NOT implement: backend subscription management, web platform payments, lending workflows, real-time sync, or any new item/dashboard features.

</domain>

<decisions>
## Implementation Decisions

### Subscription Tier Structure
- **D-01:** 3 tiers — **Free**, **Premium** (cloud-hosted), **Self-Host**. No 2-tier variant.
- **D-02:** Tier limits and feature gates are **server-defined**. The client does not hardcode any item caps or feature lock lists — it reads the tier/status from the backend and renders accordingly.
- **D-03:** Subscription status is fetched from a **backend endpoint** (e.g., `GET /subscription/status`). Receipt verification is not the source of truth; backend is authoritative.
- **D-04:** Subscription status is cached **in-memory only** — no SharedPreferences persistence. Fresh fetch on every app start. If offline, status is unknown (default to Free behavior until fetch succeeds).

### SubscriptionGuard Behavior
- **D-05:** SubscriptionGuard renders a **hard block** — it replaces the gated content entirely with an upgrade prompt. No blur overlay, no partial reveal, no redirect.
- **D-06:** The upgrade prompt contains: **lock icon + feature name + "Upgrade" button** that navigates to the paywall screen. No inline tier table.
- **D-07:** SubscriptionGuard is applied to **exactly 3 locations** (INTG-04 scope): server URL settings field, module drawer entries, and the profile subscription status display. No other integration in this phase.
- **D-08:** Gate tiers per location:
  - Server URL settings field → **Self-Host tier required** (blocks if not Self-Host)
  - Module drawer entries → **Premium tier required** (blocks if Free)
  - Profile subscription status → **display only** (shows current tier badge, no guard blocking)

### Desktop Stripe Checkout
- **D-09:** Stripe checkout opens in the **system browser via `url_launcher`** on desktop (Linux/Windows/macOS). No in-app WebView.
- **D-10:** Purchase confirmation uses **deep link return** — Stripe's `success_url` points to the app's URL scheme. The app intercepts the deep link and refreshes subscription state. Deep link URL scheme must be configured for all 3 desktop platforms.
- **D-11:** On deep link return: call the backend subscription status endpoint, update in-memory state, show a **success toast**. No separate "Purchase Complete" screen.
- **D-12:** **Platform split is strict** — mobile (iOS/Android) uses `in_app_purchase` only; desktop uses Stripe only. No cross-platform fallback.

### Self-Host Purchase Model
- **D-13:** Self-Host tier uses the **same platform split as Premium**: IAP on mobile, Stripe on desktop.
- **D-14:** Self-Host is a **one-time purchase** (non-recurring). No expiry, no renewal reminders.
- **D-15:** Health-check after purchase: verify the entered server URL is **reachable** (HTTP ping). App does not attempt auth handshake — just connectivity validation before persisting the URL.
- **D-16:** Self-hosting purchase has a **dedicated `SelfHostPurchaseScreen`** with a 3-step wizard:
  1. Purchase (IAP or Stripe, platform-dependent)
  2. Enter server URL
  3. Health-check validation → unlock server URL field on success

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Roadmap and Requirements
- `.planning/ROADMAP.md` §Phase 9 — Goals, plan list (9.1–9.6), and "can run with" dependencies
- `.planning/REQUIREMENTS.md` §Payments and Subscriptions — PAY-01 to PAY-06 (full requirement text)
- `.planning/REQUIREMENTS.md` §Cross-Phase Integration — INTG-04 (3 SubscriptionGuard integration targets)

### Prior Phase Context
- `.planning/phases/08-settings-and-profile/08-CONTEXT.md` — Server URL field already implemented but gated (Phase 8 decisions); Self-Host purchase unlocks it (D-16)

### Current Code
- `pubspec.yaml` — `in_app_purchase: ^3.2.0` already present; check for `url_launcher` and add if missing
- `lib/core/routing/app_router.dart` — `/subscriptions` route exists as placeholder (line ~165); replace with real `PaywallScreen`; add self-host purchase route; add deep link return route
- `lib/core/routing/navigation_destinations.dart` — drawer entries to gate with `SubscriptionGuard` (Premium tier)
- `lib/l10n/app_localizations_en.dart` — `subscriptionsModule` and `purchaseSection` strings exist; add more as needed

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `in_app_purchase: ^3.2.0`: already in pubspec — no dependency addition needed for mobile IAP
- `/subscriptions` placeholder route at `AppRoutes.subscriptions`: replace with `PaywallScreen`
- `subscriptionsModule` and `purchaseSection` l10n strings: reuse as starting strings; extend for paywall, guard, self-host flow
- GoRouter with deep link support (established in Phase 3): register the app URL scheme for Stripe return handling
- Phase 8 `SettingsScreen` with server URL field: the field exists and is visually present — Phase 9 adds the `SubscriptionGuard` wrapper

### Established Patterns
- Feature-first architecture: create `lib/features/payments/` with `models/`, `data/`, `ui/` subdirectories
- Hand-crafted Dio repository: `PaymentRepository` follows same pattern as `SettingsRepository`, `ItemRepository`, etc.
- `@freezed` + `@JsonSerializable` for subscription models (matches all other domain models)
- Riverpod codegen providers (`@riverpod`) for `subscriptionStatusProvider` and purchase controllers
- `SubscriptionGuard` as a widget wrapper (not a route guard) — accepts a `requiredTier` parameter and a `child` widget; renders either the child or the upgrade prompt

### Integration Points
- `lib/core/routing/app_router.dart` — replace subscriptions placeholder; add `/self-host-purchase` route; register deep link handler for Stripe return
- `lib/features/settings/ui/settings_screen.dart` — wrap server URL field with `SubscriptionGuard(requiredTier: SubscriptionTier.selfHost)`
- `lib/core/routing/navigation_destinations.dart` — wrap premium drawer entries with `SubscriptionGuard(requiredTier: SubscriptionTier.premium)`
- Profile screen subscription status area — add tier badge display (read-only, no guard)

</code_context>

<specifics>
## Specific Ideas

- `SelfHostPurchaseScreen` is a **wizard with 3 discrete steps** (not a single form): Step 1 = purchase action, Step 2 = URL input, Step 3 = health-check progress + result. Each step is its own visual state within the screen.
- `SubscriptionGuard` widget signature: `SubscriptionGuard({ required SubscriptionTier requiredTier, required Widget child, String? featureName })` — `featureName` is shown in the upgrade prompt copy.
- Desktop deep link: configure `hoomi://` URL scheme on Linux/Windows/macOS; Stripe `success_url = hoomi://subscription/confirm`.
- No inline payment on mobile for Self-Host — same IAP product list, just a different product ID for the one-time Self-Host purchase vs the Premium subscription.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 9-Payments and Subscriptions*
*Context gathered: 2026-05-14*
