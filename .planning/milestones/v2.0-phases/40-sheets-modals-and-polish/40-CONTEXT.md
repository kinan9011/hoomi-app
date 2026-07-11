# Phase 40: Sheets, Modals & Polish — Context

**Gathered:** 2026-05-19
**Status:** Ready for planning
**Mode:** Smart discuss (autonomous)

<domain>
## Phase Boundary

All remaining overlay surfaces (scanner, quick-create, lend/invite sheets, notifications, global search) reach pixel parity with the 37-screen design handoff. This is the final v2.0 UI phase — closing all remaining MOD requirements.

**Files to modify:**
- `lib/features/scanner/ui/widgets/scan_overlay.dart` — frame color + background (MOD-01)
- `lib/features/scanner/ui/widgets/torch_button.dart` — dark-circle button styling (MOD-01)
- `lib/features/scanner/ui/scanner_screen.dart` — back button dark-circle wrap (MOD-01)
- `lib/features/shell/widgets/quick_create_sheet.dart` — 3-column icon grid (MOD-02)
- `lib/features/items/ui/widgets/lend_item_sheet.dart` — HoomiColors migration + FilledButton (MOD-03)
- `lib/features/settings/ui/invites_screen.dart` — AlertDialog styling with v2 tokens (MOD-03)
- `lib/features/notifications/ui/widgets/notification_tile.dart` — Card wrap + type icon colors (MOD-04)
- `lib/features/notifications/ui/notifications_screen.dart` — SliverAppBar if needed (MOD-04)
- `lib/features/search/ui/search_result_tile.dart` — 48dp accentSoft container (MOD-05)
- `lib/features/search/ui/global_search_overlay.dart` — chip surfaceAlt tokens (MOD-05)

</domain>

<decisions>
## Implementation Decisions

### MOD-01: Scanner Overlay
- **Scan frame size:** Keep adaptive (280dp phone / 320dp tablet) — better UX than fixed 200dp
- **Frame border:** Migrate from hardcoded `Colors.white` → `colors.accent` stroke (3dp width, preserve existing `CustomPainter` approach)
- **Background overlay:** Keep `const Color(0xAA000000)` — camera context requires max contrast, `colors.backgroundDim` not appropriate here
- **Torch button:** Keep dark `Color(0x66000000)` circle bg with `Colors.white` icon — camera overlay, accent would be invisible on bright scenes
- **Back button:** Wrap existing `IconButton(Icons.arrow_back)` in same `Color(0x66000000)` circle `DecoratedBox` — matches torch button for visual consistency
- **Radius:** Upgrade `Radius.circular(8)` → `Radius.circular(HoomiSpacing.radiusLg)` (12dp) for rounder prototype look

### MOD-02: Quick-Create Sheet Grid
- **Layout:** Replace vertical `ListTile` list with 3-column `Row` of `Expanded` cells
- **Each cell:** 56dp `accentSoft` circle container, icon `accent` color, 13/w700 label below, `GestureDetector`/`InkWell` tap
- **Hidden columns:** Hide entire column when permission is false — no dimmed/disabled items
- **Handle pill:** Keep 32×4dp `outlineVariant` pill at top — bottom sheet convention
- **Sheet title:** Keep centered "Quick Create" `titleMedium` label
- **Import:** Add `Theme.of(context).extension<HoomiColors>()!` for token access

### MOD-03: Lend Item Sheet + Invite
- **Lend item sheet:** Add `Theme.of(context).extension<HoomiColors>()!`; migrate submit button from `ElevatedButton` → `FilledButton(style: FilledButton.styleFrom(backgroundColor: colors.accent))`, cancel from `TextButton` → `OutlinedButton`
- **Invite dialog:** Keep as `AlertDialog` (not a bottom sheet) — invite is a structured form dialog. Apply v2 tokens: `FilledButton` for confirm action
- **Input decoration:** `OutlineInputBorder` with `colors.hairlineSoft` border color on focused fields

### MOD-04: Notifications Screen
- **Notification tile:** Wrap `ListTile` content in `Card(color: colors.surfaceAlt, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd)), margin: EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.xs))`
- **Icon container:** 40dp type-specific colored containers — `Icons.warning_amber_outlined`→amber, `Icons.error_outline`→red/error, `Icons.check_circle_outline`→green, `Icons.info_outline`→`accentSoft`/`accent`
- **Unread indicator:** Keep 4dp `colors.accent` left border on unread tiles — double signal with card bg
- **Swipe dismiss:** Keep `colorScheme.error` red bg with delete icon — standard destructive affordance
- **Padding:** Card margin handles spacing, remove explicit `contentPadding` override from `ListTile`

### MOD-05: Global Search Overlay
- **Search result tile:** Upgrade from 40dp `colorScheme.surfaceContainerHighest` container → 48dp `colors.accentSoft` circle, icon `colors.accent` — matches spec "48dp image" intent
- **Title typography:** Migrate from `textTheme.bodyLarge` → `TextStyle(fontSize: 16, fontWeight: FontWeight.w700)` for item name
- **Location subtitle:** Migrate from `textTheme.bodySmall + onSurfaceVariant` → `TextStyle(fontSize: 13, color: colors.inkSoft)`
- **Recent search chips:** `ActionChip(backgroundColor: colors.surfaceAlt)` — minimal change, preserves existing `onPressed` behavior
- **Search bar:** Keep `AppBar + TextField` pattern — no Material 3 `SearchBar` migration (out of scope)

### Shared Patterns (carry-forward from Phases 33–39)
- Design token access: `Theme.of(context).extension<HoomiColors>()!`
- Card style: `Card(color: colors.surfaceAlt, elevation: 0)` with `HoomiSpacing.radiusMd` border radius
- Icon container: 40dp circle with `accentSoft` bg, `accent` icon (size 20) — or 48dp with icon size 24
- FilledButton: `FilledButton.styleFrom(backgroundColor: colors.accent, foregroundColor: colors.inkOnAccent)`
- Known deviation: `HoomiSpacing.radiusSm` does not exist — use `HoomiSpacing.radiusMd` (8dp)
- Known deviation: `HoomiTypography` static getters don't exist — use inline `TextStyle` or `theme.textTheme.*`

</decisions>

<code_context>
## Existing Code Insights

### Scanner
- `scan_overlay.dart`: `CustomPainter` draws `0xAA000000` overlay + white stroke rectangle. Scan size adaptive: 280dp (phone) / 320dp (tablet≥600dp)
- `torch_button.dart`: `DecoratedBox(BoxShape.circle, color: 0x66000000)` + `IconButton(Colors.white)`. Torch unavailable → `SizedBox.shrink()`
- `scanner_screen.dart`: Back button at `Positioned.directional(start, top)`, torch at `Positioned.directional(end, top)`. Mobile-only; desktop uses `DesktopScannerFallback`

### Quick-Create Sheet
- Current: 3 conditional `ListTile` with `colorScheme.primary` icons (vertical)
- `QuickCreateFab` calls `showModalBottomSheet` with `radiusXl` (16dp) top border
- Navigation: `context.go(AppRoutes.itemsNew)` / `AppRoutes.locations`

### Lend Item Sheet
- `LendItemSheet`: `ConsumerStatefulWidget`, 4 fields (borrower, notes, lentDate, expectedReturn)
- Uses raw `colorScheme` — no HoomiColors yet
- Submit button style unknown from header snippet (need full file for impl)

### Notifications
- `NotificationsScreen`: `ListView.builder` + `Dismissible(DismissDirection.endToStart)`
- `NotificationTile`: `ListTile` with unread left border + `surfaceContainerHighest` bg
- Already has `HoomiSpacing.md` usage — partially uses spacing tokens

### Global Search Overlay
- `GlobalSearchOverlay`: `showGeneralDialog` slide-from-top, `AppBar + TextField`
- `_buildRecentSearches`: `Wrap` of `ActionChip` items
- `SearchResultTile`: `ListTile` with 40dp `surfaceContainerHighest` container, `bodyLarge` title, `bodySmall+onSurfaceVariant` subtitle

</code_context>

<specifics>
## Specific Requirements

- MOD-01: Scan frame → `colors.accent` stroke, `radiusLg`, dark-circle back+torch buttons
- MOD-02: Quick-create → 3-column `Row` grid, 56dp `accentSoft` circles, hide hidden cols
- MOD-03: Lend sheet → `FilledButton` submit, `HoomiColors` tokens; Invite dialog → `FilledButton`
- MOD-04: Notification tile → `Card(surfaceAlt)` wrap, type-specific icon colors, keep accent left border
- MOD-05: Search tile → 48dp `accentSoft`, 16/w700 title, 13/`inkSoft` location; chips → `surfaceAlt`

</specifics>

<deferred>
## Deferred Ideas

None.

</deferred>
