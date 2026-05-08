# Stack Research: Hoomi Flutter App MVP

Source: `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Chosen Stack

- Flutter 3.x for Android, iOS, Linux, Windows, and macOS.
- Riverpod with code generation for app state and providers.
- GoRouter for navigation and authenticated shell routes.
- Dio for REST API calls.
- Drift with sqlite3/path_provider/path for local cache.
- freezed and json_serializable for typed models.
- flutter_secure_storage for tokens.
- in_app_purchase for native mobile purchases.
- url_launcher for Stripe checkout on desktop.
- mobile_scanner for barcode and QR scanning.
- fl_chart for dashboard/analytics charts.
- image_picker and cached_network_image for item photos.
- qr_flutter for label generation.
- google_fonts and existing Hoomi theme tokens for UI.
- intl and Flutter gen-l10n for English/Arabic localization.

## Implementation Notes

- Run `dart run build_runner build --delete-conflicting-outputs` after model/provider changes.
- Keep generated files consistent with freezed, json_serializable, Riverpod, and Drift.
- Payment code must branch by platform: native store APIs on mobile, Stripe URL launch on desktop.
- Scanner and image picker require platform permissions during implementation.
