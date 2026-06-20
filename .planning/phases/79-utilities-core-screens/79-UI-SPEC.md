---
phase: 79
name: Utilities Core Screens
status: draft
date: 2026-06-20
tool: none
design_system: HoomiColors ThemeExtension + HoomiSpacing + HoomiDensity
consistency_baseline: Phase 78 UI-SPEC (approved)
---

# UI-SPEC: Phase 79 — Utilities Core Screens

## 1. Screen Inventory

| ID | Screen / Widget | Route | Widget Type | Entry |
|----|----------------|-------|-------------|-------|
| S1 | UtilitiesContractListScreen | `/utilities/meters/:id/contracts` | ConsumerWidget | "Contracts" action row in MeterDetailScreen |
| S2 | UtilitiesContractFormScreen | `/utilities/meters/:id/contracts/create` and `.../contracts/:cid/edit` | ConsumerStatefulWidget | FAB on S1 (create) / card tap on S1 (edit) |
| S3 | UtilitiesReadingFormSheet | (modal — no route) | ConsumerStatefulWidget | FAB on S4 |
| S4 | UtilitiesReadingHistoryScreen | `/utilities/meters/:id/readings` | ConsumerWidget | "Reading History" action row in MeterDetailScreen |
| S5 | UtilitiesDeviceListScreen | `/utilities/meters/:id/devices` | ConsumerWidget | "Devices" action row in MeterDetailScreen |
| S6 | MeterDetailScreen (additions) | `/utilities/meters/:id` | existing screen | — |

---

## 2. Design System

**No shadcn.** Flutter project — design system is `HoomiColors` ThemeExtension + `HoomiSpacing` static constants.

Mandatory access pattern on every screen (identical to Phase 78):

```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

---

## 3. Spacing Scale

Inherited from Phase 78. No overrides for Phase 79.

| Token | Value | Phase 79 uses |
|-------|-------|---------------|
| `HoomiSpacing.xs` | 4dp | Mode badge gap, chip icon-to-label gap |
| `HoomiSpacing.sm` | 8dp | Between list items, between form fields in modal sheet |
| `HoomiSpacing.md` | 16dp | Screen horizontal padding, form field vertical gap, action row vertical padding |
| `HoomiSpacing.lg` | 24dp | Bottom sheet all-sides padding, dialog content padding |
| `HoomiSpacing.xl` | 32dp | Above Save button in forms, bottom sheet before destructive button |
| `HoomiSpacing.xl2` | 48dp | Bottom of form scroll (FAB clearance) |
| `HoomiSpacing.xl3` | 64dp | Empty state top/bottom insets |
| `HoomiSpacing.radiusMd` | 8dp | Contract cards, device rows, mode badge chip |
| `HoomiSpacing.radiusLg` | 12dp | Bottom sheet corner (same as delete sheet in Phase 78) |

Touch targets: minimum 44dp height on all tappable rows. `ListTile` satisfies this by default (Flutter default min is 48dp).

---

## 4. Typography

Identical to Phase 78 — no new type styles introduced.

| Role | Size | Weight | Color token | Use in Phase 79 |
|------|------|--------|-------------|-----------------|
| Screen title | 28sp | w600 | `colors.ink` | Not used (AppBar uses Material default title style) |
| Section / card label | 16sp | w600 | `colors.ink` | Contract billing cycle label, device name |
| Secondary / metadata | 14sp | w400 | `colors.inkMuted` | Contract date range, reading timestamp, device power |
| Form label | 14sp | w600 | `colors.inkSoft` | TextField labelText in all forms |
| Form input | 16sp | w400 | `colors.ink` | TextField input text |
| CTA button | 16sp | w600 | `colors.accentInk` | FilledButton text on all save buttons |
| Empty state title | 20sp | w600 | `colors.ink` | EmptyStateView heading |
| Empty state body | 14sp | w400 | `colors.inkMuted` | EmptyStateView subtitle |
| Mode badge | 12sp | w600 | (see badge spec) | Cumulative / Delta chip in reading rows |

**2 weights only: w400 and w600. 4 sizes: 12sp (badge only), 14sp, 16sp, 20sp.**

---

## 5. Color Contract

Inherited from Phase 78. No new semantic colors.

**60% dominant:** `colors.bg` — Scaffold background on all screens.

**30% secondary:** `colors.surface` — Contract cards, device list item background. `colors.surfaceAlt` — modal sheet drag handle background area.

**10% accent — reserved for:**
- FAB background: `colors.accent` / FAB icon: `colors.accentInk`
- FilledButton (Save Contract, Save Reading, Save Device): `colors.accent` bg, `colors.accentInk` text
- Mode toggle selected segment: `colors.accentSoft` bg, `colors.accent` border + label
- Action row chevron icon: `colors.inkMuted` (not accent — matches Phase 78 detail screen pattern)

**Semantic colors:**
- `colors.danger` — Delete confirmation icon, destructive FilledButton background, swipe-to-delete background
- `colors.danger.withValues(alpha: 0.12)` — Swipe background tint behind delete icon reveal
- `colors.info` — "cumulative" mode badge background tint (`colors.info.withValues(alpha: 0.12)`)
- `colors.warning` — "delta" mode badge background tint (`colors.warning.withValues(alpha: 0.12)`)
- `colors.success` — SnackBar feedback tint (same pattern as Phase 78)

---

## 6. Screen Layouts

### S6 — MeterDetailScreen Additions (action rows)

Insert 3 new `ListTile` action rows after the existing detail rows (unit, icon, notes) and before the AppBar edit/delete actions. Use `Divider(color: colors.hairlineSoft)` between each row, maintaining the existing divider cadence.

**Each action row:**

```dart
Divider(color: colors.hairlineSoft),
ListTile(
  contentPadding: EdgeInsets.symmetric(
    vertical: HoomiSpacing.xs,
    horizontal: 0,  // parent Padding(HoomiSpacing.md) provides horizontal
  ),
  leading: Icon(rowIcon, color: colors.inkSoft, size: 22),
  title: Text(rowLabel, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.ink)),
  trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
  onTap: () => context.push(AppRoutes.xxxxx(meterId)),
),
```

**Row specifications:**

| Row | Icon | l10n key | Route |
|-----|------|----------|-------|
| Contracts | `Icons.description_outlined` | `utilitiesContractsRowLabel` | `AppRoutes.utilitiesContracts(meterId)` |
| Reading History | `Icons.history_outlined` | `utilitiesReadingsRowLabel` | `AppRoutes.utilitiesReadings(meterId)` |
| Devices | `Icons.devices_outlined` | `utilitiesDevicesRowLabel` | `AppRoutes.utilitiesDevices(meterId)` |

Order: Contracts first, Reading History second, Devices third.

---

### S1 — UtilitiesContractListScreen

**Widget type:** `ConsumerWidget`

**File:** `lib/features/utilities/ui/utilities_contract_list_screen.dart`

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(title: l10n.utilitiesContractsTitle)  // "Contracts"
  floatingActionButton: FAB (add contract)
  body: SafeArea
    ref.watch(contractListControllerProvider(meterId)).when(
      loading: () => LoadingView(),
      error: (e, _) => ErrorView(message: l10n.utilitiesContractLoadError, onRetry: ...),
      data: (state) =>
        if state.contracts.isEmpty → _EmptyState
        else → ListView.separated(contracts, builder: _ContractCard, separator: Divider(hairlineSoft))
    )
```

**FAB:**

```dart
FloatingActionButton(
  tooltip: l10n.utilitiesAddContractCta,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => context.push(AppRoutes.utilitiesContractCreate(meterId)),
  child: const Icon(Icons.add),
)
```

**Contract card — `_ContractCard` widget:**

```
Dismissible(
  key: ValueKey(contract.id),
  direction: DismissDirection.endToStart,
  background: _SwipeDeleteBackground(),
  confirmDismiss: (_) async => await _showDeleteSheet(context, ref, contract, l10n),
  onDismissed: (_) => controller.delete(contract.id),
  child: ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
    title: Text(billingCycleLabel, 16sp w600 colors.ink),  // "Monthly" / "Quarterly" / etc.
    subtitle: Column(crossAxisAlignment: start) [
      if startDate != null: Text(dateRangeString, 14sp w400 colors.inkMuted)
        // Format: "1 Jan 2025 – 31 Dec 2025" or "From 1 Jan 2025" if no endDate
      Text("${contract.allowanceAmount} ${contract.allowanceUnit}", 14sp w400 colors.inkMuted)
      if contract.standingCharge > 0:
        Text("Standing: ${contract.standingCharge}", 14sp w400 colors.inkMuted)
    ],
    trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
    onTap: () => context.push(AppRoutes.utilitiesContractEdit(meterId, contract.id)),
  ),
)
```

**Swipe delete background (`_SwipeDeleteBackground`):**

```dart
Container(
  color: colors.danger.withValues(alpha: 0.12),
  alignment: Alignment.centerRight,
  padding: EdgeInsets.only(right: HoomiSpacing.lg),
  child: Icon(Icons.delete_outline, color: colors.danger, size: 24),
)
```

**Empty state:**

```
Center
  Column(mainAxisSize: min)
    Icon(Icons.description_outlined, size: 64, color: colors.inkMuted)
    SizedBox(height: HoomiSpacing.lg)
    Text(l10n.utilitiesContractsEmpty, 20sp w600 colors.ink, textAlign: center)
    SizedBox(height: HoomiSpacing.sm)
    Text(l10n.utilitiesContractsEmptyBody, 14sp w400 colors.inkMuted, textAlign: center)
    SizedBox(height: HoomiSpacing.xl)
    FilledButton(
      onPressed: () => context.push(AppRoutes.utilitiesContractCreate(meterId)),
      child: Text(l10n.utilitiesAddContractCta),
    )
```

---

### S2 — UtilitiesContractFormScreen

**Widget type:** `ConsumerStatefulWidget`

**File:** `lib/features/utilities/ui/utilities_contract_form_screen.dart`

**Constructor:** `UtilitiesContractFormScreen({required String meterId, String? contractId})`
- `contractId == null` → create mode; `contractId != null` → edit mode

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(
    title: _isEdit ? l10n.utilitiesEditContractTitle : l10n.utilitiesAddContractTitle
  )
  body: SafeArea
    SingleChildScrollView
      Padding(horizontal: HoomiSpacing.md, top: HoomiSpacing.lg)
        Column(crossAxisAxisAlignment: start)
          // ── Billing Cycle dropdown ──
          DropdownButtonFormField<BillingCycle>(
            decoration: InputDecoration(labelText: l10n.utilitiesContractBillingCycle),
            value: _billingCycle,
            items: [monthly, quarterly, annual, custom] → DropdownMenuItem(label)
            validator: required → l10n.utilitiesContractBillingCycleRequired
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Allowance Amount ──
          TextFormField(
            controller: _allowanceAmountController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.utilitiesContractAllowanceAmount,
              hintText: l10n.utilitiesContractAllowanceHint,  // "e.g. 500"
              errorText: _allowanceAmountError,
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Allowance Unit ──
          TextFormField(
            controller: _allowanceUnitController,
            decoration: InputDecoration(
              labelText: l10n.utilitiesContractAllowanceUnit,
              hintText: "e.g. kWh",
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Standing Charge ──
          TextFormField(
            controller: _standingChargeController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.utilitiesContractStandingCharge,
              hintText: "0.00",
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Prepayment Amount (optional) ──
          TextFormField(
            controller: _prepaymentController,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.utilitiesContractPrepayment,
              hintText: "Optional",
            ),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Start Date picker ──
          _DatePickerField(
            label: l10n.utilitiesContractStartDate,
            value: _startDate,
            onPicked: (dt) => setState(() => _startDate = dt),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── End Date picker (optional) ──
          _DatePickerField(
            label: l10n.utilitiesContractEndDate,
            value: _endDate,
            optional: true,
            onPicked: (dt) => setState(() => _endDate = dt),
            onCleared: () => setState(() => _endDate = null),
          )
          SizedBox(height: HoomiSpacing.md)
          // ── Cost Tier Rules (raw JSON, optional) ──
          TextFormField(
            controller: _costTierRulesController,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: l10n.utilitiesContractCostTierRules,
              hintText: '[{"limit": 100, "rate": 0.15}, {"rate": 0.25}]',
              alignLabelWithHint: true,
            ),
          )
          SizedBox(height: HoomiSpacing.xl)
          // ── Save Button ──
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                ? SizedBox(20×20, CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk))
                : Text(_isEdit ? l10n.utilitiesContractSaveChanges : l10n.utilitiesContractSave)
            )
          )
          SizedBox(height: HoomiSpacing.xl2)
```

**Date picker field — `_DatePickerField` pattern:**

```dart
// Read-only TextField that opens showDatePicker on tap.
InkWell(
  onTap: () async {
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) onPicked(picked);
  },
  child: InputDecorator(
    decoration: InputDecoration(
      labelText: label,
      suffixIcon: Row(mainAxisSize: min) [
        if (optional && value != null)
          IconButton(icon: Icon(Icons.clear, size: 18), onPressed: onCleared),
        Icon(Icons.calendar_today_outlined, size: 18, color: colors.inkMuted),
      ],
    ),
    child: Text(
      value != null ? DateFormat('d MMM yyyy').format(value!) : (optional ? "Optional" : ""),
      style: TextStyle(fontSize: 16, color: value != null ? colors.ink : colors.inkMuted),
    ),
  ),
)
```

**Validation rules:**

| Field | Rule | Error key |
|-------|------|-----------|
| allowanceAmount | Required, must parse as double > 0 | `utilitiesContractAllowanceAmountRequired` |
| billingCycle | Required — must select one option | `utilitiesContractBillingCycleRequired` |
| standingCharge | Optional; if non-empty, must parse as double >= 0 | `utilitiesContractStandingChargeInvalid` |
| prepaymentAmount | Optional; if non-empty, must parse as double >= 0 | (inline SnackBar on parse fail) |
| costTierRules | Optional; no local JSON validation — raw passthrough | — |
| startDate | Optional | — |
| endDate | Optional; if set, must be after startDate if startDate is set | `utilitiesContractEndDateInvalid` |

Validation fires on submit. Fields show `errorText` on `InputDecoration`. All fields re-enabled on API error.

---

### S3 — UtilitiesReadingFormSheet

**Widget type:** `ConsumerStatefulWidget`

**File:** `lib/features/utilities/ui/widgets/utilities_reading_form_sheet.dart`

**NOT a screen — opened via `showModalBottomSheet` from S4's FAB.**

**Invocation pattern (in S4's FAB `onPressed`):**

```dart
onPressed: () => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,  // allows sheet to resize for keyboard
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusLg)),
  ),
  builder: (ctx) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
    child: UtilitiesReadingFormSheet(meterId: meterId),
  ),
),
```

**Sheet structure:**

```
Padding(all: HoomiSpacing.lg)
  Column(mainAxisSize: min, crossAxisAxisAlignment: stretch)
    // ── Title ──
    Text(l10n.utilitiesAddReadingTitle, 20sp w600 colors.ink)  // "Record Reading"
    SizedBox(height: HoomiSpacing.lg)
    // ── Mode Toggle ──
    Text(l10n.utilitiesReadingMode, 14sp w600 colors.inkSoft)
    SizedBox(height: HoomiSpacing.xs)
    _ModeToggle(
      selected: _mode,  // ReadingMode enum
      onChanged: (mode) => setState(() => _mode = mode),
    )
    SizedBox(height: HoomiSpacing.md)
    // ── Value ──
    TextFormField(
      controller: _valueController,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      autofocus: true,
      decoration: InputDecoration(
        labelText: l10n.utilitiesReadingValue,
        hintText: l10n.utilitiesReadingValueHint,
        errorText: _valueError,
      ),
    )
    SizedBox(height: HoomiSpacing.md)
    // ── Recorded At (date + time) ──
    _DateTimePickerField(
      label: l10n.utilitiesReadingTimestamp,
      value: _recordedAt,  // defaults to DateTime.now()
      onPicked: (dt) => setState(() => _recordedAt = dt),
    )
    SizedBox(height: HoomiSpacing.md)
    // ── Notes (optional) ──
    TextFormField(
      controller: _notesController,
      maxLines: 2,
      decoration: InputDecoration(
        labelText: l10n.utilitiesReadingNotes,
        hintText: l10n.utilitiesReadingNotesHint,
      ),
    )
    SizedBox(height: HoomiSpacing.xl)
    // ── Submit ──
    SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: _submitting ? null : _submit,
        child: _submitting
          ? SizedBox(20×20, CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk))
          : Text(l10n.utilitiesReadingSave)
      )
    )
    SizedBox(height: HoomiSpacing.lg)
```

**Mode toggle — `_ModeToggle` widget:**

```dart
// Two-option SegmentedButton
SegmentedButton<ReadingMode>(
  segments: [
    ButtonSegment(value: ReadingMode.cumulative, label: Text(l10n.utilitiesReadingModeCumulative)),
    ButtonSegment(value: ReadingMode.delta, label: Text(l10n.utilitiesReadingModeDelta)),
  ],
  selected: {_mode},
  onSelectionChanged: (s) => onChanged(s.first),
  style: SegmentedButton.styleFrom(
    selectedBackgroundColor: colors.accentSoft,
    selectedForegroundColor: colors.accent,
  ),
)
```

Default mode: `ReadingMode.cumulative`.

**DateTime picker field — `_DateTimePickerField`:**

Opens `showDatePicker` then `showTimePicker` sequentially. Displays as `"d MMM yyyy, HH:mm"` format. Initial value: `DateTime.now()` (set in `initState`).

```dart
InkWell(
  onTap: () async {
    final date = await showDatePicker(
      context: context,
      initialDate: _recordedAt,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_recordedAt),
    );
    if (time == null || !mounted) return;
    onPicked(DateTime(date.year, date.month, date.day, time.hour, time.minute));
  },
  child: InputDecorator(
    decoration: InputDecoration(
      labelText: label,
      suffixIcon: Icon(Icons.access_time_outlined, size: 18, color: colors.inkMuted),
    ),
    child: Text(
      DateFormat('d MMM yyyy, HH:mm').format(value),
      style: TextStyle(fontSize: 16, color: colors.ink),
    ),
  ),
)
```

**Validation rules:**

| Field | Rule | Error |
|-------|------|-------|
| value | Required, must parse as double | `l10n.utilitiesReadingValueRequired` shown as `errorText` |
| recordedAt | Always set (defaults to now) | — |

**Dismiss behavior:**
- Submit success → `Navigator.pop(context)` after `ref.invalidate(readingHistoryControllerProvider(meterId))`
- Backdrop tap → sheet dismisses without submission (Flutter default)
- No explicit close button needed — drag down or backdrop tap closes

---

### S4 — UtilitiesReadingHistoryScreen

**Widget type:** `ConsumerWidget`

**File:** `lib/features/utilities/ui/utilities_reading_history_screen.dart`

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(title: l10n.utilitiesReadingsTitle)  // "Reading History"
  floatingActionButton: FAB (record reading → opens S3 sheet)
  body: SafeArea
    ref.watch(readingHistoryControllerProvider(meterId)).when(
      loading: () => LoadingView(),
      error: (e, _) => ErrorView(message: l10n.utilitiesReadingsLoadError, onRetry: ...),
      data: (state) =>
        if state.readings.isEmpty → _EmptyState
        else → _ReadingList(state: state, meterId: meterId)
    )
```

**FAB:**

```dart
FloatingActionButton(
  tooltip: l10n.utilitiesAddReadingTooltip,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => _showReadingSheet(context, meterId),
  child: const Icon(Icons.add),
)
```

**Reading list — `_ReadingList`:**

```
ListView.builder(
  itemCount: state.readings.length + (state.hasMore ? 1 : 0),
  itemBuilder: (ctx, i) {
    if (i < state.readings.length) return _ReadingRow(reading: state.readings[i]);
    // Load-more footer:
    return _LoadMoreFooter(
      isLoading: state.isLoadingMore,
      hasError: state.isLoadingMoreError,
      onLoadMore: () => ref.read(readingHistoryControllerProvider(meterId).notifier).loadMore(),
    );
  }
)
```

Reverse chronological: newest-first. `ReadingHistoryController` must request `?orderBy=recordedAt&order=desc`.

**Reading row — `_ReadingRow`:**

```
Padding(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm)
  Row(crossAxisAlignment: start)
    // Left: timestamp + notes column
    Expanded
      Column(crossAxisAxisAlignment: start)
        Text(DateFormat('d MMM yyyy, HH:mm').format(reading.recordedAt), 14sp w400 colors.inkMuted)
        SizedBox(height: HoomiSpacing.xs)
        Text("${reading.value}", 16sp w600 colors.ink)
        if reading.notes.isNotEmpty:
          SizedBox(height: HoomiSpacing.xs)
          Text(reading.notes, 14sp w400 colors.inkMuted, maxLines: 2, overflow: ellipsis)
    SizedBox(width: HoomiSpacing.md)
    // Right: mode badge
    _ModeBadge(mode: reading.mode)
```

Separated by `Divider(color: colors.hairlineSoft, indent: HoomiSpacing.md, endIndent: HoomiSpacing.md)`.

**Mode badge — `_ModeBadge`:**

```dart
Container(
  padding: EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
  decoration: BoxDecoration(
    color: mode == ReadingMode.cumulative
        ? colors.info.withValues(alpha: 0.12)
        : colors.warning.withValues(alpha: 0.12),
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
  child: Text(
    mode == ReadingMode.cumulative
        ? l10n.utilitiesReadingModeCumulative    // "Cumulative"
        : l10n.utilitiesReadingModeDelta,        // "Delta"
    style: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: mode == ReadingMode.cumulative ? colors.info : colors.warning,
    ),
  ),
)
```

**Load-more footer — `_LoadMoreFooter`:**

```
Center(
  Padding(all: HoomiSpacing.md)
    if isLoading: CircularProgressIndicator(strokeWidth: 2)
    else if hasError:
      Column [
        Text(l10n.utilitiesReadingsLoadError, 14sp w400 colors.inkMuted)
        TextButton(l10n.retry, onPressed: onLoadMore)
      ]
    else: TextButton(l10n.utilitiesReadingsLoadingMore, onPressed: onLoadMore)
      // "Load more" as tap target, shows inline spinner while loading
)
```

**Empty state:**

```
Center
  Column(mainAxisSize: min)
    Icon(Icons.history_outlined, size: 64, color: colors.inkMuted)
    SizedBox(height: HoomiSpacing.lg)
    Text(l10n.utilitiesReadingsEmpty, 20sp w600 colors.ink, textAlign: center)
    SizedBox(height: HoomiSpacing.sm)
    Text(l10n.utilitiesReadingsEmptyBody, 14sp w400 colors.inkMuted, textAlign: center)
```

Note: No CTA button in reading history empty state — FAB is the primary add action.

---

### S5 — UtilitiesDeviceListScreen

**Widget type:** `ConsumerWidget`

**File:** `lib/features/utilities/ui/utilities_device_list_screen.dart`

**Scaffold structure:**

```
Scaffold
  appBar: AppBar(title: l10n.utilitiesDevicesTitle)  // "Devices"
  floatingActionButton: FAB (add device)
  body: SafeArea
    ref.watch(deviceListControllerProvider(meterId)).when(
      loading: () => LoadingView(),
      error: (e, _) => ErrorView(message: l10n.utilitiesDevicesLoadError, onRetry: ...),
      data: (state) =>
        if state.devices.isEmpty → _EmptyState
        else → ListView.separated(state.devices, builder: _DeviceRow, separator: Divider(hairlineSoft))
    )
```

**FAB:**

```dart
FloatingActionButton(
  tooltip: l10n.utilitiesAddDeviceTooltip,
  backgroundColor: colors.accent,
  foregroundColor: colors.accentInk,
  onPressed: () => _showDeviceDialog(context, ref, null, l10n),  // null = add mode
  child: const Icon(Icons.add),
)
```

**Device row — `_DeviceRow`:**

```
Dismissible(
  key: ValueKey(device.id),
  direction: DismissDirection.endToStart,
  background: _SwipeDeleteBackground(),
  confirmDismiss: (_) async => await _showDeleteSheet(context, ref, device, l10n),
  onDismissed: (_) => controller.delete(device.id),
  child: ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm),
    leading: Icon(Icons.devices_outlined, color: colors.inkSoft, size: 22),
    title: Text(device.name, 16sp w600 colors.ink),
    subtitle: Column(crossAxisAlignment: start) [
      if device.powerWatts != null:
        Text("${device.powerWatts!.toStringAsFixed(0)} W", 14sp w400 colors.inkMuted)
      if device.notes.isNotEmpty:
        Text(device.notes, 14sp w400 colors.inkMuted, maxLines: 1, overflow: ellipsis)
    ],
    trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
    onTap: () => _showDeviceDialog(context, ref, device, l10n),  // edit mode
  ),
)
```

**Device add/edit dialog — `_showDeviceDialog`:**

```dart
showDialog<void>(
  context: context,
  builder: (ctx) => _DeviceDialog(
    device: device,  // null for add, MeterDeviceOut for edit
    onSave: (create) => device == null
        ? controller.add(create)
        : controller.rename(device.id, MeterDeviceUpdate(...)),
  ),
)
```

**`_DeviceDialog` structure:**

```
AlertDialog(
  title: Text(device == null ? l10n.utilitiesDeviceAddTitle : l10n.utilitiesDeviceRenameTitle)
  content: Column(mainAxisSize: min) [
    TextField(
      controller: _nameController,
      autofocus: true,
      decoration: InputDecoration(
        labelText: l10n.utilitiesDeviceNameLabel,
        hintText: l10n.utilitiesDeviceNameHint,
        errorText: _nameError,
      ),
    ),
    SizedBox(height: HoomiSpacing.sm),
    TextField(
      controller: _powerController,
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: l10n.utilitiesDevicePowerLabel,
        hintText: l10n.utilitiesDevicePowerHint,
      ),
    ),
    SizedBox(height: HoomiSpacing.sm),
    TextField(
      controller: _notesController,
      maxLines: 2,
      decoration: InputDecoration(
        labelText: l10n.utilitiesDeviceNotesLabel,
        hintText: l10n.utilitiesDeviceNotesHint,
      ),
    ),
  ]
  actions: [
    TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
    FilledButton(
      onPressed: _submitting ? null : _save,
      child: _submitting
        ? SizedBox(16×16, CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk))
        : Text(l10n.utilitiesDeviceSave)
    ),
  ]
)
```

Dialog validation: name field required. On empty name blur → show `_nameError`. On save tap → validate before calling controller. Error from API → close dialog + show SnackBar `l10n.utilitiesDeviceSaveError`.

**Device delete confirmation sheet:**

Same `showModalBottomSheet` pattern as Phase 78 `_showDeleteSheet`. Structure:

```
Padding(all: HoomiSpacing.lg)
  Column(mainAxisSize: min)
    Icon(Icons.delete_outline, 48dp, colors.danger)
    SizedBox(HoomiSpacing.md)
    Text(l10n.utilitiesDeleteDeviceTitle, 20sp w600 colors.ink, center)  // "Remove device?"
    SizedBox(HoomiSpacing.sm)
    Text(l10n.utilitiesDeleteDeviceBody, 14sp w400 colors.inkMuted, center)
    SizedBox(HoomiSpacing.xl)
    Semantics(button: true, label: l10n.utilitiesDeleteDeviceConfirm)
      SizedBox(double.infinity width)
        FilledButton(backgroundColor: colors.danger, child: l10n.utilitiesDeleteDeviceConfirm)
    SizedBox(HoomiSpacing.sm)
    TextButton(l10n.utilitiesDeleteDeviceCancel)
    SizedBox(HoomiSpacing.lg)
```

**Empty state:**

```
Center
  Column(mainAxisSize: min)
    Icon(Icons.devices_outlined, size: 64, color: colors.inkMuted)
    SizedBox(height: HoomiSpacing.lg)
    Text(l10n.utilitiesDevicesEmpty, 20sp w600 colors.ink, textAlign: center)
    SizedBox(height: HoomiSpacing.sm)
    Text(l10n.utilitiesDevicesEmptyBody, 14sp w400 colors.inkMuted, textAlign: center)
```

---

## 7. Interaction States

### S1 — UtilitiesContractListScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading | `status == loading` | `LoadingView()` full-body |
| Error | `status == failure` | `ErrorView(message: utilitiesContractLoadError, onRetry: controller.load)` |
| Empty | `contracts.isEmpty` | `_EmptyState` with FilledButton CTA |
| Data | contracts loaded | `ListView.separated` with `_ContractCard` |
| Deleting (optimistic) | after swipe confirm | card removed immediately; SnackBar on success or restore on error |
| Submit error | delete API fails | SnackBar `utilitiesDeleteContractError`; card reinserted optimistically |

### S2 — UtilitiesContractFormScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading prefill (edit) | fetching existing contract | AppBar title set; fields empty until data loads; show `LoadingView` in body |
| Idle | form ready | All fields enabled, Save button active |
| Validation error | required field empty on submit | `errorText` on field; Save re-validates on tap |
| Submitting | `status == submitting` | Save button shows 20×20 `CircularProgressIndicator`; all fields disabled |
| Success | API 201/200 | Pop screen; parent S1 shows SnackBar `utilitiesContractSavedSuccess` or `utilitiesContractUpdatedSuccess` |
| Error | API error | Fields re-enabled; SnackBar `utilitiesContractSaveError`; no navigation |

### S3 — UtilitiesReadingFormSheet

| State | Condition | UI |
|-------|-----------|-----|
| Idle | sheet opened | autofocus on value field; mode defaults to cumulative; recordedAt defaults to now |
| Validation error | value empty on submit | `errorText` on value field |
| Submitting | `status == submitting` | Submit button shows spinner; all fields disabled |
| Success | API 201 | `Navigator.pop(context)`; S4 list refreshes via `ref.invalidate` |
| Error | API error | Fields re-enabled; SnackBar `utilitiesReadingSaveError`; sheet stays open |

### S4 — UtilitiesReadingHistoryScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading | initial fetch | `LoadingView()` |
| Error | fetch failed | `ErrorView` with retry |
| Empty | `readings.isEmpty` | `_EmptyState` (no CTA button) |
| Data | readings loaded | `ListView.builder` with rows + load-more footer |
| Loading more | `isLoadingMore == true` | Footer shows `CircularProgressIndicator` |
| Load-more error | `isLoadingMoreError == true` | Footer shows error text + TextButton retry |

### S5 — UtilitiesDeviceListScreen

| State | Condition | UI |
|-------|-----------|-----|
| Loading | `status == loading` | `LoadingView()` |
| Error | `status == failure` | `ErrorView` with retry |
| Empty | `devices.isEmpty` | `_EmptyState` (no CTA button — FAB is primary) |
| Data | devices loaded | `ListView.separated` with `_DeviceRow` |
| Dialog submitting | saving device | Dialog save button shows spinner |
| Dialog error | save fails | Dialog closes; SnackBar `utilitiesDeviceSaveError` |
| Delete optimistic | after sheet confirm | Device removed from list immediately |
| Delete error | API fail | SnackBar `utilitiesDeleteDeviceError`; device reinserted |

---

## 8. Navigation Flows

```
MeterDetailScreen
  ├── tap "Contracts" row → push UtilitiesContractListScreen
  │     ├── FAB → push UtilitiesContractFormScreen (create)
  │     │     └── Save → pop → S1 shows SnackBar
  │     └── card tap → push UtilitiesContractFormScreen (edit)
  │           └── Save → pop → S1 shows SnackBar
  ├── tap "Reading History" row → push UtilitiesReadingHistoryScreen
  │     └── FAB → showModalBottomSheet(UtilitiesReadingFormSheet)
  │           └── Submit → pop sheet → history list invalidates + refreshes
  └── tap "Devices" row → push UtilitiesDeviceListScreen
        ├── FAB → showDialog(_DeviceDialog, add mode)
        └── device tap → showDialog(_DeviceDialog, edit mode)
```

Back navigation: system back / AppBar back on every push screen. No custom back behavior.

---

## 9. Copywriting Contract

All keys use `utilities` prefix. Add to both `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`. Arabic translations follow the same key names — values deferred to translator.

### Meter Detail Action Rows

| Key | English |
|-----|---------|
| `utilitiesContractsRowLabel` | Contracts |
| `utilitiesReadingsRowLabel` | Reading History |
| `utilitiesDevicesRowLabel` | Devices |

### Contracts

| Key | English |
|-----|---------|
| `utilitiesContractsTitle` | Contracts |
| `utilitiesContractsEmpty` | No contracts yet |
| `utilitiesContractsEmptyBody` | Add a contract to track allowances and billing. |
| `utilitiesAddContractCta` | Add Contract |
| `utilitiesAddContractTitle` | Add Contract |
| `utilitiesEditContractTitle` | Edit Contract |
| `utilitiesContractAllowanceAmount` | Allowance amount |
| `utilitiesContractAllowanceUnit` | Allowance unit |
| `utilitiesContractAllowanceHint` | e.g. 500 |
| `utilitiesContractAllowanceAmountRequired` | Allowance amount is required |
| `utilitiesContractStandingCharge` | Standing charge |
| `utilitiesContractStandingChargeInvalid` | Enter a valid standing charge |
| `utilitiesContractPrepayment` | Prepayment amount |
| `utilitiesContractBillingCycle` | Billing cycle |
| `utilitiesContractBillingCycleRequired` | Select a billing cycle |
| `utilitiesContractBillingMonthly` | Monthly |
| `utilitiesContractBillingQuarterly` | Quarterly |
| `utilitiesContractBillingAnnual` | Annual |
| `utilitiesContractBillingCustom` | Custom |
| `utilitiesContractStartDate` | Start date |
| `utilitiesContractEndDate` | End date |
| `utilitiesContractEndDateInvalid` | End date must be after start date |
| `utilitiesContractCostTierRules` | Cost tier rules (JSON) |
| `utilitiesContractSave` | Save Contract |
| `utilitiesContractSaveChanges` | Save Changes |
| `utilitiesContractSavedSuccess` | Contract saved |
| `utilitiesContractUpdatedSuccess` | Changes saved |
| `utilitiesContractSaveError` | Could not save contract. Try again. |
| `utilitiesDeleteContractTitle` | Delete contract? |
| `utilitiesDeleteContractBody` | This cannot be undone. |
| `utilitiesDeleteContractConfirm` | Delete Contract |
| `utilitiesDeleteContractCancel` | Keep Contract |
| `utilitiesDeleteContractSuccess` | Contract deleted |
| `utilitiesDeleteContractError` | Could not delete contract. Try again. |
| `utilitiesContractLoadError` | Could not load contracts. Try again. |

### Readings

| Key | English |
|-----|---------|
| `utilitiesReadingsTitle` | Reading History |
| `utilitiesReadingsEmpty` | No readings yet |
| `utilitiesReadingsEmptyBody` | Record your first reading to start tracking usage. |
| `utilitiesAddReadingTooltip` | Record reading |
| `utilitiesAddReadingTitle` | Record Reading |
| `utilitiesReadingValue` | Value |
| `utilitiesReadingValueHint` | e.g. 12345.6 |
| `utilitiesReadingValueRequired` | Value is required |
| `utilitiesReadingMode` | Mode |
| `utilitiesReadingModeCumulative` | Cumulative |
| `utilitiesReadingModeDelta` | Delta |
| `utilitiesReadingTimestamp` | Recorded at |
| `utilitiesReadingNotes` | Notes |
| `utilitiesReadingNotesHint` | Optional notes |
| `utilitiesReadingSave` | Save Reading |
| `utilitiesReadingSavedSuccess` | Reading recorded |
| `utilitiesReadingSaveError` | Could not save reading. Try again. |
| `utilitiesReadingsLoadError` | Could not load readings. Try again. |
| `utilitiesReadingsLoadingMore` | Load more |
| `utilitiesDeleteReadingConfirm` | Delete Reading |
| `utilitiesDeleteReadingSuccess` | Reading deleted |
| `utilitiesDeleteReadingError` | Could not delete reading. Try again. |

### Devices

| Key | English |
|-----|---------|
| `utilitiesDevicesTitle` | Devices |
| `utilitiesDevicesEmpty` | No devices yet |
| `utilitiesDevicesEmptyBody` | Add devices connected to this meter. |
| `utilitiesAddDeviceTooltip` | Add device |
| `utilitiesDeviceNameLabel` | Name |
| `utilitiesDeviceNameHint` | e.g. Washing machine |
| `utilitiesDeviceNameRequired` | Name is required |
| `utilitiesDevicePowerLabel` | Power (watts) |
| `utilitiesDevicePowerHint` | e.g. 2000 |
| `utilitiesDeviceNotesLabel` | Notes |
| `utilitiesDeviceNotesHint` | Optional notes |
| `utilitiesDeviceAddTitle` | Add Device |
| `utilitiesDeviceRenameTitle` | Edit Device |
| `utilitiesDeviceSave` | Save Device |
| `utilitiesDeviceSaveError` | Could not save device. Try again. |
| `utilitiesDeleteDeviceTitle` | Remove device? |
| `utilitiesDeleteDeviceBody` | This cannot be undone. |
| `utilitiesDeleteDeviceConfirm` | Remove Device |
| `utilitiesDeleteDeviceCancel` | Keep Device |
| `utilitiesDeleteDeviceSuccess` | Device removed |
| `utilitiesDeleteDeviceError` | Could not remove device. Try again. |
| `utilitiesDevicesLoadError` | Could not load devices. Try again. |

---

## 10. Component Reuse

| Component | Source | Usage in Phase 79 |
|-----------|--------|-------------------|
| `LoadingView` | `lib/core/widgets/loading_view.dart` | All screens: loading state |
| `ErrorView` | `lib/core/widgets/error_view.dart` | All screens: error state with retry |
| `showModalBottomSheet` pattern | Phase 78 `_showDeleteSheet` | Contract delete, device delete, reading entry |
| `_SwipeDeleteBackground` | New private widget (copy from contract → device) | S1 contracts, S5 devices |
| `Dismissible` + `confirmDismiss` | Phase 78 items pattern | S1 contracts, S5 devices |
| `FilledButton` submitting pattern | Phase 78 form screen | S2, S3, device dialog |
| `_DatePickerField` | New in S2 | Contract start/end date |
| `_DateTimePickerField` | New in S3 | Reading recorded-at |
| `_ModeBadge` | New in S4 | Reading history rows |
| `_ModeToggle` (SegmentedButton) | New in S3 | Reading mode selection |

---

## 11. Accessibility

### Semantic Labels

**Contract cards:**
```dart
Semantics(
  label: "${billingCycleLabel}, ${contract.allowanceAmount} ${contract.allowanceUnit}",
  button: true,
  child: ListTile(...),
)
```

**Reading rows:** No interactive tap on reading rows (display only). No extra semantics wrapper needed — `Text` widgets are read sequentially by screen readers.

**Mode badge:**
```dart
Semantics(
  label: mode == ReadingMode.cumulative
      ? l10n.utilitiesReadingModeCumulative
      : l10n.utilitiesReadingModeDelta,
  excludeSemantics: true,
  child: _ModeBadge(mode: mode),
)
```

**Device rows:**
```dart
Semantics(
  label: "${device.name}${device.powerWatts != null ? ', ${device.powerWatts!.toStringAsFixed(0)} W' : ''}",
  button: true,
  child: ListTile(...),
)
```

**All FABs:** `tooltip:` parameter provides semantic label (Flutter standard).

**Delete confirmation buttons:** `Semantics(button: true, label: ...)` wrapper on `FilledButton` inside sheets (matches Phase 78 pattern).

### RTL Layout

- All `Row` children use Flutter's natural RTL handling. No `fromLTRB` paddings.
- `Dismissible` swipe direction: `DismissDirection.endToStart` — correct in both LTR (right swipe) and RTL (left swipe).
- `SegmentedButton` labels: "Cumulative" / "Delta" — positions swap in RTL automatically.
- `ListTile` leading/trailing: Flutter swaps in RTL automatically.
- Date format `'d MMM yyyy, HH:mm'` used in LTR. For Arabic locale, use `intl` package with Arabic locale formatting — `DateFormat('d MMM yyyy, HH:mm', 'ar')`.

### Focus Order

- **S2 ContractFormScreen:** BillingCycle dropdown → AllowanceAmount → AllowanceUnit → StandingCharge → Prepayment → StartDate → EndDate → CostTierRules → Save
- **S3 ReadingFormSheet:** Mode toggle (not focusable, interactive) → Value (autofocus) → RecordedAt → Notes → Save
- **Device dialog:** Name (autofocus) → Power → Notes → Save
- Natural widget tree order; no explicit `FocusTraversalGroup` needed.

---

## 12. AppRoutes Constants

Add to `AppRoutes` class in `lib/core/routing/app_router.dart`:

```dart
static String utilitiesContracts(String id) => '/utilities/meters/$id/contracts';
static String utilitiesContractCreate(String id) => '/utilities/meters/$id/contracts/create';
static String utilitiesContractEdit(String id, String cid) => '/utilities/meters/$id/contracts/$cid/edit';
static String utilitiesReadings(String id) => '/utilities/meters/$id/readings';
static String utilitiesDevices(String id) => '/utilities/meters/$id/devices';
```

All 5 patterns must also be added to the router allowlist near line 1002 in `app_router.dart`.

---

## 13. File Locations

| File | Path |
|------|------|
| Contract list screen | `lib/features/utilities/ui/utilities_contract_list_screen.dart` |
| Contract form screen | `lib/features/utilities/ui/utilities_contract_form_screen.dart` |
| Reading history screen | `lib/features/utilities/ui/utilities_reading_history_screen.dart` |
| Reading form sheet | `lib/features/utilities/ui/widgets/utilities_reading_form_sheet.dart` |
| Device list screen | `lib/features/utilities/ui/utilities_device_list_screen.dart` |
| Contract list controller | `lib/features/utilities/data/utilities_contract_list_controller.dart` |
| Contract form controller | `lib/features/utilities/data/utilities_contract_form_controller.dart` |
| Reading form controller | `lib/features/utilities/data/utilities_reading_form_controller.dart` |
| Reading history controller | `lib/features/utilities/data/utilities_reading_history_controller.dart` |
| Device list controller | `lib/features/utilities/data/utilities_device_list_controller.dart` |

---

## 14. Out of Scope (Phase 79)

Do NOT implement any of the following — they belong to Phase 80:

- Cost engine panel and prepayment balance display
- Usage trends chart and anomaly flags
- CSV export for readings
- HomeAssistant ingestion device breakdown
- Reading delete (swipe-to-delete on history rows) — readings are append-only unless backend confirms PATCH/DELETE support
