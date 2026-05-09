# Phase 03: Adaptive Shell and Navigation - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-09T10:20:20+02:00
**Phase:** 03-Adaptive Shell and Navigation
**Areas discussed:** Auth route behavior, Adaptive shell feel, Module drawer content, Placeholder screens

---

## Auth Route Behavior

| Question | Options Presented | Selected |
|----------|-------------------|----------|
| After a logged-out user opens a protected route, what should happen after successful login? | Restore intended route; Always Dashboard; Restore tabs only; Other | Restore intended route |
| How should authenticated users be handled if they manually open auth-only routes like `/login`, `/register`, or `/verify-2fa`? | Redirect to Dashboard; Redirect to last active tab; Allow login/register, block only verify-2fa; Other | Redirect to Dashboard |
| What should the router do while auth state is still checking the stored session? | Hold a loading route/screen; Optimistically show login; Optimistically show requested route; Other | Hold a loading route/screen |
| How should 2FA-required state route? | Force `/verify-2fa` only; Stay on attempted route with modal; Return to login; Other | Force `/verify-2fa` only |

**Notes:** Protected deep links should be restored after login when valid. Dashboard is the fallback destination. Auth screens remain outside the authenticated shell.

---

## Adaptive Shell Feel

| Question | Options Presented | Selected |
|----------|-------------------|----------|
| On desktop (`>=900dp`), should module navigation be permanently visible or opened on demand? | Permanent sidebar with tabs + modules; Primary sidebar only, modules in drawer; Rail plus temporary drawer; Other | Permanent sidebar with tabs + modules |
| On tablet (`600-899dp`), how should modules be reached? | NavigationRail + hamburger drawer; Expanded rail with modules below; Bottom navigation + drawer; Other | NavigationRail + hamburger drawer |
| On phone (`<600dp`), where should the module drawer live? | App bar hamburger + bottom tabs; Drawer gesture only; Modules as a bottom sheet; Other | App bar hamburger + bottom tabs |
| Should each tab keep its own navigation history when switching tabs? | Preserve per-tab stacks; Single shared stack; Preserve only selected tab; Other | Preserve per-tab stacks |

**Notes:** Desktop integrates modules into a permanent sidebar. Tablet and phone keep the five primary tabs as the main navigation surface and expose modules through a hamburger drawer.

---

## Module Drawer Content

| Question | Options Presented | Selected |
|----------|-------------------|----------|
| Which module set should Phase 3 show? | MVP + planned modules; MVP modules only; Inventory only until implemented; Other | MVP + planned modules |
| How should locked or not-yet-implemented modules behave on tap? | Open placeholder route; Show disabled item only; Show upgrade prompt; Other | Open placeholder route |
| What module metadata should be hardcoded for Phase 3 placeholders? | Label, icon, route, section, status; Only label and route; Full product model now; Other | Label, icon, route, section, status |
| Where should Settings and Sign out live? | Drawer/sidebar footer; Profile tab only; Both drawer footer and Profile; Other | Drawer/sidebar footer |

**Notes:** Subscription gating remains out of scope for this phase. Module definitions should stay simple and placeholder-oriented.

---

## Placeholder Screens

| Question | Options Presented | Selected |
|----------|-------------------|----------|
| How rich should the five primary tab placeholders be? | Lightweight coming-next pages; Plain centered title only; Design-preview mock screens; Other | Lightweight coming-next pages |
| Should placeholders use one reusable screen component or separate bespoke screens? | Reusable placeholder component; Separate simple screens; Mixed; Other | Reusable placeholder component |
| Should placeholder routes be deep-linkable now? | Yes, all tab and module placeholders; Only five primary tabs; No, shell navigation only; Other | Yes, all tab and module placeholders |
| How should unavailable actions look on placeholders? | Visible but disabled; Hide actions entirely; Enabled but toast/snackbar; Other | Visible but disabled |

**Notes:** Placeholders should feel intentional but avoid implementing later phase feature surfaces.

---

## the agent's Discretion

None. The user selected explicit options for every discussed decision.

## Deferred Ideas

- Subscription gating and upgrade prompts for locked modules — Phase 9.
- Real feature content for Dashboard, Items, Scanner, Analytics, Profile, Settings, and modules — later feature phases.
