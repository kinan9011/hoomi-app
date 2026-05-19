# Phase 40: Sheets, Modals & Polish — Pattern Map

**Mapped:** 2026-05-19
**Files analyzed:** 10
**Analogs found:** 10 / 10

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/scanner/ui/widgets/scan_overlay.dart` | component (CustomPainter) | transform | self (migrate stroke color only) | self-migrate |
| `lib/features/scanner/ui/widgets/torch_button.dart` | component | request-response | self (already correct pattern) | self-confirm |
| `lib/features/scanner/ui/scanner_screen.dart` | screen | request-response | self (back button already wrapped) | self-confirm |
| `lib/features/shell/widgets/quick_create_sheet.dart` | component (bottom sheet) | event-driven | `lib/features/items/ui/widgets/item_card.dart` (icon container + accentSoft) | role-match |
| `lib/features/items/ui/widgets/lend_item_sheet.dart` | component (bottom sheet form) | CRUD | self (FilledButton already present — needs HoomiColors + styleFrom) | self-migrate |
| `lib/features/settings/ui/invites_screen.dart` | screen + AlertDialog | request-response | self (FilledButton already present — needs token colors) | self-migrate |
| `lib/features/notifications/ui/widgets/notification_tile.dart` | component (list tile) | event-driven | `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` | exact |
| `lib/features/notifications/ui/notifications_screen.dart` | screen | CRUD | `lib/features/reports/ui/reports_screen.dart` (SliverAppBar pattern) | role-match |
| `lib/features/search/ui/search_result_tile.dart` | component (list tile) | request-response | `lib/features/items/ui/widgets/item_card.dart` (48dp accentSoft + typography) | exact |
| `lib/features/search/ui/global_search_overlay.dart` | screen (overlay) | request-response | self (ActionChip backgroundColor swap only) | self-migrate |

---

## Pattern Assignments

### `scan_overlay.dart` (CustomPainter, transform)

**Analog:** self — only stroke color migrates from `Colors.white` → `colors.accent`.

**HoomiColors import + access** (copy from `item_card.dart` lines 8, 39):
```dart
import '../../../../core/theme/hoomi_colors.dart';
// inside build():
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**Change 1 — radius** (`scan_overlay.dart` line 64): replace `Radius.circular(8)` → `Radius.circular(HoomiSpacing.radiusLg)`.

**Change 2 — stroke color** (`scan_overlay.dart` lines 75-80): pass `colors.accent` into the painter via constructor, then in `paint()`:
```dart
canvas.drawRRect(
  cutout,
  Paint()
    ..color = accentColor   // was Colors.white
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3,
);
```
`ScanOverlay.build` must pass `colors.accent` to `_ScannerOverlayPainter`, and `shouldRepaint` must also compare the color.

**Background overlay** (`scan_overlay.dart` line 73): keep `const Color(0xAA000000)` — no change.

**HoomiSpacing import** (already in `scanner_screen.dart` line 11 — add to `scan_overlay.dart`):
```dart
import '../../../core/theme/hoomi_spacing.dart';
```

---

### `torch_button.dart` (component, camera overlay button)

**Current state:** Already uses correct dark-circle pattern (`Color(0x66000000)` + `BoxShape.circle` + `Colors.white` icon). **No change required.** Confirmed self-consistent at lines 28-39.

---

### `scanner_screen.dart` (screen, back button)

**Current state:** Back button is already wrapped in `DecoratedBox(BoxDecoration(color: Color(0x66000000), shape: BoxShape.circle))` at lines 113-124. **No change required.**

---

### `quick_create_sheet.dart` (bottom sheet, event-driven)

**Analog:** `lib/features/items/ui/widgets/item_card.dart`

**HoomiColors access** (item_card.dart line 39):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**accentSoft circle container** (item_card.dart lines 160-174 — adapt to 56dp circle):
```dart
Container(
  width: 56,
  height: 56,
  decoration: BoxDecoration(
    color: colors.accentSoft,
    shape: BoxShape.circle,
  ),
  child: Icon(
    Icons.inventory_2_outlined,
    color: colors.accent,
    size: 24,
  ),
),
```

**Replace `ListTile` list with 3-column `Row`** — hide column when permission false:
```dart
Row(
  children: [
    if (canItems) Expanded(child: _QuickCell(icon: Icons.inventory_2_outlined, label: l10n.quickCreateItem, onTap: ...)),
    if (canLocations) Expanded(child: _QuickCell(icon: Icons.location_on_outlined, label: l10n.quickCreateLocation, onTap: ...)),
    if (canTags) Expanded(child: _QuickCell(icon: Icons.label_outlined, label: l10n.quickCreateTag, onTap: ...)),
  ],
),
```

**Cell label typography** — 13/w700 below icon, matching item_card.dart inline TextStyle pattern (lines 122-127):
```dart
Text(
  label,
  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
  textAlign: TextAlign.center,
),
```

**Handle pill + title** (keep existing lines 30-43 unchanged — already correct).

**Required imports to add:**
```dart
import '../../../core/theme/hoomi_colors.dart';
```

---

### `lend_item_sheet.dart` (bottom sheet form, CRUD)

**Current state:** Already uses `FilledButton.icon` at line 148. Needs `HoomiColors` import + `styleFrom` + `OutlineInputBorder` with `colors.hairlineSoft`.

**HoomiColors access** (item_card.dart line 39):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**FilledButton with token colors** (CONTEXT.md decision MOD-03):
```dart
FilledButton.icon(
  onPressed: _isSubmitting ? null : () => _submit(context),
  style: FilledButton.styleFrom(
    backgroundColor: colors.accent,
    foregroundColor: colors.inkOnAccent,
  ),
  icon: ...,
  label: Text(l10n.lendingSaveAction),
),
```

**OutlineInputBorder with token border** (replace `const OutlineInputBorder()` at lines 83, 143):
```dart
border: OutlineInputBorder(
  borderSide: BorderSide(color: colors.hairlineSoft),
),
focusedBorder: OutlineInputBorder(
  borderSide: BorderSide(color: colors.accent),
),
```

**Required imports to add:**
```dart
import '../../../../core/theme/hoomi_colors.dart';
```

---

### `invites_screen.dart` (screen + AlertDialog, request-response)

**Current state:** `FilledButton` already present at line 130. FAB uses raw `colorScheme.primary` — migrate to `colors.accent`. AlertDialog actions `TextButton` → `OutlinedButton`.

**HoomiColors access** (reports_screen.dart line 20):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**FAB with token colors** (replace lines 28-32):
```dart
FloatingActionButton(
  backgroundColor: colors.accent,
  foregroundColor: colors.inkOnAccent,
  ...
)
```

**AlertDialog FilledButton with styleFrom** (replace line 130):
```dart
FilledButton(
  style: FilledButton.styleFrom(
    backgroundColor: colors.accent,
    foregroundColor: colors.inkOnAccent,
  ),
  onPressed: ...,
  child: ...,
),
```

**AlertDialog cancel: TextButton → OutlinedButton** (replace line 123):
```dart
OutlinedButton(
  onPressed: () => Navigator.pop(ctx),
  child: const Text('Discard'),
),
```

**Required imports to add:**
```dart
import '../../../core/theme/hoomi_colors.dart';
```

---

### `notification_tile.dart` (component, event-driven)

**Analog:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart`

**HoomiColors access** (maintenance_entry_card.dart line 61):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**Card wrap pattern** — replace current `Container` left-border + `ListTile.tileColor` approach with `Card`:
```dart
Card(
  color: colors.surfaceAlt,
  elevation: 0,
  margin: const EdgeInsets.symmetric(
    horizontal: HoomiSpacing.md,
    vertical: HoomiSpacing.xs,
  ),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
    side: notification.isRead
        ? BorderSide.none
        : BorderSide(color: colors.accent, width: 4),  // left border via side
  ),
  child: ListTile(...),
)
```
Note: for a true left-only border, wrap Card in a `Container` with `BoxDecoration(border: Border(left: BorderSide(color: colors.accent, width: 4)))` — same pattern as current code but outside the Card.

**Preferred left-border pattern** (keep existing structure, add Card inside the unread Container):
```dart
// Unread: outer Container with left border (lines 63-73 keep as-is),
// inner content: Card(color: colors.surfaceAlt, elevation: 0) wrapping ListTile
// Read: just Card(color: colors.surfaceAlt, elevation: 0)
```

**Type-specific icon colors** — replace `colorScheme.onSurfaceVariant` leading icon:
```dart
Icon(
  _iconForType(notification.type),
  color: _colorForType(notification.type, colors),
  size: 20,
),

Color _colorForType(String? type, HoomiColors colors) {
  switch (type) {
    case 'warning': return Colors.amber;
    case 'error':   return Colors.red;
    case 'success': return Colors.green;
    default:        return colors.accent;
  }
}
```

**Remove `contentPadding`** from `ListTile` (line 21-24) — Card margin handles spacing.

**Required imports to add:**
```dart
import '../../../../core/theme/hoomi_colors.dart';
```

---

### `notifications_screen.dart` (screen, CRUD)

**Analog:** `lib/features/reports/ui/reports_screen.dart`

**Current state:** Uses plain `AppBar` at line 64. CONTEXT.md says "SliverAppBar if needed."

**Decision:** The screen uses `ListView.builder` inside `RefreshIndicator` (not `CustomScrollView`), so a SliverAppBar would require converting the body to `CustomScrollView + SliverList`. Given the scroll-pagination listener on `_scrollController`, the conversion cost is non-trivial. **Leave `AppBar` as-is** — no SliverAppBar migration for this screen. No code changes needed here.

---

### `search_result_tile.dart` (component, request-response)

**Analog:** `lib/features/items/ui/widgets/item_card.dart`

**HoomiColors access** (item_card.dart line 39):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**48dp accentSoft circle container** — replace lines 29-41 (currently 40dp `surfaceContainerHighest` square):
```dart
Container(
  width: 48,
  height: 48,
  decoration: const BoxDecoration(
    color: colors.accentSoft,   // was colorScheme.surfaceContainerHighest
    shape: BoxShape.circle,      // was borderRadius: circular(8)
  ),
  child: Icon(
    Icons.inventory_2_outlined,
    color: colors.accent,        // was colorScheme.onSurfaceVariant
    size: 24,                    // was 20
  ),
),
```

**Title typography** (item_card.dart lines 122-127) — replace `theme.textTheme.bodyLarge` at line 68 and RichText base style at line 77:
```dart
// Plain title:
Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700))
// RichText base:
TextSpan(style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700), ...)
```

**Location subtitle** — replace lines 44-49 (`bodySmall + onSurfaceVariant`) → `colors.inkSoft`:
```dart
Text(
  item.location!.name,
  style: TextStyle(fontSize: 13, color: colors.inkSoft),
)
```

**Highlighted match color** — replace `theme.colorScheme.primary` at line 83 → `colors.accent`:
```dart
color: colors.accent,
```

**Required imports to add:**
```dart
import '../../../core/theme/hoomi_colors.dart';
```

---

### `global_search_overlay.dart` (screen/overlay, request-response)

**Analog:** self — minimal token swap on `ActionChip`.

**Current state:** `ActionChip` at line 268 has no `backgroundColor` set (uses theme default).

**Chip token change** (replace line 268-271):
```dart
ActionChip(
  backgroundColor: colors.surfaceAlt,  // add this
  label: Text(query),
  onPressed: () => _onRecentTap(query),
),
```

**HoomiColors access** — add to `_buildRecentSearches` method (line 242):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**Required imports to add** (to file top):
```dart
import '../../../core/theme/hoomi_colors.dart';
```

---

## Shared Patterns

### HoomiColors Token Access
**Source:** `lib/features/items/ui/widgets/item_card.dart` lines 8, 39
**Apply to:** All 7 files that need HoomiColors (scan_overlay, quick_create_sheet, lend_item_sheet, invites_screen, notification_tile, search_result_tile, global_search_overlay)
```dart
import '../../../../core/theme/hoomi_colors.dart';  // adjust relative path per file
// in build():
final colors = Theme.of(context).extension<HoomiColors>()!;
```

### accentSoft Circle Icon Container (40–60dp)
**Source:** `lib/features/items/ui/widgets/item_card.dart` lines 102-111
**Apply to:** `quick_create_sheet.dart` (56dp), `search_result_tile.dart` (48dp)
```dart
Container(
  width: N,  // 56 for quick-create, 48 for search tile
  height: N,
  decoration: BoxDecoration(
    color: colors.accentSoft,
    shape: BoxShape.circle,
  ),
  child: Icon(icon, color: colors.accent, size: 24),
),
```

### Card + surfaceAlt + radiusMd
**Source:** `lib/features/maintenance/ui/widgets/maintenance_entry_card.dart` lines 70-77
**Apply to:** `notification_tile.dart`
```dart
Container(
  decoration: BoxDecoration(
    color: colors.surfaceAlt,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
  ...
)
// For Card widget variant:
Card(color: colors.surfaceAlt, elevation: 0,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd)))
```

### FilledButton with Token Colors
**Source:** CONTEXT.md decision MOD-03 (pattern confirmed in `lend_item_sheet.dart` line 148 + `invites_screen.dart` line 130)
**Apply to:** `lend_item_sheet.dart`, `invites_screen.dart`
```dart
FilledButton.styleFrom(
  backgroundColor: colors.accent,
  foregroundColor: colors.inkOnAccent,
)
```

### Inline Typography (16/w700 title, 13/inkSoft subtitle)
**Source:** `lib/features/items/ui/widgets/item_card.dart` lines 122-127, 145-150
**Apply to:** `search_result_tile.dart`, `quick_create_sheet.dart`
```dart
// Title
TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: colors.ink)
// Subtitle / label
TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: colors.inkSoft)
```

### SliverAppBar (reports pattern)
**Source:** `lib/features/reports/ui/reports_screen.dart` lines 25-38
**Apply to:** `notifications_screen.dart` — decision: DO NOT apply (ListView + scroll controller makes conversion costly, plain AppBar stays)
```dart
SliverAppBar(
  pinned: true,
  backgroundColor: colors.surface,
  surfaceTintColor: Colors.transparent,
  elevation: 0,
  title: Text(title, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink)),
)
```

---

## Known Deviations (carry-forward from Phase 37-39)

| Deviation | Safe Replacement |
|---|---|
| `HoomiSpacing.radiusSm` does not exist | Use `HoomiSpacing.radiusMd` (8dp) |
| `HoomiTypography` static getters do not exist | Use inline `TextStyle(...)` or `theme.textTheme.*` |
| `colors.inkOnAccent` — verify token exists | Fallback: `Colors.white` if missing |

---

## No Analog Found

None — all 10 files have analogs or are self-migrating.

---

## Metadata

**Analog search scope:** `lib/features/` (all subdirectories)
**Key files scanned:** item_card.dart, maintenance_entry_card.dart, reports_screen.dart, scanner_screen.dart, torch_button.dart, lend_item_sheet.dart, invites_screen.dart, notification_tile.dart, notifications_screen.dart, search_result_tile.dart, global_search_overlay.dart, quick_create_sheet.dart
**Pattern extraction date:** 2026-05-19
