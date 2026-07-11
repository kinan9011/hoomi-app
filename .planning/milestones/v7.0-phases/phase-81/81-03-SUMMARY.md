---
phase: 81
plan: "03"
subsystem: expenses
tags: [ui, screens, wallet, go-router, l10n, riverpod]
dependency_graph:
  requires:
    - lib/features/expenses/data/wallet_list_controller.dart
    - lib/features/expenses/data/wallet_detail_controller.dart
    - lib/features/expenses/data/wallet_form_controller.dart
    - lib/features/expenses/models/expenses_models.dart
  provides:
    - lib/features/expenses/ui/expenses_wallet_list_screen.dart
    - lib/features/expenses/ui/expenses_wallet_detail_screen.dart
    - lib/features/expenses/ui/expenses_wallet_form_screen.dart
    - lib/core/routing/app_router.dart (4 wallet routes + AppRoutes constants)
  affects:
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
tech_stack:
  added: []
  patterns:
    - "DefaultTabController + TabBar + TabBarView for Active/Archived wallet tabs"
    - "WalletListStatus switch for non-AsyncValue state (initial/loading/loaded/error)"
    - "showModalBottomSheet confirmation sheets for archive/unarchive/delete"
    - "ConsumerStatefulWidget form with manual validation (_validate) + _submitting flag"
    - "context.pop(true) return value pattern for cross-screen SnackBar (T-81-06)"
    - "Manual l10n additions to preserve prior orphaned keys in generated files"
key_files:
  created:
    - lib/features/expenses/ui/expenses_wallet_list_screen.dart
    - lib/features/expenses/ui/expenses_wallet_detail_screen.dart
    - lib/features/expenses/ui/expenses_wallet_form_screen.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "Manual l10n additions instead of flutter gen-l10n to preserve orphaned generated keys not in ARB"
  - "WalletListStatus switch covers both initial+loading as LoadingView (matches UX spec)"
  - "Unarchive sheet uses expensesArchiveWalletCancel / expensesArchiveWalletError keys (no separate unarchive-cancel/error keys in ARB)"
metrics:
  duration: "~25 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 3
  files_modified: 4
---

# Phase 81 Plan 03: Expenses Foundation — Wallet UI Screens Summary

**One-liner:** Three wallet UI screens (S1 list with DefaultTabController, S2 detail with dynamic archive/delete actions, S3 form with [A-Z]{3} validation) wired into GoRouter under /expenses/wallets with create declared before :id.

## Tasks Completed

| # | Name | Commit | Key files |
|---|------|--------|-----------|
| 1 | S1 WalletListScreen + S2 WalletDetailScreen | `bdd748b` | expenses_wallet_list_screen.dart, expenses_wallet_detail_screen.dart, app_router.dart (AppRoutes constants), l10n regenerated |
| 2 | S3 WalletFormScreen + GoRouter wiring | `6158c71` | expenses_wallet_form_screen.dart, app_router.dart (routes + _protectedPaths), l10n manual additions |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Reverted flutter gen-l10n regeneration that dropped orphaned keys**
- **Found during:** Task 1 verification — smoke test failed after gen-l10n ran
- **Issue:** `flutter gen-l10n` regenerated from ARB files and dropped ~30 keys that existed in the previously-generated files (e.g. `semanticsOpenStatCard`, `semanticsSelectTag`) but were missing from ARB. These keys were used in production code.
- **Fix:** Reverted generated files to HEAD~1 state, then manually appended 76 expenses l10n keys to all three generated files (`app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_ar.dart`) without running gen-l10n.
- **Files modified:** `lib/l10n/app_localizations.dart`, `lib/l10n/app_localizations_en.dart`, `lib/l10n/app_localizations_ar.dart`
- **Commit:** `6158c71`

## Verification Results

- `flutter analyze lib/features/expenses/ui/ lib/core/routing/app_router.dart` — 0 errors (3 info-level only)
- `flutter test test/app_smoke_test.dart` — 3/3 pass
- `grep -n "path: 'create'" lib/core/routing/app_router.dart` — line 700, before `path: ':id'` at line 704
- All 4 AppRoutes wallet constants present in app_router.dart

## Known Stubs

None — all screens wire to real providers from plan 02. WalletListController auto-loads on provider creation.

## Threat Flags

None — all T-81-04/05/06 mitigations implemented:
- T-81-04: Currency validated with `RegExp(r'^[A-Z]{3}$')` on submit
- T-81-05: walletId from pathParameters used directly in provider key, no string concatenation into URLs
- T-81-06: `context.pop(true)` result pattern used — parent shows SnackBar only on confirmed return value

## Self-Check: PASSED

- [x] `lib/features/expenses/ui/expenses_wallet_list_screen.dart` — FOUND
- [x] `lib/features/expenses/ui/expenses_wallet_detail_screen.dart` — FOUND
- [x] `lib/features/expenses/ui/expenses_wallet_form_screen.dart` — FOUND
- [x] Commit `bdd748b` — Task 1
- [x] Commit `6158c71` — Task 2
- [x] `grep "path: 'create'" app_router.dart` — line 700, before :id (line 704)
- [x] `grep "expensesWallets" app_router.dart` — 4 AppRoutes constants + _protectedPaths
