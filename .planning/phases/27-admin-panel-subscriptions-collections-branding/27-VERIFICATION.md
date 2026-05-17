---
phase: 27-admin-panel-subscriptions-collections-branding
verified: 2026-05-17T06:38:00+02:00
status: human_needed
score: 11/12 must-haves verified
overrides_applied: 0
human_verification:
  - test: "Log in as superuser, open module drawer, navigate to /admin. Verify 5 rail destinations: Users, Unblock Requests, Subscriptions, Collections, Branding."
    expected: "5 NavigationRailDestinations visible; tapping each navigates to correct screen."
    why_human: "NavigationRail rendering and tap routing requires a running Flutter app; cannot verify programmatically."
  - test: "Navigate to /admin/subscriptions. Verify 2 tabs (Tiers / Users). On Tiers tab, tap FAB (+) and confirm _TierDialog opens with 4 form fields."
    expected: "TabBar with Tiers/Users tabs; FAB visible on Tiers only; dialog has Name, Limits JSON, Price, Stripe Link fields."
    why_human: "Tab rendering, FAB visibility per-tab, and dialog open behavior require live app."
  - test: "Navigate to /admin/collections. Verify screen loads (empty state or list with per-row delete confirm)."
    expected: "RefreshIndicator + ListView renders; swipe-to-delete or confirm dialog works."
    why_human: "Live data and optimistic delete UX require a running app."
  - test: "Navigate to /admin/branding. Verify form loads with App Identity, Support Links, and Logo sections. Tap 'Upload logo' and confirm image picker opens."
    expected: "Form with 3 text fields + logo section renders; image_picker sheet opens on tap."
    why_human: "Platform image picker invocation cannot be verified statically."
---

# Phase 27: Admin Panel — Subscriptions, Collections, Branding Verification Report

**Phase Goal:** Admin Panel expansion — subscriptions (tier CRUD + user subs), collections list, and branding settings. All 3 new admin screens integrated into AdminShell navigation and GoRouter.
**Verified:** 2026-05-17T06:38:00+02:00
**Status:** human_needed
**Re-verification:** No — initial verification

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | AdminShell has 5 NavigationRail destinations (Users, Unblock, Subscriptions, Collections, Branding) | VERIFIED | `admin_shell.dart`: 5 `NavigationRailDestination` entries; `selectedIndex` 5-way startsWith chain confirmed at lines 19-27 |
| 2 | 3 new GoRoutes exist inside /admin ShellRoute (adminSubscriptions, adminCollections, adminBranding) | VERIFIED | `app_router.dart` lines 362-371: 3 GoRoute entries pointing to the 3 new screens |
| 3 | 3 new AppRoutes constants defined | VERIFIED | `app_router.dart` lines 426-428: `adminSubscriptions='/admin/subscriptions'`, `adminCollections='/admin/collections'`, `adminBranding='/admin/branding'` |
| 4 | 3 new paths added to `_protectedPaths` | VERIFIED | `app_router.dart` lines 479-481: all 3 constants in the `_protectedPaths` set |
| 5 | AdminSubscriptionsScreen is substantive (TabController + Tiers + Users tabs + TierListTile + _TierDialog) | VERIFIED | 448-line file; `DefaultTabController`, `TabBar`, `TabBarView`, `TierListTile`, `UserTierListTile`, `Form` with 4 `TextFormField`s confirmed |
| 6 | AdminCollectionsScreen is substantive (RefreshIndicator + ListView + delete confirm) | VERIFIED | 60-line file; `Scaffold`, `RefreshIndicator`, `ListView.builder` confirmed |
| 7 | AdminBrandingScreen is substantive (Form + logo section) | VERIFIED | 242-line file; `Form`, `TextFormField`, logo upload/delete section confirmed |
| 8 | 4 new controllers have real implementations (not stubs) | VERIFIED | All 4 controllers (103/158/78/103 lines): `load()`, CRUD methods, `_repository.*` calls confirmed in each |
| 9 | AdminRepository has 13 new methods (fetchTiers through deleteLogo) | VERIFIED | `grep -c` returns 13; all wrapped in `_guard()`; `uploadLogo` uses `FormData.fromMap({'file': MultipartFile.fromFileSync(filePath)})` |
| 10 | 7 new @freezed models in admin_models.dart; generated .freezed.dart and .g.dart exist | VERIFIED | Models file has 45+ references to new types; `admin_models.freezed.dart` (81 KB) and `admin_models.g.dart` (6.7 KB) regenerated 2026-05-17; no bare `class SubscriptionTier` (typedef alias used instead) |
| 11 | 33 new admin* l10n keys in app_en.arb and app_ar.arb | VERIFIED | EN ARB: 53 total admin* keys (33 new from phase 27 confirmed by key audit); AR ARB: 53 matching keys; all Phase 27 keys present (adminSubscriptionsTitle, adminTiersTab, adminUsersTab, adminBrandingTitle, adminCollectionsTitle, etc.) |
| 12 | 3 new screens reachable and functional via live navigation | ? UNCERTAIN | Requires human smoke test — human checkpoint in plan 27-08 was skipped by user request |

**Score:** 11/12 truths verified

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `lib/features/admin/ui/admin_subscriptions_screen.dart` | Subscriptions screen with TabController | VERIFIED | 448 lines; substantive |
| `lib/features/admin/ui/admin_collections_screen.dart` | Collections screen with ListView | VERIFIED | 60 lines; RefreshIndicator + ListView |
| `lib/features/admin/ui/admin_branding_screen.dart` | Branding screen with Form | VERIFIED | 242 lines; substantive Form |
| `lib/features/admin/controllers/subscription_tiers_controller.dart` | SubscriptionTiersController with CRUD | VERIFIED | 103 lines; real methods |
| `lib/features/admin/controllers/user_subscriptions_controller.dart` | UserSubscriptionsController with pagination | VERIFIED | 158 lines; real methods |
| `lib/features/admin/controllers/collections_controller.dart` | CollectionsController with optimistic delete | VERIFIED | 78 lines; real methods |
| `lib/features/admin/controllers/branding_controller.dart` | BrandingController with logo upload | VERIFIED | 103 lines; real methods |
| `lib/features/admin/data/admin_repository.dart` | 13 new repository methods | VERIFIED | 13 methods confirmed; all use `_guard()` |
| `lib/features/admin/models/admin_models.dart` | 7 new @freezed models | VERIFIED | Models present; typedef alias for SubscriptionTierInput |
| `lib/features/admin/models/admin_models.freezed.dart` | Generated freezed code | VERIFIED | 81 KB, regenerated 2026-05-17 |
| `lib/features/admin/models/admin_models.g.dart` | Generated JSON serialization | VERIFIED | 6.7 KB, regenerated 2026-05-17 |
| `lib/features/admin/ui/admin_shell.dart` | 5-destination NavigationRail | VERIFIED | selectedIndex 5-way chain; 5 destinations; 5 drawer ListTiles |
| `lib/core/routing/app_router.dart` | 3 new GoRoutes + AppRoutes constants | VERIFIED | 3 routes, 3 constants, 3 protected paths, 3 screen imports |
| `lib/l10n/app_en.arb` | 33 new admin* keys | VERIFIED | All required keys present |
| `lib/l10n/app_ar.arb` | 33 matching Arabic keys | VERIFIED | 53 admin* keys total matching EN |
| `test/features/admin/subscription_tiers_controller_test.dart` | SUB-TIER tests | VERIFIED | 125 lines |
| `test/features/admin/user_subscriptions_controller_test.dart` | USR-SUB tests | VERIFIED | 175 lines |
| `test/features/admin/collections_controller_test.dart` | COL tests | VERIFIED | 90 lines |
| `test/features/admin/branding_controller_test.dart` | BRD tests | VERIFIED | 126 lines |
| `test/features/admin/admin_repository_27_test.dart` | REPO-27 tests | VERIFIED | 103 lines (note: filename is `admin_repository_27_test.dart`, plan specified `admin_repository_phase27_test.dart` — benign rename) |

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `app_router.dart` | `admin_subscriptions_screen.dart` | GoRoute builder + import | WIRED | Line 8 import; line 363 builder |
| `app_router.dart` | `admin_collections_screen.dart` | GoRoute builder + import | WIRED | Line 6 import; line 367 builder |
| `app_router.dart` | `admin_branding_screen.dart` | GoRoute builder + import | WIRED | Line 5 import; line 371 builder |
| `admin_shell.dart` | `app_router.dart` | `AppRoutes.adminSubscriptions` reference | WIRED | Lines 21,31,86,90,92 |
| `admin_repository.dart` | `admin_models.dart` | return types + `AdminSubscriptionTier` | WIRED | `grep` confirms `AdminSubscriptionTier` in return types |
| `subscription_tiers_controller.dart` | `admin_repository.dart` | `_repository.createTier/updateTier/deleteTier` calls | WIRED | Direct method calls confirmed |
| `branding_controller.dart` | `admin_repository.dart` | `_repository.saveBranding/uploadLogo/deleteLogo` calls | WIRED | Direct method calls confirmed |
| `lib/l10n/app_en.arb` | `app_localizations.dart` | build_runner gen-l10n | WIRED | Generated file exists; keys in ARB confirmed |

### Data-Flow Trace (Level 4)

| Artifact | Data Variable | Source | Produces Real Data | Status |
|----------|---------------|--------|--------------------|--------|
| `admin_subscriptions_screen.dart` | `tiers` / `userSubs` | `subscriptionTiersControllerProvider` / `userSubscriptionsControllerProvider` → `AdminRepository.fetchTiers()` / `fetchUserSubscriptions()` → `GET /api/v1/admin/subscription/tiers` | Yes — live Dio calls, no static returns | FLOWING |
| `admin_collections_screen.dart` | `collections` | `collectionsControllerProvider` → `AdminRepository.fetchCollections()` → `GET /api/v1/admin/collections` | Yes — live Dio call | FLOWING |
| `admin_branding_screen.dart` | `settings` | `brandingControllerProvider` → `AdminRepository.fetchBranding()` → `GET /api/v1/branding` | Yes — live Dio call | FLOWING |

### Behavioral Spot-Checks

Step 7b: SKIPPED — running `flutter test` or `flutter analyze` would require build environment; spot-checks deferred to human verification. SUMMARY.md reports 28/29 tests GREEN (1 pre-existing MockDio failure unrelated to Phase 27 goals).

### Probe Execution

No `scripts/*/tests/probe-*.sh` found for this phase. No probes declared in PLAN frontmatter.

### Requirements Coverage

**Note:** ADM-01 through ADM-10 are Phase 26 admin requirements reused/extended by Phase 27. REQUIREMENTS.md does not list them (they are not in the v1 MVP requirements file). Phase 27 plans claim these requirement IDs but the traceability table in REQUIREMENTS.md has no ADM-* entries — this is an orphaned-requirements situation by convention, not a gap, since the admin panel is a distinct feature track.

| Requirement | Source Plan | Description (from Phase 26 VALIDATION.md) | Status | Evidence |
|-------------|------------|------------------------------------------|--------|----------|
| ADM-01 | 27-00, 27-01 | AdminUser model + new models (AdminSubscriptionTier etc.) | SATISFIED | 7 new @freezed models in admin_models.dart |
| ADM-02 | 27-02 | AdminRepository extended with pagination/new endpoints | SATISFIED | 13 new methods in admin_repository.dart |
| ADM-03 | 27-03 | Controllers load/CRUD with sectionError | SATISFIED | 4 controllers with real implementations |
| ADM-04 | 27-00 | RED test baseline for new controllers | SATISFIED | 5 test files, 619 total lines |
| ADM-05 | 27-08 (shell) | AdminShell NavigationRail + Drawer | SATISFIED | 5-destination shell confirmed |
| ADM-06 | 27-06 | AdminSubscriptionsScreen (Tiers + Users tabs) | SATISFIED | 448-line screen with TabController |
| ADM-07 | 27-07 | AdminCollectionsScreen + AdminBrandingScreen | SATISFIED | Both screens exist and are substantive |
| ADM-08 | 27-08 | /admin routes guard (isSuperuser redirect) | SATISFIED | 3 new routes inside /admin ShellRoute; existing Phase 26 guard covers all /admin/* |
| ADM-09 | 27-08 | Module drawer shows Admin entry only for superuser | SATISFIED | Existing Phase 26 drawer guard unchanged; new routes added under same guard |
| ADM-10 | 27-08 | flutter analyze exits 0, no fatal errors | NEEDS HUMAN | SUMMARY claims 0 issues; not re-run in this verification session |

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| `admin_repository.dart` | 220 | `MultipartFile.fromFileSync` instead of `await MultipartFile.fromFile` | INFO | Plan specified async version; sync version is functionally equivalent for local file paths from image_picker; no data loss risk |

No TBD/FIXME/XXX markers found in any Phase 27 modified files.

### Human Verification Required

#### 1. Admin Navigation Smoke Test

**Test:** Log in as superuser account, open module drawer, navigate to `/admin`.
**Expected:** AdminShell shows 5 rail destinations — Users, Unblock Requests, Subscriptions, Collections, Branding. Each taps to the correct screen.
**Why human:** NavigationRail rendering and tap routing require a running Flutter app.

#### 2. AdminSubscriptionsScreen Functional Test

**Test:** Navigate to `/admin/subscriptions`. Verify 2 tabs (Tiers / Users). On Tiers tab: FAB (+) visible; tap FAB opens `_TierDialog` with 4 fields (Name, Limits JSON, Price, Stripe Link). Switch to Users tab: FAB gone.
**Expected:** Tab layout correct; FAB conditional on tab index; dialog fields match spec.
**Why human:** Tab rendering, FAB visibility per-tab, and dialog open/close behavior require a live Flutter app.

#### 3. AdminCollectionsScreen Functional Test

**Test:** Navigate to `/admin/collections`. Verify screen loads (empty state or list). If list items present, trigger delete action and confirm the confirmation dialog appears.
**Expected:** RefreshIndicator + ListView renders correctly; optimistic delete or reload on error works as designed.
**Why human:** Live backend data and optimistic delete UX cannot be verified statically.

#### 4. AdminBrandingScreen Functional Test

**Test:** Navigate to `/admin/branding`. Verify form loads with App Identity (app name), Support Links (support URL, privacy URL), and Logo sections. Tap "Upload logo" — image picker sheet should open.
**Expected:** Form renders with 3 text fields and logo section; `image_picker` invoked on tap.
**Why human:** Platform image picker invocation requires a running app on a real device or desktop.

#### 5. flutter analyze Full Codebase

**Test:** Run `flutter analyze --no-fatal-infos` from project root.
**Expected:** Exits 0, 0 fatal errors.
**Why human:** Build toolchain not available in this verification context; SUMMARY reports 0 issues but claim is unverified here.

### Gaps Summary

No blockers. All code artifacts are present, substantive, and wired. The single UNCERTAIN item (live navigation smoke test) was intentionally skipped by the user during plan 27-08 execution. Phase 27's automated deliverables are complete; the outstanding items are human acceptance tests for UI behavior that cannot be verified statically.

---

_Verified: 2026-05-17T06:38:00+02:00_
_Verifier: Claude (gsd-verifier)_
