# Wave 11 — More, Your Apps, Look & Feel, Onboarding, Auth, Settings, Admin Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild the "make it yours" and account surfaces: More hub, Your apps (module toggles), Look & feel (every appearance axis + home presets + bar shortcuts + sidebar editing), onboarding (welcome → language & currency → apps → look), auth screens, profile/security, all settings sub-screens, admin panel, paywall and the public shared viewer.

**Architecture:** UI rewrite of `lib/features/{shell/ui,settings,onboarding,auth,profile,admin,payments,shared,_shared/currencies}/**`. All appearance writes go through Wave 1 `AppearanceNotifier`; layout writes through Wave 3 `ShellLayoutController`; module toggles through `EnabledModulesController` (+ layout side effects).

**Tech Stack:** Wave 2 primitives, existing auth/onboarding/settings controllers.

**Spec:** `hoomi-screens2.jsx:195-339` (ModulesScreen, HSlider, PresetCards, AppearanceScreen, MoreScreen), `:358-411` (OnboardingScreen), `hoomi-core.jsx:25-29` (presets), `DESIGN_HANDOFF.md:332-346` (More keep-list), `:347-404` (onboarding, splash, auth), `:483-591` (shared viewer, profile, security, preferences, settings), `:593-674` (payments, admin).

## Global Constraints

See `00-overview.md` (incl. keep-list rule). Wave-specific:
- More hub must still expose every one of today's ~28 destinations (handoff `:332-346`), regrouped; admin rows only for superusers; developer "Force offline mode" moves under a collapsed "Advanced" group; server URL row stays (premium guard unchanged).
- Onboarding still runs **before login** and still persists a draft flushed after login (`onboarding_draft_store.dart`, `onboarding_flush_service.dart`). Final CTA copy: "Continue to sign in" (fixes the "Sign In" surprise).
- "Name your home" (design step 4) needs a session → implemented as the redesigned **no-collections** screen after login (Create home / Join with invite code), not inside the pre-login wizard.

## Review Focus

1. Turning off a module from Your apps while it is a bar shortcut / sidebar pin / home block → removed from all three, toast "{name} turned off"; core modules show "Always on" and no toggle.
2. Look & feel slider drags (blur/cover/radius/hue) must not write SharedPreferences on every frame → write on `onChangeEnd`, update theme live on `onChanged`.
3. Arabic onboarding: language step switches locale immediately and the wizard re-lays out RTL without losing state.
4. Login cooldown, passkey, SSO buttons, server-check chip, HTTP warning all still present.
5. Admin screens with wide data tables on a phone → horizontal scroll inside `GlassCard`, no overflow.

---

### Task 11.1: More hub

**Files:**
- Modify: `lib/features/shell/ui/more_menu_screen.dart`
- Test: `test/features/shell/more_menu_redesign_test.dart`

Layout (`hoomi-screens2.jsx:317-339`): `BigTitle("More")` → profile card (58 px accent avatar initials / photo, name 18/800, "{collection} · {role}", tonal "Profile" → `/profile`) → **Household**: Members, Invite someone, Switch household (sheet), Collection settings, Storage used (bar row) → **Make it yours**: Look & feel, Your apps, Language (inline current value → language sheet), Theme (Light/Dark/System sheet) → **Access & data**: Roles, API keys, Notifiers, Shares, Tools, Imports, Trash → **Account**: Notifications (unread count sub), Notification log, Notification channels, In-app alerts `HToggle`, Security & sign-in (2FA/biometric summary sub), Change password, Sync & backup (sync diagnostics; status sub), Subscription (payments only), About → **Help**: Help & tips (support links if configured), Show welcome again (→ `/onboarding?replay=1`) → **Admin** (superusers: all 13 admin pages, not just 6) → **Advanced** (collapsed): Server URL, Force offline mode → danger "Sign out" (glass confirm sheet).

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:332-346` (every destination as a test expectation).
- [ ] **Step 1: Tests:** `admin group only for superusers and lists 13 pages`; `sign out asks confirmation`; `Show welcome again opens onboarding replay`; `Advanced group collapsed by default`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 11.2: Your apps (modules)

**Files:**
- Modify: `lib/features/settings/ui/modules_screen.dart`
- Test: `test/features/settings/modules_redesign_test.dart`

Layout (`hoomi-screens2.jsx:195-219`): `BigTitle("Your apps","Turn on only what you need. You can change this any time.")` → per `HoomiModuleGroup` `SecTitle` + `GlassList` rows (`ModIcon.module(44)` greyscale 0.7 + 0.75 opacity when off, name, description, trailing "Always on" for core else `HToggle`) → toggle calls `EnabledModulesController` and `ShellLayoutController.onModuleEnabled/Disabled`, toast. Keep existing permission checks (who may change modules) and the admin-level module availability (modules disabled instance-wide are not listed or shown as unavailable).

- [ ] **Step 1: Tests:** `groups match design`; `core shows Always on`; `toggle off removes from bar/home and toasts`; `instance-disabled module not toggleable`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 11.3: Look & feel

**Files:**
- Modify: `lib/features/settings/ui/appearance_screen.dart`
- Create: `lib/features/settings/ui/widgets/preset_cards.dart`, `bar_shortcuts_editor.dart`
- Test: `test/features/settings/appearance_redesign_test.dart`

Layout (`hoomi-screens2.jsx:254-315`): `BigTitle("Look & feel","Changes show up right away.")` → "Start from a style" `PresetCards` (Frost/Aurora/Daylight previews, selected = 2.5 px accent border) → **Colours**: `HSeg` Light/Dark/**System**, "Main colour" 7 swatches (340 Pink, 25 Coral, 60 Amber, 150 Green, 185 Teal, 250 Blue, 290 Violet), `HSlider` "Fine-tune colour" 0–359 (°), "Custom colour…" (existing `HoomiColorPickerField` → `setCustomAccentHex`), Background `HSeg` Blobs/Gradient/Plain → **Glass & cards**: `HSeg` Glass/Solid/Outline, Blur 0–40 (0 = "Off"), Card cover 15–95 %, Glass colour Neutral/Tinted, Corner roundness 6–32 (Sharp ≤ 10, Round ≥ 26, else Soft) → **Text size**: Standard/Large/Largest + sample line, **Spacing** (density, kept) Compact/Comfortable/Cozy → **Home screen**: Icons/Widgets/Mix `OptionCard`s + tonal "Go to Home and tap Edit" → **Bottom bar** (compact only): Floating/Docked `HSeg`, "Shortcuts (up to 3)" editor rows (ModIcon 34, name, move-earlier, remove) + ghost "Add a shortcut" (→ All apps pin mode), note "Home, Scan and More are always in the bar." → **Menu & sidebar**: glass "Edit menu" (→ sidebar editor) → glass "Reset to default" (Frost + default layout, confirm) → **Language** row (kept here too).

- [ ] **Step 1: Tests:** `preset Aurora switches to dark`; `swatch sets hue`; `blur slider persists only on change end`; `System theme option exists`; `density control kept`; `shortcut remove updates bar`; `bottom bar section hidden on desktop`; `reset restores Frost`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 11.4: Onboarding, splash, currencies bootstrap, no-collections

**Files:**
- Modify: `lib/features/onboarding/ui/onboarding_screen.dart`, `ui/wizard/*`, `splash_screen.dart`, `lib/features/onboarding/data/onboarding_config.dart` (step list), `onboarding_flush_service.dart` (flush also applies appearance + `ShellLayoutController.replaceAll`)
- Modify: `lib/features/_shared/currencies/currencies_bootstrap_screen.dart`, `lib/features/dashboard/ui/no_collections_screen.dart` (+ Create/Join sheets in `no_home_sheets.dart`)
- Test: `test/features/onboarding/onboarding_redesign_test.dart`

Steps (`hoomi-screens2.jsx:358-411`), shared frame: top back `HIconButton` + "Skip" ghost (steps 2–4), body fade per step, bottom step dots (8 px, active 22 px accent pill) + full-width primary:
1. **Welcome** — 132 px glass logo tile, "Welcome to Hoomi" 34/800, body 17 (design copy) → "Get started".
2. **Language & currency** — language tiles (EN/DE/AR, selected accent border) + currency picker (full currency list from the bundled list used by Settings; fallback to existing 12) → "Continue".
3. **Apps** — "What do you want to keep track of?" 2-col option cards of optional modules (ModIcon 38, name, check) — "Items and Rooms are always included." → "Continue".
4. **Look** — `PresetCards`, text size `HSeg`, main colour swatches → "Continue to sign in".
Finish (draft → after login flush): enabled = core + picks; layout = home `[today wide] + [inventory icon] + picks as icons`, bar = `[locations, ...picks].take(3)`, pins = bar (`hoomi-screens2.jsx:364`). Replay mode (`?replay=1`, logged in): steps 3–4 only, applies immediately, returns to `/more`.
Splash: glass background, logo tile, localized wordmark/tagline. No-collections: "Name your home" (`HField(home)`, primary Create) + glass card "Got an invite from someone? You can join their home instead." + tonal Join. Currencies bootstrap: `LoadingView` / `ErrorView` + Sign out ghost.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:347-375`.
- [ ] **Step 1: Tests:** `step dots reflect step`; `skip jumps to last step`; `picks persist to draft`; `flush applies enabled modules, layout and appearance`; `replay mode shows only apps and look`; `no-collections create home calls repository`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 11.5: Auth screens

**Files:**
- Modify: `lib/features/auth/ui/login_screen.dart`, `register_screen.dart`, `two_factor_screen.dart`, `forgot_password_screen.dart`, `blocked_screen.dart`, shared `AuthFormShell` / `AuthFieldLabel` / `AuthErrorBanner`
- Test: extend `test/features/auth/*` (keep the Pinput cursor-animation-off fix from memory)

`AuthFormShell` → glass background, logo tile 48, title 30/800, subtitle; ≥ 720 px wraps form in `GlassCard` (max 420). Labels sentence-case 14.5/800 above `HField`s (design form labels). Error banner → `HBanner(danger)` with live region. Primary `HButton(full)`; passkey/SSO → `HButton.glass(full)`. Login: credentials first; Server URL collapsed under "Server: {host} · Change" row (expands to field + auto connection check with result pill) — fixes server-first ordering while keeping the feature. Keep cooldown labels, keep-signed-in checkbox, forgot link, create account footer. 2FA: 6 PIN boxes styled as `field` pills.

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:377-404`.
- [ ] **Step 1: Tests:** `server row expands to URL field`; `insecure http warning still shown`; `cooldown label shown after 3 failures`; `passkey button only on supported platform`; existing auth tests pass.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 11.6: Profile, security, settings sub-screens, notifications settings link

**Files:** `lib/features/profile/ui/*` (profile, edit_profile, security), `lib/features/settings/ui/*` (collection, members, invites, roles, api_keys, notifiers, shares, tools, imports, trash, notification_log, subscription, about, change_password, sync_diagnostics, settings)
**Test:** `test/features/settings/settings_screens_smoke_test.dart`

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:490-591`.
- [ ] **Step 1:** Table smoke test pumping each route factory (ids from manifest under `settings`, `profile*`, `apiKeys`, `syncDiagnostics`) with mocked providers → renders, top bar present, primary action present (keep-list assertions).
- [ ] **Step 2:** Restyle with Hub/List/Form patterns (Profile header = More profile card enlarged; Security rows with `HToggle` for biometrics/2FA status `HPill`s; passkeys list as `GlassList`).
- [ ] **Step 3:** PASS.

### Task 11.7: Admin, payments, shared viewer

**Files:** `lib/features/admin/ui/*` (13 screens + admin shell), `lib/features/payments/ui/screens/*` (paywall, self_host_purchase) + `SubscriptionGuard` lock UI, `lib/features/shared/ui/shared_item_viewer_screen.dart`
**Test:** `test/features/admin/admin_screens_smoke_test.dart`, extend payments/shared tests

- [ ] **Step 0:** keep-list `DESIGN_HANDOFF.md:483-489`, `:593-674`.
- [ ] **Step 1:** Smoke table test over admin route ids; paywall renders plans as `GlassCard`s with primary CTA; shared viewer renders an item via Detail pattern without shell chrome and without auth.
- [ ] **Step 2:** Restyle: admin shell = Hub pattern with its own section sidebar on desktop (reuse `DeskSidebar` row widget), data tables inside `GlassCard` with horizontal scroll; `AdminShell` dirty-guard on navigation kept.
- [ ] **Step 3:** PASS.

### Task 11.8: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 11 — settings, account, onboarding, auth, admin`.

**Smoke script:** fresh install → onboarding in Arabic → pick Pantry + Money → Aurora → sign in → Home shows Today + Items + Pantry + Money icons, bar Rooms · Pantry · Money; More → Look & feel → Daylight → Largest text; Your apps → turn off Money → gone from bar; Show welcome again; login screen server row; admin panel as superuser on desktop.
