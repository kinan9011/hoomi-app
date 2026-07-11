---
phase: 63-printing-ui-screens
plan: 02
status: complete
---

# 63-02 Summary — Chart + Card Widgets

## Completed

### Task 1: Chart Widgets

- `lib/features/printing/ui/widgets/printing_consumption_chart.dart` — BarChart over `List<ConsumptionMonth>` (.month / .weightUsedG fields); empty-list guard; Semantics wrapper
- `lib/features/printing/ui/widgets/printing_spend_chart.dart` — LineChart with gradient area fill over `List<QuarterlySpend>` (.quarter / .amount fields); empty-list guard; Semantics wrapper
- `lib/features/printing/ui/widgets/printing_material_donut.dart` — PieChart + legend over `List<MaterialBreakdown>` (.material / .weightG fields); empty-list guard; Semantics wrapper; 5-color palette cycling accent→success→info→warning→danger

### Task 2: Card/Row Widgets

- `lib/features/printing/ui/widgets/printing_spool_card.dart` — ConsumerWidget; HoomiCard + color swatch (via `spool.filament?.colorHex`); PrintingWeightGauge; Semantics; density-aware padding; hex parse guard
- `lib/features/printing/ui/widgets/printing_low_stock_row.dart` — StatelessWidget; warning-tinted row (colors.warning 0.12 alpha bg); display-only (no onTap)
- `lib/features/printing/ui/widgets/printing_filament_card.dart` — ConsumerWidget; HoomiCard + color swatch; _typeBadge (filament=surfaceAlt/inkSoft, resin=info 0.12/info); Semantics; density-aware padding; hex parse guard
- `lib/features/printing/ui/widgets/printing_weight_gauge.dart` — STUB (minimal class; will be replaced by 63-01 merge)

## Key Decisions

- **Model field names differ from plan spec**: SpoolOut uses `weightRemaining`/`weightTotal` (not `remainingWeightG`/`initialWeightG`); `colorHex` is on `filament` (FilamentOut), not directly on SpoolOut
- **L10n keys not generated**: The ARB file has printing.* keys added in phase 62 but flutter gen-l10n hasn't run. Used plain string literals for all printing-specific text (chart semantics, "g total", "Unknown filament", "g low")
- **SideTitleWidget used** for fl_chart 0.70.x axis labels (not raw Text)
- **PieTouchData(enabled: false)** prevents interaction issues on PieChart
- **Option A chosen** for weight gauge dependency: minimal stub created so analyze passes before 63-01 merges

## flutter analyze

All 6 widget files: `No issues found!`

## Verification

- SizedBox.shrink guards: ✓ (3 each in consumption/spend charts, 2 in donut)
- Semantics wrappers: ✓ (1 per chart + spool_card + filament_card)
- hex replaceAll guards: ✓ (1 each in spool_card + filament_card)
