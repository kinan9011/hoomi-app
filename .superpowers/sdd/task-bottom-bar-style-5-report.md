# Task 5 Report

## Test

- Added `test/features/shell/hoomi_bottom_bar_test.dart`.
- Reused `AppTheme.buildTheme` and its real `HoomiColors` extension instead of subclassing `HoomiColors`.
- Loaded the real English localizer with `AppLocalizations.delegate.load(const Locale('en'))`.
- Used `MaterialApp` + `Scaffold` and disabled Google Fonts in setup.
- Material creates unrelated `CustomPaint` internals, so the assertion targets `CustomPaint` widgets with a non-null painter. This preserves the intent: the notched arch painter is absent.

## RED

Command:

```text
flutter test test/features/shell/hoomi_bottom_bar_test.dart
```

Key output:

```text
Expected: no matching candidates
Actual: Found 3 widgets with type "CustomPaint"
00:01 +0 -1: Some tests failed.
```

## GREEN

Command:

```text
flutter test test/features/shell/hoomi_bottom_bar_test.dart
```

Output:

```text
00:00 +0: flat style does not paint the notched arch
00:01 +1: All tests passed!
```

## Analyzer

Command:

```text
flutter analyze
```

Result: failed with 525 pre-existing issues, including unrelated calendar, dashboard, food, items, printing, search, and shopping test errors. No issue referenced either changed file.

## Regression

Command:

```text
flutter test test/features/shell/ test/core/theme/
```

Result: 33 tests passed and 2 unrelated existing shell tests failed:

```text
drawer_filter_test.dart: expected empty, actual [RouteSpec]
quick_create_fab_test.dart QC-02: expected no FloatingActionButton, found 1
00:04 +33 -2: Some tests failed.
```

The new bottom-bar test passed within this run.

## Self-review

- Flat style uses `Container` + transparent `Material`, with no custom painter.
- All `bottomNavDestinations` render as `InkWell` tabs.
- Scanner control remains centered and routes to `Routes.scan_`.
- Selected colors and labels match the notched tab implementation.
