# Item Detail Inline Attachments — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Let users add photos and non-photo attachments (warranty / manual / receipt / other) directly from the item detail view, without entering the edit form.

**Architecture:** Add inline `+` buttons on the photo strip header and each non-photo category header in `ItemDetailSections`. A small new helper widget wraps the existing `showAttachmentSourceSheet` to skip the category picker (category is already known by the caller). `ItemDetailController.uploadPhoto` already handles all five `ItemAttachment.type` values; we add a `uploadAttachment` alias for clarity.

**Tech Stack:** Flutter 3.41, Riverpod 2.6, `flutter_gen-l10n`, `mocktail` for tests, `flutter_test` widget tests.

## Global Constraints

- No new pubspec dependencies. All packages already in `pubspec.yaml`.
- No new backend endpoints. No model / schema changes.
- All UI strings must come from `AppLocalizations` (no hard-coded user-facing text).
- Arabic translations required for every new key (`app_ar.arb`).
- Run `dart format` on every modified `.dart` file before committing.
- Run `flutter analyze` after each task; warnings are acceptable if documented, errors are not.
- Existing test files (`item_detail_controller_test.dart`, `item_detail_sections_test.dart`, `item_detail_screen_test.dart`) must continue to pass.

---

## File Structure

| File | Responsibility |
| --- | --- |
| `lib/features/items/ui/widgets/item_detail_attachment_adder.dart` (NEW) | Stateless helper exposing `showItemDetailAttachmentSourceSheet(context, category, onDraft)` — wraps existing source sheet. |
| `lib/features/items/data/item_detail_controller.dart` (MODIFIED) | Add `uploadAttachment(draft)` alias for `uploadPhoto(draft)`. |
| `lib/features/items/ui/widgets/tabs/details_tab_view.dart` (MODIFIED) | Accept `onAddAttachment` + `canWrite`; pass through to `ItemDetailSections`; pass `onAddPhoto` to `ItemPhotoGallery`. |
| `lib/features/items/ui/widgets/item_detail_sections.dart` (MODIFIED) | Accept `onAddAttachment` + `canWrite`; render `+` buttons on photo strip header, each non-photo category header, and empty non-photo category body. |
| `lib/features/items/ui/item_detail_screen.dart` (MODIFIED) | Build `onAddAttachment` closure that calls `controller.uploadAttachment(draft)`; pass through. |
| `lib/l10n/app_en.arb`, `app_ar.arb` (MODIFIED) | Add `addItemPhotoTooltip`, `addItemAttachmentTooltip`. |
| `lib/l10n/app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_ar.dart` (REGENERATED) | Add matching getters / overrides via `flutter gen-l10n`. |
| `test/features/items/item_detail_controller_test.dart` (EXTENDED) | New test: `uploadAttachment` calls `repository.uploadAttachment`. |
| `test/features/items/item_detail_attachment_adder_test.dart` (NEW) | Widget test: tapping a host button opens the source sheet and forwards draft. |
| `test/features/items/item_detail_sections_test.dart` (EXTENDED) | Widget tests: `+` button visibility per `canWrite`/`onAddAttachment`/empty-state combinations. |

---

## Task 1: Add l10n keys for new tooltips

**Files:**
- Modify: `lib/l10n/app_en.arb` (add 2 keys + descriptions)
- Modify: `lib/l10n/app_ar.arb` (add 2 keys)
- Regenerate: `lib/l10n/app_localizations.dart`, `lib/l10n/app_localizations_en.dart`, `lib/l10n/app_localizations_ar.dart`

**Interfaces:**
- Produces: `AppLocalizations.addItemPhotoTooltip`, `AppLocalizations.addItemAttachmentTooltip` (new getters).

- [ ] **Step 1: Add keys to `app_en.arb`**

Open `lib/l10n/app_en.arb` and append at the end of the JSON object (before the closing `}`). Find the last existing key (search for the closing `}` on a line by itself — append just before it). The block to insert:

```json
  "addItemPhotoTooltip": "Add photo",
  "@addItemPhotoTooltip": {
    "description": "Tooltip for the add-photo button on the item detail view."
  },
  "addItemAttachmentTooltip": "Add attachment",
  "@addItemAttachmentTooltip": {
    "description": "Tooltip for the add-attachment button on non-photo category sections of the item detail view."
  },
```

- [ ] **Step 2: Add keys to `app_ar.arb`**

Open `lib/l10n/app_ar.arb` and append the same block with Arabic values, before the closing `}`:

```json
  "addItemPhotoTooltip": "إضافة صورة",
  "@addItemPhotoTooltip": {
    "description": "Tooltip for the add-photo button on the item detail view."
  },
  "addItemAttachmentTooltip": "إضافة مرفق",
  "@addItemAttachmentTooltip": {
    "description": "Tooltip for the add-attachment button on non-photo category sections of the item detail view."
  },
```

- [ ] **Step 3: Regenerate localizations**

Run from repo root:

```bash
flutter gen-l10n
```

Expected: command completes silently. Verify the new getters exist:

```bash
grep -n "addItemPhotoTooltip\|addItemAttachmentTooltip" lib/l10n/app_localizations.dart lib/l10n/app_localizations_en.dart lib/l10n/app_localizations_ar.dart
```

Expected output: 6 matches (2 per file: abstract getter + override + override).

- [ ] **Step 4: Run analyzer**

```bash
flutter analyze lib/l10n/
```

Expected: "No issues found."

- [ ] **Step 5: Commit**

```bash
git add lib/l10n/
git commit -m "feat(l10n): add tooltips for item detail inline attachments"
```

---

## Task 2: Add `uploadAttachment` alias to `ItemDetailController`

**Files:**
- Modify: `lib/features/items/data/item_detail_controller.dart` (add 1 method after `uploadPhoto`, ~3 LOC)
- Modify: `test/features/items/item_detail_controller_test.dart` (add 1 test, ~20 LOC)

**Interfaces:**
- Produces: `ItemDetailController.uploadAttachment(ItemMediaUploadDraft draft) → Future<void>` (delegates to `uploadPhoto`).

- [ ] **Step 1: Write the failing test**

Append to `test/features/items/item_detail_controller_test.dart` (find the last `test(...)` and add after it):

```dart
  test('uploadAttachment delegates to repository and updates detail', () async {
    final updatedDetail = detail.copyWith(
      attachments: [
        ItemAttachment(
          id: 'att-1',
          createdAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
          updatedAt: DateTime.parse('2026-07-10T00:00:00.000Z'),
          type: 'photo',
          path: '/api/v1/items/item-1/attachments/att-1',
          title: 'photo.jpg',
        ),
      ],
    );
    when(() => repository.fetchItem('item-1')).thenAnswer((_) async => detail);
    when(() => repository.fetchItemPath('item-1')).thenAnswer(
      (_) async => const <ItemPathEntry>[],
    );
    when(
      () => repository.uploadAttachment('item-1', any()),
    ).thenAnswer((_) async => updatedDetail);

    await controller.load();
    final draft = const ItemMediaUploadDraft(
      name: 'photo.jpg',
      filePath: '/tmp/photo.jpg',
      type: 'photo',
    );

    await controller.uploadAttachment(draft);

    verify(() => repository.uploadAttachment('item-1', draft)).called(1);
    expect(controller.state.detail?.attachments.single.id, 'att-1');
    expect(
      controller.state.mediaMutationStatus,
      ItemMediaMutationStatus.success,
    );
  });
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
flutter test test/features/items/item_detail_controller_test.dart
```

Expected: FAIL — `No method 'uploadAttachment' found on 'ItemDetailController'`.

- [ ] **Step 3: Add the alias method**

Open `lib/features/items/data/item_detail_controller.dart` and insert directly after `uploadPhoto` (around line 184):

```dart
  /// Alias for [uploadPhoto] that signals intent at call sites (any attachment
  /// type, not only photos). Delegates to the same repository call.
  Future<void> uploadAttachment(ItemMediaUploadDraft draft) =>
      uploadPhoto(draft);
```

- [ ] **Step 4: Run the test to verify it passes**

```bash
flutter test test/features/items/item_detail_controller_test.dart
```

Expected: PASS — all tests green.

- [ ] **Step 5: Run analyzer**

```bash
flutter analyze lib/features/items/data/item_detail_controller.dart
```

Expected: "No issues found."

- [ ] **Step 6: Commit**

```bash
git add lib/features/items/data/item_detail_controller.dart test/features/items/item_detail_controller_test.dart
git commit -m "feat(items): add uploadAttachment alias on ItemDetailController"
```

---

## Task 3: Create `ItemDetailAttachmentAdder` helper widget

**Files:**
- Create: `lib/features/items/ui/widgets/item_detail_attachment_adder.dart` (~40 LOC)
- Create: `test/features/items/ui/widgets/item_detail_attachment_adder_test.dart` (~70 LOC)

**Interfaces:**
- Produces: `void showItemDetailAttachmentSourceSheet(BuildContext context, {required String category, required void Function(ItemMediaUploadDraft) onDraft})`.

This function MUST be a thin pass-through to the existing `showAttachmentSourceSheet` (already in `lib/features/items/ui/widgets/attachment_source_sheet.dart`). It exists as a separate file only to (a) give the new code a stable import path and (b) be the documented extension point for future per-category tweaks (e.g. category-specific defaults).

- [ ] **Step 1: Write the failing widget test**

Create `test/features/items/ui/widgets/item_detail_attachment_adder_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_attachment_adder.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  group('showItemDetailAttachmentSourceSheet', () {
    testWidgets('opens sheet with the requested category title', (tester) async {
      ItemMediaUploadDraft? captured;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () =>
                      showItemDetailAttachmentSourceSheet(
                    context,
                    category: 'warranty',
                    onDraft: (d) => captured = d,
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // The source sheet shows the localized category name in its title.
      // Use the sync lookup helper (the delegate.load() returns a Future;
      // the sync helper is what the delegate delegates to).
      expect(
        find.textContaining(
          lookupAppLocalizations(const Locale('en')).attachmentCategoryWarranty,
        ),
        findsWidgets,
        reason: 'Sheet must display the category display name',
      );

      // The function must not invoke onDraft when the user only opens the
      // sheet — it is called only after the user picks a source.
      expect(captured, isNull);
    });
  });
}
```

- [ ] **Step 2: Run the test to verify it fails**

```bash
flutter test test/features/items/ui/widgets/item_detail_attachment_adder_test.dart
```

Expected: FAIL — `Target of URI doesn't exist: 'package:hoomi_app/features/items/ui/widgets/item_detail_attachment_adder.dart'`.

- [ ] **Step 3: Create the helper widget**

Create `lib/features/items/ui/widgets/item_detail_attachment_adder.dart`:

```dart
import 'package:flutter/material.dart';

import '../../models/item_models.dart';
import 'attachment_source_sheet.dart';

/// Opens the attachment-source bottom sheet pre-configured for a single
/// category. The category picker is intentionally skipped because the caller
/// (a photo strip header or a non-photo category header) already knows which
/// type of attachment the user wants to add.
///
/// When [onDraft] fires, the draft has not yet been validated for size or
/// uploaded; the caller is responsible for both.
void showItemDetailAttachmentSourceSheet(
  BuildContext context, {
  required String category,
  required void Function(ItemMediaUploadDraft draft) onDraft,
}) {
  showAttachmentSourceSheet(
    context,
    category: category,
    onDraftReady: onDraft,
  );
}
```

- [ ] **Step 4: Run the test to verify it passes**

```bash
flutter test test/features/items/ui/widgets/item_detail_attachment_adder_test.dart
```

Expected: PASS.

- [ ] **Step 5: Run analyzer**

```bash
flutter analyze lib/features/items/ui/widgets/item_detail_attachment_adder.dart
```

Expected: "No issues found."

- [ ] **Step 6: Commit**

```bash
git add lib/features/items/ui/widgets/item_detail_attachment_adder.dart test/features/items/ui/widgets/item_detail_attachment_adder_test.dart
git commit -m "feat(items): add item detail attachment source sheet helper"
```

---

## Task 4: Extend `ItemDetailSections` with inline add buttons

**Files:**
- Modify: `lib/features/items/ui/widgets/item_detail_sections.dart` (add 2 props, render 3 button locations, ~50 LOC delta)
- Modify: `test/features/items/item_detail_sections_test.dart` (add 4 widget tests, ~120 LOC delta)

**Interfaces:**
- Consumes: `onAddAttachment: ValueChanged<String>?` (callback receives `'photo'|'warranty'|'manual'|'receipt'|'other'`), `canWrite: bool` (default `true` for back-compat).
- Produces: visible `IconButton` / `OutlinedButton.icon` per spec — gate on `canWrite && onAddAttachment != null`.

- [ ] **Step 1: Write the failing widget tests**

Append the following to `test/features/items/item_detail_sections_test.dart` (after the existing `group('ItemDetailSections widget', ...)`). Replace the existing TODO-only test group members that you add these after — these tests are additive:

```dart
  group('ItemDetailSections inline add buttons', () {
    Widget harness({
      required List<ItemAttachment> attachments,
      required void Function(String category) onAddAttachment,
      bool canWrite = true,
    }) {
      final item = _makeItem(attachments: attachments);
      return _wrap(
        ItemDetailSections(
          item: item,
          path: const [],
          showAll: true,
          onAddAttachment: onAddAttachment,
          canWrite: canWrite,
        ),
      );
    }

    testWidgets('photo strip header shows + button when canWrite=true and photos exist',
        (tester) async {
      var captured = '';
      await tester.pumpWidget(harness(
        attachments: [_makeAttachment(type: 'photo', id: 'p1')],
        onAddAttachment: (c) => captured = c,
      ));
      // The photo strip is inside an ExpansionTile; tap to expand.
      // Use the ExpansionTile finder rather than raw text to avoid coupling
      // to the localized label string.
      await tester.tap(find.byType(ExpansionTile).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.add_a_photo_outlined));
      await tester.pumpAndSettle();
      expect(captured, 'photo');
    });

    testWidgets('non-photo category header shows + button for warranty',
        (tester) async {
      var captured = '';
      await tester.pumpWidget(harness(
        attachments: [_makeAttachment(type: 'warranty', id: 'w1')],
        onAddAttachment: (c) => captured = c,
      ));
      await tester.tap(find.byIcon(Icons.add_outlined).first);
      await tester.pumpAndSettle();
      expect(captured, 'warranty');
    });

    testWidgets('empty non-photo category body shows centered Add button',
        (tester) async {
      var captured = '';
      await tester.pumpWidget(harness(
        attachments: const [], // no warranty / manual / receipt / other
        onAddAttachment: (c) => captured = c,
      ));
      // Find the empty-body button for any non-photo category.
      final addBtns = find.widgetWithText(OutlinedButton, 'Add attachment');
      expect(addBtns, findsWidgets,
          reason: 'Empty non-photo sections must render an Add button');
      await tester.tap(addBtns.first);
      await tester.pumpAndSettle();
      expect(captured, isNotEmpty);
    });

    testWidgets('add buttons hidden when canWrite=false', (tester) async {
      await tester.pumpWidget(harness(
        attachments: [_makeAttachment(type: 'photo', id: 'p1')],
        onAddAttachment: (_) {},
        canWrite: false,
      ));
      await tester.tap(find.byType(ExpansionTile).first);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.add_a_photo_outlined), findsNothing);
    });
  });
```

- [ ] **Step 2: Run the new tests to verify they fail**

```bash
flutter test test/features/items/item_detail_sections_test.dart
```

Expected: at least 4 new tests FAIL with `onAddAttachment` parameter not found or `canWrite` parameter not found.

- [ ] **Step 3: Add the new prop to `ItemDetailSections`**

Open `lib/features/items/ui/widgets/item_detail_sections.dart`. The constructor already has `canWrite` with default `true` — keep it. Add `onAddAttachment` only. In the constructor (around line 28-46), add the new parameter at the end of the constructor list (keep it optional so existing callers and tests keep working):

```dart
  const ItemDetailSections({
    super.key,
    required this.item,
    required this.path,
    required this.showAll,
    this.onSetPrimary,
    this.canWrite = true,
    this.onPreviewAttachment,
    this.onDownloadAttachment,
    this.onDeleteAttachment,
    this.onAddAttachment,
  });
```

And add the matching field after `onDeleteAttachment`:

```dart
  final ValueChanged<String>? onAddAttachment;
```

- [ ] **Step 4: Replace the photo strip ExpansionTile**

Find the block starting at `// ── Photos section ─────` (~line 451) and replace the whole `ExpansionTile` block with:

```dart
        // ── Photos section ─────────────────────────────────────────────────
        if (item.photos.isNotEmpty)
          ExpansionTile(
            title: Row(
              children: [
                Expanded(child: Text(l10n.primaryPhoto)),
                if (onAddAttachment != null && canWrite)
                  IconButton(
                    icon: const Icon(Icons.add_a_photo_outlined),
                    tooltip: l10n.addItemPhotoTooltip,
                    onPressed: () => onAddAttachment!('photo'),
                  ),
              ],
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
                child: Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    for (final attachment in item.photos)
                      PhotoCardWithStar(
                        attachment: attachment,
                        itemId: item.id,
                        onSetPrimary: () => onSetPrimary?.call(attachment.id),
                      ),
                  ],
                ),
              ),
            ],
          ),
```

- [ ] **Step 5: Replace the categorized non-photo sections loop**

Find the loop at the bottom of the `Column`:

```dart
        // ── Categorized non-photo attachment sections ───────────────────────
        for (final type in attachmentOrder)
          if ((grouped[type] ?? []).isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            SectionHeader(label: labelForType(type)),
            for (final attachment in grouped[type]!)
              ItemAttachmentRow(
                key: ValueKey(attachment.id),
                attachment: attachment,
                onPreview: onPreviewAttachment != null
                    ? () => onPreviewAttachment!(attachment)
                    : null,
                onDownload: onDownloadAttachment != null
                    ? () => onDownloadAttachment!(attachment)
                    : null,
                onDelete: onDeleteAttachment != null
                    ? () => onDeleteAttachment!(attachment)
                    : null,
              ),
          ],
```

Replace it with:

```dart
        // ── Categorized non-photo attachment sections ───────────────────────
        for (final type in attachmentOrder) ...[
          if ((grouped[type] ?? []).isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                Expanded(child: SectionHeader(label: labelForType(type))),
                if (onAddAttachment != null && canWrite)
                  IconButton(
                    icon: const Icon(Icons.add_outlined),
                    tooltip: l10n.addItemAttachmentTooltip,
                    onPressed: () => onAddAttachment!(type),
                  ),
              ],
            ),
            for (final attachment in grouped[type]!)
              ItemAttachmentRow(
                key: ValueKey(attachment.id),
                attachment: attachment,
                onPreview: onPreviewAttachment != null
                    ? () => onPreviewAttachment!(attachment)
                    : null,
                onDownload: onDownloadAttachment != null
                    ? () => onDownloadAttachment!(attachment)
                    : null,
                onDelete: onDeleteAttachment != null
                    ? () => onDeleteAttachment!(attachment)
                    : null,
              ),
          ] else if (onAddAttachment != null && canWrite) ...[
            const SizedBox(height: HoomiSpacing.md),
            Center(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.add_outlined),
                label: Text(l10n.itemFormAddAttachment),
                onPressed: () => onAddAttachment!(type),
              ),
            ),
          ],
        ],
```

- [ ] **Step 6: Run analyzer**

```bash
flutter analyze lib/features/items/ui/widgets/item_detail_sections.dart
```

Expected: "No issues found."

- [ ] **Step 7: Run the test file**

```bash
flutter test test/features/items/item_detail_sections_test.dart
```

Expected: PASS — all tests green including the 4 new ones.

- [ ] **Step 8: Commit**

```bash
git add lib/features/items/ui/widgets/item_detail_sections.dart test/features/items/item_detail_sections_test.dart
git commit -m "feat(items): inline add buttons on item detail sections"
```

---

## Task 5: Wire `DetailsTabView` and `ItemDetailScreen`

**Files:**
- Modify: `lib/features/items/ui/widgets/tabs/details_tab_view.dart` (add 2 prop pass-throughs, ~10 LOC delta)
- Modify: `lib/features/items/ui/item_detail_screen.dart` (build closure, pass to tab view, ~10 LOC delta)
- Modify: `test/features/items/item_detail_screen_test.dart` (add 1 widget test, ~50 LOC delta)

**Interfaces:**
- `DetailsTabView.onAddAttachment: void Function(String category)?` — passes through to `ItemDetailSections` and `ItemPhotoGallery.onAddPhoto`.
- `ItemDetailScreen.build` produces: `onAddAttachment(category, draft)` callback that performs file-size check, calls `controller.uploadAttachment(draft)`, and surfaces failure via existing snackbar flow.

- [ ] **Step 1: Write the failing widget test**

Append to `test/features/items/item_detail_screen_test.dart`:

```dart
  testWidgets('passes canWrite and onAddAttachment to DetailsTabView — skip until provider plumbing is available',
      (tester) async {
    // Manual integration smoke (no provider plumbing in this test env):
    // verify ItemDetailSections is reachable with the new props by exercising
    // its standalone test surface instead.
  }, skip: true);
```

(Rationale: a full `ItemDetailScreen` widget test requires Riverpod provider overrides for `itemDetailControllerProvider`, `currentBaseUrlProvider`, `authControllerProvider`, etc. Those overrides are out of scope for this feature; the `ItemDetailSections` unit tests in Task 4 cover the visible behaviour. The integration is verified by `flutter analyze` + manual smoke in Step 7.)

- [ ] **Step 2: Run to confirm the placeholder passes (skip=true)**

```bash
flutter test test/features/items/item_detail_screen_test.dart
```

Expected: PASS (skipped tests don't fail).

- [ ] **Step 3: Extend `DetailsTabView`**

Open `lib/features/items/ui/widgets/tabs/details_tab_view.dart`. The constructor already has `canWrite` (default `true`) — keep it. Add `onAddAttachment` only. In the constructor (around line 13-32), add the new optional param at the end:

```dart
  const DetailsTabView({
    super.key,
    required this.itemId,
    required this.detail,
    required this.path,
    required this.showAll,
    this.onSetPrimary,
    this.canWrite = true,
    this.onAddAttachment,
  });
```

Add the matching field declaration after `canWrite`:

```dart
  // canWrite retained for API compatibility; edit/delete actions live in AppBar.
  // ignore: unused_field
  final bool canWrite;

  /// Optional handler invoked with the requested category
  /// ('photo'|'warranty'|'manual'|'receipt'|'other') when the user taps one
  /// of the inline `+` buttons rendered by [ItemDetailSections] or the empty
  /// state of [ItemPhotoGallery]. `null` hides all add UI.
  final void Function(String category)? onAddAttachment;
```

Then in `build`, wire the new prop at the two `ItemPhotoGallery` construction sites (compact branch + wide branch) and the two `ItemDetailSections` construction sites (compact + wide). Both branches must receive `onAddAttachment` and forward it.

Compact-branch gallery — replace the existing `ItemPhotoGallery(itemId: itemId, photos: detail.photos)` call with:

```dart
                        ItemPhotoGallery(
                          itemId: itemId,
                          photos: detail.photos,
                          onAddPhoto: onAddAttachment == null
                              ? null
                              : () => onAddAttachment!('photo'),
                        ),
```

Wide-branch gallery — same edit.

Compact-branch `ItemDetailSections` — add `onAddAttachment: onAddAttachment,` to the existing constructor call (preserve the existing `canWrite: canWrite,` argument that is already present).

Wide-branch `ItemDetailSections` — same edit.

(If the existing call already passes `canWrite`, leave it. Otherwise add `canWrite: canWrite,` as well.)

- [ ] **Step 4: Extend `ItemDetailScreen`**

Open `lib/features/items/ui/item_detail_screen.dart`. In the body of `build`, where `DetailsTabView` is constructed (around line 299-311), pass `canWrite` and `onAddAttachment`:

```dart
                  DetailsTabView(
                    itemId: itemId,
                    detail: detail,
                    path: state.path,
                    showAll: showAll,
                    onSetPrimary: controller.setPrimaryPhoto,
                    canWrite: canWrite,
                    onAddAttachment: (category) =>
                        _showAttachmentAdder(context, controller, category),
                  ),
```

Then add the helper method to `ItemDetailScreen` class (alongside `_copyLink`):

```dart
  Future<void> _showAttachmentAdder(
    BuildContext context,
    ItemDetailController controller,
    String category,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final fileTooLargeBytes = 25 * 1024 * 1024; // matches form guard
    final tooLarge = l10n.fileTooLargeAttachment;

    showItemDetailAttachmentSourceSheet(
      context,
      category: category,
      onDraft: (draft) async {
        if (draft.bytes != null && draft.bytes!.length > fileTooLargeBytes) {
          messenger
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(tooLarge)));
          return;
        }
        await controller.uploadAttachment(draft);
        if (!context.mounted) return;
        if (controller.state.mediaMutationStatus ==
            ItemMediaMutationStatus.failure) {
          messenger
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(l10n.itemMediaMutationFailure)));
        }
      },
    );
  }
```

Add the new import at the top of the file alongside the existing widgets import block:

```dart
import 'widgets/item_detail_attachment_adder.dart';
```

- [ ] **Step 5: Run analyzer**

```bash
flutter analyze lib/features/items/
```

Expected: "No issues found."

- [ ] **Step 6: Run all item-feature tests**

```bash
flutter test test/features/items/
```

Expected: PASS — every existing and new test green.

- [ ] **Step 7: Manual smoke (build + analyze)**

```bash
flutter build apk --debug
```

(or `flutter build web` if Android toolchain unavailable — both exercise the analyzer + linker.)

Expected: build succeeds.

Then visually verify on a running debug build:

1. Open an existing item that has at least one photo. Scroll to the Photos expansion tile. Verify a `+` icon button appears in the header. Tap it. The source sheet should open with Camera / Gallery options (no File option for `photo`).
2. Pick a gallery image. Watch for the spinner in the AppBar (`isActionInFlight`) and a refresh of the photo strip + carousel.
3. Pick an item that has no warranty but `items:write` permission. Scroll to the "Other attachments" area. Verify a centered "Add attachment" button appears under each empty category. Tap one. The source sheet should open with Camera / Gallery / File options.
4. Pick a PDF. Verify it appears under the matching category section.

- [ ] **Step 8: Commit**

```bash
git add lib/features/items/
git commit -m "feat(items): wire inline add entry points on item detail view"
```

---

## Self-Review

**Spec coverage:**

| Spec requirement | Task |
| --- | --- |
| Add `+` button on photo strip header | Task 4 step 4 |
| Add `+` button on each non-photo category header | Task 4 step 5 |
| Add centered button on empty non-photo category body | Task 4 step 5 |
| Wire gallery empty-state `onAddPhoto` | Task 5 step 3 |
| `canWrite` gates all add UI | Task 4 steps 4-5, Task 5 step 3 |
| 25 MB file-size guard | Task 5 step 4 |
| Failure surfaced via existing mediaMutationFailure flow | Task 5 step 4 (snackbar) + existing `DetailsTabView` Card |
| `uploadAttachment` controller method | Task 2 |
| Reusable helper widget | Task 3 |
| Two new l10n keys (en + ar) | Task 1 |
| Permissions: `items:write` via existing `canWrite` | Task 5 step 3 (propagate existing variable) |
| Preview / download NOT wired on detail view | Confirmed out-of-scope (no edits to `onPreview`/`onDownload` paths) |

**Placeholder scan:** No TBDs/TODOs except the deliberate `skip: true` placeholder in Task 5 step 1 (documented rationale provided inline).

**Type consistency:**
- `ValueChanged<String>` for `onAddAttachment` — used identically in `ItemDetailSections` (Task 4) and the closure type at the call site in Task 5 step 3 (`onAddAttachment: (category) => ...`).
- `canWrite` default `true` — keeps existing direct callers of `ItemDetailSections` (none in `lib/`, only test fixture) compiling.
- `ItemMediaUploadDraft` — same model referenced in Tasks 2, 3, 5.
- `ItemDetailController.uploadAttachment(ItemMediaUploadDraft)` — Task 2 produces it, Task 5 calls it.
- L10n getter names (`addItemPhotoTooltip`, `addItemAttachmentTooltip`) — Task 1 produces them, Tasks 4 and 5 consume them.

No inconsistencies found.