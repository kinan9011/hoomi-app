# Phase 90: Settings + Dashboard-config - Context

**Gathered:** 2026-07-05
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous --auto, smart discuss accepted agent's discretion)

<domain>
## Phase Boundary

Add two configuration screens to the Printing feature: (1) a per-group Settings screen (low-stock threshold, analytics window months, history retention months) and (2) a per-user Dashboard-config screen (drag-and-drop reorder + visibility toggle for the 7 dashboard widgets). Then wire the dashboard config into `printing_dashboard_screen` so hidden widgets render nothing, and render the `hasPrinters` boolean from the analytics/time endpoint (divergence #24).

## Scope Boundary

**In scope (this phase):**
- Settings screen (`printing_settings_screen.dart`): view + edit GET/PUT `/printing/settings`. Edit form with 3 fields, validation per spec bounds.
- Settings entry point: a button in the printing home/settings sheet that navigates to the settings screen.
- Dashboard-config screen (`printing_dashboard_config_screen.dart`): view + edit `GET/PUT /printing/dashboard-config`. Uses `ReorderableListView` for drag-and-drop reorder, SwitchListTile for visibility toggle.
- Dashboard-config entry point: same settings sheet.
- Wire config into `printing_dashboard_screen`: gate each widget's render on its `visible` flag from the loaded config.
- Render `hasPrinters` boolean in the analytics time widget (divergence #24).
- New ARB keys (en + ar).
- Routes registered.

**Out of scope (later phases):**
- Per-widget customization beyond visibility + order (no per-widget settings).
- Reset to defaults action (deferred — explicit defaults are in the spec; can re-PUT if needed).
- Bulk operations on dashboard config (single-user only).

</domain>

<decisions>
## Implementation Decisions

### Settings screen
- Form layout: 3 fields stacked vertically — `lowStockThreshold` (slider 0.0–1.0, step 0.05), `analyticsWindowMonths` (number input, 1–120), `historyRetentionMonths` (number input, 1–120).
- Show current values from GET on load.
- Save button disabled until dirty OR submitting.
- On save: PUT full body (all 3 fields), then refresh state.
- Empty/skeleton state on initial load.
- Reachable from printing home/settings sheet.

### Dashboard-config screen
- Use `ReorderableListView.builder` with 7 widget rows.
- Each row: drag handle + widget name + visibility Switch.
- Reorder triggers local state update + auto-save (PUT with new full order array).
- Toggle visibility triggers local state update + auto-save.
- Show toast/snackbar on save error.

### Dashboard wiring
- `printing_dashboard_screen.dart` fetches dashboard-config on load (one-shot).
- Render each widget conditionally on its `visible` flag.
- Order in dashboard-config controls the order of widgets in the screen.
- Default widgets (when no config exists): all 7 visible in declared order.

### Analytics time widget (`hasPrinters`)
- Per divergence #24: `byPrinter` array is always present (possibly empty); distinguish "no printers" from "printers with no completed jobs" via the explicit `hasPrinters` boolean.
- If `hasPrinters == false`: show "No printers registered yet" empty state in the time-by-printer widget.
- If `hasPrinters == true` but `byPrinter` is empty: show "No completed prints yet" empty state.
- If `byPrinter` has entries: show as before.

### Settings sheet (entry point)
- Single sheet showing both "Settings" and "Dashboard widgets" entries.
- Each entry → respective screen.

### Controller pattern
- `printing_settings_controller.dart` — AsyncNotifier exposing `state` (current settings) + `save(...)`.
- `printing_dashboard_config_controller.dart` — AsyncNotifier exposing `state` (list of WidgetConfig) + `toggleVisibility(id)` + `reorder(oldIndex, newIndex)`.

</decisions>

## Existing Code Insights

### Reusable Assets
- `PrintingApiPaths` constants added in Phase 88: `settings`, `dashboard-config`.
- `_guard` from Phase 88 — handles HTTP error mapping.
- Existing printing screens pattern (printing_materials_screen, printing_printers_list_screen from Phase 89).
- `printing_dashboard_screen.dart` — target of the wiring changes.
- `printing_analytics_*` widgets — target of the `hasPrinters` rendering.
- `HoomiListTile`, `HoomiCard`, `HoomiFormSheet` from established UI components.

### Established Patterns
- AsyncNotifier from Riverpod 2.x.
- Form validation per field via `TextFormField.validator`.
- AppLocalizations for all strings.
- Route registration in `lib/core/routing/app_router.dart`.
- ARB keys `printingXxxYyy` convention.

### Integration Points
- `printing_dashboard_screen.dart` must read dashboard-config and conditionally render.
- `printing_analytics_*` widgets must read `hasPrinters` from analytics/time response (model field added in Phase 88).

</code_context>

<specifics>
## Specific Ideas

- ReorderableListView should use `proxyDecorator` to elevate the dragged item — match Material 3 behavior.
- Settings form should show a "Reset to defaults" action that PUTs {0.10, 3, 12} — quick win, simple.
- Settings sheet entry from printing home should use a settings icon, not a button (cleaner in a header).

</specifics>

<deferred>
## Deferred Ideas

- "Reset to defaults" can be added in a later polish pass if time allows; not in this phase's scope.
- Per-widget settings (e.g., consumption chart month range override) — not in spec.

</deferred>