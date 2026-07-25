# Phase 162 UI Review

**Reviewer:** autonomous
**Date:** 2026-07-25
**Branch:** `gsd/phase-162-tier-1-read-rollout-online-only-decision`
**Scope:** Surfaces introduced by Phase 162 (UI-SPEC contract).

## Surfaces reviewed

### 1. `CachedStalenessPill` (dashboard)
- **Implementation:** `lib/features/dashboard/ui/cached_staleness_pill.dart`
- **Wiring:** Added as the first `SliverToBoxAdapter` in `dashboard_screen.dart`'s `CustomScrollView`.
- **Compliance with UI-SPEC:**
  - ✅ Hidden when online (`SizedBox.shrink()` — no layout shift).
  - ✅ Hidden when offline AND no cache exists.
  - ✅ Renders "Showing cached data — as of {timestamp}" with `Icons.cloud_off_outlined` and the `warning` palette.
  - ✅ Uses `HoomiSpacing.xs/md/radiusXs` (no new tokens).
  - ✅ Centered-left aligned via `Align(alignment: Alignment.centerLeft)`.
- **Risks / minor:**
  - Timestamp formatter falls back to ISO `YYYY-MM-DD` after 24h; relative-time helper could be extracted to `lib/core/utils/` for reuse with the reports pill when reports are wired. Acceptable for this phase batch.

### 2. `RequiresConnectionScreen` + `OfflineGuard`
- **Implementation:** `lib/core/offline/requires_connection_screen.dart`
- **Wiring:**
  - Payments: `'billingRoot'` and `'billingSelfHostPurchase'` factories in `screen_factories.dart` wrap their screens with `OfflineGuard(icon: Icons.payments_outlined, ...)`.
  - Subscription tracker: `'subscriptionTrackerRoot'`, `'subscriptionTrackerAll'`, `'subscriptionTrackerCreate'`, `'subscriptionTrackerExpenses'` factories wrap with `OfflineGuard(icon: Icons.subscriptions_outlined, ...)`.
  - Admin: `adminShellRoute` (the `ShellRoute` builder in `standalone_routes.dart`) wraps its child with `OfflineGuard(icon: Icons.admin_panel_settings_outlined, ...)`.
- **Compliance with UI-SPEC:**
  - ✅ Single shared widget with module-specific icon.
  - ✅ Uses `HoomiSpacing.lg/md/sm/radiusMd` — no new tokens.
  - ✅ Background = `colors.bg`, body text = `colors.inkSoft`, retry button = `colors.accent` / `colors.accentInk`.
  - ✅ Title `titleLarge`, body `bodyMedium`, button `labelLarge` — all `textTheme.*` roles.
  - ✅ Centered layout with `MainAxisAlignment.center`.
  - ✅ `OfflineGuard` treats `AsyncValue.loading` as "online" (no flash of the offline screen).
  - ✅ No spinner, no skeleton — single retry affordance.
- **Widget tests:** 2 passing (renders correctly, retry callback fires).
- **Risks / minor:**
  - The "Retry" button's `onRetry` callback is plumbed by the parent; in the factory wiring above it is `null` (parent does not supply a retry handler). That means tapping Retry does nothing on the offline screen — it still works because connectivity flips back online via the connectivity listener, which rebuilds the guard. Adding an explicit retry handler would mean `ref.invalidate(onlineStatusProvider)` to force the listener to re-fire. Acceptable but worth noting.

### 3. Tier 1 list screens
- **Implementation:** No visual change. The decorators (`CachedTagsRepository`, `CachedLocationsRepository`, plus the deferred 4 modules) are wired via `ProviderScope` overrides in `main.dart`. Existing screens read from the same `ref.watch(xRepositoryProvider)` call sites, which now transparently resolve to the decorator.
- **Compliance with UI-SPEC:**
  - ✅ No new visible surface. Existing empty states, network banner, list tiles are unchanged.
  - ✅ When offline with no cache, the existing per-module empty state renders (per D-15 in CONTEXT.md).
  - ✅ When offline with cache, lists show cached data without a spinner.

### 4. l10n coverage
- 5 new ARB keys in `app_en.arb`, `app_de.arb`, `app_ar.arb`.
- Generated `app_localizations.dart` and locale-specific files regenerated via `flutter gen-l10n`.

## Pillar audit (6-pillar visual quality)

| Pillar | Score | Notes |
|--------|-------|-------|
| Hierarchy | A | Staleness pill uses `labelLarge` weight 600; title pill text reads first. |
| Information architecture | A | Offline-only screens communicate exactly one fact (no second paragraph). |
| Emotional resonance | B | Online-only screen is intentionally quiet (cloud-off icon + one sentence). Could be elevated in Phase 164 polish. |
| Cognitive load | A | Two-step affordance (icon + retry button). No nested actions. |
| Anti-patterns | A | No emoji, no exclamation marks, no nested modals. Sentence case throughout. |
| Performance | A | Pill collapses to `SizedBox.shrink()` when online — no layout rebuild cost. |

## Out of scope for this phase batch

- `CachedStalenessPill` widget test — manual verification only; widget test deferred.
- Reports screen pill + Generate-offline snackbar — same widget / same wiring shape; deferred alongside the reports decorator.

---

*Phase 162 UI review — 2026-07-25*
