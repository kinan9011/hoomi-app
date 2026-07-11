# Phase 107 — Receipts Recognize + Pictures CRUD

## Goal
Multipart receipt recognition + transaction pictures sub-resource UI.

## Backend (source of truth, READ-ONLY)
`Hoomi-Test/.../expenses/docs/api/openapi.yaml`

- `POST /expenses/receipts/recognize` — multipart field `receipt` (binary image ≤10MB) → `ReceiptResult`.
- `ReceiptResult`: required `amount` (Int64String), `currency`, `merchant`, `date` (YYYY-MM-DD string), `categoryHint`, `confidence` (float 0..1); optional `taxAmount` (Int64String).
- Pictures routes (Phase 102, DO NOT re-add): `GET/POST /transactions/{id}/pictures`, `DELETE /transactions/{id}/pictures/{pictureId}`. `PictureOut` model + `fetchPictures`/`uploadPicture`/`deletePicture` already exist.

## What this phase adds
- `ReceiptResult` freezed model (MOD-10).
- `recognizeReceipt(filePath)` repository method (API-10, multipart field `receipt`).
- `TransactionPicturesController` (StateNotifier.family by txId) — load/upload/delete.
- `TransactionPicturesGallery` widget — gallery + empty state + delete-confirm. Wired into existing transaction detail screen (placeholder at line 260).
- "Scan receipt" affordance on transaction form → `image_picker` → `recognizeReceipt` → prefill amount/merchant/date fields.
- l10n keys (app_en.arb template only; ar/de untranslated allowed).

## Plugins
`image_picker: ^1.1.2` + `file_picker: ^8.0.3` already in pubspec and used by form screen. No new deps.

## Notes
- `storagePath` is server-relative; backend says mobile must NOT request it directly → gallery shows filename/size/mime cards, not remote image fetch.
- Follow patterns: `tags_list_controller.dart` (list StateNotifier), `expenses_tags_screen_test.dart` (widget test), `importPreview` (multipart repo).
