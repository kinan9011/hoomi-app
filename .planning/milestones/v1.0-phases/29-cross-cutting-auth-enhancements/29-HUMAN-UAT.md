---
status: partial
phase: 29-cross-cutting-auth-enhancements
source: [29-VERIFICATION.md]
started: 2026-05-17T12:15:00+02:00
updated: 2026-05-17T12:15:00+02:00
---

## Current Test

[awaiting human testing]

## Tests

### 1. OIDC Providers Render from Live Backend
expected: OIDC provider OutlinedButtons appear below the credentials form on the login screen when the backend returns providers from GET /api/v1/auth/providers
result: [pending]

### 2. OIDC Button Opens External Browser
expected: Tapping an OIDC provider button opens the provider's redirectUrl in the device's external browser (not an in-app WebView)
result: [pending]

### 3. Forgot Password Full Flow
expected: Navigating to /forgot-password shows an email field; submitting it shows an in-screen success confirmation message plus a "Send again" text button; tapping "Send again" resets to the form
result: [pending]

### 4. Blocked User Redirect
expected: Attempting to sign in with a blocked account (isBlocked=true) redirects to /blocked instead of entering the app
result: [pending]

### 5. Blocked Screen Submit Disables Button
expected: On the /blocked screen, filling the reason field and submitting shows a success message in-screen and disables the Submit button (cannot re-submit)
result: [pending]

## Summary

total: 5
passed: 0
issues: 0
pending: 5
skipped: 0
blocked: 0

## Gaps
