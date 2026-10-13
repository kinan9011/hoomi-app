# Queue 02 — Payments module audit (`lib/features/payments`)

Date: 2026-10-12/13 · Prompt: `docs/prompts/02-payments.md` · Nothing is committed (the working tree also holds earlier audits' changes)

## Context that shapes everything below

`Env.paymentsEnabled` is a compile-time `false`. In shipped builds every user counts as fully unlocked: `hasAccess()` always returns true, and the status notifier returns `free()` without calling the network. The paywall (`/billing`) and the self-host wizard can still be opened from Settings › Subscription › Upgrade, the dashboard's locked stats and the notification payload. The backend contract can't support turning payments on yet (handoff PAY1–PAY3). This audit made the client correct and testable so it is ready when the backend is.

## Bugs found and fixed

| # | Bug | Fix |
|---|-----|-----|
| 1 | **"Activating your subscription…" never cleared** after a cancelled or failed store purchase. It only cleared when the tier became `premium`, so cancel, error or a Self-Host owner left it spinning forever. | The repository now publishes store verdicts on `purchaseUpdates` (after refreshing the tier; `pending` is filtered out). The paywall listens: cancel/error/purchased clear the banner, and an error shows the purchase error. |
| 2 | **Self-host wizard moved past "Purchase" as soon as the store sheet opened.** `buyNonConsumable` returning only means the sheet appeared. A cancelled purchase still went to step 2. | `SelfHostPurchaseController.purchase()` waits for this product's store verdict. Cancel stays on step 0 with no error; an error shows one. Stripe (desktop/web) still moves on once checkout has opened. |
| 3 | **No loading state or double-tap guard** on the wizard purchase button (`isLoading` was never set). | `purchase()` sets `isLoading` and ignores re-entry. |
| 4 | **The wizard's server URL only took effect after a restart.** It wrote the preference directly and skipped `ServerConfigController`, so `currentBaseUrl`/Dio kept the old server. | `finishAndSave` goes through `serverConfigController.saveServerUrl` (validated, normalized, applied immediately). |
| 5 | **The health check probed `GET {url}`.** Any website returning 200 "passed" as a Hoomi server. | It probes `{normalized url}/api/v1/status`. A trailing slash is tolerated. |
| 6 | **Weak URL validation.** `https://` alone passed (it only checked the prefix). | Uses core `validateServerUrl` (scheme, host, no query or fragment), the same rules as the Settings server-URL field. |
| 7 | **`_firstProduct` bought the first product returned**, not the one requested. | `startPurchase` picks the product whose id matches and throws if it is missing. The duplicated purchase and platform logic from both screens moved into `PaymentRepository.startPurchase`. |
| 8 | **`dart:io` `Platform` in the screens and repository** crashes on web and can't be tested. | `usesStorePurchases` uses `defaultTargetPlatform`/`kIsWeb`. Stripe is used wherever there's no store, including web. |
| 9 | **"Restore Purchases" on desktop** called the `in_app_purchase` plugin, which doesn't exist there, so it always failed. "Restored" was also shown even when the refresh failed. | Restore is a no-op on platforms without a store; the plan is still refreshed. The snackbar reflects whether the refresh succeeded. |
| 10 | **`SubscriptionGuard` overlay (loading or error) let taps through to the locked child.** An `InkWell` with a null `onTap` doesn't absorb taps, which defeats the "fail-closed" intent. | The child is wrapped in `IgnorePointer` + `ExcludeSemantics` whenever it is overlaid. |
| 11 | **Hard-coded English in `SubscriptionGuard`** ("Upgrade your plan…", "Unable to verify access for …") and in `WizardStepIndicator` ("Step x of y"). | New ARB keys in EN/DE/AR. |
| 12 | **The guard's inline error overflowed** (found by the new AR @2x test). The `Row` was min-size with an `Expanded` child, and no retry existed. | Message row plus a Retry button underneath that calls `refresh()`. |
| 13 | **Refreshing the tier flashed the paywall to a spinner** and briefly locked premium modules for the router and drawer, which read `valueOrNull`. | `load()` keeps the previous value through loading and error (`copyWithPrevious`). |
| 14 | **The tier wasn't tied to the signed-in user.** The provider is app-lifetime, so after switching account the old tier stayed until restart. | When payments are enabled, it listens to `authControllerProvider` user id changes and reloads. A const-false guard keeps the auth controller out of today's builds and tests. |
| 15 | **Paywall loading and error states had no AppBar**, leaving the user stuck on a standalone route. | One `Scaffold` + `AppBar` across all states. |
| 16 | `withOpacity` deprecations and 3 `sort_child_properties_last` infos in the guard. | Fixed. |

## UI/UX and user journey

- **Paywall:** content is capped at 1080 px wide on desktop. Cards are equal height in the 3-column layout. The free card no longer shows a disabled "Get Started" button: plans you can't switch to have no button. A Self-Host owner sees no "Get Premium". All CTAs are disabled while a purchase is starting. Desktop checkout shows "Checkout opened in your browser…" instead of a spinner that never ends. The restore button has an icon and an inline spinner. The title is a semantic header and the logo is excluded from semantics.
- **Tier card:** the header is a `Wrap` instead of a `Row`, so the tier name and the "Recommended" chip never squeeze each other (no one-letter-per-line). The price uses `headlineMedium` sized for the card, not the screen (`displaySmall` was used at ≥900 px, where three cards are each narrow). Buttons have a minimum height of 48 instead of a fixed 44, so long German labels or 2× text wrap instead of clipping.
- **Feature rows:** merged semantics ("Premium modules, Not included"). Excluded features are dimmed but readable: `inkSoft` instead of `hairline` for the icon.
- **Self-host wizard:** the step indicator shows a visible localized "Step 1 of 3" with a progress pill. Step 1 explains what the license is. Each step scrolls, so the keyboard and large text don't overflow it, and is capped at 560 px wide. The URL field is LTR in Arabic, shows an example hint, has no autocorrect, submits on Enter, and validates on interaction instead of on every keystroke. Step 3 shows the URL being checked, and the success or failure message is announced as a live region. Finish only pops when it can pop.
- **Purchase button:** spinner contrast fixed (`onPrimary` was invisible on the grey disabled background) and the spinner carries the button label for screen readers.

## Localization, RTL and themes

- **German had only 2 of 54 `pay*` keys** (the rest fell back to English). All 54 are now translated, plus the 6 new keys.
- **New keys (EN/DE/AR):** `payWizardStepOf`, `payWizardStep1Body`, `payGuardUpgradeBody`, `payGuardVerifyError`, `payGuardVerifyErrorGeneric`, `payCheckoutOpened`. `payWizardStep2ErrorFormat` was reworded for the stricter validation.
- `lib/l10n/app_localizations*.dart` were regenerated with `flutter gen-l10n`. No `@freezed` or `@riverpod` inputs changed, so `build_runner` wasn't needed.
- RTL is covered by the AR @2x matrix tests. Dark theme is covered by a paywall test. All colours come from `HoomiColors` or `ColorScheme`.

## Tests and results

Every payments test was previously a `skip: 'Wave 0 stub'`. They now contain real tests, plus a shared `payments_fakes.dart`:

| File | Covers |
|------|--------|
| `payment_repository_test.dart` | purchase-update fan-out (pending filtered, refresh only on purchased), product picked by id, missing product throws, restore only on store platforms, health probe against a real loopback `HttpServer` (`/api/v1/status` 200 → healthy; non-Hoomi and unreachable → not) |
| `self_host_purchase_controller_test.dart` | store purchased/cancelled/error, other products' events ignored, busy re-entry ignored, desktop advance, start error, URL normalization, unreachable → back, `finishAndSave` updates the live `ServerConfigController` |
| `paywall_screen_test.dart` | free and premium CTAs, loading and error AppBar, Retry, restore, Activating banner cleared by cancel and by error, desktop checkout message, width × locale matrix (320–1024 × EN, AR@2x, DE@1.3), tier name not letter-stacked at 840 px in DE, dark theme |
| `self_host_purchase_screen_test.dart` | step 1 copy, desktop CTA, empty and malformed URL errors, valid URL → check → Finish → saved, failed check → Retry and Go Back, width × EN/AR@2x matrix |
| `subscription_guard_test.dart` | sufficient tier renders the child; free tier follows `Env.paymentsEnabled`; error fails closed with a localized message and Retry; Arabic text; overlay loading and error block taps |
| `subscription_models_test.dart` | JSON round-trip, `free()`, Self-Host passes the Premium gate |

Commands and results:

- `flutter test -j 2 test/features/payments` → **43 passed, 0 failed, 0 skipped**.
- `flutter test -j 2 test/routing test/core/routing` → **116 passed**.
- `flutter test -j 2 test/a11y/dashboard_root_matrix_test.dart test/features/dashboard test/core/routing/module_drawer_test.dart test/a11y/more_menu_root_matrix_test.dart test/a11y/settings_root_matrix_test.dart test/features/profile test/features/settings` → 352 passed, 16 skipped, 2 failed. Both failures are in `test/features/settings/sync_diagnostics_screen_test.dart` (per-row retry / retry-all). That file and its subject are offline-outbox code and import nothing from payments, so I left them alone.
- `flutter analyze` (whole project) → **0 errors, 0 warnings**. 218 infos, all pre-existing in `tool/`, `test_catalog.dart` and similar; none in `lib/features/payments` or `lib/l10n`. `flutter analyze lib/features/payments` → no issues.

Not verified: real App Store or Play purchases, real Stripe checkout, and the `hoomi://subscription/confirm` deep link on a device. All of these need store sandbox accounts and the backend work in PAY1–PAY3.

## Remaining issues and limitations

- **Payments can't be switched on yet.** The status endpoint is missing, the checkout body doesn't match, and there's no receipt verification (PAY1–PAY3).
- **Prices are hard-coded in the ARB files** (`$4.99 / month`, `$149 one-time`). When the store is live they should come from `ProductDetails.price` so they show the local currency. I didn't build this because the store isn't wired.
- Server-side `/subscription/tiers` (admin-defined) and the app's fixed three tiers are separate models. PAY1 asks for a mapping.
- `lib/app.dart` keeps its own `_tierLabel` copy. I left it alone because that file is outside this module; `tierLabel()` in `tier_badge.dart` can replace it.
- In the drawer, `SubscriptionGuard` (`module_drawer.dart`) still swaps a locked tile for a full upgrade card (not this module's file). It only matters once payments are on.
- `SubscriptionGuard`'s non-overlay loading state is a centred spinner. That's fine in today's call sites (a dashboard section and a settings tile).

## Backend handoff

New section **"Payments module gaps"** in `.planning/BACKEND-HANDOFF-realtime.md` (PAY1–PAY4):

- **PAY1:** `GET /v1/subscription/status` is missing. The app needs a free/premium/selfHost mapping, and `users/self/subscription` returns 404 when the user has no subscription.
- **PAY2:** checkout expects `{tierId, successUrl, cancelUrl}`; the app sends `{tier}`, which gets a 404.
- **PAY3:** there's no store-receipt verification route (App Store / Play), so a store purchase can never change the server tier.
- **PAY4 (info):** the wizard now probes `/api/v1/status`, so it must stay unauthenticated and outside the subscription gate.
