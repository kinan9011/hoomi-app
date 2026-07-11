# Phase 32: UI Completeness Audit Against Design Handoff - Context

**Gathered:** 2026-05-17
**Status:** Ready for planning

<domain>
## Phase Boundary

Systematically verify every route, screen, feature, option, button, modal, dialog, navigation element, and back button from UI_FUNCTIONALITY_DESIGN_HANDOFF.md exists and is functional in the Flutter app. Produce a comprehensive gap analysis report with coverage scores per section and actionable fix recommendations.

**Canonical reference:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/frontend/UI_FUNCTIONALITY_DESIGN_HANDOFF.md`

</domain>

<decisions>
## Implementation Decisions

### Audit Scope
- Exclude compatibility/legacy routes (`/collection/*`, `/settings/auth`, `/admin/roles`) — backwards-compat redirects, not distinct features
- Web-only features (keyboard shortcuts, URL label/QR routes) audited but flagged as platform-adapted — Flutter uses different interaction patterns
- Exclude URL alias redirect routes (`/assets/:id`, `/a/:id`) — these redirect to `/item/:id`
- Public landing page (`/`) included but marked low-priority — Flutter may handle onboarding differently

### Verification Depth
- "Exists" = route registered in GoRouter + screen widget class renders
- "Functional" = core actions callable — buttons/forms trigger correct controller methods (static analysis, not runtime)
- Modals/dialogs verified by: dialog class exists AND is invoked from expected trigger
- Permission/subscription gating verified by: permission checks exist in code (grep for role/subscription guards)

### Gap Report Structure
- Report organized by handoff section (Auth, Dashboard, Inventory, Reports, Settings, Admin, Account) for easy cross-reference
- 3 severity levels: Critical (route/screen missing), Major (key feature/action missing), Minor (UI detail/option missing)
- Include code references (file path and line number) for each verified item
- Brief one-line fix recommendation per gap

### Execution Approach
- Parallel agent per handoff section — spawn agents for each major section simultaneously
- Reusable component behavior cross-referenced during section audits (sidebar, search, scanner verified where used)
- Score format: percentage coverage per section + overall (e.g., "Auth: 95% (19/20)")
- Output: `.planning/phases/32-ui-completeness-audit/32-AUDIT-REPORT.md`

### Claude's Discretion
- Internal audit tooling choices (grep patterns, static analysis approach)
- Grouping of minor findings within sections

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- GoRouter route definitions in `lib/src/routing/`
- 14 feature modules in `lib/src/features/` (auth, dashboard, items, locations, scanner, settings, profile, maintenance, calendar, analytics, reports, admin, notifications, search)
- Adaptive shell: `lib/core/routing/adaptive_shell.dart`, `module_drawer.dart`, `navigation_destinations.dart`
- Admin shell: `lib/features/admin/ui/admin_shell.dart`

### Established Patterns
- Feature-first clean architecture with controllers (StateNotifier), repositories (Dio), and Freezed models
- Screen files named `*_screen.dart`, dialogs `*_dialog.dart`, modals `*_modal.dart`
- Permission checks via subscription/role guard patterns

### Integration Points
- Route definitions connect screens to navigation
- Controllers connect UI actions to repository methods
- Permission providers gate UI visibility

</code_context>

<specifics>
## Specific Ideas

- Design handoff has ~70+ routes organized into 8 major sections
- Route inventory in handoff provides complete checklist of expected paths
- Reusable component section (sidebar, search, scanner, modals) requires cross-cutting verification
- Permission and subscription rules section defines gating requirements

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope

</deferred>
