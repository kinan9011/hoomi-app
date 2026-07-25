---
phase: 164
slug: offline-ux-polish-attachment-sync
status: approved
shadcn_initialized: false
preset: none
created: 2026-07-25
---

# Phase 164 — UI Design Contract

> Visual and interaction contract for the app-wide sync banner, manual resync, diagnostics, and attachment progress. Existing search, filter, and sort controls do not change visually.

---

## Design System

| Property | Value |
|----------|-------|
| Tool | Existing Flutter Material 3 + Hoomi ThemeExtensions |
| Preset | not applicable |
| Component library | Existing Hoomi widgets and Material 3 |
| Icon library | Material Icons |
| Font | Plus Jakarta Sans via existing `HoomiTypography` |

No dependencies or tokens are added. Reuse `HoomiColors`, `HoomiSpacing`, `HoomiTypography`, existing cards, buttons, list tiles, progress indicators, and empty/error patterns.

---

## Spacing Scale

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Banner icon/text and compact metadata gaps |
| sm | 8px | Banner vertical rhythm, diagnostic row inner gaps |
| md | 16px | Screen horizontal padding, card padding |
| lg | 24px | Section gaps and diagnostics empty-state padding |
| xl | 32px | Major diagnostics section separation |
| radiusXs | 4px | Banner/progress track corners |
| radiusMd | 8px | Cards and action controls |

Exceptions: the app-wide banner retains its compact 28px minimum height from `NetworkBanner`, expanding only when determinate attachment progress needs a second 4px track.

---

## Typography

| Role | Source | Usage |
|------|--------|-------|
| Body small | `textTheme.bodySmall`, w500 | Banner state and attachment progress |
| Label | `textTheme.labelLarge`, w600 | Retry, resync, and diagnostic actions |
| Body | `textTheme.bodyMedium` | Diagnostic values and failure summaries |
| Section title | `textTheme.titleMedium`, w700 | Diagnostics section headings |
| Screen title | existing AppBar title style | “Sync diagnostics” |

Text scaling to 200% must not clip: banner content wraps or truncates to one semantic label with actions retained at 48×48 minimum touch size.

---

## Color

| State / role | Token | Usage |
|--------------|-------|-------|
| Offline, cache only | `colors.inkSoft` on `colors.hairlineSoft` | Informational cached-view banner |
| Offline, pending | `colors.warning` with low-alpha surface | Unsynced local work banner |
| Syncing | `colors.accent` with low-alpha surface | Active sync and progress |
| Sync error | `colors.danger` with low-alpha surface | Failed sync requiring attention |
| Screen surface | `colors.background` / `colors.surface` | Diagnostics scaffold/cards |
| Primary action | `colors.accent` / `colors.onAccent` | Resync and retry-all |
| Secondary text | `colors.inkSoft` | Timestamps and metadata |
| Dividers | `colors.hairlineSoft` | Diagnostic list separation |

Color never carries state alone: each state has a distinct icon and localized label.

---

## Surfaces and Interaction Contracts

### 1. App-wide `NetworkBanner`

- Remains above `MaterialApp.router` content and below system status UI, covering every main screen without per-screen duplication.
- One state is visible at a time with stable priority: `syncError` → `syncing` → `offlinePendingChanges` → `offlineViewingCache` → hidden online idle.
- `offlineViewingCache`: `Icons.cloud_off_outlined`, “Offline — showing saved data”. No spinner or action required.
- `offlinePendingChanges`: `Icons.cloud_upload_outlined`, “Offline — {count} changes waiting”. Tapping opens diagnostics.
- `syncing`: `Icons.sync`, “Syncing {completed} of {total}”; use determinate `LinearProgressIndicator` when total work is known. Indeterminate animation is allowed only during initial enumeration and must be replaced or removed within the bounded sync attempt.
- `syncError`: `Icons.sync_problem_outlined`, “Sync paused — tap to review”; tap opens diagnostics. A trailing 48×48 retry icon triggers single-flight resync.
- State transitions use `AnimatedSize`/`AnimatedSwitcher` at 150–200ms with reduced-motion compatibility; no looping decorative animation.
- Whole banner has one `Semantics` live-region label. Progress announcements are throttled to meaningful percentage/count changes.

### 2. Manual Resync

- Diagnostics AppBar exposes `IconButton(Icons.sync, tooltip: “Sync now”)`; banner pending/error states expose the same action.
- While resync runs, the action disables and changes to a bounded progress indicator. Duplicate taps do nothing.
- Completion updates the screen in place. Success hides resolved failures and updates “Last successful sync”; partial failure keeps failed sections visible.
- Manual resync never blocks navigation or replaces cached content with a full-screen loader.

### 3. Sync Diagnostics Screen

- Standard `Scaffold` and AppBar titled “Sync diagnostics”. Responsive body max-width follows existing desktop content constraints; phone uses one column, wider layouts may use two equal columns.
- Top status card: connectivity icon/label, current sync state, last successful sync, last attempted sync, and primary “Sync now” button.
- Queue sections in this order: “Changes”, “Attachments”, “Conflicts”. Each heading includes a count badge.
- Rows show human-readable module/entity label, status, relative timestamp, attempts, and concise error. Never show raw JSON, local absolute paths, tokens, or request headers.
- Failed row trailing action is `IconButton(Icons.refresh, tooltip: “Retry”)`. Pending rows have no destructive action. Conflict rows reuse existing reviewed/unreviewed affordances.
- Empty screen state retains the top status card and shows `Icons.cloud_done_outlined`, “Everything is synced”, and the last-success timestamp.
- Large queues are lazy lists; section headers remain visible and rows support long localized labels with two-line ellipsis.

### 4. Attachment Progress

- Active upload row uses filename display label, entity/module destination, uploaded/total bytes, percentage, and a 4px determinate progress bar.
- Waiting, retrying, failed, completed states use icon + text in addition to color.
- Retrying includes next-attempt relative time. Failed includes a retry action and a safe reason (“File no longer available” / “Server rejected upload” / “Connection lost”).
- Multiple uploads aggregate in the banner (“Uploading 2 of 5 attachments”) while diagnostics preserves per-file progress.
- JSON mutation progress remains a separate “Changes” section so users can see edits syncing even when an attachment fails.

### 5. Offline Search / Filter / Sort

- No new visual surface. Existing controls, chips, sheets, result counts, keyboard behavior, focus order, and empty states are identical online and offline.
- The only offline disclosure is the app-wide banner. Applied filters remain visible and removable as today.

### 6. Dead-network and Loading Behavior

- Cached content renders immediately; background refresh never replaces it with a blocking loader.
- A cache miss resolves after the bounded network timeout to the existing empty state or `RequiresConnectionScreen`, never an endless skeleton/spinner.
- Retry actions remain available without trapping focus. Navigation and back actions always remain responsive.

---

## Copywriting Contract

All copy is localized in English, German, and Arabic ARB files. Sentence case, no emoji, no blame, no raw transport jargon.

| Element | English source copy |
|---------|---------------------|
| Offline cache banner | “Offline — showing saved data” |
| Offline pending banner | “Offline — {count} changes waiting” |
| Syncing banner | “Syncing {completed} of {total}” |
| Uploading banner | “Uploading {completed} of {total} attachments” |
| Error banner | “Sync paused — tap to review” |
| Diagnostics title | “Sync diagnostics” |
| Manual action | “Sync now” |
| Last success | “Last synced {timestamp}” |
| Never synced | “Not synced yet” |
| Changes section | “Changes” |
| Attachments section | “Attachments” |
| Conflicts section | “Conflicts” |
| Empty heading | “Everything is synced” |
| Empty body | “There are no changes or attachments waiting to sync.” |
| Retry one | “Retry” |
| Retry all | “Retry failed” |
| Missing file error | “File no longer available” |
| Network error | “Connection lost. We’ll retry automatically.” |
| Permanent error | “Upload couldn’t be completed. Review and retry.” |

Plural ARB forms are required for `{count}` and `{total}`. RTL mirrors action placement and progress direction through Flutter directionality; numbers and filenames remain readable.

---

## UI Considerations

Applicable state considerations resolved: 8 covered, 2 backstop, 0 unresolved.

| Category | Element(s) | Status | Resolution / Reason |
|----------|------------|--------|---------------------|
| zero-one-many | Banner counts, queue sections | ✅ covered | Zero hides count/section detail, one uses localized singular, many uses plural ARB forms. |
| loading | Banner, manual resync | ✅ covered | Cached content stays visible; progress is bounded and duplicate actions disable. |
| partial | Manual resync, attachment queue | ✅ covered | JSON success and attachment failure are represented independently; partial failure remains actionable. |
| error | Banner, diagnostics rows | ✅ covered | Error icon, label, concise reason, and retry path are always present without raw data. |
| empty | Diagnostics | ✅ covered | Top status remains and documented “Everything is synced” state replaces queue sections. |
| populated | Diagnostics queues | ✅ covered | Lazy grouped lists show counts, status, timestamps, attempts, and per-row retry. |
| overflow | Large queues | ✅ covered | Lazy lists and responsive one/two-column layout prevent unbounded layout growth. |
| long-text | Banner and diagnostics | ✅ covered | Banner preserves action and semantic label; rows allow two lines with ellipsis. |
| accessibility | State transitions | 🧪 backstop | Widget tests verify semantic labels/actions for all four states and progress announcements. |
| RTL/text-scale | All new surfaces | 🧪 backstop | Golden/widget checks at Arabic directionality and 200% text scale verify no clipping or unreachable actions. |

---

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| None | None | Not applicable |

No registry, web component, or new package is used.

---

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS — state, empty, error, retry, and plural copy locked.
- [x] Dimension 2 Visuals: PASS — all surfaces and state transitions specified using existing components.
- [x] Dimension 3 Color: PASS — semantic Hoomi tokens; icon/text redundancy prevents color-only meaning.
- [x] Dimension 4 Typography: PASS — existing roles only, with text-scale behavior specified.
- [x] Dimension 5 Spacing: PASS — existing 4px-grid tokens only; touch targets preserved.
- [x] Dimension 6 Registry Safety: PASS — no external registry or dependency.

**Approval:** approved 2026-07-25
