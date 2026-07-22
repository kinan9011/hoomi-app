# Phase 152: External Catalog Browse/Import + QR Scanner (D) - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-07-21
**Phase:** 152-External Catalog Browse/Import + QR Scanner (D)
**Mode:** yolo (`--auto` equivalent)
**Areas discussed:** Catalog browsing and pagination, catalog entry points and import flow, import errors and catalog setting, QR scanning and deep links

---

## Catalog browsing and pagination

| Option | Description | Selected |
|--------|-------------|----------|
| Dedicated StateNotifier with explicit pages | Route-scoped state, query reset, total/page metadata, pull-to-refresh, stale-request protection | ✓ |
| Widget-local FutureBuilder state | Fewer files but duplicates list lifecycle/error logic and is hard to test | |
| Infinite scrolling list | Smooth browsing but conflicts with explicit page controls and Phase 155 cross-page selection needs | |

**Auto-selected:** Dedicated StateNotifier with explicit pages.
**Notes:** Reuses printing controller conventions. Fixed page size 20; debounce search; preserve current page on refresh unless invalid.

---

## Catalog entry points and import flow

| Option | Description | Selected |
|--------|-------------|----------|
| Dedicated screen plus import sheet | `/3d-printing/catalog`, reachable from Materials/form, row opens focused review sheet | ✓ |
| Catalog embedded in material form | Fewer routes but makes existing 775-line dialog larger and blocks later bulk workflow | |
| Full-screen import wizard | Clear steps but unnecessary for one optional-override request | |

**Auto-selected:** Dedicated screen plus import sheet.
**Notes:** Existing app route prefix wins over roadmap shorthand. Create form closes before route push. Existing material edit dialog remains the post-import detail/edit surface; no speculative filament-detail screen.

---

## Import errors and catalog setting

| Option | Description | Selected |
|--------|-------------|----------|
| Dirty-field request plus inline recovery | Omit unchanged overrides; retain values on 422; show settings/refresh recovery on 404 | ✓ |
| Always submit every prefilled value | Simpler state but can replace full catalog colors and future catalog metadata | |
| Snackbar-only errors | Minimal UI but loses field context and actionable stale-entry recovery | |

**Auto-selected:** Dirty-field request plus inline recovery.
**Notes:** `externalCatalogEnabled` defaults false and controls backend synchronization only. Browse/import remains available when false. Immediate sync endpoint is Phase 155, so Phase 152 does not invent one.

---

## QR scanning and deep links

| Option | Description | Selected |
|--------|-------------|----------|
| Dedicated scanner with shared parser/widgets | Printing-specific behavior, existing camera lifecycle, one parser shared with AppLinks | ✓ |
| Extend generic item scanner result union | Fewer screens but couples inventory lookup/add behavior to printing routes | |
| Build a second independent camera stack | Isolated but duplicates permission, lifecycle, torch, and desktop logic | |

**Auto-selected:** Dedicated scanner with shared parser/widgets.
**Notes:** Fullscreen `/scan/printing` avoids `/3d-printing/:id` collision. Parser accepts exact UUID-bearing custom and HTTP forms, then navigates locally without fetching scanned hosts.

---

## Claude's Discretion

- Exact controller/provider names and pagination DTO shape.
- Existing debounce duration and cancellation mechanism.
- Responsive sheet breakpoint and row-card styling.
- Placement of printing scanner entry in generic scanner fallback/menu.

## Deferred Ideas

- Phase 155: immediate sync, JSON URL preview, multi-select, bulk import, result dialog.
- Phase 154: durable WS refetching and QR rendering modes.
- Later: refresh imported filament from catalog; browser/universal-link behavior beyond custom app scheme.
