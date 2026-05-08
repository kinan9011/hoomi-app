---
phase: 1
plan: 01-02-update-dependencies-assets
type: execute
wave: 2
depends_on:
  - 01-01-clean-project-structure
files_modified:
  - pubspec.yaml
  - pubspec.lock
  - assets/images/
  - macos/Flutter/GeneratedPluginRegistrant.swift
autonomous: true
requirements:
  - FOUND-03
  - FOUND-04
---

<objective>
Update `pubspec.yaml` to the MVP dependency stack, remove the generated API path dependency, create the expected asset directory, and refresh dependency resolution.
</objective>

<requirements_addressed>
FOUND-03, FOUND-04
</requirements_addressed>

<must_haves>
<truths>
- `hoomi_api` path dependency must be removed.
- `http` must be removed because Dio is the HTTP client for the MVP.
- MVP packages for Riverpod codegen, GoRouter, Dio, Drift, models, payments, scanner, charts, image handling, QR, fonts, localization, and UI utilities must be present.
</truths>
</must_haves>

<threat_model>
<assets>
- dependency graph
- generated plugin registrant files
- platform project configuration
</assets>
<threats>
- MEDIUM: Dependency update may leave stale generated API references in `pubspec.lock`.
- MEDIUM: Plugin additions may update platform registrants; those changes are expected but must be reviewed.
</threats>
<mitigations>
- Run `flutter pub get`.
- Verify `pubspec.yaml` and `pubspec.lock` contain no `hoomi_api`.
- Review generated plugin registrant changes for dependency-driven updates only.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Replace dependency sections with MVP stack</title>
<read_first>
- `pubspec.yaml`
- `.planning/REQUIREMENTS.md`
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md`
</read_first>
<action>
Edit `pubspec.yaml` so the top metadata is:

```yaml
name: hoomi_app
description: "Hoomi - Home Inventory Management"
publish_to: 'none'
version: 1.0.0+1
```

Keep the existing SDK constraint unless dependency resolution requires a compatible lower bound. Dependencies must include:
`flutter`, `flutter_localizations`, `flutter_riverpod: ^2.6.1`, `riverpod_annotation: ^2.6.1`, `go_router: ^14.8.1`, `dio: ^5.7.0`, `drift: ^2.22.1`, `sqlite3_flutter_libs: ^0.5.28`, `path_provider: ^2.1.5`, `path: ^1.9.1`, `flutter_secure_storage: ^10.0.0`, `freezed_annotation: ^2.4.4`, `json_annotation: ^4.9.0`, `in_app_purchase: ^3.2.0`, `mobile_scanner: ^6.0.2`, `fl_chart: ^0.70.2`, `image_picker: ^1.1.2`, `qr_flutter: ^4.1.0`, `url_launcher: ^6.3.1`, `google_fonts: ^6.2.1`, `intl: ^0.20.2`, `shimmer: ^3.0.0`, `cupertino_icons: ^1.0.8`, `pinput: ^6.0.2`, `cached_network_image: ^3.4.1`, and `connectivity_plus: ^6.1.4`.

Dev dependencies must include:
`flutter_test`, `flutter_lints: ^6.0.0`, `mocktail: ^1.0.5`, `build_runner: ^2.4.13`, `freezed: ^2.5.7`, `json_serializable: ^6.8.0`, `riverpod_generator: ^2.6.3`, and `drift_dev: ^2.22.1`.

Remove `hoomi_api`, `http`, and `shared_preferences` unless another preserved file still needs `shared_preferences`.
</action>
<acceptance_criteria>
- `grep -q "riverpod_annotation:" pubspec.yaml` exits 0.
- `grep -q "drift:" pubspec.yaml` exits 0.
- `grep -q "in_app_purchase:" pubspec.yaml` exits 0.
- `grep -q "mobile_scanner:" pubspec.yaml` exits 0.
- `grep -q "fl_chart:" pubspec.yaml` exits 0.
- `grep -q "image_picker:" pubspec.yaml` exits 0.
- `grep -q "url_launcher:" pubspec.yaml` exits 0.
- `! grep -q "hoomi_api" pubspec.yaml` exits 0.
- `! grep -q "^  http:" pubspec.yaml` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add asset directory declarations</title>
<read_first>
- `pubspec.yaml`
- `assets/`
</read_first>
<action>
Create `assets/images/`.

Update the Flutter section to keep:

```yaml
flutter:
  generate: true
  uses-material-design: true
  assets:
    - assets/
    - assets/images/
```
</action>
<acceptance_criteria>
- `test -d assets/images` exits 0.
- `grep -q "assets/images/" pubspec.yaml` exits 0.
- `grep -q "uses-material-design: true" pubspec.yaml` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Refresh resolved dependencies</title>
<read_first>
- `pubspec.yaml`
- `pubspec.lock`
</read_first>
<action>
Run `flutter pub get`. Review `pubspec.lock` and generated platform registrants for expected dependency changes. Do not manually edit `pubspec.lock`.
</action>
<acceptance_criteria>
- `flutter pub get` exits 0.
- `test -f pubspec.lock` exits 0.
- `! grep -q "hoomi_api" pubspec.lock` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter pub get`
- `grep -q "riverpod_annotation:" pubspec.yaml`
- `! grep -q "hoomi_api" pubspec.yaml`
- `! grep -q "hoomi_api" pubspec.lock`
</verification>

<success_criteria>
- Dependency stack matches the MVP plan.
- Asset directories are declared and present.
- The old generated API package is no longer part of the dependency graph.
</success_criteria>
