---
phase: 35
slug: new-and-missing-screens
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-19
---

# Phase 35 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

## Test Infrastructure

**Automated gate (per task):** `flutter analyze --no-fatal-infos` — must pass clean before marking task done.

**Automated gate (per wave):** `flutter analyze --no-fatal-infos` — full app analysis after wave merge.

**Phase gate:** `flutter analyze` clean before `/gsd:verify-work`.

No dedicated test files required beyond widget smoke tests. Project has no active test suite enforcing SCR-xx requirements.

## Sampling Rate

| Task type | Sample rate | Method |
|-----------|-------------|--------|
| New screen widget | 100% | Manual visual inspection |
| Route wiring | 100% | Hot-reload navigation test |
| StateNotifier | 100% | flutter analyze + manual trigger |
| Dialog migration | 100% | Confirm showModalBottomSheet replaces showDialog |

## Per-Task Verification Map

| Plan | Task | Verification Command | Acceptance |
|------|------|----------------------|------------|
| 35-01 | ConfirmDeleteSheet widget | `grep -r 'ConfirmDeleteSheet' lib/core/widgets/` | File exists |
| 35-01 | Migrate delete dialogs | `grep -r 'showDialog' lib/features/items/ui/widgets/item_delete_dialog.dart` | 0 matches |
| 35-02 | AppRoutes constants | `grep 'splash\|onboarding\|noCollections\|locationDetail\|tagDetail' lib/core/routing/app_router.dart` | All 5 present |
| 35-02 | GoRoute wiring | `flutter analyze --no-fatal-infos` | Clean |
| 35-03 | OnboardingNotifier | `grep 'onboarding_complete' lib/features/onboarding/data/onboarding_notifier.dart` | Key present |
| 35-03 | SplashScreen | `grep 'SplashScreen' lib/core/routing/app_router.dart` | Present at /loading |
| 35-04 | OnboardingScreen | `flutter analyze --no-fatal-infos` | Clean |
| 35-05 | NoCollectionsScreen | `grep 'NoCollectionsScreen' lib/features/dashboard/ui/dashboard_screen.dart` | Present |
| 35-06 | LocationDetailScreen | `grep 'getLocation' lib/features/locations/data/locations_repository.dart` | Method present |
| 35-07 | TagDetailScreen | `grep 'tagDetailControllerProvider' lib/features/tags/ui/tag_detail_screen.dart` | Present |

## Wave 0 Requirements

No Wave 0 (no schema changes). Wave 1 is the entry point.

**Wave 1 pre-conditions:** None — both Wave 1 plans (35-01, 35-02) are independent.

**Wave 2 pre-conditions:** 35-02 complete (routes exist for screens to import).

**Wave 3 pre-conditions:** 35-02 complete (LocationsRepository.getLocation + routes needed).

## Manual-Only Verifications

| Verification | How to check | Plan |
|-------------|--------------|------|
| SplashScreen shows 1.5s on cold launch | Hot restart app, observe accent bg + logo | 35-03 |
| Onboarding only shows once | Complete onboarding, hot restart — must land on /login | 35-03 |
| NoCollections shown for zero-collection user | Log in with account in no groups | 35-05 |
| ConfirmDeleteSheet appears bottom-up (not dialog) | Trigger delete on any item | 35-01 |
| LocationDetail shows breadcrumb | Navigate to a child location | 35-06 |
| TagDetail shows paginated items | Navigate to a tag with >25 items | 35-07 |

## Validation Sign-Off

- [ ] Wave 1 complete — `flutter analyze` clean
- [ ] Wave 2 complete — `flutter analyze` clean
- [ ] Wave 3 complete — `flutter analyze` clean
- [ ] All 6 SCR requirements manually verified
- [ ] Phase gate passed — ready for `/gsd:verify-work`
