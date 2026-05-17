---
phase: 27
fixed_at: 2026-05-17T06:50:00+02:00
review_path: .planning/phases/27-admin-panel-subscriptions-collections-branding/27-REVIEW.md
iteration: 1
findings_in_scope: 8
fixed: 8
skipped: 0
status: all_fixed
---

# Phase 27: Code Review Fix Report

**Fixed at:** 2026-05-17T06:50:00+02:00
**Source review:** `.planning/phases/27-admin-panel-subscriptions-collections-branding/27-REVIEW.md`
**Iteration:** 1

**Summary:**
- Findings in scope: 8 (3 Critical, 5 Warning; Info findings excluded per scope)
- Fixed: 8
- Skipped: 0

## Fixed Issues

### CR-01 + WR-05: type-guard loadMore cast and fix hasMore heuristic

**Files modified:** `lib/features/admin/controllers/user_subscriptions_controller.dart`
**Commit:** `5f30ff0`
**Applied fix:**
- CR-01: Replaced `(state.users as AsyncData<List<UserSubscription>>).value` with an `is!` type guard that returns early if state is not `AsyncData`, preventing `_CastError` on `AsyncLoading`/`AsyncError`.
- WR-05: Replaced `result.items.length == _pageSize` heuristic with `(existingItems.length + result.items.length) < result.total`, using the server-provided total to avoid a spurious extra request when the last page is exactly page-sized.

---

### CR-02: guard fetchUserSubscriptions response cast

**Files modified:** `lib/features/admin/data/admin_repository.dart`
**Commit:** `c61cbca`
**Applied fix:** Replaced `r.data as Map<String, dynamic>` with a null+type check that throws a descriptive `FormatException` on unexpected shapes instead of a runtime `_CastError`.

---

### CR-03: only pop TierDialog on success, guard context.mounted

**Files modified:** `lib/features/admin/ui/admin_subscriptions_screen.dart`
**Commit:** `6e571ef`
**Applied fix:** After `updateTier`/`createTier`, reads `sectionError` from state and only calls `Navigator.pop` if it is null. Replaced `if (context.mounted) Navigator.pop(...)` with `if (!context.mounted) return;` early-return pattern so an error leaves the dialog open for user correction.

---

### WR-01: specific error message for logo upload failure

**Files modified:** `lib/features/admin/controllers/branding_controller.dart`
**Commit:** `908829c`
**Applied fix:** Wrapped `uploadLogo` call in a dedicated inner try/catch separate from the outer `saveBranding` catch. Logo upload errors now surface as `'Logo upload failed: ${error.toString()}'` rather than a generic message that could refer to `saveBranding`.

---

### WR-02: add deletingId guard to SubscriptionTiersState and TierListTile

**Files modified:** `lib/features/admin/controllers/subscription_tiers_controller.dart`, `lib/features/admin/ui/widgets/tier_list_tile.dart`
**Commit:** `ce4658a`
**Applied fix:**
- Added `deletingId` field and `clearDeletingId` flag to `SubscriptionTiersState` with full `copyWith` support, mirroring the existing `CollectionsState` pattern.
- `deleteTier` now guards re-entry with `if (state.deletingId == id) return;` and sets/clears `deletingId` around the network call.
- `TierListTile.build` reads `deletingId` from state and replaces the `PopupMenuButton` with a `CircularProgressIndicator` spinner while the tier is being deleted, preventing concurrent delete taps.

---

### WR-03: add URL format validators to supportUrl and privacyUrl fields

**Files modified:** `lib/features/admin/ui/admin_branding_screen.dart`
**Commit:** `e339002`
**Applied fix:** Added `validator` callbacks to both `_supportUrlCtrl` and `_privacyUrlCtrl` `TextFormField` widgets. Fields are optional (empty passes); non-empty values are parsed with `Uri.tryParse` and rejected unless they carry an `http` or `https` scheme, showing `'Must be a valid https:// URL'`.

---

### WR-04: add context.mounted guard after showDialog in _confirmDelete

**Files modified:** `lib/features/admin/ui/widgets/collection_list_tile.dart`
**Commit:** `c3197b3`
**Applied fix:** Added `if (!context.mounted) return;` before calling `deleteCollection` after `await showDialog`, preventing use of a stale `BuildContext` if the widget was unmounted while the dialog was open.

---

## Skipped Issues

None.

---

**Post-fix verification:**
- `flutter analyze lib/features/admin/` — No issues found
- `flutter test test/features/admin/` — 28 passed, 1 pre-existing failure (REPO27-01 MockDio.get returns null; confirmed failing before any fix was applied)

---

_Fixed: 2026-05-17T06:50:00+02:00_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
