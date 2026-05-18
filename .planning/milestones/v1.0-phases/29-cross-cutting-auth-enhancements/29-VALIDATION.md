# Phase 29: Cross-Cutting — Auth Enhancements — Validation Architecture

**Phase:** 29
**Status:** Planned

## Test Framework

| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) + mocktail ^1.0.5 |
| Config file | none — standard Flutter test runner |
| Quick run | `flutter test test/features/auth/ --no-pub` |
| Full suite | `flutter test test/features/auth/ --no-pub && flutter analyze lib/` |

## Phase Requirements → Test Map

| Req | Behavior | Test Type | Plan | File |
|-----|----------|-----------|------|------|
| AUTH-29-BLK / BLK-01 | `AuthStatus.blocked` emitted when `user.isBlocked == true` after login | unit | 29-00 → 29-03 | auth_controller_blocked_test.dart |
| AUTH-29-BLK / BLK-02 | `checkSession()` emits `AuthStatus.blocked` when stored user `isBlocked` | unit | 29-00 → 29-03 | auth_controller_blocked_test.dart |
| AUTH-29-BLK / BLK-03 | `submitUnblockRequest()` sends correct reason in POST body | unit | 29-00 → 29-02 | auth_repository_oidc_test.dart |
| AUTH-29-OIDC / OIDC-01 | `fetchOidcProviders()` parses JSON list into `List<OidcProvider>` | unit | 29-00 → 29-02 | auth_repository_oidc_test.dart |
| AUTH-29-FP / FP-01 | `forgotPassword()` posts `{email}` to correct endpoint | unit | 29-00 → 29-02 | auth_repository_oidc_test.dart |
| AUTH-29-OIDC / BLK-REP-01 | `submitUnblockRequest()` posts to `/api/v1/users/self/unblock-request` | unit | 29-00 → 29-02 | auth_repository_oidc_test.dart |
| AUTH-29-OIDC / BLK-REP-02 | `fetchOidcProviders()` returns `[]` on network error (never throws) | unit | 29-00 → 29-02 | auth_repository_oidc_test.dart |

## TDD Contract

| Phase | Plan | State | Description |
|-------|------|-------|-------------|
| RED | 29-00 | Failing | 7 tests compile but throw UnimplementedError |
| GREEN | 29-02 | Passing | Repository tests GREEN (real Dio implementation) |
| GREEN | 29-03 | Passing | Controller tests GREEN (blocked detection live) |
| FINAL | 29-06 | All pass | All 7 tests pass + flutter analyze clean |

## Human Verification Checklist

The following behaviors require manual testing after 29-06 execution:

- [ ] OIDC providers list appears below credentials form on login screen when backend returns providers
- [ ] Tapping an OIDC button opens the redirect URL in the external browser
- [ ] Navigating to `/forgot-password` shows the email form; submitting shows success message + "Send again" button
- [ ] Attempting to log in as a blocked user redirects to `/blocked` screen
- [ ] Blocked screen unblock request form: submitting with a reason shows success message and disables Submit button
