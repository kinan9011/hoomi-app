# Onboarding & Module Personalization — Design

**Date:** 2026-07-12
**Milestone:** v7.5.1
**Status:** Approved (pending spec self-review)

## Problem

Users land in the Hoomi app and see every module pre-enabled: inventory, utilities, expenses, printing, maintenance, recipes, pantry, supplies, shopping, calendar, reports, etc. Many users only need a subset. The current onboarding is a 3-step static intro with no choices, and there is no way to hide modules the user doesn't want. The dashboard renders every registered widget, even ones whose underlying module the user never opens.

## Goal

Let users pick which modules they care about during a first-run onboarding wizard and store those choices on their account. Hide everything that isn't picked — drawer entries, routes, settings sub-screens, dashboard widgets. Allow re-editing the module set any time from Settings.

## Non-Goals (deferred)

- Drag-drop + resize dashboard edit-mode → v7.5.2 or later milestone.
- Backend enforcement of module gates (frontend only by design).
- Per-device overrides / multi-user preferences sharing.
- Module-level permission sharing.

## Decisions (from brainstorming)

| Decision | Choice | Rejected |
|---|---|---|
| Module pickability scope | Inventory core (items/locations/tags/scanner) always-on; all others optional | "Everything optional" (breaks shell), "coarse-grained groups" (less flexible) |
| Storage | Sync to Hoomi Go backend as `user_preferences` per user account | Local only (loses sync across devices), opt-in sync (mid-scope) |
| Widget layout UX | v7.5.1: defaults. Drag-drop + resize deferred. | Edit-mode chips (still static), templates only |
| Currency scope | Fetched from existing backend `/currencies` | Hardcoded list, free-text input |
| Re-edit gate | Settings → Modules screen available any time | One-time onboarding, hidden "reset wizard" button |
| Overall scope | v7.5.1 lightweight (6 phases) | Single large v8.0, two milestones split |
| Gating enforcement | Frontend only | Backend 403 enforcement |
| Reconciliation | Keep backend sync, defer dashboard edit | Both kept (more phases), neither (smaller diff but unrequested) |

## Architecture

```
┌───────────────────────────────────────────────────────────────────┐
│  Hoomi Go backend (new)                                           │
│  ┌─────────────────────────┐    ┌─────────────────────────────┐   │
│  │ user_preferences table  │    │ GET/PATCH /api/v1/user/     │   │
│  │ (user_id PK, locale,    │    │ preferences                 │   │
│  │  currency, modules JSON)│    └─────────────────────────────┘   │
│  └─────────────────────────┘                                       │
└───────────────────────────────────────────────────────────────────┘
            ▲        │ GET/PATCH
            │        ▼
┌───────────────────────────────────────────────────────────────────┐
│  Flutter                                                          │
│  PreferencesController ── watches ─► enabledModulesProvider       │
│        ▲                              ▼                          │
│        │              ┌─────────────── filter ──────────────────┐ │
│        │              │              │             │            │ │
│   router           drawer       dashboard     settings     each │
│   redirect         entries      widget list   sub-screens  feature │
│                                                                   │
│  Onboarding Wizard → 5 steps → POST prefs once                    │
└───────────────────────────────────────────────────────────────────┘
```

**Module id taxonomy** lives in `lib/features/_shared/module_definitions.dart` — single source of truth, used by drawer builder, router, widget registry, settings, onboarding.

## Data Model & API

### Backend migration

New Go migration applied to `user_preferences` table:

```sql
CREATE TABLE user_preferences (
  user_id          BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  locale           VARCHAR(16)  NOT NULL DEFAULT 'en',
  currency         VARCHAR(8)   NOT NULL DEFAULT 'USD',
  enabled_modules  JSONB        NOT NULL DEFAULT '[]'::jsonb,
  dashboard_layout JSONB        NOT NULL DEFAULT '{}'::jsonb,  -- reserved for v7.5.2
  updated_at       TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
```

`enabled_modules` is a JSON array of stable module ids (e.g. `["utilities", "expenses", "printing"]`). Go side maps to/from `[]string`. No enum constraint — adding a new module should not require a migration. The set of "known" module ids lives only in the Flutter app; backend is permissive.

### Endpoints

```
GET   /api/v1/user/preferences   → 200 { locale, currency, enabled_modules[], dashboard_layout{} }
PATCH /api/v1/user/preferences   body: any subset of the above → 200 updated object
                                    422 if locale unknown or currency not in /currencies
```

Auth header required. Empty `enabled_modules` is valid (means "use defaults"). A `DefaultEnabledModules` helper materializes a default row lazily on first GET, then PATCH updates it. The handler never returns 404.

### Flutter model

```dart
@freezed
class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required String locale,                  // 'en' | 'ar' | 'de'
    required String currency,                // ISO 4217
    required List<String> enabledModules,    // module ids
    @Default({}) Map<String, dynamic> dashboardLayout,  // reserved
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
```

## Onboarding Wizard Flow

Replaces existing 3-step text-only onboarding. Lives in `lib/features/onboarding/`.

```
Step 0  Welcome                  text-only hero, 'Get started' button
Step 1  Choose your language    list of supported locales (en, ar, de, ...)
Step 2  Choose your currency    fetches /currencies; default = device locale → heuristic map
Step 3  Pick your modules       grid of module cards (icon + label + toggle)
                                  core 4 (inventory/locations/tags/scanner) shown but locked-on
Step 4  (optional) Customize dashboard
        — v7.5.1: a single 'Use defaults' button + 'Skip for now' link
        Future v7.5.2 replaces with drag-drop edit-mode
Finish  PATCH preferences (full body: locale + currency + enabled_modules[]) → set onboarding_complete=true → router → /home
```

**State management:**
- `OnboardingFlowController` (extends existing `OnboardingNotifier`) holds in-progress `UserPreferences` + current step index.
- Each step is its own widget (`WelcomeStep`, `LanguageStep`, `CurrencyStep`, `ModuleStep`, `DashboardPromptStep`).
- Step transitions are pure local state until Finish. On Finish: `await prefsRepo.save(prefs)` (PATCH with full body) + `await complete()`. Backend auto-materializes the row on first GET if missing; PATCH then writes it.

**Locale change during onboarding:**
- Step 1 writes to controller's local state only. `MaterialApp.locale` follows existing `LocaleProvider`, updated after Finish.
- Prevents remounting step 3 mid-flow with new strings.

**Currency loading:**
- Step 2 calls `currenciesRepo.getAll()` (existing `/api/v1/currencies`).
- On failure (no auth yet, network), Step 2 falls back to hardcoded list of ~12 common currencies with a "Couldn't load all currencies" banner.
- Default picker selection: device locale → heuristic (en → USD, ar → AED fallback SAR, de → EUR, else → USD).

**Module picker UX:**
- 4-column responsive grid (3 on phones, 5 on tablets, 6 on desktop).
- Each card: icon + label + on/off toggle. Core modules visible but toggle disabled with "Always on" tooltip.
- "Select all optional" + "Clear optional" quick actions above the grid.
- Selection count badge ("5 of 12 picked").

## Module Gating Mechanism

Every surface that surfaces a module consumes `enabledModulesProvider` (a `Provider<Set<String>>` that resolves to user's saved list ∪ core modules ∪ defaults). Single source of truth.

```dart
// lib/features/_shared/module_definitions.dart
enum HoomiModule {
  inventory, locations, tags, scanner,           // core, always-on
  maintenance, calendar, reports,
  utilities, expenses, printing,
  recipes, food, supplies, shopping,
  subscriptionTracker, templates;

  String get id => name;             // stable string
  bool get isCore => ...;            // matches core set
  String get labelKey => ...;        // l10n key
}

const coreModules = { HoomiModule.inventory, HoomiModule.locations,
                      HoomiModule.tags, HoomiModule.scanner };
```

**1. Drawer (`lib/features/shell/`)**
- Drawer entries built from `Map<HoomiModule, DrawerEntry>`. Renderer filters by `enabledModules.contains(module.id)`.
- Section headers ("Modules", "Tools") hide the entire section if no entries inside remain.

**2. Router (`lib/route_generator.dart`)**
- New `go_router` redirect listener watches `enabledModulesProvider` (Riverpod `ref.listen`).
- Disabled module → redirect to `/home` plus toast: "Module disabled in Settings → Modules".
- Direct deep link to a disabled route: same redirect + toast.

**3. Settings sub-screens**
- Each "Settings → Maintenance", "Settings → Utilities" etc. route gated by module id.
- Settings screen itself hides menu rows whose module is disabled.
- Index of menu rows in `lib/features/settings/data/settings_menu.dart`.

**4. Dashboard widgets**
- `DashboardWidgetRegistration` gains required `module: HoomiModule` field.
- Widgets for disabled modules never build (skipped in layout loop, not just hidden).
- 22 existing widgets need re-tagging (mechanical edit). Pantry widgets → `food`, expenses widgets → `expenses`, utility widgets → `utilities`, etc.
- Unknown modules (defensive default) stay visible to prevent breakage from forward-compat values.

**5. Settings → Modules re-edit screen (new)**
- Lives at `lib/features/settings/ui/modules_screen.dart`.
- Renders same module grid as onboarding Step 3, but changes PATCHed incrementally per toggle (debounced 400 ms) so UI updates live.
- "Always on" lock on core modules same as onboarding.
- Success toast / error retry banner — no destructive rollback.

**6. Module unknown handling**
- If backend returns a module id Flutter doesn't know about, log warning + treat as enabled. Prevents app looking broken because backend stored a forward-compat value.

## Phases (6 phases, v7.5.1)

| # | Name | Goal |
|---|---|---|
| 129 | Backend prefs schema | Migration + GET/PATCH `/api/v1/user/preferences` handler + Go unit tests |
| 130 | Flutter prefs layer | `UserPreferences` model, `PreferencesRepository`, `PreferencesController`, `enabledModulesProvider`, module definitions file, tests |
| 131 | Module gating | Re-tag 22 dashboard widgets; drawer/router/settings/dashboard filters consuming `enabledModulesProvider`; tests |
| 132 | Onboarding wizard | New 5-step wizard replacing existing intro; finish writes prefs; tests |
| 133 | Settings re-edit | `ModulesScreen` under Settings with debounced PATCH; tests + i18n keys |
| 134 | Ship gate | E2E smoke (onboarding → toggle modules → drawer reflects → backend round-trip), analyzer 0 new errors, l10n sweep, verification report |

Each phase follows existing GSD pattern: TDD RED baseline → implementation → GREEN → code review → merge.

### Backend test scope (Phase 129)
- GET returns defaults for user with no row (auto-materialize).
- GET returns saved values when row exists.
- PATCH with partial body (only `currency`) merges, preserves `enabled_modules`.
- PATCH rejects unknown locale string with 422.
- PATCH rejects currency not in /currencies with 422.
- Auth required: 401 without token.

### Flutter test scope
- `PreferencesController`: load + save round-trip; throttle; offline fallback (toast, no crash).
- `enabledModulesProvider` resolves core ∪ saved ∪ defaults when nothing saved.
- Drawer builder excludes disabled module entries.
- Router redirector sends disabled route to `/home`.
- Dashboard widget loop skips disabled-module widgets.
- Onboarding wizard: step navigation, finish posts, 400ms debounce in Settings re-edit.

### Verification gates (Phase 134)
- `flutter analyze --no-fatal-infos` = 0 new errors vs v7.5 baseline.
- E2E happy path: cold install → onboarding → enable utilities/expenses → home shows their widgets → settings → modules → disable expenses → home refresh loses expenses widgets → backend GET reflects change.
- `flutter test` all green; new tests ≥ 25 added.
- Live-backend integration smoke: `POST` then `GET` cycle confirms round-trip.
- `flutter run` cold-start ≤ v7.5 baseline; no new Sentry breadcrumbs.
- i18n: every new string in en/ar/de ARB files.

## Files Affected (summary)

**Backend (Go):**
- New migration: `db/migrations/2026_07_13_user_preferences.sql`
- New handler: `internal/handlers/v1/user_preferences.go`
- New tests: `internal/handlers/v1/user_preferences_test.go`
- Route registration in `app/api/routes_v1.go`

**Flutter:**
- New: `lib/features/_shared/module_definitions.dart`
- New: `lib/features/preferences/` (model, repository, controller)
- New: `lib/features/onboarding/ui/wizard/` (5 step widgets + flow controller)
- New: `lib/features/settings/ui/modules_screen.dart`
- Modified: `lib/features/onboarding/ui/onboarding_screen.dart` (becomes wizard host)
- Modified: `lib/features/dashboard/registry.dart` (add `module` field)
- Modified: 22 widget files (add module tag)
- Modified: `lib/features/shell/` (drawer filter)
- Modified: `lib/route_generator.dart` (module redirect)
- Modified: `lib/features/settings/data/settings_menu.dart` (filter)
- Modified: `lib/core/api/` (new `user_preferences_api_paths.dart`)
- Updated: `lib/l10n/app_{en,ar,de}.arb` (new strings)

## Risks & Mitigations

| Risk | Mitigation |
|---|---|
| Module registry change breaks every widget (compile-time) | Update all 22 widgets in a single phase to keep CI green; grep `DashboardWidgetRegistration` to ensure full coverage |
| Backend stores module ids Flutter doesn't know | Permissive on both sides + warning log; Flutter treats unknown as enabled |
| PATCH during onboarding vs Settings re-edit causes race | Onboarding Finish does a single POST; Settings re-edit uses debounced PATCH. No concurrent flows. |
| Locale change mid-onboarding breaks layout | Locale applied only at Finish, not step 1 commit |
| Currency fetch fails before auth | Fallback hardcoded list with banner |
| Existing users (no prefs row) | Backend auto-materializes defaults; frontend treats empty `enabledModules` as "show defaults" |
