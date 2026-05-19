---
plan: 35-03
phase: 35-new-and-missing-screens
status: complete
wave: 2
tasks_total: 3
tasks_complete: 3
requirements: [SCR-01, SCR-02]
---

# Plan 35-03 Summary — OnboardingNotifier + SplashScreen + Router Wiring

## What Was Built

**Task 1 — OnboardingNotifier** (`lib/features/onboarding/data/onboarding_notifier.dart`)
- `OnboardingState` struct with `isLoading` + `isFirstRun` (race condition guard — no redirect fires while prefs are loading)
- `OnboardingNotifier extends StateNotifier<OnboardingState>` — same pattern as `AppearanceNotifier`
- `firstRunProvider` StateNotifierProvider — reads SharedPreferences key `'onboarding_complete'` on `load()`
- `complete()` sets pref to `true`, emits `isFirstRun=false` to trigger router redirect

**Task 2 — SplashScreen** (`lib/features/onboarding/ui/splash_screen.dart`)
- `ConsumerStatefulWidget` replacing `LoadingView` at `/loading` route
- `initState` runs `Future.wait([1500ms delay, authController.checkSession()])` concurrently
- Accent background (`HoomiColors.primary`), 88×88dp tile, 'hoomi' wordmark (44sp/w600), tagline
- `PopScope(canPop: false)` — no back nav from splash
- No `context.go()` — all navigation via GoRouter redirect

**Task 3 — Router wiring** (`lib/core/routing/app_router.dart`)
- Added `ref.listen<OnboardingState>(firstRunProvider, ...)` to `_RouterRefreshNotifier` listeners
- Added `/loading` builder replaced: `LoadingView` → `SplashScreen()`
- Removed `loading_view.dart` import
- Added firstRun branch in redirect: `!isLoading && isFirstRun` → `/onboarding` (unauthenticated only)
- `AppRoutes.onboarding = '/onboarding'` constant added

## Decisions Made

- `StateNotifier<OnboardingState>` (not `AsyncNotifier<bool>`) — matches AppearanceNotifier pattern; `isLoading` flag prevents premature redirect
- Router redirect NEVER fires while `isLoading=true` (prefs still reading) — no race condition

## Artifacts

| File | Status |
|------|--------|
| `lib/features/onboarding/data/onboarding_notifier.dart` | Created |
| `lib/features/onboarding/ui/splash_screen.dart` | Created |
| `lib/core/routing/app_router.dart` | Modified |

## Commits

- `0851112` feat(35-03): create OnboardingNotifier and firstRunProvider
- `3262210` feat(35-03): create SplashScreen at /loading route (SCR-01)
- `23bada1` feat(35-03): wire router — SplashScreen at /loading, firstRun redirect chain (SCR-01/02)
