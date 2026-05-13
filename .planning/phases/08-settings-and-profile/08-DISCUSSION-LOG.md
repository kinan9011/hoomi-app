# Phase 8: Settings and Profile - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-13
**Phase:** 8-Settings and Profile
**Areas discussed:** Profile screen layout, Password change flow, Theme & language storage, Gated server URL field

---

## Profile Screen Layout

| Option | Description | Selected |
|--------|-------------|----------|
| Read-only + Edit button | Profile shows name, email, avatar read-only. Edit button pushes to a dedicated Edit Profile screen. | ✓ |
| Inline editing | Tap any field to edit in place. Save/cancel per-field or globally. | |
| You decide | Leave layout choice to implementer based on design reference. | |

**User's choice:** Read-only + Edit button

---

| Option | Description | Selected |
|--------|-------------|----------|
| Yes — pick from gallery/camera | User can tap avatar to replace it. Calls profile update API with new photo. | |
| Display only | Avatar shown if backend returns one, no upload UI in Phase 8. | ✓ |
| Placeholder initials only | No avatar field — show user initials in a colored circle. | |

**User's choice:** Display only

---

| Option | Description | Selected |
|--------|-------------|----------|
| Name + email | Display name (editable) and email (read-only). | ✓ |
| Name, email, phone | Adds a phone field if backend supports it. | |
| Check the design reference | Pull exact fields from screens-more.jsx before implementation. | |

**User's choice:** Name + email

---

## Password Change Flow

| Option | Description | Selected |
|--------|-------------|----------|
| Button on profile screen → separate screen | "Change Password" button on profile pushes to ChangePasswordScreen. | |
| Button on profile screen → bottom sheet | Modal bottom sheet with the form. | |
| Under Settings screen | Password change lives in Settings under an Account section, not in Profile. | ✓ |

**User's choice:** Under Settings screen

---

| Option | Description | Selected |
|--------|-------------|----------|
| Current + new + confirm | Standard 3-field form. Validates current password before accepting new one. | ✓ |
| New + confirm only | No current password required. Simpler but less secure. | |
| Check the API | Let researcher verify what the backend expects. | |

**User's choice:** Current + new + confirm

---

## Theme & Language Storage

| Option | Description | Selected |
|--------|-------------|----------|
| SharedPreferences + Riverpod notifier | ThemeModeNotifier reads from SharedPreferences on startup, writes on change. Root MaterialApp.themeMode listens. | ✓ |
| Hive box | Same pattern but uses Hive. Consistent if other preferences already use Hive. | |
| Check existing storage pattern first | Let researcher identify what local storage the app already uses. | |

**User's choice:** SharedPreferences + Riverpod notifier

---

| Option | Description | Selected |
|--------|-------------|----------|
| Live-switch, same session | Changing locale updates LocaleNotifier. MaterialApp.locale rebuilds immediately. No restart. | ✓ |
| Restart to apply | Simpler code but poor UX. | |
| System language only | No in-app picker — follow device locale only. | |

**User's choice:** Live-switch, same session

---

| Option | Description | Selected |
|--------|-------------|----------|
| Light / Dark / System | Three-option selector. System follows device OS. | ✓ |
| Light / Dark only | No system option. User always picks explicitly. | |
| You decide | Leave to implementer. | |

**User's choice:** Light / Dark / System

---

## Gated Server URL Field

| Option | Description | Selected |
|--------|-------------|----------|
| Self-hosted subscription tier | Field only appears/is enabled when user has a self-hosted plan. Tied to Phase 9 subscription state. | ✓ |
| Always visible, edit requires subscription | Field shown but grayed out with paywall prompt if not on self-hosted plan. | |
| Admin/power-user toggle | Unlocked by an advanced settings toggle, independent of subscription. | |

**User's choice:** Self-hosted subscription tier

---

| Option | Description | Selected |
|--------|-------------|----------|
| Always visible but disabled (stub gate) | Show field as read-only with placeholder. Phase 9 wires up real subscription check. | ✓ |
| Always editable in Phase 8 | Skip gate entirely now; Phase 9 adds it. | |
| Hide the field entirely until Phase 9 | Don't render URL field at all in Phase 8. | |

**User's choice:** Always visible but disabled (stub gate)

---

## Claude's Discretion

- Notification preference toggle behavior (on/off vs granular per-event toggles)
- About screen exact content (links, store version, legal text) — platform conventions + Flutter LicensePage
- Settings screen visual grouping/sections

## Deferred Ideas

- Avatar upload (pick from gallery/camera) — deferred beyond Phase 8
- Granular notification preferences (per-event toggles)
- Two-factor authentication — future security phase
