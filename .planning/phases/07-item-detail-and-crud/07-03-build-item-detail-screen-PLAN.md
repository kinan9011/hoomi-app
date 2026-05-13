---
phase: 7
plan: 07-03-build-item-detail-screen
type: execute
wave: 3
depends_on:
  - 07-02-add-item-detail-and-form-controllers
files_modified:
  - lib/features/items/ui/item_detail_screen.dart
  - lib/features/items/ui/widgets/item_detail_header.dart
  - lib/features/items/ui/widgets/item_photo_gallery.dart
  - lib/features/items/ui/widgets/item_detail_sections.dart
  - lib/features/items/ui/widgets/item_maintenance_timeline.dart
  - lib/features/items/ui/widgets/item_delete_dialog.dart
  - test/features/items/item_detail_screen_test.dart
autonomous: true
requirements:
  - CRUD-02
must_haves:
  truths:
    - "CRUD-02: Item detail screen shows hero image carousel, item information, location breadcrumb, value/purchase info, custom fields, attachments, maintenance history, and action buttons."
    - "D-01: Phones get the visual hero-photo treatment; tablet/desktop use denser split or compact layout."
    - "D-02: Core sections are expanded by default and advanced sections are collapsed."
    - "D-03: Maintenance history is a prominent full timeline on the detail page."
    - "D-04: Items without photos show a designed placeholder with add-photo action when editing is allowed."
    - "D-13: Functional Phase 7 actions are edit, delete, share, and media actions."
    - "D-14: Duplicate, QR, move, and lend remain disabled or deferred if shown."
  artifacts:
    - path: "lib/features/items/ui/item_detail_screen.dart"
      provides: "Responsive item detail screen"
---

<objective>
Build the responsive item detail screen and detail widgets, including gallery/placeholder, identity, path, facts, attachments summary, prominent maintenance timeline, edit/share/delete/media actions, and all load/error/not-found states.
</objective>

<requirements_addressed>
CRUD-02
</requirements_addressed>

<threat_model>
<assets>
- visible item details
- destructive delete action
- attachment/photo actions
- deferred backend capabilities
</assets>
<threats>
- T-07-07: MEDIUM scope risk if duplicate, QR, move, or lend become functional before their phases.
- T-07-08: HIGH destructive-action risk if delete can run without confirmation.
- T-07-09: MEDIUM accessibility risk if gallery, toolbar, and timeline controls lack semantic labels.
</threats>
<mitigations>
- Tests assert deferred action labels do not trigger backend routes.
- Delete action opens `ItemDeleteDialog` and only calls controller delete after confirmation.
- Add localized tooltips/semantic labels for toolbar, gallery, media, retry, and delete controls.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create responsive detail screen shell and state rendering</title>
<files>lib/features/items/ui/item_detail_screen.dart, test/features/items/item_detail_screen_test.dart</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- `.planning/phases/07-item-detail-and-crud/07-PATTERNS.md`
- `lib/features/items/data/item_detail_controller.dart`
- `lib/core/theme/breakpoints.dart`
- `lib/core/widgets/loading_view.dart`
- `lib/core/widgets/error_view.dart`
- `lib/core/widgets/empty_state_view.dart`
</read_first>
<action>
Create `ItemDetailScreen` accepting `itemId`. It must watch `itemDetailControllerProvider(itemId)` and render:
- `LoadingView` for first load;
- item-specific not-found empty state with `Back to Inventory`;
- `ErrorView` with `Reload Item Details` for total failure;
- loaded content while `isRefreshing` is true;
- retryable inline feedback for refresh/media failures.

Use `LayoutBuilder` with `HoomiBreakpoints`: compact width uses a 220-260dp hero/gallery top region plus sheet-like content; tablet/desktop use a denser split layout with gallery and facts visible above advanced sections.
</action>
<verify>
<automated>flutter test test/features/items/item_detail_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/item_detail_screen.dart` exits 0.
- `grep -q "ItemDetailScreen" lib/features/items/ui/item_detail_screen.dart` exits 0.
- `grep -q "LoadingView" lib/features/items/ui/item_detail_screen.dart` exits 0.
- `grep -q "Reload Item Details" lib/l10n/app_en.arb` exits 0.
- `grep -q "Back to Inventory" lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/item_detail_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add detail header, gallery placeholder, facts, and section widgets</title>
<files>lib/features/items/ui/widgets/item_detail_header.dart, lib/features/items/ui/widgets/item_photo_gallery.dart, lib/features/items/ui/widgets/item_detail_sections.dart, test/features/items/item_detail_screen_test.dart</files>
<read_first>
- `lib/features/items/models/item_models.dart`
- `lib/features/items/ui/widgets/item_card.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/theme/hoomi_spacing.dart`
- `lib/core/theme/hoomi_colors.dart`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Create detail widgets for:
- toolbar/header with back, share, edit, delete, and optional overflow;
- photo gallery that uses photo attachments where `type == 'photo'`, shows active dot/primary state, and shows a designed no-photo placeholder with `Add Item Photo`;
- identity summary with name, condition/status chips, quantity, value, tags, and asset ID/metadata where available;
- breadcrumb section from `ItemPathEntry` values returned by `/path`;
- core expanded sections for item information, location, value, tags, photos, and attachments;
- advanced collapsed sections for purchase, warranty, insurance, custom fields, notes, and backend metadata.

Use `HoomiCard` for individual sections only; do not put cards inside cards.
</action>
<verify>
<automated>flutter test test/features/items/item_detail_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/item_photo_gallery.dart` exits 0.
- `grep -q "No item photos yet" lib/l10n/app_en.arb` exits 0.
- `grep -q "Add Item Photo" lib/l10n/app_en.arb` exits 0.
- `grep -q "Item Location" lib/l10n/app_en.arb` exits 0.
- `grep -q "Purchase" lib/l10n/app_en.arb` exits 0.
- `grep -q "Warranty" lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/item_detail_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add read-only maintenance timeline and delete confirmation dialog</title>
<files>lib/features/items/ui/widgets/item_maintenance_timeline.dart, lib/features/items/ui/widgets/item_delete_dialog.dart, lib/features/items/ui/item_detail_screen.dart, test/features/items/item_detail_screen_test.dart</files>
<read_first>
- `lib/features/items/models/item_models.dart`
- `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart`
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Add a prominent read-only maintenance timeline section below core facts/media. Empty state must use the localized heading `No maintenance history yet` and body from the UI-SPEC. Do not add maintenance create/edit/delete actions.

Add `ItemDeleteDialog` that names the item, uses localized destructive copy, and calls delete only after explicit confirmation. The dialog primary destructive action label must be `Delete Item`.
</action>
<verify>
<automated>flutter test test/features/items/item_detail_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/item_maintenance_timeline.dart` exits 0.
- `test -f lib/features/items/ui/widgets/item_delete_dialog.dart` exits 0.
- `grep -q "Maintenance History" lib/l10n/app_en.arb` exits 0.
- `grep -q "No maintenance history yet" lib/l10n/app_en.arb` exits 0.
- `grep -q "Delete Item" lib/l10n/app_en.arb` exits 0.
- `grep -q "createMaintenance" lib/features/items/ui/widgets/item_maintenance_timeline.dart` exits 1.
- `flutter test test/features/items/item_detail_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/item_detail_screen_test.dart`
</verification>

<success_criteria>
- Detail screen renders all required Phase 7 states and sections.
- Phone, tablet, and desktop layouts follow the UI-SPEC.
- Delete is confirm-first and deferred actions stay non-functional.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-03-SUMMARY.md`.
</output>
