# Phase 8: Settings and Profile - Context

**Gathered:** 2026-05-13
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 8 delivers user account management and app preference screens: a profile screen (read-only view + edit screen), a change-password flow, an app settings screen (theme, language, notifications, server URL), and an about screen. All new screens are wired into the existing router and navigation shell. No payment or subscription logic is implemented — the server URL gate is a stub that Phase 9 will activate.

</domain>

<decisions>
## Implementation Decisions

### Profile Screen Layout
- **D-01:** Profile screen is read-only by default. A top-right Edit button pushes to a dedicated Edit Profile screen with a form.
- **D-02:** Avatar is display-only — no upload UI in Phase 8. Show the avatar if the backend returns one; fall back to user initials in a colored circle.
- **D-03:** Profile fields: display name (editable) and email address (read-only). No phone or extra fields.

### Password Change Flow
- **D-04:** Password change lives under the Settings screen in an Account section, not on the Profile screen.
- **D-05:** Change password opens a dedicated ChangePasswordScreen. Form requires three fields: current password, new password, and confirm new password.

### Theme and Language Storage
- **D-06:** Theme preference is persisted via SharedPreferences. A `ThemeModeNotifier` (Riverpod) reads the preference on startup and writes on change. The root `MaterialApp.themeMode` listens to this provider.
- **D-07:** Settings screen offers three theme options: Light, Dark, System (follows device OS).
- **D-08:** Language switching is live (same session). A `LocaleNotifier` updates `MaterialApp.locale` immediately — no app restart required.

### Server URL Field (Gated)
- **D-09:** The server URL field in Settings is gated by the self-hosted subscription tier (to be enforced in Phase 9).
- **D-10:** In Phase 8, the field is always visible but rendered as read-only/disabled with a stub gate. Phase 9 wires up the real subscription check and enables editing for qualifying users.

### Claude's Discretion
- Notification preference toggle behavior (on/off or granular) — follow the design reference or apply standard "master toggle" pattern.
- About screen exact content (links, store version, legal text) — follow platform conventions; include OSS licenses page via Flutter's `LicensePage`.
- Settings screen visual grouping (sections) — use `ListTile`-based sections consistent with the rest of the app.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Design Specification
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-more.jsx` — Settings and profile visual reference for Phase 8 (cited from Phase 1 CONTEXT.md). Governs layout, visual hierarchy, and field arrangement.

### Planning Scope
- `.planning/ROADMAP.md` §"Phase 8: Settings and Profile" — Plans 8.1–8.4, requirements SETT-01 to SETT-04.
- `.planning/REQUIREMENTS.md` §"Settings and Profile" — SETT-01 to SETT-04 requirement definitions.

### Prior Phase Context
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md` — Established patterns: feature structure, repository pattern, localization rules.

### Current Code
- `lib/core/theme/app_theme.dart` — `AppTheme.lightTheme` and `AppTheme.darkTheme` defined. `ThemeMode` switching infrastructure must hook into `MaterialApp` here.
- `lib/core/theme/hoomi_colors.dart` — Color tokens used by both themes.
- `lib/core/routing/app_router.dart` — `/profile` and `/settings` routes already defined (placeholders). Phase 8 replaces these with real screens.
- `lib/features/profile/ui/profile_screen.dart` — Current placeholder to be replaced.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `AppTheme.lightTheme` / `AppTheme.darkTheme` — Ready-made `ThemeData` instances. `ThemeModeNotifier` only needs to supply the `ThemeMode` enum value.
- `HoomiCard` widget — Available for settings section cards if needed.
- `LoadingView`, `ErrorView`, `EmptyStateView` — Standard state widgets applicable to profile loading.
- Existing localization keys: `password`, `forgotPassword`, `showPassword`, `hidePassword`, `profile`, `settings` already defined in `app_en.arb` / `app_ar.arb`.

### Established Patterns
- Feature code under `lib/features/{feature}/models`, `data`, `ui`.
- Hand-crafted Dio repositories — no generated OpenAPI clients.
- Riverpod for state management (consistent with Phases 5–7).
- All user-facing copy localized in English and Arabic.
- Placeholder screens exist for both `/profile` and `/settings`; Phase 8 replaces them.

### Integration Points
- `lib/main.dart` — Must be updated to accept `ThemeMode` and `Locale` from Riverpod providers and pass them to `MaterialApp`.
- `lib/core/routing/app_router.dart` — Settings and profile route builders need to point to the new screens.
- Backend profile API — `SettingsRepository` (Plan 8.1) wraps profile GET/PUT and password-change endpoints. Researcher should confirm exact endpoints.

</code_context>

<specifics>
## Specific Ideas

- The profile design reference (`screens-more.jsx`) was identified in Phase 1 as the canonical visual guide for this screen. Implementer must consult it for layout before writing UI code.
- Server URL field: render as a disabled `TextFormField` with a lock icon or "Requires self-hosted plan" caption. Phase 9 enables it.

</specifics>

<deferred>
## Deferred Ideas

- Avatar upload (pick from gallery / camera) — deferred beyond Phase 8. Phase 8 shows avatar read-only.
- Granular notification preferences (per-event toggles) — scope if needed after design reference review; otherwise a simple master toggle is fine.
- Two-factor authentication — new capability, belongs in a future security phase.

</deferred>

---

*Phase: 8-Settings and Profile*
*Context gathered: 2026-05-13*
