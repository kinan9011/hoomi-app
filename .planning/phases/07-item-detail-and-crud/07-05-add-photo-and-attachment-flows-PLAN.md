---
phase: 7
plan: 07-05-add-photo-and-attachment-flows
type: execute
wave: 4
depends_on:
  - 07-03-build-item-detail-screen
  - 07-04-build-create-edit-item-form
files_modified:
  - lib/features/items/ui/widgets/item_photo_gallery.dart
  - lib/features/items/ui/widgets/item_attachment_sheet.dart
  - lib/features/items/ui/widgets/item_attachment_row.dart
  - lib/features/items/data/item_detail_controller.dart
  - lib/features/items/data/item_form_controller.dart
  - test/features/items/item_media_test.dart
  - test/features/items/item_detail_screen_test.dart
  - test/features/items/item_form_screen_test.dart
autonomous: true
requirements:
  - CRUD-03
  - CRUD-04
must_haves:
  truths:
    - "CRUD-03: Create/edit form supports photo capture/gallery and attachment upload."
    - "CRUD-04: Item repository supports attachment upload/delete and full-path endpoints."
    - "D-08: Primary photo/gallery preview appears inline; attachment management opens a focused sheet."
    - "D-10: Photos are typed attachments using backend type `photo`, but the UI presents them as a dedicated gallery."
    - "D-11: The first uploaded photo becomes the primary photo unless the user changes it."
    - "D-12: Non-photo attachments support upload, preview/download, and delete in Phase 7."
    - "D-19: Attachment upload uses multipart form data with fields `file`, `name`, optional `type`, and optional `primary`."
  artifacts:
    - path: "lib/features/items/ui/widgets/item_attachment_sheet.dart"
      provides: "Focused non-photo attachment management surface"
---

<objective>
Complete Phase 7 media behavior by making photos first-class gallery attachments, adding primary-photo and delete flows, and adding a focused non-photo attachment sheet with upload, preview/download, rename/update where supported, and delete.
</objective>

<requirements_addressed>
CRUD-03, CRUD-04
</requirements_addressed>

<threat_model>
<assets>
- uploaded files
- attachment IDs
- attachment names and MIME types
- primary photo state
</assets>
<threats>
- T-07-13: HIGH file-handling risk if unsafe attachment types are previewed inline by assumption.
- T-07-14: MEDIUM data-loss risk if delete attachment/photo runs without recognizable confirmation.
- T-07-15: MEDIUM reliability risk if partial media upload failures hide the saved item record.
</threats>
<mitigations>
- Use backend download endpoint and platform-safe handoff; show localized unavailable/error state when preview cannot open.
- Confirm delete for recognizable attachment/photo names before mutation.
- Keep item detail visible and show per-file failure feedback after partial media errors.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Complete photo gallery actions</title>
<files>lib/features/items/ui/widgets/item_photo_gallery.dart, lib/features/items/data/item_detail_controller.dart, test/features/items/item_media_test.dart, test/features/items/item_detail_screen_test.dart</files>
<read_first>
- `lib/features/items/ui/widgets/item_photo_gallery.dart`
- `lib/features/items/data/item_detail_controller.dart`
- `lib/features/items/models/item_models.dart`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items_attachments.go`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Wire photo gallery actions to controller media methods:
- add/change photo through `image_picker`;
- set primary photo by calling `updateAttachment` with `type: photo`, current title, and `primary: true`;
- delete photo after confirmation;
- preview photo through the attachment download/preview endpoint where feasible;
- show per-photo upload/mutation progress and failure feedback.

Photo attachments are those where `ItemAttachment.type == 'photo'`. Non-photo attachments must not appear in the photo carousel.
</action>
<verify>
<automated>flutter test test/features/items/item_media_test.dart test/features/items/item_detail_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "Set as Primary Photo" lib/l10n/app_en.arb` exits 0.
- `grep -q "Delete Photo" lib/l10n/app_en.arb` exits 0.
- `grep -q "updateAttachment" lib/features/items/ui/widgets/item_photo_gallery.dart lib/features/items/data/item_detail_controller.dart` exits 0.
- `grep -q "type == 'photo'" lib/features/items -R` exits 0.
- `flutter test test/features/items/item_media_test.dart test/features/items/item_detail_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add focused non-photo attachment sheet</title>
<files>lib/features/items/ui/widgets/item_attachment_sheet.dart, lib/features/items/ui/widgets/item_attachment_row.dart, lib/features/items/ui/widgets/item_detail_sections.dart, test/features/items/item_media_test.dart, test/features/items/item_detail_screen_test.dart</files>
<read_first>
- `lib/features/items/models/item_models.dart`
- `lib/features/items/data/item_detail_controller.dart`
- `lib/features/items/ui/widgets/bulk_action_sheet.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker.dart`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Create a focused attachment sheet/dialog for non-photo attachments. On phones it opens as a bottom sheet with 16px maximum radius and explicit close/apply style controls. On tablet/desktop it may use a constrained dialog or side sheet.

The sheet must list non-photo attachments only, with file-type icon, title, metadata, preview/download, optional rename/update when supported by `ItemAttachmentUpdateRequest`, upload action, queued files, delete confirmation, and per-file failure state. Rows must keep stable dimensions when progress or actions appear.
</action>
<verify>
<automated>flutter test test/features/items/item_media_test.dart test/features/items/item_detail_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/ui/widgets/item_attachment_sheet.dart` exits 0.
- `grep -q "Preview Attachment" lib/l10n/app_en.arb` exits 0.
- `grep -q "Download Attachment" lib/l10n/app_en.arb` exits 0.
- `grep -q "Delete Attachment" lib/l10n/app_en.arb` exits 0.
- `grep -q "Add Attachment" lib/l10n/app_en.arb` exits 0.
- `flutter test test/features/items/item_media_test.dart test/features/items/item_detail_screen_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Handle media partial success and preview/download errors</title>
<files>lib/features/items/data/item_detail_controller.dart, lib/features/items/data/item_form_controller.dart, lib/features/items/ui/widgets/item_attachment_sheet.dart, lib/features/items/ui/widgets/item_form_media_preview.dart, test/features/items/item_media_test.dart, test/features/items/item_form_controller_test.dart</files>
<read_first>
- `lib/features/items/data/item_detail_controller.dart`
- `lib/features/items/data/item_form_controller.dart`
- `lib/features/items/data/items_repository.dart`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
</read_first>
<action>
Add user-visible state for:
- `This photo could not upload. Keep the item saved and try again.`
- `This attachment could not upload. Check the file and try again.`
- `Hoomi could not open this attachment. Try downloading it instead.`
- `The item was saved, but some media still needs attention.`

Create/edit success must still expose the saved item ID even when queued media has partial failures. Existing attachments remain visible when upload, preview, update, or delete fails.
</action>
<verify>
<automated>flutter test test/features/items/item_media_test.dart test/features/items/item_form_controller_test.dart test/features/items/item_form_screen_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "some media still needs attention" lib/l10n/app_en.arb` exits 0.
- `grep -q "could not open this attachment" lib/l10n/app_en.arb` exits 0.
- `grep -q "partial" lib/features/items/data/item_form_controller.dart lib/features/items/data/item_detail_controller.dart` exits 0.
- `flutter test test/features/items/item_media_test.dart test/features/items/item_form_controller_test.dart test/features/items/item_form_screen_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/item_media_test.dart test/features/items/item_detail_screen_test.dart test/features/items/item_form_screen_test.dart`
</verification>

<success_criteria>
- Photos are first-class gallery attachments.
- Non-photo attachments are managed in a focused sheet/dialog.
- Upload, preview/download, update, and delete failures preserve useful state.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-05-SUMMARY.md`.
</output>
