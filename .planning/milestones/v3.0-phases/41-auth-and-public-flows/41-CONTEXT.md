# Phase 41: Auth & Public Flows - Context

**Gathered:** 2026-05-20
**Status:** Ready for planning

<domain>
## Phase Boundary

Bring all authentication and public-facing screens to web frontend parity: field-level validation messages on all auth forms, complete registration with confirm-password and terms checkbox, blocked-account screen with server-driven pending/denied states, and subscribe/paywall UX with purchase processing feedback.

</domain>

<decisions>
## Implementation Decisions

### AUTH-01: Validation Error Messages (Login, Register, ForgotPassword, 2FA)
- **D-01:** Add new l10n keys for auth-specific validation errors — do NOT reuse field labels as error text (current bug: validators return `l10n.email` = "Email" as error message). Follow existing pattern (`requiredCurrentPasswordError`, `passwordMismatchError`).
- **D-02:** New keys needed: `loginEmailRequired`, `loginEmailInvalid`, `loginPasswordRequired`, `registerNameRequired`, `registerEmailRequired`, `registerEmailInvalid`, `registerPasswordRequired`, `registerConfirmPasswordRequired`, `registerPasswordMismatch`, `registerTermsRequired`, `forgotPasswordEmailRequired`, `forgotPasswordEmailInvalid`, `twoFactorCodeRequired`.
- **D-03:** 2FA screen: add empty-code guard before `_submit()` call — currently submits empty string with no local validation.

### AUTH-02: Registration Form Completeness
- **D-04:** Add confirm-password TextFormField after password field. Client-side only — `RegisterRequest` model unchanged (server doesn't receive confirm-password).
- **D-05:** Cross-field validator: compare `_confirmPasswordController.text` to `_passwordController.text`, return `l10n.registerPasswordMismatch` if mismatch.
- **D-06:** Add terms-acceptance `CheckboxListTile` at bottom of form (above submit button). Must be checked to submit — validator returns `l10n.registerTermsRequired` if unchecked. Include a `GestureDetector`/`TextSpan` tapping `termsOfServiceLabel` that opens Terms of Service URL via `url_launcher`.

### AUTH-03: Blocked Screen — Server-Driven States
- **D-07:** Add `GET /api/v1/users/self/unblock-request` to `AuthRepository` (new method `fetchUnblockRequest`). Returns `UnblockRequest?` (null = no request submitted). Model fields: `status` (pending/denied), `reason` (denial reason string).
- **D-08:** `BlockedScreen` loads request status on `initState` via new method. Show 3 states:
  1. **No request** → show form (current behavior)
  2. **Pending** → show "Request submitted — awaiting review" info card (no form)
  3. **Denied with reason** → show denial reason + option to submit a new request
- **D-09:** Add new l10n keys: `blockedPendingTitle`, `blockedPendingBody`, `blockedDeniedTitle`, `blockedDeniedBody` (with `{reason}` placeholder).
- **D-10:** Add `UnblockRequest` Freezed model with `status` (enum: pending/denied) and `reason` (nullable String) to `auth_models.dart`.

### AUTH-04: Subscribe / Paywall Flow
- **D-11:** `PaywallScreen` at `/subscriptions` already satisfies pricing-tier display (free/premium/selfhost) and IAP checkout. No new screen needed.
- **D-12:** Add `_isPurchasing` bool state to `_PaywallScreenState`. After `_purchasePremium()` call succeeds (no exception), set `_isPurchasing = true` and show a loading overlay/banner ("Activating your subscription…") until `subscriptionStatusNotifierProvider` tier changes from free → premium. Then clear `_isPurchasing`.
- **D-13:** The `_isPurchasing` overlay is a simple full-width `LinearProgressIndicator` + status text below the tier cards — not a modal. Clears automatically when `ref.watch(subscriptionStatusNotifierProvider)` resolves to premium.

### Claude's Discretion
- Exact border radius, spacing values: match `auth_form_shell.dart` existing field decoration patterns.
- Terms of Service URL: use `url_launcher` with `launchUrl(uri, mode: LaunchMode.externalApplication)` — standard pattern used in login screen OIDC buttons.
- `UnblockRequest` fetch error: silently treat as no-request (show form). Don't block the user from submitting if status check fails.
- Password strength validation: NOT required by AUTH-01 (web only validates required + mismatch). Do not add.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Auth Screens (modify)
- `lib/features/auth/ui/login_screen.dart` — add proper validation messages to email + password fields
- `lib/features/auth/ui/register_screen.dart` — add confirm-password field, terms checkbox
- `lib/features/auth/ui/forgot_password_screen.dart` — fix email validator error message
- `lib/features/auth/ui/two_factor_screen.dart` — add empty-code guard before submit
- `lib/features/auth/ui/blocked_screen.dart` — add server-state loading, pending/denied views

### Data Layer (modify/extend)
- `lib/features/auth/data/auth_repository.dart` — add `fetchUnblockRequest()` method
- `lib/features/auth/models/auth_models.dart` — add `UnblockRequest` Freezed model + `UnblockStatus` enum

### Subscription (modify)
- `lib/features/payments/ui/screens/paywall_screen.dart` — add `_isPurchasing` loading state
- `lib/features/payments/data/payment_repository.dart` — reference for IAP flow + `handlePurchaseUpdate`

### Localizations (extend)
- `lib/l10n/app_en.arb` — add all new validation error keys listed in D-02 + D-09

### Routing (reference only)
- `lib/core/routing/app_router.dart` — routes already wired: `/blocked`, `/subscriptions` — no changes needed

### Design System (reference)
- `lib/core/theme/hoomi_colors.dart` — token source (colors.danger for error states)
- `lib/features/auth/ui/auth_form_shell.dart` — layout shell used by all auth screens

</canonical_refs>

<code_context>
## Existing Code Insights

### Auth Form Pattern
All auth screens use `AuthFormShell(title, subtitle, child: Form(...))`. Field decoration defined locally in each screen as `_fieldDecoration(HoomiColors)`. Error states use `AuthErrorBanner` for backend errors, inline `TextFormField` validator text for field-level.

### Validation Bug (current)
```dart
// WRONG — returns field label as error message
validator: (value) => (value == null || value.trim().isEmpty) ? l10n.email : null,
// CORRECT — should be:
validator: (value) => (value == null || value.trim().isEmpty) ? l10n.loginEmailRequired : null,
```

### Register Form (current fields): name, email, password (with toggle), group token (optional)
### Register Form (after Phase 41): name, email, password, confirm-password, group token (optional), terms checkbox

### BlockedScreen: currently uses local `_submitted` bool. After Phase 41: loads `UnblockRequest?` from API on init, drives 3-state UI.

### PaywallScreen: `_purchasePremium()` → `repository.purchasePremium(product)` → `handlePurchaseUpdate` calls `notifier.refresh()`. `subscriptionStatusNotifierProvider` is already watched in build — tier change triggers rebuild automatically.

### Freezed Pattern (for UnblockRequest model)
Follow `auth_models.dart` existing pattern:
```dart
@freezed
class UnblockRequest with _$UnblockRequest {
  const factory UnblockRequest({
    required UnblockStatus status,
    String? reason,
  }) = _UnblockRequest;
  factory UnblockRequest.fromJson(Map<String, dynamic> json) => ...;
}
enum UnblockStatus { pending, denied }
```
Run `flutter pub run build_runner build --delete-conflicting-outputs` after adding model.

</code_context>

<specifics>
## Specific Ideas

- Terms of Service link style: match the existing `RichText`/`TapGestureRecognizer` pattern used in the login screen for the server URL inline link.
- `_isPurchasing` overlay: `LinearProgressIndicator` at top of PaywallScreen body (below app bar) + `Text(l10n.payActivating)` centered — same pattern as other loading states in the app.
- `blockedDeniedBody` l10n key with `{reason}` placeholder: use the existing ICU message pattern already in `app_en.arb` (e.g., `maintenanceDeleteConfirmBody = '{name} will be permanently removed.'`).

</specifics>
