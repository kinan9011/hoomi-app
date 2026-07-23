# Printing Manufacturers Redesign Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Redesign the printing manufacturers screen to be fully responsive (mobile and desktop), support list, grid, and table view modes, add a filter/search bar, and implement strict localization (i18n).

**Architecture:** Use Approach A: Refactor `PrintingManufacturersScreen` into a `ConsumerStatefulWidget` to maintain local search and view-mode states. Persist the view mode using `serverPreferencesStoreProvider` and filter list items on-the-fly.
 
**Tech Stack:** Flutter, Riverpod, flutter_localizations.

---

### Task 1: Localization i18n Keys Generation
Define and append translation keys for the manufacturers features to `lib/l10n/app_en.arb`, `lib/l10n/app_de.arb`, and `lib/l10n/app_ar.arb`.

**Files:**
*   Modify: `lib/l10n/app_en.arb`
*   Modify: `lib/l10n/app_de.arb`
*   Modify: `lib/l10n/app_ar.arb`

**Step 1: Edit app_en.arb**
Append the new translation keys for Manufacturers before the closing bracket `}`:
```json
  "printingManufacturersTitle": "Manufacturers",
  "@printingManufacturersTitle": {
    "description": "Title of the manufacturers screen"
  },
  "printingManufacturersSearchHint": "Search manufacturers...",
  "@printingManufacturersSearchHint": {
    "description": "Hint text for the manufacturer search field"
  },
  "printingManufacturersEmptyStateTitle": "No manufacturers yet",
  "@printingManufacturersEmptyStateTitle": {
    "description": "Title shown when there are no manufacturers in the system"
  },
  "printingManufacturersEmptyStateSubtitle": "Add your filament/printer manufacturers here. Spools can link back to them.",
  "@printingManufacturersEmptyStateSubtitle": {
    "description": "Subtitle explaining how to add manufacturers"
  },
  "printingManufacturersEmptySearchTitle": "No results found",
  "@printingManufacturersEmptySearchTitle": {
    "description": "Title shown when search returns empty results"
  },
  "printingManufacturersEmptySearchSubtitle": "No manufacturers matching \"{query}\" were found.",
  "@printingManufacturersEmptySearchSubtitle": {
    "description": "Subtitle shown for empty search results",
    "placeholders": {
      "query": {
        "type": "String"
      }
    }
  },
  "printingManufacturersAddTooltip": "Add manufacturer",
  "@printingManufacturersAddTooltip": {
    "description": "Tooltip for the add manufacturer button"
  },
  "printingManufacturersAddBtn": "Add manufacturer",
  "@printingManufacturersAddBtn": {
    "description": "Label for the add manufacturer button"
  },
  "printingManufacturersDeleteTitle": "Delete manufacturer",
  "@printingManufacturersDeleteTitle": {
    "description": "Title for the delete manufacturer confirmation dialog"
  },
  "printingManufacturersDeleteConfirm": "Delete \"{name}\"? Linked filaments must be removed first.",
  "@printingManufacturersDeleteConfirm": {
    "description": "Message for the delete manufacturer confirmation dialog",
    "placeholders": {
      "name": {
        "type": "String"
      }
    }
  },
  "printingManufacturersDeleteSuccess": "Manufacturer \"{name}\" deleted.",
  "@printingManufacturersDeleteSuccess": {
    "description": "Snackbar message when a manufacturer is successfully deleted",
    "placeholders": {
      "name": {
        "type": "String"
      }
    }
  },
  "printingManufacturersDeleteErrorLinked": "Cannot delete: filaments still reference this manufacturer.",
  "@printingManufacturersDeleteErrorLinked": {
    "description": "Error message when trying to delete a referenced manufacturer"
  },
  "printingManufacturersDeleteErrorGeneric": "Failed to delete manufacturer. Try again.",
  "@printingManufacturersDeleteErrorGeneric": {
    "description": "Generic delete error message"
  },
  "printingManufacturersEdit": "Edit",
  "@printingManufacturersEdit": {
    "description": "Label for edit action"
  },
  "printingManufacturersDelete": "Delete",
  "@printingManufacturersDelete": {
    "description": "Label for delete action"
  },
  "printingManufacturersLoading": "Loading manufacturers...",
  "@printingManufacturersLoading": {
    "description": "Loading message"
  },
  "printingManufacturersLoadError": "Could not load manufacturers.",
  "@printingManufacturersLoadError": {
    "description": "Error message when loading fails"
  },
  "printingManufacturersViewList": "List view",
  "@printingManufacturersViewList": {
    "description": "Tooltip/Label for list view mode"
  },
  "printingManufacturersViewGrid": "Grid view",
  "@printingManufacturersViewGrid": {
    "description": "Tooltip/Label for grid view mode"
  },
  "printingManufacturersViewTable": "Table view",
  "@printingManufacturersViewTable": {
    "description": "Tooltip/Label for table view mode"
  },
  "printingManufacturersDialogEditTitle": "Edit Manufacturer",
  "@printingManufacturersDialogEditTitle": {
    "description": "Title for editing manufacturer dialog"
  },
  "printingManufacturersDialogCreateTitle": "Create Manufacturer",
  "@printingManufacturersDialogCreateTitle": {
    "description": "Title for creating manufacturer dialog"
  },
  "printingManufacturersDialogNameLabel": "Name",
  "@printingManufacturersDialogNameLabel": {
    "description": "Name field label"
  },
  "printingManufacturersDialogNameRequired": "Name is required",
  "@printingManufacturersDialogNameRequired": {
    "description": "Validation error for empty name"
  },
  "printingManufacturersDialogCommentLabel": "Comment",
  "@printingManufacturersDialogCommentLabel": {
    "description": "Comment field label"
  },
  "printingManufacturersDialogWeightLabel": "Empty spool weight (g, optional)",
  "@printingManufacturersDialogWeightLabel": {
    "description": "Weight field label"
  },
  "printingManufacturersDialogDismiss": "Dismiss",
  "@printingManufacturersDialogDismiss": {
    "description": "Cancel button label"
  },
  "printingManufacturersDialogSave": "Save",
  "@printingManufacturersDialogSave": {
    "description": "Save button label"
  },
  "printingManufacturersDialogCreate": "Create",
  "@printingManufacturersDialogCreate": {
    "description": "Create button label"
  },
  "printingManufacturersDialogUpdateSuccess": "Manufacturer updated.",
  "@printingManufacturersDialogUpdateSuccess": {
    "description": "Success message when updating manufacturer succeeds"
  },
  "printingManufacturersDialogCreateSuccess": "Manufacturer created.",
  "@printingManufacturersDialogCreateSuccess": {
    "description": "Success message when creating manufacturer succeeds"
  },
  "printingManufacturersDialogUpdateError": "Failed to update manufacturer. Try again.",
  "@printingManufacturersDialogUpdateError": {
    "description": "Error message when updating manufacturer fails"
  },
  "printingManufacturersDialogCreateError": "Failed to create manufacturer. Try again.",
  "@printingManufacturersDialogCreateError": {
    "description": "Error message when creating manufacturer fails"
  },
  "printingManufacturersHeaderName": "Name",
  "@printingManufacturersHeaderName": {
    "description": "Name column header"
  },
  "printingManufacturersHeaderComment": "Comment",
  "@printingManufacturersHeaderComment": {
    "description": "Comment column header"
  },
  "printingManufacturersHeaderActions": "Actions",
  "@printingManufacturersHeaderActions": {
    "description": "Actions column header"
  }
```

**Step 2: Edit app_de.arb**
Append German translations before the closing bracket `}`:
```json
  "printingManufacturersTitle": "Hersteller",
  "printingManufacturersSearchHint": "Hersteller suchen...",
  "printingManufacturersEmptyStateTitle": "Noch keine Hersteller",
  "printingManufacturersEmptyStateSubtitle": "Fügen Sie hier Ihre Filament-/Druckerhersteller hinzu. Spulen können darauf verweisen.",
  "printingManufacturersEmptySearchTitle": "Keine Ergebnisse gefunden",
  "printingManufacturersEmptySearchSubtitle": "Es wurden keine Hersteller gefunden, die \"{query}\" entsprechen.",
  "printingManufacturersAddTooltip": "Hersteller hinzufügen",
  "printingManufacturersAddBtn": "Hersteller hinzufügen",
  "printingManufacturersDeleteTitle": "Hersteller löschen",
  "printingManufacturersDeleteConfirm": "\"{name}\" löschen? Verknüpfte Filamente müssen zuerst entfernt werden.",
  "printingManufacturersDeleteSuccess": "Hersteller \"{name}\" gelöscht.",
  "printingManufacturersDeleteErrorLinked": "Löschen nicht möglich: Filamente verweisen noch auf diesen Hersteller.",
  "printingManufacturersDeleteErrorGeneric": "Hersteller konnte nicht gelöscht werden. Versuchen Sie es erneut.",
  "printingManufacturersEdit": "Bearbeiten",
  "printingManufacturersDelete": "Löschen",
  "printingManufacturersLoading": "Hersteller werden geladen...",
  "printingManufacturersLoadError": "Hersteller konnten nicht geladen werden.",
  "printingManufacturersViewList": "Listenansicht",
  "printingManufacturersViewGrid": "Rasteransicht",
  "printingManufacturersViewTable": "Tabellenansicht",
  "printingManufacturersDialogEditTitle": "Hersteller bearbeiten",
  "printingManufacturersDialogCreateTitle": "Hersteller erstellen",
  "printingManufacturersDialogNameLabel": "Name",
  "printingManufacturersDialogNameRequired": "Name ist erforderlich",
  "printingManufacturersDialogCommentLabel": "Kommentar",
  "printingManufacturersDialogWeightLabel": "Leergewicht der Spule (g, optional)",
  "printingManufacturersDialogDismiss": "Verwerfen",
  "printingManufacturersDialogSave": "Speichern",
  "printingManufacturersDialogCreate": "Erstellen",
  "printingManufacturersDialogUpdateSuccess": "Hersteller aktualisiert.",
  "printingManufacturersDialogCreateSuccess": "Hersteller erstellt.",
  "printingManufacturersDialogUpdateError": "Hersteller konnte nicht aktualisiert werden. Versuchen Sie es erneut.",
  "printingManufacturersDialogCreateError": "Hersteller konnte nicht erstellt werden. Versuchen Sie es erneut.",
  "printingManufacturersHeaderName": "Name",
  "printingManufacturersHeaderComment": "Kommentar",
  "printingManufacturersHeaderActions": "Aktionen"
```

**Step 3: Edit app_ar.arb**
Append Arabic translations before the closing bracket `}`:
```json
  "printingManufacturersTitle": "الشركات المصنعة",
  "printingManufacturersSearchHint": "البحث عن الشركات المصنعة...",
  "printingManufacturersEmptyStateTitle": "لا توجد شركات مصنعة بعد",
  "printingManufacturersEmptyStateSubtitle": "أضف الشركات المصنعة للخيوط/الطابعات هنا. يمكن ربط البكرات بها.",
  "printingManufacturersEmptySearchTitle": "لم يتم العثور على نتائج",
  "printingManufacturersEmptySearchSubtitle": "لم يتم العثور على شركات مصنعة تطابق \"{query}\".",
  "printingManufacturersAddTooltip": "إضافة شركة مصنعة",
  "printingManufacturersAddBtn": "إضافة شركة مصنعة",
  "printingManufacturersDeleteTitle": "حذف الشركة المصنعة",
  "printingManufacturersDeleteConfirm": "هل تريد حذف \"{name}\"؟ يجب إزالة الخيوط المرتبطة أولاً.",
  "printingManufacturersDeleteSuccess": "تم حذف الشركة المصنعة \"{name}\".",
  "printingManufacturersDeleteErrorLinked": "لا يمكن الحذف: لا تزال هناك خيوط تشير إلى هذه الشركة المصنعة.",
  "printingManufacturersDeleteErrorGeneric": "فشل حذف الشركة المصنعة. حاول مرة أخرى.",
  "printingManufacturersEdit": "تعديل",
  "printingManufacturersDelete": "حذف",
  "printingManufacturersLoading": "جاري تحميل الشركات المصنعة...",
  "printingManufacturersLoadError": "تعذر تحميل الشركات المصنعة.",
  "printingManufacturersViewList": "عرض القائمة",
  "printingManufacturersViewGrid": "عرض الشبكة",
  "printingManufacturersViewTable": "عرض الجدول",
  "printingManufacturersDialogEditTitle": "تعديل الشركة المصنعة",
  "printingManufacturersDialogCreateTitle": "إنشاء شركة مصنعة",
  "printingManufacturersDialogNameLabel": "الاسم",
  "printingManufacturersDialogNameRequired": "الاسم مطلوب",
  "printingManufacturersDialogCommentLabel": "ملاحظة",
  "printingManufacturersDialogWeightLabel": "وزن البكرة الفارغة (جرام، اختياري)",
  "printingManufacturersDialogDismiss": "إلغاء",
  "printingManufacturersDialogSave": "حفظ",
  "printingManufacturersDialogCreate": "إنشاء",
  "printingManufacturersDialogUpdateSuccess": "تم تحديث الشركة المصنعة.",
  "printingManufacturersDialogCreateSuccess": "تم إنشاء الشركة المصنعة.",
  "printingManufacturersDialogUpdateError": "فشل تحديث الشركة المصنعة. حاول مرة أخرى.",
  "printingManufacturersDialogCreateError": "فشل إنشاء الشركة المصنعة. حاول مرة أخرى.",
  "printingManufacturersHeaderName": "الاسم",
  "printingManufacturersHeaderComment": "الملاحظة",
  "printingManufacturersHeaderActions": "الإجراءات"
```

**Step 4: Generate localization source**
Run the generator to compile:
`flutter gen-l10n`
Expected: Output succeeds, generating updated `AppLocalizations`.

**Step 5: Commit**
```bash
git add lib/l10n/app_en.arb lib/l10n/app_de.arb lib/l10n/app_ar.arb
git commit -m "i18n: add localization keys for printing manufacturers"
```

---

### Task 2: Add View Mode Preference Key to Env
Add the new settings preference key to the Env class.

**Files:**
*   Modify: `lib/core/env.dart`

**Step 1: Add key**
Find `keyPrintingCatalogVisibleColumns` around line 172 and append:
```dart
  static const String keyPrintingManufacturersViewMode = 'printing_manufacturers_view_mode';
```

**Step 2: Commit**
```bash
git add lib/core/env.dart
git commit -m "config: add printing manufacturers view mode preference key"
```

---

### Task 3: Redesign the PrintingManufacturersScreen
Refactor the file to implement a ConsumerStatefulWidget, incorporating:
1. Local search bar inside the AppBar (expanding dynamically).
2. Segmented views switcher.
3. List, Grid, and Table layouts responsive to all screen sizes (max width 1200px).
4. Polished transition animations with `AnimatedSwitcher` and `AnimatedSize`.
5. High-contrast semantic design using Hoomi colors.
6. Localization functions instead of hardcoded strings.

**Files:**
*   Modify: `lib/features/printing/ui/printing_manufacturers_screen.dart`

**Step 1: Replace implementation**
Write the complete code for `PrintingManufacturersScreen` implementing the design constraints.

**Step 2: Commit**
```bash
git add lib/features/printing/ui/printing_manufacturers_screen.dart
git commit -m "feat: redesign printing manufacturers screen to be responsive and support list/grid/table views"
```

---

### Task 4: Fix hardcoded strings in PrintingManufacturerFormDialog
Update form widgets to use strict localized strings.

**Files:**
*   Modify: `lib/features/printing/ui/widgets/printing_manufacturer_form_dialog.dart`

**Step 1: Replace hardcoded text**
Use `AppLocalizations.of(context)!` for all labels, headings, prompts, validation errors, and snackbar messages.

**Step 2: Commit**
```bash
git add lib/features/printing/ui/widgets/printing_manufacturer_form_dialog.dart
git commit -m "i18n: localise printing manufacturer form dialog"
```

---

### Task 5: Run Tests and Verify
Run the test suite to verify everything functions correctly.

**Step 1: Run tests**
Run command: `flutter test test/features/printing/ui/printing_manufacturers_screen_test.dart`
Expected: PASS
