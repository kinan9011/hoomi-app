# Notched Bottom Bar with Integrated QR Scanner

**Date:** 2026-05-20  
**Status:** Approved  
**Scope:** Compact mobile layout only (`LayoutBreakpoint.compact`)

## Problem

The QR scanner is a separate `FloatingActionButton` floating above the `NavigationBar`. They are visually disconnected — two independent elements competing for the same bottom-of-screen space.

## Decision

Replace the `NavigationBar` + FAB combination in the compact scaffold with a single custom `_NotchedBottomBar` widget that integrates the scan button directly into the bar via a curved arch cutout.

## Design

### Visual Structure

```
┌─────────────────────────────────────┐
│           app content               │
│                                     │
│            [●scan btn]              │  ← 50px circle, raised ~24px above bar top
├────────────╱           ╲────────────┤  ← curved arch cutout
│  Home  Items   (scan)  Analytics More│
│                Scan                 │  ← label inside arch
└─────────────────────────────────────┘
```

- Bar height: 68px fixed + `MediaQuery.paddingOf(context).bottom` (home indicator safe area)
- Arch: symmetric cubic bezier curves, ~32px radius clearance for the button
- Button: 50×50px circle, sits 2px below bar top edge, visually raised via shadow
- Scan label: 9sp, accent color, centered below button inside arch

### Components

**`_NotchedBottomBar`** — new `StatelessWidget` added to `adaptive_shell.dart`

Internal structure:
```
SizedBox(height: barHeight + bottomPadding)
  └── Stack
        ├── CustomPaint(_NotchedBarPainter)   // draws bar shape + arch
        ├── Row(tabs)                          // 4 tab buttons around center slot
        │     Home | Items | [spacer] | Analytics | More
        └── Positioned(center, top=-2)         // scan button
              └── GestureDetector → context.go(AppRoutes.scan)
```

**`_NotchedBarPainter`** — `CustomPainter` subclass

Draws:
1. Bar fill path: starts at left edge, runs to arch start, curves up and over the arch opening, continues to right edge, closes at bottom
2. Top border stroke: same path, hairline, `hoomiColors.hairlineSoft`

Arch path geometry (normalized, scaled to actual width at paint time):
- Straight section → gentle slope up → arch peak clearance → slope down → straight section
- Uses two cubic bezier segments, symmetric around center

### Behavior

| Action | Result |
|--------|--------|
| Tap Home / Items / Analytics / More | `widget.navigationShell.goBranch(index, ...)` |
| Tap Scan button | `context.go(AppRoutes.scan)` |
| Selected tab | Accent color icon + label |
| Unselected tab | `colorScheme.onSurfaceVariant` |

The scan button has no "selected" state — it is an action, not a destination.

### Colors & Tokens

| Element | Token |
|---------|-------|
| Bar background | `hoomiColors.bgRaised` |
| Bar border | `hoomiColors.hairlineSoft`, 0.5px |
| Scan button fill | `hoomiColors.accent` (gradient: accent → accent dark) |
| Scan button ring | Screen background color, 3px, creates floating illusion |
| Scan button shadow | `hoomiColors.accent` at 50% opacity, 18px blur |
| Scan label | `hoomiColors.accent`, 9sp |
| Active tab | `hoomiColors.accent` |
| Inactive tab | `colorScheme.onSurfaceVariant` |

### Safe Area

```dart
final bottomPadding = MediaQuery.paddingOf(context).bottom;
final totalHeight = 68.0 + bottomPadding;
```

Tabs are positioned above `bottomPadding` so they don't sit behind the home indicator.

## Files Changed

| File | Change |
|------|--------|
| `lib/core/routing/adaptive_shell.dart` | Add `_NotchedBottomBar` + `_NotchedBarPainter`. Remove `floatingActionButton` and `floatingActionButtonLocation` from compact scaffold. Replace `bottomNavigationBar: NavigationBar(...)` with `bottomNavigationBar: _NotchedBottomBar(...)`. |

No other files require changes. `navigation_destinations.dart`, `scanner_screen.dart`, and `app_router.dart` are untouched.

## Out of Scope

- Medium and expanded breakpoints (NavigationRail / sidebar — unchanged)
- Scanner logic, routing, or behavior changes
- Animation on the scan button (tap ripple via InkWell is sufficient)
- Dark/light theme switching (widget reads from theme extension, works automatically)
