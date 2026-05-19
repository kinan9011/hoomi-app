# Section 1: Auth and Onboarding

Audited against: `UI_FUNCTIONALITY_DESIGN_HANDOFF.md` lines 84-153
Flutter app: `/home/kinan/Other/Develope/hoomi_app/`

## Route Audit

| # | Handoff Item | Handoff Ref | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| R1 | `/` landing page | L86-98 | N/A | MISSING | Minor | Low-priority; Flutter app uses `/login` as entry. Landing page is web-only concept. |
| R2 | `/login` | L100-108 | `lib/core/routing/app_router.dart:143` | EXISTS | - | - |
| R3 | `/forgot-password` | L110-111 | `lib/core/routing/app_router.dart:158` | EXISTS | - | - |
| R4 | `/2fa` (handoff) -> `/verify-2fa` (Flutter) | L114-122 | `lib/core/routing/app_router.dart:154` | EXISTS | - | - |
| R5 | `/blocked` | L124-132 | `lib/core/routing/app_router.dart:163` | EXISTS | - | - |
| R6 | `/subscribe` (handoff) -> `/subscriptions` (Flutter) | L134-141 | `lib/core/routing/app_router.dart:253` | EXISTS | - | - |
| R7 | `/subscribe/success` | L143-145 | N/A | MISSING | Major | Add `/subscriptions/success` route with polling screen that refreshes subscription state and redirects to dashboard after activation. |
| R8 | `/no-collections` | L147-152 | N/A | MISSING | Major | Add `/no-collections` route with screen offering create-collection and join-by-invitation actions. |

## Feature Audit

| # | Route | Feature | Flutter File:Line | Status | Severity | Fix |
|---|---|---|---|---|---|---|
| F1 | `/login` | Email field | `lib/features/auth/ui/login_screen.dart:35` (`_emailController`) | EXISTS | - | - |
| F2 | `/login` | Password field | `lib/features/auth/ui/login_screen.dart:36` (`_passwordController`) | EXISTS | - | - |
| F3 | `/login` | Demo handling | N/A | MISSING | Minor | Add demo credential auto-fill if server status indicates demo mode. |
| F4 | `/login` | OIDC provider buttons | `lib/features/auth/ui/login_screen.dart:42` (`_oidcProviders`) | EXISTS | - | - |
| F5 | `/login` | Registration mode toggle / Create account link | `lib/features/auth/ui/login_screen.dart:226` (`onCreateAccount`) | EXISTS | - | - |
| F6 | `/login` | Blocked user redirect | `lib/core/routing/app_router.dart:93` (redirect to `/blocked` on `AuthStatus.blocked`) | EXISTS | - | - |
| F7 | `/login` | 2FA redirect | `lib/core/routing/app_router.dart:88` (redirect to `/verify-2fa` on `twoFactorRequired`) | EXISTS | - | - |
| F8 | `/login` | Footer links (branding/login page links) | N/A | MISSING | Minor | Add configurable footer links from branding settings below login form. |
| F9 | `/register` | Name field | `lib/features/auth/ui/register_screen.dart:22` (`_nameController`) | EXISTS | - | - |
| F10 | `/register` | Email field | `lib/features/auth/ui/register_screen.dart:23` (`_emailController`) | EXISTS | - | - |
| F11 | `/register` | Password field | `lib/features/auth/ui/register_screen.dart:24` (`_passwordController`) | EXISTS | - | - |
| F12 | `/register` | Group/invitation token | `lib/features/auth/ui/register_screen.dart:25` (`_groupTokenController`) | EXISTS | - | - |
| F13 | `/forgot-password` | Email field | `lib/features/auth/ui/forgot_password_screen.dart:24` (`_emailController`) | EXISTS | - | - |
| F14 | `/forgot-password` | Submit action | `lib/features/auth/ui/forgot_password_screen.dart:33` (`_submit()`) | EXISTS | - | - |
| F15 | `/2fa` | TOTP code input | `lib/features/auth/ui/two_factor_screen.dart:19` (`_totpController`) | EXISTS | - | - |
| F16 | `/2fa` | Recovery code input | `lib/features/auth/ui/two_factor_screen.dart:20` (`_recoveryController`) | EXISTS | - | - |
| F17 | `/2fa` | Tab toggle (TOTP / Recovery) | `lib/features/auth/ui/two_factor_screen.dart:55-63` (SegmentedButton) | EXISTS | - | - |
| F18 | `/2fa` | Verify button | `lib/features/auth/ui/two_factor_screen.dart:89` (`verifyLoginCode`) | EXISTS | - | - |
| F19 | `/2fa` | Back to login link | N/A | MISSING | Minor | Add a back-to-login TextButton that navigates to `/login` and clears 2FA state. |
| F20 | `/blocked` | Blocked status display | `lib/features/auth/ui/blocked_screen.dart:125` (`blockedHeading` + `blockedBody`) | EXISTS | - | - |
| F21 | `/blocked` | Unblock request form (message field) | `lib/features/auth/ui/blocked_screen.dart:94` (`_reasonController`) | EXISTS | - | - |
| F22 | `/blocked` | Submit unblock request | `lib/features/auth/ui/blocked_screen.dart:44` (`submitUnblockRequest`) | EXISTS | - | - |
| F23 | `/blocked` | Denial reason display | N/A | MISSING | Major | Show previous denial reason when user's last request was denied; fetch from unblock request status endpoint. |
| F24 | `/blocked` | Pending status display | N/A | MISSING | Major | Show "request under review" state when an unblock request is pending; conditionally hide form. |
| F25 | `/blocked` | Sign out action | N/A | MISSING | Major | Add sign-out button that calls `authController.signOut()` and redirects to `/login`. |
| F26 | `/subscribe` | Pricing grid (tier cards) | `lib/features/payments/ui/screens/paywall_screen.dart:146-189` (free, premium, selfHost TierCards) | EXISTS | - | - |
| F27 | `/subscribe` | Free tier self-selection | `lib/features/payments/ui/screens/paywall_screen.dart:146-151` (free TierCard with CTA) | EXISTS | - | - |
| F28 | `/subscribe` | Stripe checkout | `lib/features/payments/ui/screens/paywall_screen.dart:212` (`openStripeCheckout('premium')`) | EXISTS | - | - |
| F29 | `/subscribe` | Restricted-state messaging | N/A | MISSING | Minor | Show message when no user-selectable tier/payment path available (e.g., all tiers admin-only). |
| F30 | `/subscribe/success` | Poll/refresh subscription state | N/A | MISSING | Major | Implement polling screen that checks subscription activation and redirects. |
| F31 | `/subscribe/success` | Redirect after activation | N/A | MISSING | Major | Auto-redirect to `/dashboard` once subscription becomes active. |
| F32 | `/no-collections` | Create collection action | N/A | MISSING | Major | Create screen with "Create Collection" button wired to collection creation API. |
| F33 | `/no-collections` | Join collection by invitation | N/A | MISSING | Major | Add "Join Collection" action accepting invitation code/link. |

## Platform Adaptations

| # | Handoff Item | Adaptation | Notes |
|---|---|---|---|
| PA1 | `/2fa` route path | Flutter uses `/verify-2fa` instead of `/2fa` | Functionally equivalent; path naming convention difference. |
| PA2 | `/subscribe` route path | Flutter uses `/subscriptions` instead of `/subscribe` | Functionally equivalent; path naming convention difference. |
| PA3 | Login/Register mode toggle | Flutter uses separate `/login` and `/register` routes instead of mode toggle on single page | Navigation between them via `onCreateAccount`/`onSignIn` callbacks. Functionally equivalent. |
| PA4 | `/` landing page | Flutter app does not render a landing page; uses `/login` as unauthenticated entry point | Mobile/desktop app pattern — landing pages are web-only. Marked low-priority per CONTEXT.md. |
| PA5 | 2FA tab UI | Flutter uses `SegmentedButton` instead of card tabs | Functionally equivalent toggle between TOTP and recovery code inputs. |

## Coverage

- Checked: 33 items
- Exists: 21
- Partial: 0
- Missing: 12
- Coverage: 21/33 (64%)

### Gap Summary by Severity

| Severity | Count | Items |
|---|---|---|
| Critical | 0 | - |
| Major | 8 | F23, F24, F25, F30, F31, F32, F33, R7, R8 |
| Minor | 4 | F3, F8, F19, F29, R1 |

**Note:** No critical gaps. The two missing routes (R7 `/subscribe/success`, R8 `/no-collections`) and their associated features (F30-F33) account for the bulk of major gaps. The blocked screen (F23-F25) is partially implemented — form exists but lacks denial/pending state handling and sign-out.
