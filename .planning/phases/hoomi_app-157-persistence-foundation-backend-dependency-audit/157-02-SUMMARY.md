# SUMMARY 157-02: Developer Force-Offline Toggle

**Phase:** 157 — Persistence Foundation + Backend-Dependency Audit
**Plan:** 157-02
**Status:** ✅ Complete
**Commit:** fc8e6b39 — `feat(157-02): developer-only force-offline toggle in Settings`
**Refactor:** b32b833b — `refactor(157-02): remove dead readOverride field; honour force-offline on first frame`

## What Was Delivered

### ConnectivityService Override (Task 1) ✓
- `lib/core/network/connectivity_service.dart` extended with `devOverrideOffline` field
- `isOnline` stream composes real connectivity with override flag
- `checkOnline()` returns `false` when override is `true`
- Static `composeWithOverride` helper for testability

### Force-Offline Provider (Task 2) ✓
- `lib/core/network/force_offline_provider.dart` with `StateNotifierProvider<ForceOfflineNotifier, bool>`
- Initialised from SharedPreferences key `dev_force_offline_mode`
- `setOverride(bool)` persists to prefs and updates state
- Gated by `kReleaseMode`: throws `UnsupportedError` in release builds

### Stream Composition (Task 3) ✓
- `connectivityServiceProvider` watches `forceOfflineProvider` via `ref.listen`
- Override flag flips re-emit synthetic values into the `isOnline` stream

### Settings Tile (Task 4) ✓
- `lib/features/settings/ui/widgets/force_offline_tile.dart` with `SwitchListTile`
- Only renders when `kReleaseMode == false`
- Subtitle: "Force the app to behave as if offline (dev-only)"
- Appended to Settings screen in the "Server" section

### L10n Strings (Task 5) ✓
- `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` updated
- `forceOfflineTileLabel` and `forceOfflineTileSubtitle` keys

### Tests (Task 6) ✓
- `test/core/network/force_offline_provider_test.dart` (new)
- `test/core/network/connectivity_service_test.dart` extended with `composeWithOverride` test

## Success Criteria Verification

- [x] SC-1: Developer force-offline toggle added to Settings
- [x] SC-2: Override persists via SharedPreferences
- [x] SC-3: Gated by `kReleaseMode == false`
- [x] SC-4: All tests pass
- [x] SC-5: Override propagates to ConnectivityService

## Files Touched

- `lib/core/network/connectivity_service.dart` (extended)
- `lib/core/network/force_offline_provider.dart` (new)
- `lib/features/settings/ui/widgets/force_offline_tile.dart` (new)
- `lib/features/settings/ui/settings_screen.dart` (tile appended)
- `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` (new keys)
- `lib/l10n/app_localizations*.dart` (regenerated)
- `test/core/network/force_offline_provider_test.dart` (new)
- `test/core/network/connectivity_service_test.dart` (extended)
- `lib/features/settings/ui/widgets/network_banner.dart` (StreamProvider-driven)
- `lib/core/network/online_status_provider.dart` (new)
