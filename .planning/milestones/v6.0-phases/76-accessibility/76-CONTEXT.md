# Phase 76: Accessibility - Context

**Gathered:** 2026-06-14
**Status:** Ready for planning

<domain>
## Phase Boundary

The app is navigable by screen readers, respects system text scaling, provides meaningful chart descriptions, and never leaves users without a barcode entry alternative. This phase is a cross-cutting accessibility pass — no new features, only widget annotation and layout fixes.

</domain>

<decisions>
## Implementation Decisions

### Semantics Label Strategy (A11Y-01)
- Wrap bare GestureDetector/InkWell/IconButton with `Semantics(label: ..., button: true)` where no existing semantic label exists
- Labels use l10n strings: add new ARB keys only for chart/scanner; reuse existing keys for standard actions (delete, edit, close, etc.)
- Scope: food, shopping, recipes, supplies, subscription_tracker, analytics, notifications, admin modules (items feature already has Semantics coverage)
- IconButton with `tooltip:` already self-labels via Flutter's tooltip-to-semantics bridge; only bare icon buttons (no tooltip) need explicit wrapping

### fontSize Scope (A11Y-02)
- Exclude `core/theme/*.dart` from violations — those files ARE the TextStyle definitions (expected to have fontSize values)
- Fix feature UI widgets that use bare `TextStyle(fontSize: N)` directly instead of theme styles
- `adaptive_shell.dart` nav label sizes (11, 9): replace with `Theme.of(context).textTheme.labelSmall` / custom theme style
- Do NOT add `textScaleFactor` overrides anywhere — that defeats the scaling purpose

### Chart Semantics Labels (A11Y-03)
- Wrap each fl_chart widget in `Semantics(label: ...)` with a summary label
- Format: `'{Chart type}: {metric name}, {data point 1 label} {value}, {data point 2 label} {value}, ...'` (up to 5 data points)
- Labels built inline with data values (not l10n for the data portion)
- Add l10n ARB keys only for chart type prefix strings: `semanticsBarChart`, `semanticsLineChart`, `semanticsPieChart`, `semanticsDonutChart`

### Scanner Manual Entry UI (A11Y-04)
- Add a `TextFormField` for manual barcode/ISBN entry directly below the camera preview in `scanner_screen.dart`
- Field always visible (not behind a toggle or bottom sheet)
- Keyboard submit (action: TextInputAction.search) triggers same scan result callback as camera scan
- Reference `desktop_scanner_fallback.dart` existing pattern for the text field widget shape

### Claude's Discretion
- Exact l10n key names for new semantics ARB strings
- Whether to extract a shared `_ChartSemantics` helper or annotate inline per chart file
- Order of data points in chart label strings (chronological preferred)

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/widgets/loading_view.dart:16` — existing `Semantics()` wrapper pattern
- `lib/features/items/ui/widgets/attachment_*.dart` — mature Semantics + ExcludeSemantics pattern to reference
- `lib/features/scanner/ui/widgets/desktop_scanner_fallback.dart` — existing manual-entry fallback widget
- `lib/features/food/ui/widgets/food_barcode_field.dart` — existing barcode text field component
- l10n already has `payGuardUpgradeSemantics` and `printingWeightGaugeSemantics` as parametrized semantic label patterns

### Established Patterns
- `Semantics(label: l10n.someKey, button: true, child: GestureDetector(...))` is the established wrapping pattern
- Theme text styles accessed via `Theme.of(context).textTheme.bodyMedium` etc.
- ARB parametrized strings used for dynamic semantic labels: `String chartSemantics(String type, String data)`

### Integration Points
- 9 fl_chart files: `analytics/` (donut, line, bar), `subscription_tracker/` (spend_breakdown, monthly_expense), `shopping/` (spending_chart), `printing/` (material_donut, spend_chart, consumption_chart)
- `scanner_screen.dart` — mobile scanner UI file to modify
- `adaptive_shell.dart:539,556` — nav label fontSize hardcoding to fix

</code_context>

<specifics>
## Specific Ideas

No specific visual design requirements — this is a functional accessibility pass. All changes must be non-visual (invisible to sighted users in normal use).

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
