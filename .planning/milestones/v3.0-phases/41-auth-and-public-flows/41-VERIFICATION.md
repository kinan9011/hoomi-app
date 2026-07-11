---
phase: 41-auth-and-public-flows
verified: 2026-05-20T12:00:00Z
status: gaps_found
score: 4/8 must-haves verified
gaps:
  - truth: "Login form shows field-level validation error messages (not field labels)"
    status: failed
    reason: "login_screen.dart lines 255-258 return l10n.email (= 'Email') and lines 290-292 return l10n.password (= 'Password') — both are field labels, not error messages. New keys loginEmailRequired/loginEmailInvalid/loginPasswordRequired exist in ARB but are NOT used."
    artifacts:
      - path: "lib/features/auth/ui/login_screen.dart"
        issue: "Line 256: returns l10n.email; line 291: returns l10n.password — AUTH-01 fix not applied"
    missing:
      - "Replace l10n.email with l10n.loginEmailRequired (empty) / l10n.loginEmailInvalid (no '@')"
      - "Replace l10n.password with l10n.loginPasswordRequired"

  - truth: "Registration form shows field-level validation error messages (not field labels)"
    status: failed
    reason: "register_screen.dart line 117 returns l10n.nameLabel, line 137 returns l10n.email, line 174 returns l10n.password — all field labels. New keys registerNameRequired/registerEmailRequired/registerEmailInvalid/registerPasswordRequired exist in ARB but are NOT used."
    artifacts:
      - path: "lib/features/auth/ui/register_screen.dart"
        issue: "Lines 117, 137, 174 return field labels instead of error message keys"
    missing:
      - "Replace l10n.nameLabel with l10n.registerNameRequired"
      - "Replace l10n.email with l10n.registerEmailRequired / l10n.registerEmailInvalid"
      - "Replace l10n.password with l10n.registerPasswordRequired"

  - truth: "Registration form has confirm-password field with cross-field mismatch validator"
    status: failed
    reason: "register_screen.dart has no _confirmPasswordController, no confirm-password TextFormField, no cross-field validator. The entire form ends at group token field then FilledButton — confirm-password was never added despite SUMMARY 41-03 claiming it was (commit ba8aa51)."
    artifacts:
      - path: "lib/features/auth/ui/register_screen.dart"
        issue: "No confirm-password field, no _confirmPasswordController, no _obscureConfirmPassword bool"
    missing:
      - "Add _confirmPasswordController + _obscureConfirmPassword state"
      - "Add confirm-password TextFormField after password field"
      - "Add cross-field validator returning l10n.registerPasswordMismatch"

  - truth: "Registration form has terms-acceptance checkbox with inline error"
    status: failed
    reason: "register_screen.dart has no FormField<bool> terms checkbox, no _termsAccepted bool, no TapGestureRecognizer for ToS URL. SUMMARY 41-03 claimed this was added in commit ba8aa51 — the actual file contradicts this."
    artifacts:
      - path: "lib/features/auth/ui/register_screen.dart"
        issue: "No terms checkbox, no _termsAccepted bool, no url_launcher import"
    missing:
      - "Add _termsAccepted bool state"
      - "Add FormField<bool> with CheckboxListTile and RichText ToS link"
      - "Validator returns l10n.registerTermsRequired when unchecked"

  - truth: "Forgot-password form shows field-level validation error messages (not field label)"
    status: failed
    reason: "forgot_password_screen.dart line 160 returns l10n.email (= 'Email') — same label-as-error bug. New keys forgotPasswordEmailRequired/forgotPasswordEmailInvalid exist in ARB but are NOT used."
    artifacts:
      - path: "lib/features/auth/ui/forgot_password_screen.dart"
        issue: "Line 160: returns l10n.email instead of forgotPasswordEmailRequired/forgotPasswordEmailInvalid"
    missing:
      - "Replace l10n.email with l10n.forgotPasswordEmailRequired (empty) / l10n.forgotPasswordEmailInvalid (no '@')"

  - truth: "2FA screen has empty-code guard before submit (shows twoFactorCodeRequired)"
    status: failed
    reason: "two_factor_screen.dart has NO validator on the code TextFormField and no isEmpty check before _submit(). No form key validation is called. The empty-code guard was supposed to be added per D-03 but was not. No plan 41-02 SUMMARY exists (file absent)."
    artifacts:
      - path: "lib/features/auth/ui/two_factor_screen.dart"
        issue: "No validator, no FormKey, no empty check before _submit() — submits empty string to backend"
    missing:
      - "Add _formKey GlobalKey<FormState>"
      - "Add validator to code field returning l10n.twoFactorCodeRequired"
      - "Guard _submit() with _formKey.currentState!.validate()"

deferred: []
human_verification:
  - test: "Blocked screen — verify 3 states render correctly in the app"
    expected: "Loading spinner on init; pending card when server returns pending; denied card + re-submit form when denied"
    why_human: "State transitions depend on live API response — grep confirms code exists but visual rendering needs runtime check"
  - test: "PaywallScreen purchase processing indicator"
    expected: "LinearProgressIndicator + 'Activating your subscription…' text appears after IAP succeeds and disappears when tier changes to premium"
    why_human: "Requires live IAP flow to trigger"
---

# Phase 41: Auth & Public Flows Verification Report

**Phase Goal:** Bring auth and public-facing screens to web frontend parity: field-level validation messages on all auth forms, complete registration with confirm-password and terms checkbox, blocked-account screen with server-driven states, subscribe/paywall UX with purchase processing feedback.
**Verified:** 2026-05-20T12:00:00Z
**Status:** GAPS FOUND
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | Login shows validation error messages (not labels) | FAILED | login_screen.dart L256 returns `l10n.email` (= "Email"), L291 returns `l10n.password` (= "Password") |
| 2 | Register shows validation error messages (not labels) | FAILED | register_screen.dart L117 returns `l10n.nameLabel`, L137 returns `l10n.email`, L174 returns `l10n.password` |
| 3 | Register has confirm-password field + mismatch validator | FAILED | No `_confirmPasswordController`, no confirm-password field in file |
| 4 | Register has terms checkbox with inline error | FAILED | No `_termsAccepted` bool, no `FormField<bool>`, no url_launcher import |
| 5 | Forgot-password shows validation error messages (not label) | FAILED | forgot_password_screen.dart L160 returns `l10n.email` |
| 6 | 2FA screen guards empty code before submit | FAILED | No validator on code field, no `_formKey`, no isEmpty guard |
| 7 | Blocked screen shows pending/denied/form states from server | VERIFIED | blocked_screen.dart has `_isLoadingRequest`, `_loadUnblockRequest()`, `_buildPendingCard()`, `_buildDeniedCard()`, `_buildContent()` with 4-state switch |
| 8 | PaywallScreen shows pricing tiers + purchase processing indicator | VERIFIED | `_isPurchasing` bool, `LinearProgressIndicator` + `l10n.payActivating`, `ref.listen` auto-clear on premium tier — all present |

**Score: 2/8 truths verified** (AUTH-03 and AUTH-04 PASS; AUTH-01 and AUTH-02 FAIL across 6 sub-truths)

---

## Critical Findings

### BLOCKER: SUMMARY 41-03 is false

SUMMARY 41-03 claims commit `ba8aa51` added confirm-password field and terms checkbox to `register_screen.dart`. The actual file in the working tree contains neither. The file ends with groupToken field → FilledButton → sign-in link. No `_confirmPasswordController`, no `_termsAccepted`, no `url_launcher` import.

Either:
- The commit was never made, or
- The working tree does not reflect that commit

**Git status shows `lib/features/auth/ui/register_screen.dart` as modified (unstaged `M`)** — the current on-disk state is the one read above.

### BLOCKER: AUTH-01 fix not applied to any screen

All three screens that had the label-as-error bug still have it:
- `login_screen.dart`: `l10n.email`, `l10n.password`
- `register_screen.dart`: `l10n.nameLabel`, `l10n.email`, `l10n.password`
- `forgot_password_screen.dart`: `l10n.email`

The 21 ARB keys were added correctly. The generated localizations were regenerated. But the screen files were never updated to USE the new keys.

### BLOCKER: Plan 41-02 has no SUMMARY

`41-02-PLAN.md` exists but `41-02-SUMMARY.md` is absent. Per the phase file listing, tasks for the 2FA screen (D-03: empty-code guard) appear to have been planned in 41-02 but never executed or summarized. The two_factor_screen.dart has no validator at all.

---

## Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/l10n/app_en.arb` | 21 new Phase 41 keys | VERIFIED | All 21 keys present including ICU blockedDeniedBody |
| `lib/features/auth/models/auth_models.dart` | UnblockStatus enum + UnblockRequest Freezed model | VERIFIED | Lines 98-113 confirmed |
| `lib/features/auth/data/auth_repository.dart` | fetchUnblockRequest() method | VERIFIED | Line 114 confirmed |
| `lib/features/auth/ui/login_screen.dart` | Use loginEmailRequired/loginPasswordRequired validators | FAILED | Still uses l10n.email / l10n.password |
| `lib/features/auth/ui/register_screen.dart` | New validators + confirm-password + terms checkbox | FAILED | None of the AUTH-01/02 changes present |
| `lib/features/auth/ui/forgot_password_screen.dart` | Use forgotPasswordEmailRequired/Invalid validators | FAILED | Still uses l10n.email |
| `lib/features/auth/ui/two_factor_screen.dart` | FormKey + code validator + submit guard | FAILED | No validator, no form key |
| `lib/features/auth/ui/blocked_screen.dart` | 4-state server-driven UI | VERIFIED | All 4 states implemented |
| `lib/features/payments/ui/screens/paywall_screen.dart` | _isPurchasing indicator + ref.listen auto-clear | VERIFIED | Fully implemented |

---

## Requirements Coverage

| Requirement | Status | Evidence |
|-------------|--------|----------|
| AUTH-01: Field-level validation errors on login, register, forgot-password, 2FA | BLOCKED | All 4 screens still return field labels as errors; 2FA has no validator at all |
| AUTH-02: Registration confirm-password + terms checkbox | BLOCKED | Neither field exists in register_screen.dart |
| AUTH-03: Blocked screen server-driven states | SATISFIED | blocked_screen.dart implements loading/pending/denied/form states |
| AUTH-04: Paywall pricing tiers + purchase processing indicator | SATISFIED | PaywallScreen confirmed with _isPurchasing, LinearProgressIndicator, ref.listen auto-clear |

---

## Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| login_screen.dart | 256 | `return l10n.email` as validator error | BLOCKER | Shows "Email" instead of "Email is required" |
| login_screen.dart | 291 | `return l10n.password` as validator error | BLOCKER | Shows "Password" instead of "Password is required" |
| register_screen.dart | 117 | `return l10n.nameLabel` as validator error | BLOCKER | Shows "Name" instead of "Name is required" |
| register_screen.dart | 137 | `return l10n.email` as validator error | BLOCKER | Shows "Email" instead of "Email is required" |
| register_screen.dart | 174 | `return l10n.password` as validator error | BLOCKER | Shows "Password" instead of "Password is required" |
| forgot_password_screen.dart | 160 | `return l10n.email` as validator error | BLOCKER | Shows "Email" instead of "Email is required" |
| two_factor_screen.dart | — | No validator on code field, no FormKey | BLOCKER | Empty code submitted to backend silently |

---

## Human Verification Required

### 1. Blocked Screen State Transitions

**Test:** Navigate to /blocked while authenticated as a blocked user. Observe state on load.
**Expected:** Loading spinner appears briefly; then correct card based on server-returned unblock request status (pending card, denied card + form, or plain form).
**Why human:** State depends on live API response — code wiring confirmed but visual output requires runtime.

### 2. PaywallScreen Purchase Processing Indicator

**Test:** Tap a premium purchase button. Complete the IAP flow.
**Expected:** LinearProgressIndicator + "Activating your subscription…" text appears immediately after purchase succeeds; both disappear when subscription tier updates to premium.
**Why human:** Requires live IAP session; cannot simulate with grep.

---

## Gaps Summary

6 blockers prevent AUTH-01 and AUTH-02 from being achieved:

**Root cause A (4 gaps):** The validator fix was applied to none of the 4 screens. All screens still return l10n field-label keys as error text. The new ARB keys are ready but unused.

**Root cause B (2 gaps):** Plan 41-02 was never executed (no SUMMARY file). The two_factor_screen.dart changes (empty-code guard) were not implemented. Additionally, SUMMARY 41-03 falsely claims register_screen.dart was updated with confirm-password + terms checkbox — the working tree shows neither change.

The executor should apply all 4 validator fixes (login, register, forgot-password) plus add the confirm-password field, terms checkbox, and 2FA validator. The data layer (plan 41-01), blocked screen (plan 41-04), and paywall (plan 41-05) are correctly implemented.

---

_Verified: 2026-05-20T12:00:00Z_
_Verifier: Claude (gsd-verifier)_
