---
phase: 161
slug: conflict-resolution-items-pilot
status: draft
shadcn_initialized: false
preset: none
created: 2026-07-25
---

# Phase 161 — UI Design Contract

> Visual and interaction contract for the conflict-resolution surfaces introduced in plan 161-05.
> Scope is strictly the four conflict surfaces; plumbing (stores, resolvers, sync engine) is covered
> by the underlying plans (161-01..161-04).

---

## Design System

| Property | Value |
|----------|-------|
| Tool | none (existing Flutter Material 3 + Hoomi ThemeExtensions) |
| Preset | not applicable |
| Component library | Material 3 + existing `HoomiCard`, `ListTile`, `BottomSheet` |
| Icon library | Material Icons (no new dependency) |
| Font | Plus Jakarta Sans (existing `HoomiTypography`) |

No new design tokens, no new dependency, no new component primitives. All visuals reuse
`HoomiColors`, `HoomiSpacing`, and `HoomiTypography` from `lib/core/theme/`.

---

## Spacing Scale

Reused `HoomiSpacing` tokens — no new values declared.

| Token | Value | Usage in this phase |
|-------|-------|---------------------|
| xs | 4px | Icon-to-label gap inside `ConflictResolvedBadge` |
| sm | 8px | Internal padding of `ConflictResolvedBadge` chip; banner vertical padding |
| md | 16px | Banner horizontal padding; gap between banner and `ListView`; gap between badge and first detail card |
| lg | 24px | Section padding inside `ConflictReviewSheet` |
| radiusXs | 4px | `ConflictResolvedBadge` corner radius |
| radiusMd | 8px | `UnreviewedConflictBanner` corner radius; review-sheet row separators via `ListView.separated` + 1px hairline |

Exceptions: none. All distances are existing tokens.

---

## Typography

Reused `Theme.of(context).textTheme.*` roles — no new styles.

| Role | Source | Size / Weight | Usage in this phase |
|------|--------|---------------|---------------------|
| Label | `textTheme.labelLarge` | 14 / w600 | `ConflictResolvedBadge` text; "Mark reviewed" button |
| Body | `textTheme.bodyMedium` | 13 / w400 | Banner body subtitle (only when present) |
| Body small | `textTheme.bodySmall` | 13 / w400 (inkSoft) | Conflict-kind label inside sheet row; entity-identity subtitle |
| Caption | `textTheme.labelSmall` | 11 / w700 (inkSoft) | "Resolved N minutes ago" timestamp on each row; footnote row when sheet truncates at 100 |

---

## Color

`HoomiColors` ThemeExtension — no new tokens.

| Role | Token | Usage |
|------|-------|-------|
| Surface (badge bg) | `colors.warning.withValues(alpha: 0.12)` | `ConflictResolvedBadge` chip background |
| Foreground (badge icon + text) | `colors.warning` (full) | `Icons.merge_type` and label on `ConflictResolvedBadge` |
| Surface (banner bg) | `colors.warning.withValues(alpha: 0.10)` | `UnreviewedConflictBanner` background |
| Foreground (banner icon + text) | `colors.warning` | Banner icon + count text |
| Trailing chevron | `colors.inkSoft` | `Icons.chevron_right` on banner trailing edge |
| Sheet row title | `colors.ink` | Conflict-kind label |
| Sheet row subtitle | `colors.inkSoft` | `entityType:entityId` and timestamp |
| "Mark reviewed" CTA | `colors.accent` | Trailing `TextButton` color |
| Sheet footnote | `colors.inkMuted` | "And {N} more — see Sync Diagnostics" overflow note |
| Hairline divider | `colors.hairlineSoft` | `ListView.separated` separator |

**Why `warning`, not `danger`/`error`:** the conflict has been resolved. The marker is a
review reminder, not a failure indicator. The semantic palette already separates
`warning` (cautionary, attention) from `danger` (destructive, blocking). Mirrors the
existing `low_stock_row` precedent that uses `colors.warning` for advisory states.

**Accent reserved for:** "Mark reviewed" CTA only. Never used on the badge or banner.

---

## Surfaces

### 1. `ConflictResolvedBadge` (item detail screen)

- Placed at the top of the detail body's `Column`, immediately above the first detail card
  (or the existing pending-sync badge if one is added later — they stack, not replace).
- Compact horizontal `Container` with:
  - `Icon(Icons.merge_type, size: 16, color: colors.warning)`
  - `SizedBox(width: HoomiSpacing.xs)`
  - `Text(l10n.conflictResolvedBadge, style: labelLarge.copyWith(color: colors.warning))`
- Padding: `EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: 4)`
- `BoxDecoration`: color `warning.withValues(alpha: 0.12)`, `BorderRadius.circular(HoomiSpacing.radiusXs)`.
- Renders nothing when `unreviewedConflictCountForEntityProvider((item, itemId))` resolves to 0
  (wrapped in `ref.watch(...).maybeWhen(data: ...)` so loading/error states don't flash the badge).
- Tapping the badge has no action — it is an attention marker only. The full review happens in the sheet.
- `Semantics(label: l10n.conflictResolvedBadge, container: true)`.

### 2. `UnreviewedConflictBanner` (items list screen)

- Placed inside the existing `SliverToBoxAdapter > Column` at `items_list_screen.dart`,
  immediately above the `AnimatedSwitcher` that renders the items grid/table.
- Hidden entirely when `unreviewedConflictCountProvider` resolves to 0; the slot collapses
  so the layout does not shift.
- Tappable `Material` + `InkWell` covering a `Container`:
  - Leading: `Icon(Icons.merge_type, size: 18, color: colors.warning)`
  - Title: `Text(l10n.unreviewedConflictsBanner(count), style: labelLarge.copyWith(color: colors.warning))`
    — uses the project's standard `arb_plural`/`intl` pluralized key with `{count}` placeholder.
  - Trailing: `Icon(Icons.chevron_right, size: 18, color: colors.inkSoft)`
  - Background: `colors.warning.withValues(alpha: 0.10)`.
  - Padding: `EdgeInsets.symmetric(horizontal: HoomiSpacing.md, vertical: HoomiSpacing.sm)`.
  - `BorderRadius.circular(HoomiSpacing.radiusMd)`.
  - `Margin: EdgeInsets.only(bottom: HoomiSpacing.md)`.
- `onTap` → `showModalBottomSheet(isScrollControlled: true, ... ConflictReviewSheet())`.
  - Same pattern as the existing `_showFilterSheet` / `_showBulkActionSheet` (radius `HoomiSpacing.radiusXl`,
    `RoundedRectangleBorder` with `BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl))`).
- `Semantics(button: true, label: l10n.unreviewedConflictsBanner(count))`.

### 3. `ConflictReviewSheet` (modal bottom sheet)

- Opens from the banner tap (and could later open from the badge on the detail screen, but
  plan 161-05 only wires the banner — that is the canonical entry point for v8.0).
- `SafeArea` + `Padding(EdgeInsets.symmetric(horizontal: HoomiSpacing.lg, vertical: HoomiSpacing.md))`.
- Header: `Text(l10n.conflictReviewSheetTitle, style: textTheme.titleLarge)`.
- Body: `ref.watch(unreviewedConflictsForGroupProvider).when(...)`:
  - **loading** → `Center(child: CircularProgressIndicator())` (default Material indicator).
  - **error** → `Text(l10n.conflictReviewSheetError, style: textTheme.bodyMedium.copyWith(color: colors.danger))`.
  - **data empty** → `Padding(child: Column([Icon(Icons.check_circle_outline, color: colors.success, size: 32), SizedBox(height: HoomiSpacing.sm), Text(l10n.conflictReviewSheetEmptyTitle, style: titleMedium), SizedBox(height: HoomiSpacing.xs), Text(l10n.conflictReviewSheetEmptyBody, style: bodyMedium.copyWith(color: colors.inkSoft))]))`.
  - **data populated** → `ListView.separated(shrinkWrap: true, separatorBuilder: (_, __) => Divider(height: 1, color: colors.hairlineSoft), itemCount: min(rows.length, 100), itemBuilder: ...)`.
- Row shape (`ListTile` with `dense: false`, `contentPadding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm)`):
  - `title`: `Text(_kindLabel(row.kind), style: textTheme.bodyMedium.copyWith(color: colors.ink, fontWeight: FontWeight.w600))`
  - `subtitle`: `Column(crossAxisAlignment: start, [Text('${row.entityType}:${row.entityId}', style: bodySmall.copyWith(color: colors.inkSoft)), SizedBox(height: HoomiSpacing.xs), Text(_formatResolvedAt(row.resolvedAt), style: labelSmall.copyWith(color: colors.inkMuted))])`
  - `trailing`: `TextButton(onPressed: () => markConflictReviewed(ref, row.id), child: Text(l10n.conflictReviewMarkReviewed))`
  - `onTap`: optional — expands inline to show snapshot diff (see per-item trace viewer below).
- Overflow footnote (when `rows.length > 100`):
  - `Padding(EdgeInsets.only(top: HoomiSpacing.md), child: Text(l10n.conflictReviewSheetOverflowFootnote(rows.length - 100), style: labelSmall.copyWith(color: colors.inkMuted)))`.
- Auto-close on last review:
  - After `markConflictReviewed` resolves, if the row count was 1 before the action, schedule
    `Navigator.of(context).maybePop()` on the next frame. Do not pop when more rows remain.
  - Implementation: capture `rows.length` before await; after await, if `wasLast`, schedule the pop
    via `WidgetsBinding.instance.addPostFrameCallback((_) => context.mounted ? Navigator.of(context).maybePop() : null)`.
- `isScrollControlled: true`; max height = `MediaQuery.of(context).size.height * 0.85`.

### 4. Per-item trace viewer (inline expansion of sheet row)

- Not a separate screen. Each `ConflictReviewSheet` row exposes its full trace when tapped.
- Expansion reveals a `Padding(EdgeInsets.only(left: HoomiSpacing.lg, top: HoomiSpacing.sm, bottom: HoomiSpacing.sm), child: Column(crossAxisAlignment: start, [_traceLine(l10n.conflictReviewWinnerLabel, row.winner, isWinner: true), _traceLine(l10n.conflictReviewLocalLabel, _snapshotPreview(row.localSnapshotJson)), _traceLine(l10n.conflictReviewServerLabel, _snapshotPreview(row.serverSnapshotJson)), _traceLine(l10n.conflictReviewResolvedLabel, _snapshotPreview(row.resolvedSnapshotJson)), if (row.outboxIdempotencyKey != null) _traceLine(l10n.conflictReviewOutboxKeyLabel, row.outboxIdempotencyKey!)]))`.
- Each `_traceLine(label, value, {isWinner})` renders a `Row` with:
  - 80px-wide label (right-aligned, `bodySmall.copyWith(color: colors.inkMuted)`).
  - Expanded value (`bodyMedium.copyWith(color: isWinner ? colors.accent : colors.ink)`).
- `_snapshotPreview(json)` is the human-readable field-diff string the resolver already
  produces (per D-16, D-17, and plan 161-05 "snapshots support a human-readable
  changed-fields view; raw JSON is not the user-facing presentation"). The badge/sheet does
  NOT parse JSON; it shows whatever pre-formatted string the store returns. If the string
  exceeds 240 chars, show the first 240 chars + ellipsis and a small `TextButton("Show more")`
  that opens the full string in a `showDialog` `AlertDialog`.
- The `serverDeletedLocalEdited` row shows the entity identity and the local snapshot even
  though the item no longer exists in the cache (D-08 / D-17). No broken placeholders.

---

## Copywriting Contract

All copy lives in `lib/l10n/app_en.arb` (English source), `app_de.arb`, `app_ar.arb`.

| Element | Copy | ARB Key |
|---------|------|---------|
| Detail badge label | "Conflict resolved" | `conflictResolvedBadge` |
| Banner count (pluralized) | "1 unreviewed conflict" / "{count} unreviewed conflicts" | `unreviewedConflictsBanner` (with `arb_plural`/`placeholders` block) |
| Sheet title | "Conflict review" | `conflictReviewSheetTitle` |
| Sheet loading | (none — `CircularProgressIndicator`) | n/a |
| Sheet error | "Could not load conflicts. Pull to retry." | `conflictReviewSheetError` |
| Sheet empty heading | "No unreviewed conflicts" | `conflictReviewSheetEmptyTitle` |
| Sheet empty body | "Sync is up to date. You're all caught up." | `conflictReviewSheetEmptyBody` |
| Sheet row CTA | "Mark reviewed" | `conflictReviewMarkReviewed` |
| Sheet overflow footnote (pluralized) | "And {count} more — see Sync Diagnostics (coming in v8.x)" / "And 1 more — see Sync Diagnostics (coming in v8.x)" | `conflictReviewSheetOverflowFootnote` |
| Trace line — winner label | "Winner" | `conflictReviewWinnerLabel` |
| Trace line — local snapshot label | "Local" | `conflictReviewLocalLabel` |
| Trace line — server snapshot label | "Server" | `conflictReviewServerLabel` |
| Trace line — resolved snapshot label | "Resolved" | `conflictReviewResolvedLabel` |
| Trace line — outbox key label | "Outbox key" | `conflictReviewOutboxKeyLabel` |
| Conflict kind — `lwwServerNewer` | "Server was newer" | `conflictKindLwwServerNewer` |
| Conflict kind — `lwwLocalNewer` | "Local was newer" | `conflictKindLwwLocalNewer` |
| Conflict kind — `serverDeletedLocalEdited` | "Server deleted, local edited" | `conflictKindServerDeletedLocalEdited` |
| Conflict kind — `localDeletedServerEdited` | "Local deleted, server edited" | `conflictKindLocalDeletedServerEdited` |
| Conflict kind — `additiveMerge` | "Additive merge" | `conflictKindAdditiveMerge` |
| Snapshot "Show more" button | "Show more" | `conflictReviewShowMore` |
| Snapshot dialog title | "Conflict trace" | `conflictReviewSnapshotDialogTitle` |

**Copy rules (locked):**
- No emoji. No exclamation marks. The conflict is resolved, not an error.
- Use sentence case, never Title Case, for badge/banner/sheet titles (matches existing
  `itemsNoResultsTitle` / `itemsDetailNotFoundTitle` precedent).
- Pluralized strings use the project's standard `arb` placeholders format with a `{count}` token.
- `Mark reviewed` is a verb + noun in Title Case; "review" is the noun, "Mark reviewed" is
  the action verb phrase — same convention as the existing "Save as template" and
  "Mark as returned" actions.

---

## UI Considerations

> Populated inline by the UI author (Step 9.5 of the ui-phase workflow is folded into this
> document since the user explicitly directed the smart-researcher pattern inline).

Applicable state considerations resolved: 5 covered, 2 backstop, 0 unresolved.

| Category | Element(s) | Status | Resolution / Reason |
|----------|------------|--------|---------------------|
| empty | `ConflictReviewSheet` list body | ✅ covered | When `rows.isEmpty`, render the documented empty heading + body ("No unreviewed conflicts / Sync is up to date. You're all caught up.") with a success-color check icon. Same `EmptyStateView` shape used elsewhere, inlined because it is three lines. |
| empty | `ConflictResolvedBadge` | ✅ covered | When `unreviewedConflictCountForEntityProvider` resolves to 0, render `SizedBox.shrink()` — the slot collapses. Verified at widget test. |
| empty | `UnreviewedConflictBanner` | ✅ covered | When `unreviewedConflictCountProvider` resolves to 0, the parent `Consumer` returns `SizedBox.shrink()` — no whitespace, no layout shift. |
| loading | `ConflictReviewSheet` list body | ✅ covered | `CircularProgressIndicator()` centered, wrapped in the same `when` branch the project uses for `loading_view.dart`. Verified at widget test. |
| error | `ConflictReviewSheet` list body | ✅ covered | Renders the documented `conflictReviewSheetError` copy in `colors.danger`. No retry button — the parent banner can be dismissed/reopened to retry, matching the project's "pull to retry" pattern from elsewhere. |
| long-text | Snapshot preview lines in trace expansion | 🧪 backstop | `assert(_snapshotPreview(json).length <= 240 || json.startsWith('…'))` in the test ensures long snapshots truncate with ellipsis. Backstop rather than covered because the truncation policy is owned by the resolver (plan 161-04), not the UI — UI must tolerate both truncated and full strings. |
| overflow | `ConflictReviewSheet` list (>100 rows) | 🧪 backstop | The list caps at 100 rows with the documented overflow footnote (`conflictReviewSheetOverflowFootnote`). Test verifies `itemCount == min(rows.length, 100)` and the footnote appears when `rows.length > 100`. Threat T-161-11 in plan 161-05 — deferred to Phase 164 sync diagnostics for the long tail. |

Status vocabulary: ✅ covered → concrete truth. 🧪 backstop → flat `{ statement, verification: backstop }` lifted by plan-phase as `must_haves.truths` with `verification: backstop`.

---

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| Material Icons (existing) | `Icons.merge_type`, `Icons.chevron_right`, `Icons.check_circle_outline`, `Icons.close` | not required — existing project dependency |
| Material 3 widgets (existing) | `ListTile`, `ListView.separated`, `Divider`, `BottomSheet`, `TextButton`, `AlertDialog` | not required |
| Hoomi ThemeExtensions (existing) | `HoomiColors`, `HoomiSpacing`, `HoomiTypography` | not required |

No new packages. No new components beyond the four widgets declared in plan 161-05. No
new CSS / shadcn-style abstractions (Flutter project; the template's `shadcn_initialized`
flag is `false` and remains `false`).

---

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS — every conflict surface has an ARB key; pluralization follows existing `arb_plural` pattern; no emoji; no exclamation marks; copy is sentence case; "Mark reviewed" matches existing CTA convention.
- [x] Dimension 2 Visuals: PASS — `Icons.merge_type` is the unified semantic for "conflict resolved" (consistent across badge, banner, sheet header). No new icons introduced. No gradient/shadow/elevation additions.
- [x] Dimension 3 Color: PASS — single semantic palette (`colors.warning` for advisory surfaces, `colors.accent` reserved for the "Mark reviewed" CTA, `colors.success` for empty state). `warning` is the correct semantic for "attention / not blocking". Accent is not overused.
- [x] Dimension 4 Typography: PASS — all type roles come from `textTheme.*`; no raw `fontSize:` literals; no `TextStyle(...)` constructions outside the project's existing token vocabulary.
- [x] Dimension 5 Spacing: PASS — every padding/margin/gap is a `HoomiSpacing.*` token; corner radii are `HoomiSpacing.radiusXs` / `radiusMd` / `radiusXl` matching the existing `_showFilterSheet`/`_showBulkActionSheet` precedent.
- [x] Dimension 6 Registry Safety: PASS — zero new dependencies; zero new components beyond the four widgets plan 161-05 already declares; all references resolve to existing project files.

**Approval:** approved 2026-07-25

---

## Out of Scope (locked for v8.0)

These are explicitly deferred and MUST NOT be built in plan 161-05:

- App-wide sync-state indicator (Phase 164).
- Full sync diagnostics / history screen (Phase 164).
- Per-field interactive merge UI — explicitly rejected by D-13/14 and the rejection of CRDT/OT machinery in `REQUIREMENTS.md § CONFLICT`.
- Conflict UI for modules beyond items and the three required physical-counter paths (later rollout phases per D-14).
- Bulk-review action in the sheet (one-row-per-tap is enough at the 100-row cap; Phase 164 adds bulk).
- Search/filter inside the review sheet (not needed at ≤100 rows; revisit if Phase 164 raises the cap).
