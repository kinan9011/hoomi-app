# Expenses V2 Transaction Form — Design

**Date:** 2026-07-29
**Status:** Approved — pending plan
**Scope:** Port `TransactionFormV2.vue` feature surface into the Flutter `expenses_transaction_form_screen.dart` and wire it to the existing Expenses API (v1.0.0 with Phase 102 splits extension).

## Goal

Bring the Flutter add/edit transaction form to parity with the Vue `TransactionFormV2` so users on both clients can perform the same flows: 4-way transaction type, leaf-account + grouped-category selectors, transfer destination + cross-currency amount, datetime pick, tags, GPS + manual location, template prefill + autocomplete, comment with template suggestions, split-transaction editor, picture gallery (edit) + queue (create), receipt scan, "Save and add another".

## Non-goals

- Building a true Leaflet-style map picker (deferred — using GPS + manual lat/lng).
- Drag-to-reorder tag chips, envelope/budget selection from the form, or multi-currency UX beyond `destAmount`.
- Backend changes — every endpoint already exists in `openapi.yaml`.

## Architecture

Single-file rewrite of the form screen with one tiny private widget. No new dependencies. One repository method added.

### Data flow

```
Form (ConsumerStatefulWidget, local setState)
  ├── watches: accountList, categoryList, tagGroupsList, templatesList,
  │            templatesMatch(family), transactionPictures(family, edit)
  ├── reads:   transactionForm (save), expensesRepository (createWithSplits, upload)
  └── on submit:
        ├── builds TransactionCreate | TransactionCreateWithSplits | TransactionUpdate
        ├── POST/PATCH → repository
        ├── assignTransactionTags(txId, tagIds) when tags shown
        ├── upload queued XFiles one-by-one → pictures (create mode)
        └── reset (save-and-add-another) | pop (save)
```

### State

- **Local (setState)**: `selectedType`, `accountId`, `categoryId`, `destAccountId`, `amount`, `destAmount`, `transactionTime`, `tagIds: List<String>`, `comment`, `geoLat`, `geoLng`, `locationName`, `splitEnabled`, `splitLines: List<({String? catId, String amount})>`, `queuedPictures: List<XFile>`, `_saveAndAddAnother: bool`, `_amountError`, `_destAccountError`, `_destAmountError`, `_dateError`, `_splitInvalid`.
- **Riverpod**: account/category/tag/template/picture lists + template-match suggestions.

### Files touched

| File | Action | Approx. delta |
|---|---|---|
| `lib/features/expenses/ui/expenses_transaction_form_screen.dart` | Rewrite | ~800 → ~760 |
| `lib/features/expenses/data/expenses_repository.dart` | Add `createTransactionWithSplits` | +18 |
| `lib/l10n/app_en.arb` / `app_de.arb` / `app_ar.arb` | Add strings | +32 each |
| `lib/l10n/app_localizations*.dart` | Regenerate via `flutter gen-l10n` | n/a |

No new pubspec dependencies. The form uses `image_picker`, `file_picker`, `intl`, `go_router`, `flutter_riverpod` — all already present. `geolocator` is **not** in pubspec.lock, so the form exposes manual lat/lng + location-name text fields only. Adding a "Use current location" button is deferred until `geolocator` lands.

## Form layout

Top → bottom, create mode (some fields hidden in edit):

1. **Template selector** (create only) — DropdownButton over `templatesList`. Applies type, account, category, amount, dest, tagIds, comment when chosen.
2. **Type segmented toggle** — 4 buttons (modify balance / income / expense / transfer). Disabled in edit mode.
3. **Amount + Calculator** — Reuse existing `_CalculatorModal`.
4. **Account dropdown** — leaf accounts only (accounts that are not a parent of any other account).
5. **Category dropdown** — grouped by parent (income/expense only). None-option supported.
6. **Destination account dropdown** — leaf accounts excluding source (transfer only).
7. **Destination amount** — text field, shown only when transfer AND source/dest currencies differ.
8. **Date/Time** — chained `showDatePicker` → `showTimePicker`. Stored as ms epoch.
9. **Tags** — `Wrap` of `FilterChip`s + "Add tag" button opening a bottom sheet with searchable list grouped by tag group.
10. **Location** — manual lat/lng TextFields, location name TextField, "lat, lng set" badge with × clear. (No GPS button — `geolocator` not present.)
11. **Comment** — Multiline TextField (max 1000) with debounced (500ms) template-autocomplete overlay above.
12. **Split transaction** — Toggle + dynamic lines (category dropdown + amount field + remove button). Footer shows remaining amount + invalid-sum warning. Income/expense only.
13. **Picture upload** — Edit mode: existing `TransactionPicturesGallery` widget. Create mode: dashed dropzone queuing XFiles locally, uploaded after save returns an ID.
14. **Receipt scan** — Keep existing scan button + extracted-field prefill.
15. **Submit bar** — Cancel + Save (+ "Save and add another" in create mode). "Save and add another" stays on the screen with reset state.

## Type-specific field visibility

| Field | modify_balance | income | expense | transfer | edit-mode override |
|---|---|---|---|---|---|
| Account | ✓ | ✓ | ✓ | ✓ | ✓ (always) |
| Category | – | ✓ | ✓ | – | ✓ (only when income/expense) |
| Destination account | – | – | – | ✓ | – |
| Destination amount | – | – | – | cross-ccy only | – |
| Tags | – | ✓ | ✓ | – | ✓ (only when income/expense) |
| Split toggle | – | ✓ | ✓ | – | – |
| Pictures | ✓ | ✓ | ✓ | ✓ | ✓ (always) |

## Validation (single `_validate`)

- `amount > 0` (handles comma→dot, multiple separators — matches Vue `parseAmountInput`).
- `accountId` non-empty AND in `leafAccounts`.
- `transactionTime` parseable.
- Transfer: `destAccountId` set AND ≠ source; cross-currency ⇒ `destAmount > 0`.
- Splits: enabled ⇒ sum equals parent amount (±0.001).
- All errors cleared on `onChanged`.

## API additions

```dart
// expenses_repository.dart
Future<TransactionOut> createTransactionWithSplits(
  TransactionCreateWithSplits request, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(() => _dio.post<Map<String, dynamic>>(
    ExpensesApiPaths.transactions,
    data: request.toJson(),
    cancelToken: cancelToken,
  ));
  return TransactionOut.fromJson(response.data ?? const {});
}
```

No backend changes. The `POST /api/v1/expenses/transactions` endpoint already accepts `TransactionCreateWithSplits` per `openapi.yaml` lines 384–393.

## i18n (new strings — 32 per locale)

`expensesTransactionTypeModifyBalance`, `expensesFormTemplateSelector`, `expensesFormUseTemplate`, `expensesFormTemplateNone`, `expensesFormAccountNone`, `expensesFormCategoryNone`, `expensesFormDestAccountLabel`, `expensesFormDestAmountLabel`, `expensesFormDateTimeLabel`, `expensesFormTimeLabel`, `expensesFormTagsLabel`, `expensesFormTagsAddAction`, `expensesFormTagsEmpty`, `expensesFormLocationSet`, `expensesFormLocationCurrent`, `expensesFormLocationLatitudeLabel`, `expensesFormLocationLongitudeLabel`, `expensesFormLocationNameLabel`, `expensesFormLocationClear`, `expensesFormCommentCounter`, `expensesFormSplitToggle`, `expensesFormSplitAddLine`, `expensesFormSplitRemove`, `expensesFormSplitRemaining`, `expensesFormSplitInvalidSum`, `expensesFormPicturesQueueUploadError`, `expensesFormSaveAndAddAnother`, `expensesFormErrorDestAccountSame`, `expensesFormErrorDestAmountInvalid`, `expensesFormErrorDateInvalid`, `expensesFormErrorAccountInvalid`, `expensesTransactionTypeLockedHint`.

DE and AR translations: copy English values initially (Phase requirement: keys present in all locales). Real translations follow up via the localisation workflow.

## Risks & mitigations

- **Template autocomplete spam**: debounce with `Timer(500ms)` cancelled on every keystroke and on dispose.
- **Picture upload partial failures**: toast count of failed uploads; don't block the save.
- **Edit-mode type lock**: backend `PATCH /transactions/{id}` ignores `type`. UI disables the toggle; helper text shown ("Locked while editing").
- **Cross-currency dest amount**: only required when source/dest currencies differ.
- **No GPS**: form exposes manual lat/lng only. Adding GPS is deferred until `geolocator` lands in pubspec.

## Verification

1. `flutter analyze` passes (no new warnings).
2. `flutter test test/features/expenses/` — unit tests for `parseAmountInput` and split-sum validation.
3. Manual smoke (golden path): create income/expense/transfer/modify_balance; edit each; toggle split; add tags; set GPS location; scan receipt; save-and-add-another.
4. Visual regression: existing `expenses_transaction_form_screen_test.dart` (if present) re-baselined.

## Out of scope (deferred)

- Real map picker (`flutter_map` / `google_maps` — Phase 111 ban).
- Inline picture cropping / multi-image preview.
- Drag-to-reorder inside tag picker (uses existing sort order from API).
- AI receipt review dialog (separate Phase 107 work).