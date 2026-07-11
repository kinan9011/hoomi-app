---
phase: 78
name: Utilities Foundation
status: approved
date: 2026-06-20
tool: none
design_system: HoomiColors ThemeExtension + HoomiSpacing + HoomiDensity
---

# UI-SPEC: Phase 78 — Utilities Foundation

## 1. Screen Inventory

| ID | Screen | Route | Entry |
|----|--------|-------|-------|
| S1 | UtilitiesDashboardScreen | `/utilities` | Shell tab (index after Printing) |
| S2 | MeterFormScreen (create) | `/utilities/meters/create` | FAB on S1 |
| S3 | MeterFormScreen (edit) | `/utilities/meters/:id/edit` | Meter card overflow menu |
| S4 | MeterDetailScreen | `/utilities/meters/:id` | Meter card tap |

S4 is a thin detail view showing all meter fields; it exists to satisfy the edit/delete entry point without overloading S1. It does NOT show readings (Phase 79).

---

## 2. Design System

**No shadcn.** Flutter project — design system is `HoomiColors` ThemeExtension + `HoomiSpacing` static constants + `HoomiDensity` extension.

Access pattern (mandatory on every screen):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
final density = ref.watch(appearanceNotifierProvider).density;
```

---

## 3. Spacing Scale

Source: `lib/core/theme/hoomi_spacing.dart` (pre-populated — no overrides for this phase).

| Token | Value | Use in this phase |
|-------|-------|-------------------|
| `HoomiSpacing.xs` | 4dp | Icon-to-label gap in meter type chips |
| `HoomiSpacing.sm` | 8dp | Between meter cards in list |
| `HoomiSpacing.md` | 16dp | Screen horizontal padding (compact), form field vertical gap |
| `HoomiSpacing.lg` | 24dp | Section header top padding, dialog content padding |
| `HoomiSpacing.xl` | 32dp | Screen horizontal padding (expanded), bottom sheet top padding |
| `HoomiSpacing.xl2` | 48dp | Between major list sections |
| `HoomiSpacing.xl3` | 64dp | Empty state top/bottom insets |
| `HoomiSpacing.radiusMd` | 8dp | Meter card border radius |
| `HoomiSpacing.radiusLg` | 12dp | Bottom sheet corner radius |
| `HoomiSpacing.radiusXl` | 16dp | Icon grid item border radius (form screen) |

Density-responsive values: use `density.cardPad` for meter card internal padding, `density.gap` for inter-section spacing, `density.listItemHeight` for section header row height.

Touch targets: minimum 44dp height for all tappable rows (enforced by `density.listItemHeight` minimum of 56dp).

---

## 4. Typography

Source: Flutter `TextTheme` + inline overrides matching printing_dashboard_screen pattern.

| Role | Size | Weight | Color token | Use |
|------|------|--------|-------------|-----|
| Screen title | 28sp | w600 | `colors.ink` | SliverAppBar title ("Utilities") |
| Section header | 16sp | w600 | `colors.inkSoft` | Group headers (Electricity, Gas, Water…) |
| Meter name | 16sp | w600 | `colors.ink` | Primary label in meter card |
| Meter unit / notes | 14sp | w400 | `colors.inkMuted` | Secondary label in meter card |
| Form label | 14sp | w600 | `colors.inkSoft` | TextField labels |
| Form input | 16sp | w400 | `colors.ink` | TextField input text |
| CTA button | 16sp | w600 | `colors.accentInk` | FilledButton text |
| Empty state title | 20sp | w600 | `colors.ink` | EmptyStateView heading |
| Empty state body | 14sp | w400 | `colors.inkMuted` | EmptyStateView subtitle |

**2 weights only: w400 (body/secondary) and w600 (headings/emphasis/CTAs). 4 sizes: 14sp, 16sp, 20sp, 28sp.**

Line heights: body 1.5, headings 1.2 (Flutter defaults via `TextStyle` without explicit height = acceptable; explicit `height: 1.5` only needed where multi-line body wraps).

---

## 5. Color Contract

Source: `HoomiColors` (pre-populated from design system).

**60% dominant (bg layer):** `colors.bg` — Scaffold background, SliverAppBar pinned background uses `colors.bgRaised`.

**30% secondary (cards, sections):** `colors.surface` — Meter cards background. Section sticky headers use `colors.bg` with hairline bottom border (`colors.hairline`).

**10% accent — reserved for:**
- FAB background: `colors.accent`
- FAB icon: `colors.accentInk`
- FilledButton (primary CTA): `colors.accent` background, `colors.accentInk` text
- Selected icon in icon picker grid: `colors.accentSoft` background, `colors.accent` border
- Active meter type chip (selected): `colors.accentSoft` background, `colors.accent` label

**Semantic colors:**
- `colors.danger` — Delete confirmation text, danger FilledButton in confirmation sheet
- `colors.danger.withValues(alpha: 0.12)` — Delete button background tint
- `colors.success` — SnackBar success feedback tint (snackBar uses `SnackBar` with `backgroundColor: colors.success.withValues(alpha: 0.15)` and `colors.ink` text)
- `colors.warning` — Not used in Phase 78

**Type icon colors (fixed per type — not accent-palette-dependent):**

| Meter type | Icon | Color token |
|------------|------|-------------|
| electricity | `Icons.bolt` | `colors.warning` |
| gas | `Icons.local_fire_department` | `colors.danger` |
| water | `Icons.water_drop` | `colors.info` |
| heating | `Icons.thermostat` | `colors.warning` (amber range) |
| other | `Icons.devices_other` | `colors.inkMuted` |

These icon colors are semantic — they do not follow the user's accent palette. This is intentional for utility-type visual coding.

---

## 6. Screen Layouts

### S1 — UtilitiesDashboardScreen

**Widget type:** `ConsumerWidget`

**Scaffold structure:**
```
Scaffold
  floatingActionButton: FAB (add meter)
  body: SafeArea
    RefreshIndicator
      LayoutBuilder (breakpoint-responsive horizontal padding)
        CustomScrollView
          SliverAppBar (pinned, bgRaised, title "Utilities")
            actions: [IconButton add (same as FAB — redundant entry point)]
          SliverPadding
            SliverList → grouped meter sections
```

**Grouped list structure:**
- For each MeterType that has at least 1 meter: render a sticky `SectionHeader` + list of `MeterCard` widgets
- Section order: electricity → gas → water → heating → other
- Sections with zero meters are hidden entirely
- Each `MeterCard` has bottom padding `HoomiSpacing.sm`

**Horizontal padding by breakpoint:**
- compact: `HoomiSpacing.md` (16dp)
- medium: `HoomiSpacing.lg` (24dp)
- expanded: `HoomiSpacing.xl` (32dp)

**Bottom padding:** `HoomiSpacing.xl2` (48dp) so FAB doesn't obscure last card.

---

### S2/S3 — MeterFormScreen (create + edit)

**Widget type:** `ConsumerStatefulWidget` (needs TextEditingControllers + FocusNodes)

**Scaffold structure:**
```
Scaffold
  appBar: AppBar
    title: "Add Meter" (create) | "Edit Meter" (edit)
    actions: [if edit mode: IconButton delete (danger color)]
  body: SafeArea
    SingleChildScrollView
      Padding (HoomiSpacing.md horizontal, HoomiSpacing.lg top)
        Column
          _TypeChipRow (horizontal scroll of 5 type chips)
          SizedBox(height: HoomiSpacing.md)
          TextField: Name (required)
          SizedBox(height: HoomiSpacing.md)
          TextField: Unit (required, e.g. kWh, m³)
          SizedBox(height: HoomiSpacing.md)
          _IconPickerGrid (type auto-suggestion + override)
          SizedBox(height: HoomiSpacing.md)
          TextField: Notes (optional, maxLines: 3)
          SizedBox(height: HoomiSpacing.xl)
          FilledButton: "Save Meter" (create) | "Save Changes" (edit)
          SizedBox(height: HoomiSpacing.xl2)
```

**Type chip row:** horizontal `SingleChildScrollView` > `Row` of 5 `FilterChip` widgets. Selected chip: `accentSoft` background + `accent` border + `accent` label. Unselected: `surface` background + `hairline` border + `inkSoft` label. Each chip has type icon at 16dp leading.

**Icon picker grid:** 2-row horizontal scroll of predefined icon options. Auto-selects based on chosen type. Grid item size: 48×48dp, `radiusXl` corners. Selected: `accentSoft` bg + `accent` 2dp border. Unselected: `surfaceAlt` bg + `hairlineSoft` border. Icon size: 24dp, `inkSoft` color (selected: `accent`).

Predefined icon pool (12 icons): `bolt`, `local_fire_department`, `water_drop`, `thermostat`, `devices_other`, `electric_meter`, `gas_meter`, `heat_pump`, `solar_power`, `wind_power`, `battery_charging_full`, `power`.

**Inline validation (on blur):**
- Name empty → "Name is required"
- Unit empty → "Unit is required"
- Type not selected → "Select a meter type"
- Errors displayed as `errorText` on InputDecoration; no inline toast.

---

### S4 — MeterDetailScreen

**Widget type:** `ConsumerWidget`

**Scaffold structure:**
```
Scaffold
  appBar: AppBar
    title: meter.name
    actions:
      IconButton(tooltip: l10n.utilitiesEditMeterTooltip, icon: pencil) → push S3
      IconButton(tooltip: l10n.utilitiesDeleteMeterTooltip, icon: trash, danger color) → show delete bottom sheet
  body: SafeArea
    Padding(HoomiSpacing.md)
      Column
        _MeterTypeChip (read-only display)
        SizedBox(height: HoomiSpacing.lg)
        _DetailRow(label: "Unit", value: meter.unit)
        Divider(color: colors.hairlineSoft)
        _DetailRow(label: "Icon", value: Icon widget)
        Divider(color: colors.hairlineSoft)
        if meter.notes != null:
          _DetailRow(label: "Notes", value: meter.notes)
```

---

## 7. Component Contracts

### MeterCard

```
Container
  decoration: BoxDecoration(
    color: colors.surface,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
    border: Border.all(color: colors.hairlineSoft, width: 1),
  )
  padding: EdgeInsets.all(density.cardPad)
  child: Row
    // Leading: type icon in colored circle
    Container(40×40, shape: circle, color: typeColor.withValues(alpha:0.12))
      Icon(typeIcon, size: 20, color: typeColor)
    SizedBox(width: HoomiSpacing.md)
    // Content
    Expanded
      Column(crossAxis: start)
        Text(meter.name, style: 16sp w600 colors.ink)
        SizedBox(height: HoomiSpacing.xs)
        Text(meter.unit, style: 14sp w400 colors.inkMuted)
        if meter.notes != null && meter.notes.isNotEmpty:
          SizedBox(height: HoomiSpacing.xs)
          Text(meter.notes, maxLines: 1, overflow: ellipsis, style: 14sp w400 colors.inkMuted)
    // Trailing: chevron
    Icon(Icons.chevron_right, color: colors.inkMuted, size: 20)
```

Tappable via `InkWell` wrapping the Container. `onTap` → push S4.

### MeterSectionHeader

Reuse existing `SectionHeader` widget:
```dart
SectionHeader(label: l10n.utilitiesSectionElectricity) // etc.
```
No action button on section headers in Phase 78.

### DeleteConfirmationSheet

Modal bottom sheet (not dialog — matches app-wide pattern per CONTEXT.md):
```
DraggableScrollableSheet
  Container(decoration: top radiusLg)
    Padding(HoomiSpacing.lg)
      Column
        Icon(Icons.delete_outline, size: 48, color: colors.danger)
        SizedBox(height: HoomiSpacing.md)
        Text("Delete [meter name]?", 20sp w600 colors.ink, textAlign: center)
        SizedBox(height: HoomiSpacing.sm)
        Text("This cannot be undone.", 14sp w400 colors.inkMuted, textAlign: center)
        SizedBox(height: HoomiSpacing.xl)
        FilledButton(
          style: danger fill (colors.danger bg, colors.accentInk text),
          onPressed: onConfirm,
          child: Text("Delete Meter"),
        )
        SizedBox(height: HoomiSpacing.sm)
        TextButton(onPressed: onCancel, child: Text(l10n.utilitiesDeleteMeterCancel))
        SizedBox(height: HoomiSpacing.lg)
```

### FAB

```dart
FloatingActionButton(
  tooltip: l10n.utilitiesAddMeterTooltip,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => context.push(AppRoutes.utilitiesMeterCreate),
  child: const Icon(Icons.add),
)
```

---

## 8. Copywriting Contract

All keys go into `lib/l10n/app_en.arb` (and mirror in `app_ar.arb`).

### Navigation & Titles

| Key | English |
|-----|---------|
| `utilities` | Utilities |
| `utilitiesTitle` | Utilities |

### Dashboard Screen

| Key | English |
|-----|---------|
| `utilitiesLoadingMeters` | Loading your meters… |
| `utilitiesErrorState` | Could not load meters. Check your connection and try again. |
| `utilitiesEmptyHeading` | No meters yet |
| `utilitiesEmptyBody` | Add your first meter to start tracking utilities. |
| `utilitiesEmptyCta` | Add Meter |
| `utilitiesAddMeterTooltip` | Add meter |
| `utilitiesRefreshError` | Could not refresh. Showing last data. |
| `utilitiesSectionElectricity` | Electricity |
| `utilitiesSectionGas` | Gas |
| `utilitiesSectionWater` | Water |
| `utilitiesSectionHeating` | Heating |
| `utilitiesSectionOther` | Other |

### Form Screen

| Key | English |
|-----|---------|
| `utilitiesAddMeterTitle` | Add Meter |
| `utilitiesEditMeterTitle` | Edit Meter |
| `utilitiesMeterNameLabel` | Name |
| `utilitiesMeterNameHint` | e.g. Main Electricity |
| `utilitiesMeterNameRequired` | Name is required |
| `utilitiesMeterUnitLabel` | Unit |
| `utilitiesMeterUnitHint` | e.g. kWh, m³ |
| `utilitiesMeterUnitRequired` | Unit is required |
| `utilitiesMeterTypeLabel` | Type |
| `utilitiesMeterTypeRequired` | Select a meter type |
| `utilitiesMeterIconLabel` | Icon |
| `utilitiesMeterNotesLabel` | Notes |
| `utilitiesMeterNotesHint` | Optional notes |
| `utilitiesSaveMeter` | Save Meter |
| `utilitiesSaveChanges` | Save Changes |
| `utilitiesMeterSavedSuccess` | Meter saved |
| `utilitiesMeterUpdatedSuccess` | Changes saved |
| `utilitiesMeterSaveError` | Could not save meter. Try again. |
| `utilitiesTypeElectricity` | Electricity |
| `utilitiesTypeGas` | Gas |
| `utilitiesTypeWater` | Water |
| `utilitiesTypeHeating` | Heating |
| `utilitiesTypeOther` | Other |

### Delete Confirmation

| Key | English |
|-----|---------|
| `utilitiesDeleteMeterTitle` | Delete {meterName}? |
| `utilitiesDeleteMeterBody` | This cannot be undone. |
| `utilitiesDeleteMeterConfirm` | Delete Meter |
| `utilitiesDeleteMeterCancel` | Keep Meter |
| `utilitiesDeleteMeterSuccess` | Meter deleted |
| `utilitiesDeleteMeterError` | Could not delete meter. Try again. |

### Detail Screen

| Key | English |
|-----|---------|
| `utilitiesMeterUnitDetailLabel` | Unit |
| `utilitiesMeterNotesDetailLabel` | Notes |
| `utilitiesMeterTypeDetailLabel` | Type |
| `utilitiesMeterIconDetailLabel` | Icon |
| `utilitiesEditMeterTooltip` | Edit meter |
| `utilitiesDeleteMeterTooltip` | Delete meter |

### Accessibility

| Key | English |
|-----|---------|
| `utilitiesMeterCardSemantics` | {meterName}, {meterType}, {meterUnit} |
| `utilitiesTypeIconSemantics` | {meterType} meter |

---

## 9. Interaction States

### S1 — UtilitiesDashboardScreen

| State | Condition | Widget |
|-------|-----------|--------|
| Loading | `status == loading && meters.isEmpty` | `Scaffold > LoadingView(message: l10n.utilitiesLoadingMeters)` |
| Error | `status == failure && meters.isEmpty` | `Scaffold > ErrorView(message: l10n.utilitiesErrorState, retryLabel: l10n.retry, onRetry: controller.load)` |
| Empty | `status == empty` (0 meters in system) | `Scaffold > EmptyStateView(icon: Icons.electrical_services_outlined, title: ..., subtitle: ..., action: FilledButton)` + FAB |
| Data | meters list loaded | Full grouped list + FAB + RefreshIndicator |
| Refreshing | pull-to-refresh in progress | `RefreshIndicator` spinner visible; list remains interactive |
| Background error | `status == failure && meters.isNotEmpty` | Show stale list; display SnackBar "Could not refresh. Showing last data." |

### S2/S3 — MeterFormScreen

| State | Condition | Widget |
|-------|-----------|--------|
| Idle | form untouched | All fields enabled, Save button enabled |
| Validation error | field blur with empty required field | `InputDecoration.errorText` shown inline; Save remains tappable but re-validates on submit |
| Submitting | `status == submitting` | Save button shows `CircularProgressIndicator(strokeWidth: 2)` replacing text; all fields disabled |
| Success | API returns 201/200 | Pop screen; parent shows SnackBar with success message |
| Error | API returns error | Fields re-enabled; SnackBar `utilitiesMeterSaveError`; no navigation |
| Edit pre-fill | route params include meter ID | All fields pre-populated; appBar title "Edit Meter" |

### S4 — MeterDetailScreen

| State | Condition | Widget |
|-------|-----------|--------|
| Loading | meter not yet fetched | `LoadingView` |
| Error | fetch failed | `ErrorView` with retry |
| Data | meter fetched | Full detail layout |
| Deleting | delete API in flight | AppBar actions disabled; body shows `LoadingView` |
| Delete success | API 204 | Pop to S1; SnackBar `utilitiesDeleteMeterSuccess` |
| Delete error | API error | SnackBar `utilitiesDeleteMeterError`; stay on S4 |

---

## 10. Accessibility & RTL

### Semantic Labels

Wrap each `MeterCard` in `Semantics`:
```dart
Semantics(
  label: l10n.utilitiesMeterCardSemantics(meter.name, meterTypeLabel, meter.unit),
  child: MeterCard(meter: meter, onTap: ...),
)
```

Type icon containers use `Semantics(label: l10n.utilitiesTypeIconSemantics(meterTypeLabel), excludeSemantics: true)`.

FAB uses `tooltip:` (already a semantics label in Flutter).

Delete confirm button: `Semantics(button: true, label: l10n.utilitiesDeleteMeterConfirm)`.

### RTL Layout

- `Row` children that have directional meaning (leading icon, trailing chevron) use `Directionality`-aware widgets — `Row` in Flutter respects RTL automatically when `TextDirection.rtl` is set via locale.
- `SliverAppBar` title and `TextField` labels align start — correct in both LTR/RTL.
- `HoomiSpacing` paddings applied symmetrically (`EdgeInsets.symmetric`) — no asymmetric `fromLTRB` except where intentionally directional.
- Type chip row: horizontal scroll works in both directions; no directional assumptions.
- Icon picker grid: `Wrap` widget for grid layout — wraps naturally in RTL.
- Bottom sheet: centered content — no directional impact.
- Test requirement (success criterion 4): verify group headers and form field labels display correctly in Arabic by toggling locale in integration test or device settings.

### Focus Order

Form screen focus traversal order: Type chips → Name → Unit → Icon grid → Notes → Save button. Achieved via natural widget tree order (no explicit `FocusTraversalGroup` needed for linear forms).

---

## 11. AppRoutes Constants

Add to `lib/core/routing/app_router.dart` `AppRoutes` class:

```dart
static const String utilities = '/utilities';
static const String utilitiesMeterCreate = '/utilities/meters/create';
static String utilitiesMeterDetail(String id) => '/utilities/meters/$id';
static String utilitiesMeterEdit(String id) => '/utilities/meters/$id/edit';
```

Shell tab addition: `StatefulShellRoute.indexedStack` — append Utilities branch after Printing with `icon: Icons.electrical_services_outlined`, `selectedIcon: Icons.electrical_services`, `label: l10n.utilities`.

---

## 12. File Locations

| File | Path |
|------|------|
| Feature models | `lib/features/utilities/models/utilities_models.dart` |
| List controller | `lib/features/utilities/data/utilities_meters_controller.dart` |
| Form controller | `lib/features/utilities/data/utilities_meter_form_controller.dart` |
| Repository | `lib/features/utilities/data/utilities_repository.dart` |
| Dashboard screen | `lib/features/utilities/ui/utilities_dashboard_screen.dart` |
| Form screen | `lib/features/utilities/ui/utilities_meter_form_screen.dart` |
| Detail screen | `lib/features/utilities/ui/utilities_meter_detail_screen.dart` |
| Meter card widget | `lib/features/utilities/ui/widgets/utilities_meter_card.dart` |

---

## 13. Out of Scope (Phase 78)

Do NOT implement any of the following — they belong to Phases 79–80:
- Reading entries or reading history
- Contracts management
- Device associations per meter
- Cost engine, stats, or dashboard widget
- HomeAssistant data ingestion
