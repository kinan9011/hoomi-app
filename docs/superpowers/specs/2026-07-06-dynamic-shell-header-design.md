# Dynamic Shell Header — Design

**Date:** 2026-07-06
**Status:** Approved
**Scope:** `LocationDetailScreen` only. Pattern is generic; future detail screens opt in.

## Problem

`AdaptiveShell` wraps every shell-route in a `Scaffold` whose `AppBar` shows the collection switcher. Detail screens (e.g. `LocationDetailScreen`) ship their own `Scaffold` + `AppBar`. On compact + medium breakpoints the two stack — two title bars, inelegant and confusing.

## Goal

One AppBar across the app. The shell AppBar is the single source of chrome on mobile + tablet. Detail screens declare what their AppBar should look like via a shared provider; shell renders it.

Out of scope: `expanded` breakpoint (already sidebar-based). Out of scope: applying the pattern to `ItemDetailScreen` / `FloorPlanScreen` (separate specs when desired).

## Design

### 1. `PageHeader` value class — `lib/core/routing/page_header_provider.dart`

```dart
class PageHeader {
  const PageHeader({
    required this.title,
    this.leading,
    this.actions = const [],
  });

  final String title;
  final Widget? leading;
  final List<Widget> actions;
}
```

### 2. `pageHeaderProvider`

- Riverpod `Notifier<PageHeader?>`.
- `set(PageHeader)` writes state. `clear()` writes null.
- Screen lifecycle owns the call: a screen sets in `didChangeDependencies`, clears in `dispose`. Provider is single-slot — last setter wins; cleanup guarantees correctness on pop.

### 3. Shell render change — `lib/core/routing/adaptive_shell.dart`

- In `_AdaptiveShellState.build`, read `ref.watch(pageHeaderProvider)`.
- Compact + medium `AppBar`:
  - `null` → today's `CollectionSwitcherTitle` + drawer button + actions (search, notif).
  - set → `automaticallyImplyLeading: true`, `title: Text(header.title)`, `leading: header.leading` (default back arrow), `actions: [...header.actions, _SearchButton(...), NotificationBell()]`.
- Search button + notification bell stay in the trailing cluster regardless, so global controls remain reachable on detail pages.
- Expanded: unchanged.

### 4. `LocationDetailScreen` refactor

- Convert `ConsumerWidget → ConsumerStatefulWidget`.
- `initState`: nothing yet (location still loading).
- `didChangeDependencies`: when `state.location` is non-null, call `ref.read(pageHeaderProvider.notifier).set(...)` with `{title: location.name, actions: [PopupMenuButton(edit, delete)]}`.
- `dispose`: `ref.read(pageHeaderProvider.notifier).clear()`.
- Drop the screen's `Scaffold` + `AppBar`. Body becomes the existing `CustomScrollView` content (breadcrumb block, sub-locations list, items list, FAB).
- Loading / notFound / failure states: use `Scaffold(body: ...)` without `AppBar`; shell AppBar shows default collection switcher in these transient states. Acceptable because they're ephemeral.

### 5. Header content source

- `title` = `location.name`.
- `actions` = the existing popup menu (edit + delete) refactored into a private `_LocationActionsMenu` widget for reuse.
- No `leading` — default back arrow via `automaticallyImplyLeading`.

### 6. Edge cases

- Edit + reload: screen rebuilds, `didChangeDependencies` re-fires when `state.location` references change → header re-set.
- Custom actions priority: header actions appear before global notif/search so primary action is closest to content; matches platform norms.
- Large titles: shell `AppBar` uses default Material 3 sizing; the `titleLarge` styling previously in the screen's `AppBar` is dropped (cosmetic, can be re-added via `AppBarTheme` if needed).
- Web / desktop: changes don't touch expanded breakpoint; compact + medium look identical to existing detail chrome-wise minus the duplicate.

### 7. Testing

- Unit: `pageHeaderProvider` set/clear/null.
- Widget: at compact breakpoint, `AdaptiveShell` renders `CollectionSwitcherTitle` when provider is null; renders custom title + supplied actions when set; back arrow present when `automaticallyImplyLeading` is true and `leading` is null.
- Existing `LocationDetailScreen` tests stay green.

### 8. Migration

1. Add `lib/core/routing/page_header_provider.dart`.
2. Update `AdaptiveShell` to read provider.
3. Convert `LocationDetailScreen` to stateful, drop inner `Scaffold`/`AppBar`, wire header.
4. `flutter analyze` + run existing widget/unit tests.
5. Manual visual check at compact + medium breakpoints.

## Self-review

- No placeholders.
- Internal consistency: provider lifecycle ↔ screen lifecycle aligned (`didChangeDependencies`/`dispose`).
- Scope: single-screen change plus two new files / edits. Fits one plan.
- Ambiguity: explicit `actions` ordering (header actions first, global controls trailing).
- Note: `PageHeader.leading` is exposed but unused in this spec; included for first-class future use (e.g. close icon on modal-style detail). Acceptable.

## Out of scope

- `ItemDetailScreen`, `FloorPlanScreen`, etc. Same pattern, separate specs.
- `expanded` breakpoint chrome.
- New `AppBarTheme` styling for screen titles.