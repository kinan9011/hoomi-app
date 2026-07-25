# Deferred Items

- Full `dart run build_runner build --delete-conflicting-outputs` is blocked by the pre-existing `ExternalFilament.externalId` non-nullable generated-model error in `lib/features/printing/models/printing_models.dart:1082`. The database generator output was still produced; unrelated generated/source changes were left untouched.
- `migrations_test.dart` retains its pre-existing analyzer warning that imports `sqlite3` without a direct pubspec dependency. The migration tests pass, and dependency cleanup is outside plan 164-04.
