# Phase 11: Item Detail — Tabs, Lending, Activity, Condition History - Context

**Gathered:** 2026-05-14
**Status:** Ready for planning

<domain>
## Phase Boundary

Add tabbed navigation to the existing item detail screen and implement four new feature tabs: Lending management (full CRUD), Activity log (paginated, filterable), Condition history (color-coded timeline), and Maintenance (full CRUD, replacing the existing read-only timeline). Scope is the item detail screen and its associated data layer — no global screens, no new routes outside the item detail.

**In scope:**
- Restructure `ItemDetailScreen` into a `DefaultTabController` with 5 tabs: Details, Maintenance, Lending, Activity, Condition History
- New models: `LendingRecord`, `LendingRecordCreate`, `ActivityLogEntry`, `ConditionEntry`
- New repository methods for all tab endpoints
- Lending tab: lend dialog (bottom sheet), lending history list, mark-returned, delete
- Maintenance tab: full CRUD via bottom sheet form (replaces read-only `ItemMaintenanceTimeline`)
- Activity tab: paginated event log with load-more and filter chips (including Moves filter)
- Condition history tab: color-coded timeline (green=new, blue=good, yellow=fair, red=poor)
- Localization for all new copy (English + Arabic)

**Out of scope:**
- Global maintenance screen (`GET /maintenance`) — that is Phase 16
- Moves as a separate tab — Moves is a filter chip within the Activity tab
- Item detail actions: duplicate, save-as-template, create sub-item (Phase 12)
- Sold details / insurance dates / purchase date UI (Phase 12/13)
- Attachment categorization / primary photo (Phase 12)
- Any new routes outside item detail

</domain>

<decisions>
## Implementation Decisions

### Tab Structure and Layout
- **D-01:** Full-wrap tabs — `DefaultTabController` wraps the entire `Scaffold` body. The current scrollable column content (photo gallery, header, sections, QR button) moves into the Details tab. The existing `LayoutBuilder`-based responsive structure is replaced by this tab wrapping.
- **D-02:** 5 tabs in order: Details, Maintenance, Lending, Activity, Condition History.
- **D-03:** Horizontal `TabBar` on all screen sizes — compact and expanded (tablet/desktop) both use the same top horizontal tab bar. No side navigation or `NavigationRail` for expanded breakpoints.
- **D-04:** Tab state resets to Details on every navigation. No tab index persistence. `DefaultTabController` with no external state storage.
- **D-05:** Non-Details tabs load lazily — each tab triggers its own API call only when the user first taps it. Use `AutomaticKeepAliveClientMixin` on tab widgets to preserve loaded data within the session. No prefetching on screen open.

### Maintenance Tab
- **D-06:** Phase 11 delivers full CRUD on the Maintenance tab: create, edit, delete, and complete. The existing read-only `ItemMaintenanceTimeline` widget is retired (replaced by the new tab). Phase 16's scope is reduced to the global `/maintenance` screen only.
- **D-07:** Maintenance create/edit presented as a bottom sheet form. Fields: name (required), scheduled date, cost, notes, completed toggle.
- **D-08:** Maintenance actions per entry: mark-complete action button (or swipe) + delete with confirmation. Edit accessible via tap on the entry row or an action menu.

### Lending Tab
- **D-09:** Lend-item form presented as a bottom sheet. Required fields: borrower name, lend date. Optional: expected return date, notes.
- **D-10:** After any lending mutation (create, mark-returned, delete), reload the lending list from the API (no optimistic updates).
- **D-11:** Mark-returned interaction: swipe-to-return or an action button on the active lending row. After PATCH `/lending/{id}/return`, the record transitions to returned state with a status chip change (stays in the list, no removal).

### Activity Tab and Moves
- **D-12:** No separate Moves tab. Moves are surfaced via a filter chip in the Activity tab (same `GET /items/{id}/activity` endpoint with event type filter). Activity tab ships with filter chips: All, Moves, Field changes, and any other relevant event types from the `activitylog.EventType` enum.
- **D-13:** Activity tab uses load-more pagination (explicit button at the bottom). Not infinite scroll. Each page appended to the existing list.

### Claude's Discretion
- Condition history tab layout and color-code implementation (green=new, blue=good, yellow=fair, red=poor timeline) — standard approach left to the implementer.
- `AutomaticKeepAliveClientMixin` setup and tab widget class structure left to the implementer.
- Whether each tab uses its own Riverpod provider family or shares state with the existing `itemDetailControllerProvider` — implementer decides based on complexity.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Roadmap and Requirements
- `.planning/ROADMAP.md` §Phase 11 — Goals, cross-cutting constraints, and dependency on Phase 7
- `.planning/REQUIREMENTS.md` — Check for any PARITY or ITEM requirements relevant to lending/activity

### Prior Phase Context
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md` — Phase 7 decisions D-01 to D-19: adaptive layout, maintenance timeline prominence, lend deferral (D-03, D-14)
- `.planning/phases/09-payments-and-subscriptions/09-CONTEXT.md` — Bottom sheet dialog pattern reference

### Current Code to Modify
- `lib/features/items/ui/item_detail_screen.dart` — 252-line screen to restructure with TabBar
- `lib/features/items/ui/widgets/item_maintenance_timeline.dart` — Read-only widget being replaced
- `lib/features/items/models/item_models.dart` — Add new model classes (freezed)
- `lib/features/items/data/items_repository.dart` — Add lending/activity/condition/maintenance endpoints
- `lib/features/items/data/item_detail_controller.dart` — Extend or create tab-specific controllers

### Backend API (confirmed via OpenAPI spec)
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/openapi-3.yaml` — Full spec; relevant paths:
  - `GET/POST /v1/items/{id}/lending`
  - `GET /v1/items/{id}/activity`
  - `GET /v1/items/{id}/maintenance`, `POST /v1/items/{id}/maintenance`
  - `PATCH /v1/lending/{id}/return`, `DELETE /v1/lending/{id}`
  - `PUT /v1/maintenance/{id}`, `DELETE /v1/maintenance/{id}`
  - `activitylog.EventType` enum — check for available filter values

### Feature Parity Reference
- `/home/kinan/.claude/plans/i-want-the-app-smooth-boot.md` §Phase 11 — Original feature parity spec with API endpoint list and model names

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/widgets/hoomi_card.dart` — `HoomiCard` widget used by `ItemMaintenanceTimeline`; reuse for tab content sections
- `lib/core/widgets/empty_state_view.dart` — `EmptyStateView` for empty tab states (already used in maintenance timeline)
- `lib/core/widgets/error_view.dart` — for tab-level error states
- `lib/core/widgets/loading_view.dart` — for tab-level loading states
- `lib/features/items/ui/widgets/item_maintenance_timeline.dart` — read-only display logic to port into the new Maintenance tab (then retire the widget)
- `lib/features/items/ui/widgets/item_delete_dialog.dart` — bottom sheet pattern reference for lending and maintenance forms

### Established Patterns
- `ConsumerStatefulWidget` or `ConsumerWidget` + `ref.watch` / `ref.read` — standard for all feature screens; tabs may need `ConsumerStatefulWidget` for `TabController` if not using `DefaultTabController`
- `freezed` + `json_serializable` for all new models (see `item_models.dart` for existing pattern)
- Family providers keyed by `itemId` (e.g., `itemDetailControllerProvider(itemId)`) — follow same pattern for new tab providers
- ARB localization: add all new strings to `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`
- Bottom sheet via `showModalBottomSheet` — established in `item_delete_dialog.dart`

### Integration Points
- `lib/features/items/data/item_detail_controller.dart` — current controller loads item detail + maintenance; may extend or create sibling controllers per tab
- `lib/core/routing/app_router.dart` — no new routes needed; item detail `/items/:id` route unchanged
- `lib/l10n/app_en.arb` + `lib/l10n/app_ar.arb` — add tab labels and all new user-facing strings

</code_context>

<specifics>
## Specific Ideas

- Condition history color coding (confirmed from feature parity plan): green=new, blue=good, yellow=fair, red=poor — use `condition` string field from the `ConditionEntry` model to drive color
- Lending history should show both active and returned records in the same list, with a status chip distinguishing them (returned records are grayed out / "Returned" label)
- Activity tab filter chips should cover the `activitylog.EventType` enum values; check the OpenAPI spec at `openapi-3.yaml` line ~3863 for the full enum list before hardcoding chip labels

</specifics>

<deferred>
## Deferred Ideas

- **Side navigation on expanded screens** — user chose horizontal tabs on all sizes; side-nav is a future enhancement if needed
- **Persistent tab selection** — user chose reset-to-Details; tab memory could be added later if users request it
- **Eager tab data prefetching** — deferred in favor of lazy loading; can switch to eager if UX feedback shows tab switches feel slow
- **Moves as a separate tab** — deferred; Moves is a filter chip within Activity in Phase 11. Can be promoted to its own tab in a later polish phase if needed
- **Global maintenance screen** — moved entirely to Phase 16 (this decision resolves the overlap between Phase 11 and Phase 16 in the feature parity plan)

</deferred>

---

*Phase: 11-item-detail-tabs*
*Context gathered: 2026-05-14*
