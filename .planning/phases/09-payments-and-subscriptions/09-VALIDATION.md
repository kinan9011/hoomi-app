---
phase: 9
slug: payments-and-subscriptions
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-14
---

# Phase 9 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter_test (built-in) |
| **Config file** | none — built into Flutter toolchain |
| **Quick run command** | `flutter test test/features/payments/ --no-pub` |
| **Full suite command** | `flutter test --no-pub && flutter analyze --no-fatal-infos` |
| **Estimated runtime** | ~30 seconds (unit/widget tests) |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/payments/ --no-pub`
- **After every plan wave:** Run `flutter test --no-pub && flutter analyze --no-fatal-infos`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 9-01-01 | 9.1 | 1 | PAY-01 | — | Tier enum cannot hold invalid values | unit | `flutter test test/features/payments/subscription_models_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 9-02-01 | 9.2 | 1 | PAY-02 | — | Backend is authoritative; no local receipt eval | unit | `flutter test test/features/payments/payment_repository_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 9-03-01 | 9.3 | 2 | PAY-03 | — | Guard denies content for insufficient tier | widget | `flutter test test/features/payments/subscription_guard_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 9-04-01 | 9.4 | 2 | PAY-04 | — | Paywall renders 3 tier cards | widget | `flutter test test/features/payments/paywall_screen_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 9-05-01 | 9.5 | 2 | PAY-05 | — | URL validation rejects non-http strings | unit | `flutter test test/features/payments/self_host_purchase_screen_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 9-06-01 | 9.6 | 3 | PAY-06 | — | Restore calls platform restore on mobile | unit | `flutter test test/features/payments/payment_repository_test.dart --no-pub` | ❌ W0 | ⬜ pending |
| 9-04-02 | 9.4 | 2 | INTG-04 | — | SubscriptionGuard wraps drawer entries | widget | `flutter test test/features/payments/subscription_guard_test.dart --no-pub` | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/payments/subscription_models_test.dart` — stubs for PAY-01
- [ ] `test/features/payments/payment_repository_test.dart` — stubs for PAY-02, PAY-06
- [ ] `test/features/payments/subscription_guard_test.dart` — stubs for PAY-03, INTG-04
- [ ] `test/features/payments/paywall_screen_test.dart` — stubs for PAY-04
- [ ] `test/features/payments/self_host_purchase_screen_test.dart` — stubs for PAY-05

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| iOS in_app_purchase purchase flow completes | PAY-02 | Requires StoreKit test environment in Xcode; not automatable in CI | Use StoreKit Configuration File in Xcode; initiate test purchase |
| Android IAP purchase flow completes | PAY-02 | Requires Google Play test track | Use Google Play Billing test products |
| Stripe desktop checkout opens in system browser | PAY-02 | Requires live Stripe test key + URL launch | Run on Linux desktop; verify browser opens Stripe hosted page |
| Deep link `hoomi://subscription/confirm` returns to app | PAY-02 | Platform-native deep link; not testable in flutter_test | Manually trigger URL scheme on each desktop platform |
| SelfHostPurchaseScreen health-check rejects unreachable URL | PAY-05 | Requires a real HTTP server or mock server | Point at localhost:9999 (not running); verify error shown |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
