# Section 05: Account Pages Audit

**Handoff lines:** 566-630
**Flutter modules:** profile, settings (partial), notifications (partial)
**Audited:** 2026-05-17

## Account Parent and Sidebar

| Handoff Item | Status | Flutter Implementation | Reference |
|---|---|---|---|
| Account parent route `/account` | EXISTS | `AppRoutes.profile = '/profile'` | `app_router.dart:449,368` |
| Responsive account sidebar with 6 nav items | PARTIAL | Profile screen has nav to Security; Settings screen has Appearance section + other nav. No unified 6-item sidebar. | `profile_screen.dart:92-107`, `settings_screen.dart:27-121` |

**Platform Adaptation:** Flutter splits the 6 account sub-pages across two entry points: `/profile` (profile screen with security link) and `/settings` (settings screen with appearance, password, API keys, etc.). There is no single unified account sidebar matching the handoff's 6-item navigation.

## Sub-section A: Profile `/account/profile`

**Handoff lines:** 579-587
**Flutter route:** `AppRoutes.settingsEditProfile = '/settings/edit-profile'` (`app_router.dart:186,452`)
**Screen:** `EditProfileScreen` (`lib/features/profile/ui/edit_profile_screen.dart:9`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| A1 | Route exists | EXISTS | -- | `app_router.dart:186` | Path differs: `/settings/edit-profile` vs `/account/profile` |
| A2 | User profile/account details display | EXISTS | -- | `profile_screen.dart:15,42` | Profile screen shows user info; edit screen allows editing |
| A3 | Change password dialog | EXISTS | -- | `settings_screen.dart:29-31`, `change_password_screen.dart:11` | Full screen (`ChangePasswordScreen`), not dialog. Navigated from settings screen. |
| A4 | Language selector | EXISTS | -- | `settings_screen.dart:107-108` (appearance section), `language_selector_tile.dart:11` | `LanguageSelectorTile` with English/Arabic segmented button. In settings appearance section. |
| A5 | Duplicate item default settings dialog | MISSING | Minor | -- | No `duplicateDefault` or similar found anywhere in codebase. |
| A6 | Delete account danger zone | EXISTS | -- | `security_danger_zone.dart:9,120` | Located on Security screen, not Profile. `SecurityDangerZone` widget with `deleteAccount()` action. |

**Sub-section A Coverage:** 5/6 (83%)

### Fix Recommendations (Sub-section A)

| # | Gap | Recommendation |
|---|---|---|
| A5 | Duplicate item default settings dialog missing | Add a dialog/sheet in profile or settings to configure default values when duplicating items (field selections, reset behaviors). |

## Sub-section B: Security `/account/security`

**Handoff lines:** 589-596
**Flutter route:** `AppRoutes.profileSecurity = '/profile/security'` (`app_router.dart:372,450`)
**Screen:** `SecurityScreen` (`lib/features/profile/ui/security_screen.dart:13`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| B1 | Route exists | EXISTS | -- | `app_router.dart:372,450` | Path: `/profile/security` vs `/account/security` |
| B2 | Two-factor setup/management | EXISTS | -- | `security_totp_section.dart:11` | Full TOTP flow: setup, verify, enable/disable. `SecurityTotpSection` widget. |
| B3 | Recovery codes | EXISTS | -- | `security_totp_section.dart:36-41,153` | Recovery codes dialog shown after TOTP verify. Regenerate action available. Count displayed. |
| B4 | WebAuthn/passkey management | PARTIAL | Major | `security_webauthn_section.dart:8,31` | Section exists (`SecurityWebAuthnSection`) but displays "coming soon" placeholder. Not functional. |
| B5 | Linked accounts | EXISTS | -- | `security_auth_links_section.dart:8,42` | `SecurityAuthLinksSection` lists linked OAuth providers with slug and email. |

**Sub-section B Coverage:** 4/5 (80%)

### Fix Recommendations (Sub-section B)

| # | Gap | Recommendation |
|---|---|---|
| B4 | WebAuthn/passkey management is a "coming soon" stub | Implement passkey registration, listing, and removal using the platform WebAuthn API. Wire to `SecurityController`. |

## Sub-section C: Appearance `/account/appearance`

**Handoff lines:** 598-606
**Flutter route:** NOT REGISTERED as dedicated route
**Screen:** No dedicated `AppearanceScreen`. Partial coverage in `SettingsScreen` appearance section.

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| C1 | Route exists | MISSING | Critical | -- | No `/account/appearance` or equivalent dedicated route. Appearance is a section within `/settings`. |
| C2 | Theme picker with MD3 seed color and dark mode | PARTIAL | Major | `theme_selector_tile.dart:10,20-40` | `ThemeSelectorTile` has light/dark/system toggle only. No MD3 seed color picker. |
| C3 | Date format select | MISSING | Minor | -- | Not found in settings or any screen. |
| C4 | Time format select | MISSING | Minor | -- | Not found in settings or any screen. |
| C5 | Timezone select with auto-detected option | MISSING | Minor | -- | Not found in settings or any screen. |
| C6 | Legacy image-fit preference reset/action | MISSING | Minor | -- | Not found in settings or any screen. |

**Sub-section C Coverage:** 1/6 (17%) -- partial credit for theme toggle

### Fix Recommendations (Sub-section C)

| # | Gap | Recommendation |
|---|---|---|
| C1 | No dedicated appearance route | Create `/settings/appearance` route with `AppearanceScreen`. Or expand settings appearance section to a navigable sub-page. |
| C2 | No MD3 seed color picker | Add color swatch/palette picker to `ThemeSelectorTile` or new appearance screen. Wire to a `SeedColorNotifier`. |
| C3 | Date format select missing | Add date format dropdown (e.g., DD/MM/YYYY, MM/DD/YYYY, YYYY-MM-DD) to appearance settings. Persist via shared preferences. |
| C4 | Time format select missing | Add 12h/24h toggle to appearance settings. |
| C5 | Timezone select missing | Add timezone picker with auto-detect option using `dart:core` timezone or `timezone` package. |
| C6 | Legacy image-fit preference missing | Add image-fit preference toggle if legacy image display mode is relevant to Flutter app. |

## Sub-section D: Notifications `/account/notifications`

**Handoff lines:** 608-610
**Flutter route:** `AppRoutes.notificationPreferences = '/notifications/preferences'` (`app_router.dart:474`)
**Screen:** `NotificationPreferencesScreen` (`lib/features/notifications/ui/notification_preferences_screen.dart:9`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| D1 | Route exists | EXISTS | -- | `app_router.dart:474` | Path differs: `/notifications/preferences` vs `/account/notifications` |
| D2 | Notification preferences component | EXISTS | -- | `notification_preferences_screen.dart:9` | `NotificationPreferencesScreen` ConsumerWidget. |

**Sub-section D Coverage:** 2/2 (100%)

## Sub-section E: API Keys `/account/api-keys`

**Handoff lines:** 612-623
**Flutter route:** `AppRoutes.apiKeys = '/api-keys'` (`app_router.dart:309,475`)
**Screen:** `ApiKeysScreen` (`lib/features/settings/ui/api_keys_screen.dart:12`)

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| E1 | Route exists | EXISTS | -- | `app_router.dart:309,475` | Path differs: `/api-keys` vs `/account/api-keys` |
| E2 | List active keys | EXISTS | -- | `api_keys_screen.dart:228` | `_ApiKeyTile` widget displays key info. |
| E3 | Created date display | EXISTS | -- | `api_keys_screen.dart:253` | Shows "Created {date}" in subtitle. |
| E4 | Expiry display | PARTIAL | Minor | `api_keys_screen.dart:253` | Created date shown; expiry not explicitly found in tile display. |
| E5 | Module permissions display | MISSING | Major | -- | No module/permission columns in key list tile. |
| E6 | Last used display | EXISTS | -- | `api_keys_screen.dart:253` | `lastUsedText` shown in subtitle. |
| E7 | Expired state indicator | MISSING | Minor | -- | No visual expired/active state badge on key tiles. |
| E8 | Create API key dialog | PARTIAL | Major | `api_keys_screen.dart:134` | `createKey(name)` only takes name parameter. No expiry, module permissions, or per-module access in create flow. |
| E9 | One-time key reveal with copy | EXISTS | -- | `api_keys_screen.dart:170,186` | Key shown in monospace font with "Copy and Close" button. |
| E10 | Revoke key confirmation dialog | EXISTS | -- | `api_keys_screen.dart:217`, `api_keys_controller.dart:97` | `deleteKey(key.id)` called. Confirmation dialog present. |

**Sub-section E Coverage:** 7/10 (70%)

### Fix Recommendations (Sub-section E)

| # | Gap | Recommendation |
|---|---|---|
| E5 | Module permissions not displayed in key list | Add module permission badges/chips to `_ApiKeyTile` showing which modules the key can access. |
| E7 | No expired state indicator | Add visual badge (color/icon) to `_ApiKeyTile` indicating expired vs active state. |
| E8 | Create dialog only takes name | Extend create key dialog with optional expiry date picker, module permission checkboxes, and per-module read/write access toggles. Update `createKey()` to accept these parameters. |

## Sub-section F: Homes `/account/homes`

**Handoff lines:** 625-630
**Flutter route:** NOT REGISTERED
**Screen:** No equivalent screen found.

| # | Handoff Feature | Status | Severity | Reference | Notes |
|---|---|---|---|---|---|
| F1 | Route exists | MISSING | Critical | -- | No `/account/homes` or equivalent route. Collection switching exists in shell (`GroupSwitcherSheet`) but no membership management page. |
| F2 | Lists user homes/collections | MISSING | Critical | -- | No screen listing all user's collection memberships. |
| F3 | Shows active collection and membership info | MISSING | Major | -- | Active collection shown in shell header but no dedicated membership info view. |

**Sub-section F Coverage:** 0/3 (0%)

### Fix Recommendations (Sub-section F)

| # | Gap | Recommendation |
|---|---|---|
| F1-F3 | Entire homes/collections membership page missing | Create `HomesScreen` at route `/settings/homes` (or `/profile/homes`). List all collections user belongs to, show active collection, role, and join/leave actions. Wire to collection membership API. |

## Platform Adaptations (Not Gaps)

These path differences are intentional platform adaptations, not missing features:

| Handoff Path | Flutter Path | Reason |
|---|---|---|
| `/account` | `/profile` | Flutter uses "Profile" as the account entry point |
| `/account/profile` | `/settings/edit-profile` | Edit profile is under settings navigation in Flutter |
| `/account/security` | `/profile/security` | Security is a sub-route of profile |
| `/account/notifications` | `/notifications/preferences` | Notifications has its own top-level route namespace |
| `/account/api-keys` | `/api-keys` | API Keys has its own top-level route |

## Coverage Summary

| Sub-section | Handoff Items | Exists | Partial | Missing | Coverage |
|---|---|---|---|---|---|
| A: Profile | 6 | 4 | 0 | 1 | 83% |
| B: Security | 5 | 3 | 1 | 0 | 80% |
| C: Appearance | 6 | 0 | 1 | 5 | 17% |
| D: Notifications | 2 | 2 | 0 | 0 | 100% |
| E: API Keys | 10 | 6 | 1 | 3 | 70% |
| F: Homes | 3 | 0 | 0 | 3 | 0% |
| **Total** | **32** | **15** | **3** | **12** | **52%** |

**Note:** Partial items counted as 0.5 for percentage. Exact: (15 + 1.5) / 32 = 51.6%, rounded to 52%.

Coverage: 16.5/32 (52%)

## Gap Severity Summary

| Severity | Count | Items |
|---|---|---|
| Critical | 4 | C1 (appearance route), F1 (homes route), F2 (homes list), F3 (homes membership, downgraded from Critical to Major above but F1-F2 are Critical) |
| Major | 4 | B4 (WebAuthn stub), C2 (seed color picker), E5 (module permissions display), E8 (create dialog incomplete) |
| Minor | 6 | A5 (duplicate defaults), C3 (date format), C4 (time format), C5 (timezone), C6 (image-fit), E4 (expiry display), E7 (expired badge) |

## Known Stubs

| File | Line | Stub | Reason |
|---|---|---|---|
| `security_webauthn_section.dart` | 31 | "coming soon" placeholder text | WebAuthn/passkey feature not implemented, displays placeholder |
