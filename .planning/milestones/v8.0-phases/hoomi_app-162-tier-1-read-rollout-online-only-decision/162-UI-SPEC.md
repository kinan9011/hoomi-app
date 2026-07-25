---
phase: 162
slug: tier-1-read-rollout-online-only-decision
status: draft
shadcn_initialized: false
preset: none
created: 2026-07-25
---

# Phase 162 — UI Design Contract

> Visual and interaction contract for the Tier 1 read-rollout surfaces and the explicit
> online-only UX. Scope is strictly the four new surfaces this phase introduces;
> the six Tier 1 module list screens themselves do not change visually — they just
> read from cached decorators and inherit the existing network banner. The two new
> visible surfaces in this phase are:
>
> 1. The `CachedStalenessPill` on dashboard and reports.
> 2. The `RequiresConnectionScreen` for `payments` / `subscription_tracker` / `admin`.
>
> Plus one disabled CTA affordance: the offline-blocked "Generate report" button on
> the reports screen.

---

## Design System

| Property | Value |
|----------|-------|
| Tool | none (existing Flutter Material 3 + Hoomi ThemeExtensions) |
| Preset | not applicable |
| Component library | Material 3 + existing `HoomiCard`, `EmptyState`, network banner |
| Icon library | Material Icons (no new dependency) |
| Font | Plus Jakarta Sans (existing `HoomiTypography`) |

No new design tokens, no new dependency, no new component primitives. All visuals reuse
`HoomiColors`, `HoomiSpacing`, and `HoomiTypography` from `lib/core/theme/`.

---

## Spacing Scale

Reused `HoomiSpacing` tokens — no new values declared.

| Token | Value | Usage in this phase |
|-------|-------|---------------------|
| xs | 4px | Icon-to-label gap inside `CachedStalenessPill` |
| sm | 8px | `CachedStalenessPill` vertical padding; `RequiresConnectionScreen` icon-to-title gap |
| md | 16px | `RequiresConnectionScreen` body vertical gap; horizontal padding for `CachedStalenessPill` |
| lg | 24px | `RequiresConnectionScreen` outer padding and gap between body and retry button |
| radiusXs | 4px | `CachedStalenessPill` corner radius |
| radiusMd | 8px | `RequiresConnectionScreen` retry button radius (matches existing buttons) |

Exceptions: none. All distances are existing tokens.

---

## Typography

Reused `Theme.of(context).textTheme.*` roles — no new styles.

| Role | Source | Size / Weight | Usage in this phase |
|------|--------|---------------|---------------------|
| Label | `textTheme.labelLarge` | 14 / w600 | `CachedStalenessPill` text; `RequiresConnectionScreen` retry button |
| Title | `textTheme.titleLarge` | 20 / w700 | `RequiresConnectionScreen` heading |
| Body | `textTheme.bodyMedium` | 14 / w400 | `RequiresConnectionScreen` body; "Generate" disabled-state hint |
| Body small | `textTheme.bodySmall` | 13 / w400 (inkSoft) | `RequiresConnectionScreen` secondary body line |

---

## Color

`HoomiColors` ThemeExtension — no new tokens.

| Role | Token | Usage |
|------|-------|-------|
| Surface (pill bg) | `colors.warning.withValues(alpha: 0.12)` | `CachedStalenessPill` background |
| Foreground (pill icon + text) | `colors.warning` (full) | Pill icon and timestamp text |
| Screen background | `colors.background` | `RequiresConnectionScreen` scaffold |
| Icon | `colors.inkSoft` | `Icons.cloud_off` on `RequiresConnectionScreen` |
| Title text | `colors.ink` | Heading |
| Body text | `colors.inkSoft` | Body sentence |
| Retry button bg | `colors.accent` | Filled retry button |
| Retry button fg | `colors.onAccent` | Retry button label |
| Disabled CTA bg | `colors.hairlineSoft` | Disabled "Generate report" button |
| Disabled CTA fg | `colors.inkMuted` | Disabled "Generate report" label |

**Why `warning`, not `danger`:** the staleness marker is informational, not an error.
The data is usable, just old. Mirrors the existing offline-banner use of `warning` for
non-blocking states.

---

## Surfaces

### 1. `CachedStalenessPill` (dashboard + reports)

- Small persistent `Container` rendered above the screen's main content (in a
  `SliverToBoxAdapter` for dashboard's `CustomScrollView`, in a regular `Padding`
  above the reports `ListView`).
- Hidden entirely when online (the screen is showing fresh data, no staleness to
  disclose). The slot collapses so the layout does not shift.
- Renders when offline AND a cached payload exists:
  - `Icon(Icons.cloud_off_outlined, size: 14, color: colors.warning)`
  - `SizedBox(width: HoomiSpacing.xs)`
  - `Text(l10n.cachedDataAsOf(_formatTimestamp(lastFetchedAt)), style: labelLarge.copyWith(color: colors.warning))`
  - Padding: `EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.xs)`
  - `BoxDecoration`: color `warning.withValues(alpha: 0.12)`, `BorderRadius.circular(HoomiSpacing.radiusXs)`
  - `Align(alignment: Alignment.centerLeft)` so the pill hugs the start edge.
- `_formatTimestamp(DateTime t)` returns a relative time string ("2 minutes ago",
  "3 hours ago", "yesterday", "Mar 14"). Uses the existing relative-time helper if
  present; otherwise falls back to `intl` `DateFormat.MMMd().add_jm().format(t)`.
- `Semantics(label: l10n.cachedDataAsOf(timestamp), liveRegion: true)` so screen
  readers announce staleness on transition.
- Not tappable — informational only.

### 2. `RequiresConnectionScreen` (payments / subscription_tracker / admin)

- A single widget reused across all three online-only modules. The widget does
  not know which module it serves; only the icon and copy vary.
- Renders a centered `Column` inside a `SafeArea` + `Padding(EdgeInsets.all(HoomiSpacing.lg))`:
  - `Icon(icon, size: 64, color: colors.inkSoft)` — `icon` is a constructor
    parameter (defaults to `Icons.cloud_off`).
  - `SizedBox(height: HoomiSpacing.sm)`
  - `Text(l10n.requiresConnectionTitle, style: titleLarge, textAlign: center)`
  - `SizedBox(height: HoomiSpacing.md)`
  - `Text(l10n.requiresConnectionBody, style: bodyMedium.copyWith(color: colors.inkSoft), textAlign: center)`
  - `SizedBox(height: HoomiSpacing.lg)`
  - `FilledButton(onPressed: onRetry, child: Text(l10n.requiresConnectionRetry, style: labelLarge))`
- `onRetry` re-reads `onlineStatusProvider` and pops the screen / triggers the
  parent to re-check. Implementation: a no-arg callback that does nothing more
  than `ref.invalidate(onlineStatusProvider)`. The screen widget does not pop;
  the parent decides what "retry" means for its navigation stack.
- Scaffold background uses `colors.background` (the standard app background).
- No spinner, no skeleton. The widget is intentionally quiet — it tells the user
  what they need and gives them one button.
- The widget accepts an optional `icon` parameter so payments can pass
  `Icons.payments_outlined`, subscription tracker can pass `Icons.subscriptions_outlined`,
  and admin can pass `Icons.admin_panel_settings_outlined` — matching the icon
  their respective tabs use, so the offline state feels module-specific without
  duplicating the widget.

### 3. Offline-blocked "Generate report" button (reports screen only)

- The reports screen's existing "Generate report" CTA is wrapped in a guard:
  - When `onlineStatusProvider` resolves to `false`, the button is rendered with
    `onPressed: null` and the disabled palette (`hairlineSoft` bg, `inkMuted` fg).
  - Tapping the disabled button (which the framework normally drops) is replaced
    with a small `SnackBar` or `showDialog` showing
    `l10n.reportGenerateRequiresConnection` — duration 3 seconds.
  - The snackbar uses `colors.inkSoft` background with `colors.onAccent` foreground,
    matching the existing app snackbar style.
- When online, behavior is unchanged: button is enabled, tapping triggers the
  existing generate flow.

### 4. Per-screen offline guard wrapper (online-only modules)

- A tiny `OfflineGuard` widget that wraps the existing screen root:
  ```dart
  OfflineGuard(
    onlineOnly: true,
    child: existingScreenBody(),
  )
  ```
- `OfflineGuard` watches `onlineStatusProvider` and renders
  `RequiresConnectionScreen` instead of `child` when offline. The icon prop
  is passed through.
- Loading state (`AsyncValue.loading`) is treated as "online" — the screen
  renders normally and the network call resolves. We don't want a flash of the
  guard widget before connectivity is known.
- This guard is the single integration point: payments / subscription_tracker /
  admin each wrap their screen root in `OfflineGuard`. No internal layout
  changes.

---

## Copywriting Contract

All copy lives in `lib/l10n/app_en.arb` (English source), `app_de.arb`, `app_ar.arb`.

| Element | Copy | ARB Key |
|---------|------|---------|
| Staleness pill | "Showing cached data — as of {timestamp}" | `cachedDataAsOf` (with `placeholders` block for `{timestamp}`) |
| Online-only screen title | "Connection required" | `requiresConnectionTitle` |
| Online-only screen body | "This area needs an internet connection to load fresh data from the server." | `requiresConnectionBody` |
| Retry button | "Retry" | `requiresConnectionRetry` |
| Report generate offline | "Can't generate a new report while offline. Reconnect and try again." | `reportGenerateRequiresConnection` |

**Copy rules (locked):**
- No emoji. No exclamation marks. The states are functional, not emotional.
- Sentence case for titles. Matches the existing conflict UI copy from Phase 161.
- One body sentence, no second paragraph. Users on offline screens want one fact.

---

## Out of Scope (Plumbing)

- The `Cached*Repository` decorators themselves have no UI surface. They are
  covered by their tests; widget tests are deferred to Phase 164 per CONTEXT.md
  D-19.
- Existing Tier 1 list screens (`locations`, `tags`, `food`, `supplies`,
  `shopping`, `expenses`) get no visual change in this phase. The existing
  empty states, list tiles, and detail screens are unchanged; they just read
  from cached repositories.
- The existing network banner (`network_banner`) is the global offline indicator.
  It is not modified.
