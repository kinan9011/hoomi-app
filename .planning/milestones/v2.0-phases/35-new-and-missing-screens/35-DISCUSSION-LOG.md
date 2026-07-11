# Phase 35: New & Missing Screens - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-19
**Phase:** 35-new-and-missing-screens
**Areas discussed:** Splash & auth flow, Onboarding persistence, NoCollections detection, ConfirmDelete migration scope

---

## Splash & Auth Flow

### Q1: Splash/loading integration

| Option | Description | Selected |
|--------|-------------|----------|
| Splash replaces /loading | SplashScreen IS the /loading route; timer + auth concurrent | ✓ |
| Separate /splash route | GoRouter always redirects to /splash first, suppresses auth redirects | |
| Pre-router widget layer | Stack overlay on MaterialApp before GoRouter active | |

**User's choice:** Splash replaces /loading (Recommended)

### Q2: First-run routing

| Option | Description | Selected |
|--------|-------------|----------|
| Router redirect checks firstRun provider | unauthenticated + firstRun → /onboarding; consistent with existing auth redirects | ✓ |
| SplashScreen navigates conditionally | Splash reads flag and calls context.go() after timer | |

**User's choice:** Router redirect checks firstRun provider (Recommended)

### Q3: Post-onboarding destination

| Option | Description | Selected |
|--------|-------------|----------|
| Always /login | Onboarding marks firstRun=false then → /login | ✓ |
| /login or /register based on choice | Final step has two CTAs | |

**User's choice:** Always /login (Recommended)

---

## Onboarding Persistence

### Q1: Storage mechanism

| Option | Description | Selected |
|--------|-------------|----------|
| SharedPreferences | Already in pubspec; simple non-sensitive flag | ✓ |
| flutter_secure_storage | Already used for auth; overkill for boolean | |
| You decide | Researcher picks approach | |

**User's choice:** SharedPreferences (Recommended)

### Q2: Provider pattern

| Option | Description | Selected |
|--------|-------------|----------|
| AsyncNotifier | Matches existing Notifier patterns; properly handles async SharedPreferences | ✓ |
| Plain Provider at startup | SharedPreferences passed via ProviderScope overrides | |

**User's choice:** AsyncNotifier (Recommended)

---

## NoCollections Detection

### Q1: Where the check lives

| Option | Description | Selected |
|--------|-------------|----------|
| Dashboard screen guard | DashboardScreen checks activeGroupNotifierProvider; renders NoCollectionsScreen inline | ✓ |
| GoRouter redirect | Router checks collections count post-auth; requires synchronous provider (tricky) | |
| Shell-level guard | AdaptiveShell checks group count on mount | |

**User's choice:** Dashboard screen guard (Recommended)

### Q2: CTA behavior

| Option | Description | Selected |
|--------|-------------|----------|
| Navigate to existing screens | Create → /settings/collection; Join → /settings/invites | ✓ |
| Open bottom sheets inline | Create/Join open modal sheets directly | |

**User's choice:** Navigate to existing screens (Recommended)

---

## ConfirmDelete Migration Scope

### Q1: Migration breadth

| Option | Description | Selected |
|--------|-------------|----------|
| Build widget + migrate all 3 known dialogs | ItemDeleteDialog, LocationDeleteDialog, TagDeleteDialog | ✓ |
| Build widget only | Leave existing AlertDialogs in place for future phases | |
| Build widget + migrate all AlertDialogs | Full audit across app | |

**User's choice:** Build widget + migrate all 3 known dialogs (Recommended)

### Q2: Widget location

| Option | Description | Selected |
|--------|-------------|----------|
| lib/core/widgets/ | Alongside empty_state_view.dart; shared utility | ✓ |
| lib/features/shared/ | New folder, doesn't exist yet | |

**User's choice:** lib/core/widgets/ (Recommended)

---

## Claude's Discretion

- Onboarding illustration placeholder art (colored containers/shapes matching design prototype spirit)
- LocationDetail breadcrumb depth — API call chain vs local tree traversal (researcher to decide)
- TagDetail pagination approach — offset vs cursor (based on existing items_controller patterns)
- AppRoute constant naming for new routes

## Deferred Ideas

None — discussion stayed within phase scope.
