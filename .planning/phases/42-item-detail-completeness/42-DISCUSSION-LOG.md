# Phase 42: Item Detail Completeness - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-20
**Phase:** 42-item-detail-completeness
**Mode:** Auto (autonomous — no interactive questions, Claude decided all areas)
**Areas discussed:** Move History tab, Subitems fetch strategy, QR card printing, Inline quantity placement, Duplicate dialog options, Create sub-item routing

---

## Move History Tab

| Option | Description | Selected |
|--------|-------------|----------|
| 6th tab (end) | Add after ConditionHistory, no tab order change | ✓ |
| Replace unused tab | Remove a rarely-used tab | |
| Separate screen | Navigate from Details tab instead of tab | |

**Claude's choice:** 6th tab after ConditionHistory — consistent with web layout, non-destructive.
**Notes:** Tab count changes from 5 to 6. Cursor-based pagination with "Load more" button — matches web behavior.

---

## Subitems Fetch Strategy

| Option | Description | Selected |
|--------|-------------|----------|
| fetchItems(parentId:) | Query items list API with parentId filter | ✓ |
| Children field in ItemDetail | Add children list to model (requires backend change) | |
| Separate endpoint | New /api/v1/items/{id}/children endpoint | |

**Claude's choice:** Use existing `fetchItems` API with `parentId` query param — backend already supports it. No model changes needed to `ItemDetail`.
**Notes:** Show up to 25 items; "View all" navigates to items list filtered by parentId.

---

## QR Card Print Mechanism

| Option | Description | Selected |
|--------|-------------|----------|
| `printing` + `pdf` packages | Native print dialog with PDF layout | ✓ |
| `share_plus` + QR image bytes | Share QR image instead of print | |
| No print (display only) | QR display without print — defer print to later | |

**Claude's choice:** `printing` + `pdf` packages — matches ITEM-08 requirement for "print action". Full print preview via OS print dialog.
**Notes:** Both packages added to pubspec.yaml.

---

## Inline Quantity Placement

| Option | Description | Selected |
|--------|-------------|----------|
| Information section (Details tab) | +/- buttons below info rows in Information HoomiCard | ✓ |
| AppBar subtitle | Show quantity in AppBar with inline +/- | |
| Separate "Quantity" card | Standalone card just for quantity control | |

**Claude's choice:** In Information section — consistent with where quantity is shown in existing detail view. Minimal, non-intrusive.

---

## Duplicate Dialog Missing Options

| Option | Description | Selected |
|--------|-------------|----------|
| Add all 3 missing fields | copyChildren + nameSuffix + quantityBehavior to dialog + model | ✓ |
| Add only copyChildren | Partial ITEM-10 completion | |
| Replace dialog entirely | Rewrite DuplicateItemDialog from scratch | |

**Claude's choice:** Add missing fields to existing dialog — least disruption, extends rather than replaces.
**Notes:** `ItemDuplicateRequest` model must be extended; build_runner required.

---

## Create Sub-Item Handler

| Option | Description | Selected |
|--------|-------------|----------|
| Verify + fix existing popup | Check if `case 'createSubItem':` exists, add if missing | ✓ |
| Add dedicated header button | IconButton in AppBar for create sub-item | |
| Both popup + button | Redundant but more discoverable | |

**Claude's choice:** Verify and fix existing popup switch-case — menu item already exists in UI.

---

## Claude's Discretion

- ARB key naming: follow existing snake_case pattern
- QR PDF layout: simple centered layout, no branding
- Insurance section `insured` guard: add if missing
- `warrantyExpires` and `lifetimeWarranty` display: add inline with existing sections
- Empty states: use `EmptyStateView` widget for move history and subitems

## Deferred Ideas

- Animated QR/barcode scanner entry point from item detail — future phase
- RTL layout for new screens — out of scope per PROJECT.md
- Sub-item list pagination in Details tab — navigate to items list for full view
- Inline custom field editing — edit form is the intended flow
