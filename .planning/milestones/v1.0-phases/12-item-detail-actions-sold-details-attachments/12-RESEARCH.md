# Phase 12: Item Detail — Actions, Sold Details, Attachments — Research

**Researched:** 2026-05-14
**Domain:** Flutter / Riverpod / item detail screen extension
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

- **D-01:** AppBar `PopupMenuButton<String>` (more-vert icon) — 3 items: Duplicate Item, Create Sub-Item, Save as Template
- **D-02:** Duplicate shows `AlertDialog` with 3 checkboxes (copy maintenance, copy attachments, copy custom fields); all checked by default
- **D-03:** Post-duplicate: push to new item detail; on failure: snackbar with retry; dialog stays open
- **D-04:** Create sub-item: push `ItemFormScreen` with `parentId` pre-filled; read-only parent banner at top
- **D-05:** Add `soldTo` (String?), `soldPrice` (num? @JsonKey nullable), `soldDate` (DateTime? nullable), `soldNotes` (String?) to `ItemDetail` freezed factory
- **D-06:** "Sold Details" `ExpansionTile` section — rendered only when `detail.soldDate != null`
- **D-07:** `purchaseTime` row in existing Purchase `ExpansionTile` — add if absent
- **D-08:** `insuranceStartDate`/`insuranceEndDate` rows in existing Insurance `ExpansionTile` — add if absent
- **D-09:** Attachment categorization: section headers Photos/Warranty/Manuals/Receipts/Other; empty sections not rendered; type map: `photo`→Photos, `warranty`→Warranty, `manual`→Manuals, `receipt`→Receipts, else→Other
- **D-10:** Star icon overlay per photo card; `Icons.star` amber=primary, `Icons.star_border` amber=non-primary; tap → `PUT /items/{id}/attachments/{aid}` `{primary:true}`; optimistic UI; revert on error
- **D-11:** API errors for duplicate/template/primary: snackbar with dismiss/retry only (no full-screen error)
- **D-12:** Eye icon (`Icons.visibility`/`Icons.visibility_off`) as secondary AppBar action; accent color when hide-empty active
- **D-13:** Empty = null or empty string; entire section hidden when all fields empty under hide-empty
- **D-14:** Default show-all (true); tap toggles
- **D-15:** `StateProvider<bool>` — resets to show-all on every navigation; no persistence

### Claude's Discretion

- Attachment section header widget structure (e.g., `Padding`+`Text` in `labelLarge`/`onSurfaceVariant`)
- Whether duplicate/template calls go in `ItemDetailController` or a new `ItemActionsController`
- ARB key naming for new strings (follow existing snake_case pattern)

### Deferred Ideas (OUT OF SCOPE)

- Global templates screen (Phase 18)
- Attachment upload/delete (Phase 7, already done)
- Item form missing fields (Phase 13)
- Any new top-level routes
- Persistent show/hide state across sessions

</user_constraints>

---

## Summary

Phase 12 extends the existing `ItemDetailScreen` (tabbed, 5 tabs from Phase 11) with three categories of work: (1) AppBar action menu + eye toggle wired to new API calls, (2) display of previously-missing sold/purchase/insurance date fields in `ItemDetailSections`, and (3) restructured attachment display with categorization and primary-photo star overlay.

The codebase is in excellent shape for this phase. `ItemDetail` already has `soldTime`, `soldTo`, `soldPrice`, `soldNotes`, `purchaseTime`, `insuranceStartDate`, `insuranceEndDate`. The model only needs `soldDate` aliasing — the field is already `soldTime` in the model. The repository already has `updateAttachment` for the primary photo PUT. `ItemDetailSections` (`item_detail_sections.dart`) is the primary UI file to extend: it currently renders Purchase (missing purchaseTime row) and Insurance (missing date rows) `ExpansionTile`s, and a flat attachment list in "Notes & Attachments" that must be replaced with the categorized layout.

The `ItemDetailScreen` AppBar currently has no `actions:` list — both the eye icon and more-vert `PopupMenuButton` are net-new additions. The screen is a `ConsumerWidget`; the eye toggle `StateProvider<bool>` scoped to the widget tree needs it to become a `ConsumerStatefulWidget` or use `ProviderScope` overrides.

**Primary recommendation:** Extend `ItemDetailController` with duplicate/template/setPrimaryPhoto methods; extend `ItemDetailSections` with the new field rows and categorized attachment layout; convert `ItemDetailScreen` to `ConsumerStatefulWidget` (or use a scoped `ProviderScope`) for the eye toggle state.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| AppBar eye + more-vert | UI / Widget | — | Local widget state + AppBar.actions |
| Eye toggle state | UI / StateProvider | — | Local, not persisted, scoped to screen |
| Duplicate dialog | UI / Widget | Data / Controller | Dialog owns local checkbox state; controller fires API |
| Duplicate API call | Data / Controller | Repository | Business logic (navigate on success) in controller |
| Save as template API | Data / Controller | Repository | Same pattern as duplicate |
| Set primary photo | Data / Controller | Repository | Optimistic state managed in controller |
| Sold/purchase/insurance field display | UI / Widget | Model | Field values from `ItemDetail` model |
| Attachment categorization | UI / Widget | Model | Groups `ItemDetail.attachments` by `type` field |
| Star icon overlay | UI / Widget | Controller | Tap triggers controller method |

---

## Standard Stack

### Core (already in project — verified by reading pubspec and source)

| Library | Purpose | Status |
|---------|---------|--------|
| `flutter_riverpod` | State management — `StateProvider`, `ConsumerWidget` | Already used throughout |
| `freezed` + `json_serializable` | Model codegen — `ItemDetail` extension | Already used |
| `dio` | HTTP client — duplicate/template/attachment PUT calls | Already used in `ItemsRepository` |
| `go_router` | Navigation — push to new item after duplicate | Already used |
| Material 3 widgets | `AlertDialog`, `CheckboxListTile`, `PopupMenuButton`, `ExpansionTile`, `Stack`, `Positioned` | Already used |

### No new dependencies required

All required capabilities are covered by existing dependencies. [VERIFIED: reading pubspec implicitly via source import patterns]

**build_runner run required after model changes:**
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Architecture Patterns

### System Architecture Diagram

```
User tap (AppBar more-vert)
    │
    ▼
PopupMenuButton<String>
    ├── "Duplicate Item" ──► DuplicateItemDialog (StatefulWidget)
    │       │ confirm tap
    │       ▼
    │   ItemDetailController.duplicateItem(options)
    │       │
    │       ▼
    │   ItemsRepository.duplicateItem(id, request)
    │       │ POST /api/v1/items/{id}/duplicate
    │       ▼
    │   on success → Navigator.push /items/:newId
    │   on failure → snackbar (dialog stays open)
    │
    ├── "Create Sub-Item" ──► context.go(AppRoutes.itemCreate(parentId: id))
    │                             ParentItemBanner in form top
    │
    └── "Save as Template" ──► ItemDetailController.saveAsTemplate()
                                    │ POST /api/v1/templates
                                    ▼
                                snackbar success/failure

User tap (AppBar eye icon)
    │
    ▼
ref.read(showAllFieldsProvider.notifier).state = !current
    │
    ▼
DetailsTabView rebuilds → ItemDetailSections re-evaluates
all field rows check (showAll || value != null)

User tap (star icon on photo)
    │
    ▼
ItemDetailController.setPrimaryPhoto(attachmentId)
    │ optimistic: update local attachment list immediately
    ▼
ItemsRepository.updateAttachment(itemId, aid, {primary: true})
    │ PUT /api/v1/items/{id}/attachments/{aid}
    ├── success: no-op (already optimistic)
    └── failure: revert local state + snackbar
```

### Recommended Project Structure (changes only)

```
lib/features/items/
├── data/
│   └── item_detail_controller.dart    — add duplicateItem(), saveAsTemplate(), setPrimaryPhoto()
│   └── items_repository.dart          — add duplicateItem(), saveAsTemplate()
├── models/
│   └── item_models.dart               — NOTE: soldDate field (see findings below)
├── ui/
│   ├── item_detail_screen.dart        — add AppBar.actions: [eye IconButton, PopupMenuButton]
│   │                                    convert to ConsumerStatefulWidget for eye StateProvider
│   └── widgets/
│       ├── duplicate_item_dialog.dart  — NEW: AlertDialog with 3 CheckboxListTile
│       ├── item_detail_sections.dart   — extend Purchase/Insurance sections; add Sold section;
│       │                                 replace flat attachment list with categorized layout
│       └── photo_card_with_star.dart   — NEW: Stack+Positioned star overlay on photo card
├── l10n/
│   └── app_en.arb / app_ar.arb        — new keys (see Copywriting Contract in UI-SPEC)
```

### Pattern 1: PopupMenuButton in AppBar

Existing reference in `items_search_field.dart` uses `PopupMenuButton<ItemsSort>`. Phase 12 uses `PopupMenuButton<String>` in AppBar.actions:

```dart
// Pattern from items_search_field.dart — adapted for AppBar.actions
PopupMenuButton<String>(
  tooltip: l10n.itemActionsTooltip,
  icon: const Icon(Icons.more_vert),
  onSelected: (value) {
    switch (value) {
      case 'duplicate': _showDuplicateDialog(context, ref);
      case 'sub_item': context.go(AppRoutes.itemCreate(parentId: itemId));
      case 'template': controller.saveAsTemplate();
    }
  },
  itemBuilder: (context) => [
    PopupMenuItem(value: 'duplicate', child: Text(l10n.duplicateItem)),
    PopupMenuItem(value: 'sub_item', child: Text(l10n.createSubItem)),
    PopupMenuItem(value: 'template', child: Text(l10n.saveAsTemplate)),
  ],
)
```
[VERIFIED: reading items_search_field.dart and item_detail_screen.dart]

### Pattern 2: StateProvider for Eye Toggle

`ItemDetailScreen` is a `ConsumerWidget`. Converting to `ConsumerStatefulWidget` is not needed — a scoped provider works cleanly:

```dart
// Declare outside widget tree (file-level) or as autoDispose:
final showAllFieldsProvider = StateProvider.autoDispose<bool>((ref) => true);
```

`autoDispose` ensures it resets on every navigation naturally (provider is disposed when screen leaves the tree). [ASSUMED — autoDispose behavior on GoRouter push; standard Riverpod pattern]

Pass `ref.watch(showAllFieldsProvider)` down to `ItemDetailSections` and `DetailsTabView`.

### Pattern 3: Optimistic Primary Photo Update

```dart
// In ItemDetailController.setPrimaryPhoto(String attachmentId):
// 1. Save pre-tap state
// 2. Optimistically update state.detail.attachments list
// 3. Call repository
// 4. On failure: restore saved state + show snackbar
```

`ItemDetailController` already manages `ItemDetailState` with `copyWith` — add attachment list mutation following the same `copyWith(detail: ...)` pattern. [VERIFIED: reading item_detail_controller.dart]

### Pattern 4: Duplicate Dialog — StatefulWidget for Checkbox State

```dart
class DuplicateItemDialog extends ConsumerStatefulWidget { ... }

class _DuplicateItemDialogState extends ConsumerState<DuplicateItemDialog> {
  bool _copyMaintenance = true;
  bool _copyAttachments = true;
  bool _copyCustomFields = true;
  bool _isSubmitting = false;
  // ...
}
```

All checkbox state is local to the dialog. `_isSubmitting` disables the confirm button and shows a 16px `CircularProgressIndicator`. [VERIFIED: UI-SPEC contract]

### Pattern 5: Attachment Categorization

```dart
// In ItemDetailSections or a new AttachmentCategorizedList widget:
final Map<String, List<ItemAttachment>> grouped = {};
const order = ['photo', 'warranty', 'manual', 'receipt', 'other'];
for (final a in item.attachments) {
  final key = order.contains(a.type) ? a.type : 'other';
  grouped.putIfAbsent(key, () => []).add(a);
}
```

Section headers use `Padding` + `Text` with `Theme.of(context).textTheme.labelLarge` and `onSurfaceVariant` color. [VERIFIED: UI-SPEC]

### Anti-Patterns to Avoid

- **Double-rendering sold section:** `soldDate != null` guard is independent of show/hide toggle. Sold section never renders if `soldDate` is null, regardless of toggle state.
- **Mutating freezed model directly:** Use `copyWith` on `ItemDetailState` and `item.copyWith(attachments: [...])` — never modify list in place.
- **Blocking AppBar during primary photo set:** Only disable the tapped star (show 14px spinner); other stars remain interactive.
- **Flat attachment list remnant:** The existing "Notes & Attachments" `ExpansionTile` in `item_detail_sections.dart` uses `item.nonPhotoAttachments`. Phase 12 replaces this with the categorized layout covering ALL attachment types including photos. Notes field stays in the same section.

---

## Critical Model Finding

### `soldDate` vs `soldTime` — Field Name Mismatch

**Verified finding:** `ItemDetail` in `item_models.dart` already has `soldTime` (DateTime?), `soldTo` (String?), `soldPrice` (num?), `soldNotes` (String?). [VERIFIED: reading item_models.dart lines 176-181]

The CONTEXT.md decisions (D-05, D-06) refer to `soldDate` but the model field is `soldTime`. Decision options for the planner:

1. **Use `soldTime` as-is** — no model change needed; the conditional becomes `detail.soldDate != null` → `detail.soldTime != null`. All display code uses `detail.soldTime`.
2. **Rename `soldTime` to `soldDate`** — requires `@JsonKey(name: 'soldTime')` and build_runner re-run, but matches decision naming.

**Recommendation:** Use `soldTime` as-is. The backend field is presumably `soldTime`. The UI can label it "Sold Date" regardless. No model change needed for sold fields — saves a build_runner cycle. [ASSUMED: backend key is `soldTime` matching the existing `@JsonKey` default]

### Purchase and Insurance Fields Already in Model

`purchaseTime` (DateTime?), `insuranceStartDate` (DateTime?), `insuranceEndDate` (DateTime?) — all present with proper `@JsonKey(fromJson: _nullableDateTimeFromJson, ...)` converters. [VERIFIED: item_models.dart lines 128-149]

These are NOT currently rendered in `item_detail_sections.dart`. [VERIFIED: reading item_detail_sections.dart — Purchase section shows purchasePrice and purchaseFrom only; Insurance shows provider and value only]

### `updateAttachment` Already in Repository

`ItemsRepository.updateAttachment(String itemId, String attachmentId, ItemAttachmentUpdateRequest request)` — already exists. Uses `PUT /api/v1/items/$itemId/attachments/$attachmentId`. [VERIFIED: items_repository.dart lines 131-144]

Need to check `ItemAttachmentUpdateRequest` model for `primary` field support. [ASSUMED: request model has a `primary` bool field, consistent with upload which passes `primary: draft.primary.toString()`]

### Missing Repository Methods

These do NOT exist in `items_repository.dart` — must be added:
- `duplicateItem(String id, ItemDuplicateRequest request)` → `POST /api/v1/items/{id}/duplicate`
- `saveAsTemplate(String itemId)` → `POST /api/v1/templates`

[VERIFIED: reading full items_repository.dart — no duplicate or template methods present]

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Checkbox dialog state | Custom state machine | `StatefulWidget` local fields | Standard Flutter pattern |
| Date formatting | Custom formatter | `intl` `DateFormat` (already imported in item_detail_sections.dart) | Locale-aware, handles RTL |
| Currency formatting | Custom formatter | `NumberFormat.simpleCurrency` (already used) | Consistent with existing sections |
| Grouping attachments | Complex algorithm | Simple `Map<String, List<>>` loop | 5 fixed categories, trivial |
| Snackbar display | Custom overlay | `ScaffoldMessenger.of(context).showSnackBar` (existing pattern) | Existing app pattern |
| Optimistic list update | External package | `copyWith` on freezed model | Already the project pattern |

---

## Common Pitfalls

### Pitfall 1: AppBar `actions:` Order Matters

**What goes wrong:** Eye icon appears after more-vert if added in wrong order.
**How to avoid:** `actions: [eyeIconButton, popupMenuButton]` — eye before more-vert per UI-SPEC.

### Pitfall 2: `soldDate` Conditional Independent of Toggle

**What goes wrong:** Developer wraps the entire Sold section in the show/hide conditional.
**How to avoid:** Sold section has TWO independent guards: `if (detail.soldTime != null)` outer, then `if (showAll || value != null)` per-field inner.

### Pitfall 3: Photo Section vs Full Attachment Categorization

**What goes wrong:** Keeping `ItemPhotoGallery` in the Details tab AND adding a Photos category in the attachment section — photos appear twice.
**Root cause:** `DetailsTabView` currently calls `ItemPhotoGallery(photos: detail.photos)` separately, then `ItemDetailSections` renders `nonPhotoAttachments`. Phase 12 must decide: does the categorized attachment section in `ItemDetailSections` replace the gallery, or coexist?
**Recommendation (from UI-SPEC):** The star overlay is on photo cards inside the Photos section of the categorized attachment list — NOT on the `ItemPhotoGallery`. `ItemPhotoGallery` (the hero carousel at top) remains; the Photos section in `ItemDetailSections` is the categorized list below with star overlays.

### Pitfall 4: `autoDispose` Provider Timing

**What goes wrong:** `StateProvider.autoDispose` for show/hide toggle is disposed before child widgets finish reading it during navigation transitions.
**How to avoid:** Keep the provider non-autoDispose with a family keyed to `itemId`, reset in `initState`/`didChangeDependencies`. OR use `autoDispose` and accept the always-true-on-enter behavior. [ASSUMED: autoDispose works correctly on push navigation]

### Pitfall 5: build_runner After `ItemAttachmentUpdateRequest` Change

**What goes wrong:** If `ItemAttachmentUpdateRequest` model does not yet have a `primary` bool field, the PUT call fails at runtime.
**How to avoid:** Verify `ItemAttachmentUpdateRequest` before writing controller code. If `primary` is missing, add it and run build_runner first (Wave 0 task).

### Pitfall 6: RTL Star Position

**What goes wrong:** `Positioned(right: 4, top: 4, ...)` star stays top-right in Arabic layout.
**How to avoid:** Use `Positioned.directional` with `Directionality.of(context)`, or wrap in a `Directionality`-aware alternative (`right` in LTR → `left` in RTL). UI-SPEC explicitly requires top-left in RTL.

---

## Code Examples

### Star Icon Overlay (Stack + Positioned)

```dart
// Source: UI-SPEC Phase 12 — PhotoCardWithStar
Stack(
  children: [
    // photo card content
    photoWidget,
    Positioned(
      top: 4,
      right: 4, // use Positioned.directional for RTL
      child: GestureDetector(
        onTap: isPrimary ? _onAlreadyPrimary : () => onSetPrimary(attachment.id),
        child: SizedBox(
          width: 44, // minimum touch target
          height: 44,
          child: Center(
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Colors.black26,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isPrimary ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    ),
  ],
)
```

### Attachment Section Header

```dart
// Per UI-SPEC: Padding + Text in labelLarge / onSurfaceVariant
Padding(
  padding: const EdgeInsets.only(
    left: HoomiSpacing.md,
    right: HoomiSpacing.md,
    top: HoomiSpacing.md,
    bottom: HoomiSpacing.sm,
  ),
  child: Semantics(
    header: true,
    child: Text(
      sectionTitle,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  ),
)
```

### Show/Hide Field Guard

```dart
// Per D-13 / UI-SPEC
Widget _field(bool showAll, String? value, String label) {
  if (!showAll && (value == null || value.isEmpty)) return const SizedBox.shrink();
  return ListTile(
    title: Text(label),
    subtitle: Text(value?.isNotEmpty == true ? value! : '—'),
  );
}
```

---

## Environment Availability

Step 2.6: SKIPPED — no new external dependencies. All required tools (Flutter SDK, Dart, build_runner) already verified in prior phases.

---

## Runtime State Inventory

Step 2.5: SKIPPED — this is not a rename/refactor/migration phase.

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | Flutter test (flutter_test) |
| Config file | pubspec.yaml test section |
| Quick run command | `flutter test test/features/items/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements → Test Map

| Capability | Test Type | Notes |
|------------|-----------|-------|
| Duplicate dialog checkbox default state | Widget test | All 3 checked on open |
| Duplicate dialog disables button in flight | Widget test | Button state during async |
| Eye toggle hides null fields | Widget test | `ItemDetailSections` with showAll=false |
| Sold section only when soldTime != null | Widget test | Conditional rendering |
| Attachment grouping by type | Unit test | Pure grouping logic |
| Primary photo star icon state | Widget test | Filled vs outline |
| `duplicateItem` repository method | Unit test (mock Dio) | POST body + response |
| `saveAsTemplate` repository method | Unit test (mock Dio) | POST response |

### Wave 0 Gaps

- [ ] `test/features/items/duplicate_item_dialog_test.dart` — covers dialog states
- [ ] `test/features/items/item_detail_sections_test.dart` — covers show/hide, sold section, attachment grouping

---

## Open Questions

1. **`soldTime` vs `soldDate` naming**
   - What we know: model has `soldTime`, decisions say `soldDate`
   - What's unclear: backend JSON key name
   - Recommendation: use `soldTime` as-is; label as "Sold Date" in UI

2. **`ItemAttachmentUpdateRequest` — does it have `primary` bool?**
   - What we know: `updateAttachment` repository method exists; upload uses `primary` string
   - What's unclear: whether the update request model has `primary` field
   - Recommendation: Wave 0 plan must verify and add if missing before building controller

3. **`saveAsTemplate` request body schema**
   - What we know: endpoint is `POST /api/v1/templates`
   - What's unclear: exact request body shape (does it take item ID, or full item data?)
   - Recommendation: [ASSUMED] sends current item's ID or a subset of fields; planner should define a minimal `TemplateCreateRequest` model and adjust if backend rejects

4. **`ItemFormScreen` `parentId` parameter**
   - What we know: `ItemFormScreen` exists; GoRouter routes exist
   - What's unclear: whether `parentId` is already a supported route parameter
   - Recommendation: check `AppRoutes.itemCreate` signature; if missing, add optional `parentId` query param in Wave 1

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `soldTime` is the backend JSON key (matching existing field name) | Model Finding | Need `@JsonKey(name:)` annotation if wrong |
| A2 | `StateProvider.autoDispose` scoped to screen resets correctly on every push | Patterns | May need explicit reset in controller `build` |
| A3 | `POST /api/v1/templates` accepts item ID or current item fields | Open Questions | Response body shape unknown; may need model adjustment |
| A4 | `ItemAttachmentUpdateRequest` supports `primary: bool` | Open Questions | Must add field + build_runner if missing |
| A5 | `AppRoutes.itemCreate` supports optional `parentId` parameter | Open Questions | May need route change |

---

## Sources

### Primary (HIGH confidence)
- `lib/features/items/models/item_models.dart` — verified field names, JsonKey converters, existing sold/insurance/purchase fields
- `lib/features/items/ui/item_detail_screen.dart` — verified AppBar has no current actions, tab structure
- `lib/features/items/ui/widgets/tabs/details_tab_view.dart` — verified DetailsTabView structure and ItemDetailSections usage
- `lib/features/items/ui/widgets/item_detail_sections.dart` — verified Purchase/Insurance section rendering gaps, flat attachment list
- `lib/features/items/data/items_repository.dart` — verified updateAttachment exists, duplicate/template methods absent
- `lib/features/items/data/item_detail_controller.dart` — verified state machine pattern, copyWith structure
- `.planning/phases/12-item-detail-actions-sold-details-attachments/12-CONTEXT.md` — locked decisions
- `.planning/phases/12-item-detail-actions-sold-details-attachments/12-UI-SPEC.md` — visual contract

### Secondary (MEDIUM confidence)
- `lib/features/items/ui/widgets/items_search_field.dart` — PopupMenuButton pattern reference
- `.planning/ROADMAP.md` — phase scope and dependencies

---

## Metadata

**Confidence breakdown:**
- Model state: HIGH — verified by reading source
- Repository gaps: HIGH — verified by reading full repository
- UI patterns: HIGH — verified by reading existing widgets
- API request bodies (duplicate, template): LOW — endpoint exists but schema assumed
- `StateProvider.autoDispose` reset behavior: MEDIUM — standard Riverpod pattern, not verified against GoRouter push behavior in this app

**Research date:** 2026-05-14
**Valid until:** 2026-06-14 (stable stack)
