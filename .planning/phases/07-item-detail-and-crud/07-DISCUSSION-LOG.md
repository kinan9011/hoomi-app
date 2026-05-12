# Phase 7: Item Detail and CRUD - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-12T20:15:19+02:00
**Phase:** 7-Item Detail and CRUD
**Areas discussed:** Detail Screen Shape, Create/Edit Form Flow, Photos and Attachments, Actions and Navigation

---

## Detail Screen Shape

| Question | Options | User's choice |
|----------|---------|---------------|
| How should the item detail screen open visually? | Hero photo; Compact header; Adaptive | Adaptive |
| Which detail sections should be expanded by default? | Core expanded, advanced collapsed; Everything visible; Usage-first | Core expanded, advanced collapsed |
| How should maintenance history appear on the item detail screen in Phase 7? | Collapsed read-only section; Compact preview; Full timeline | Full timeline |
| What should happen when an item has no photos? | Designed placeholder; Collapse media area; Thumbnail grid only | Designed placeholder |

**Notes:** The user corrected a mismatched answer and explicitly locked "core expanded, advanced collapsed."

---

## Create/Edit Form Flow

| Question | Options | User's choice |
|----------|---------|---------------|
| How should the create/edit item form be structured? | Single scrollable form; Step-by-step flow; Adaptive form | Single scrollable form |
| Which fields should be required before saving a new item? | Name only; Name + location; Name + location + quantity/value | Name + location + quantity/value |
| How should advanced fields be grouped in the form? | Collapsed groups; Inline sections; Progressive reveal | Collapsed groups |
| How should create/edit handle photos and attachments inside the form? | Inline media sections; Separate media sheet; Hybrid | Hybrid |

**Notes:** Hybrid means primary photo/gallery preview inline and attachment management in a focused sheet.

---

## Photos and Attachments

| Question | Options | User's choice |
|----------|---------|---------------|
| When creating a new item, when should uploaded photos/attachments be sent to the backend? | After item save; Immediately while editing; Stage locally only | After item save |
| How should photos relate to attachments? | Photos are typed attachments; Separate model/UI only; Attachment list only | Photos are typed attachments |
| How should the primary photo work? | First photo default; Manual only; Most recent default | First photo default |
| What should users be able to do with non-photo attachments in Phase 7? | Upload, preview/download, delete; Upload and delete only; Display existing only | Upload, preview/download, delete |

**Notes:** Photos use backend attachment type `photo` while appearing as a gallery in the app UI.

---

## Actions and Navigation

| Question | Options | User's choice |
|----------|---------|---------------|
| Which item detail actions should be fully functional in Phase 7? | Edit, delete, share, media actions; Edit, delete, duplicate, share, QR; Everything visible in the design | Edit, delete, share, media actions |
| What should delete do? | Confirm then return to list; Confirm then back; Soft archive first | Confirm then return to list |
| How should item detail be opened from existing surfaces? | Shared `/items/:id` route; Nested route under list only; Modal/detail sheet on large screens | Shared `/items/:id` route |
| After create or edit succeeds, where should the user land? | Open item detail; Return to list; Stay in form | Open item detail |

**Notes:** Duplicate, QR, move, and lend are deferred/disabled affordances rather than functional Phase 7 scope.

---

## the agent's Discretion

None. The user selected explicit options for all areas.

## Deferred Ideas

- Duplicate item behavior.
- QR generation/label behavior.
- Move and lending workflows.
- Scanner-driven item add/find flows.
