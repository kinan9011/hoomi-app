# Phase 107 — Receipts Recognize + Pictures CRUD — SUMMARY

## Status: COMPLETE ✅

## Verification
- `flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/` → **No issues found!**
- `flutter test test/features/expenses/` → **All tests passed! (171)**

## Delivered
| Req | What |
|-----|------|
| MOD-10 | `ReceiptResult` freezed model (`amount`/`taxAmount` Int64String, `currency`, `merchant`, `date` YYYY-MM-DD, `categoryHint`, `confidence` 0..1). |
| API-10 | `ExpensesRepository.recognizeReceipt(filePath)` — multipart POST `/receipts/recognize`, field name `receipt`. |
| API-04 | Verified existing Phase 102 `fetchPictures`/`uploadPicture`/`deletePicture` + `PictureOut` (NOT re-added). New `TransactionPicturesController` (StateNotifier.family by txId) wraps them. |
| UI-10 | `TransactionPicturesGallery` widget (empty/loading/error/list, add gallery+camera, delete-confirm) wired into existing transaction detail screen. "Scan Receipt" button on transaction form → camera → `recognizeReceipt` → prefills amount/merchant/date. |

## Counts
- New tests: **12** (model 2, repo multipart 1, pictures controller 6, gallery widget 3)
- New models: 1 (`ReceiptResult`)
- New repo methods: 1 (`recognizeReceipt`)
- New controllers: 1 (`TransactionPicturesController`)
- New screens/widgets: 1 (`TransactionPicturesGallery`); 2 existing screens edited (detail + form)
- l10n keys added: 16 (app_en.arb template)

## Plugin
`image_picker: ^1.1.2` (already in pubspec, used by form screen). No new deps. Camera + gallery both supported.

## Deviations
- Pictures render as metadata cards (filename + mime + delete), NOT fetched remote images: openapi notes `storagePath` is server-relative and mobile must NOT request it directly. Thumbnail fetch would need a backend proxy endpoint that does not exist.
- Gallery embedded in existing detail screen via standalone `ConsumerWidget` (not a forked screen), per instructions.

## Commits
- `feat(107): receipt recognize + pictures CRUD UI`
- `test(107): ReceiptResult, recognizeReceipt, pictures controller + gallery`
- `docs(107): CONTEXT + SUMMARY`
