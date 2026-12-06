// Phase 111 — UI-14 format preferences screen smoke test.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/format_preferences_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_format_preferences_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

void main() {
  testWidgets('renders form once preferences load', (tester) async {
    const fp = FormatPreferences(
      dateFormat: 'yyyy-MM-dd',
      timeFormat: TimeFormat.h24,
      numberFormat: '1,234.56',
      firstDayOfWeek: FirstDayOfWeek.monday,
      calendarSystem: CalendarSystem.gregorian,
      decimalPrecision: 2,
      negativeFormat: NegativeFormat.minus,
      fiscalYearStart: 0,
    );
    final repo = _StubRepo(fp);
    await tester.pumpWidget(
      _wrap(const ExpensesFormatPreferencesScreen(), [
        formatPreferencesControllerProvider.overrideWith(
          (ref) => _StubController(_Loaded(fp), repo),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    expect(find.text('yyyy-MM-dd'), findsAtLeastNWidgets(1));
    expect(find.text('1,234.56'), findsAtLeastNWidgets(1));
  });

  testWidgets('previews the backend default tokens and its grouping style', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    // Backend factory default (`DD/MM/YYYY`, negativeFormat "" → none).
    const fp = FormatPreferences(
      dateFormat: 'DD/MM/YYYY',
      timeFormat: TimeFormat.h24,
      numberFormat: '1 234,56',
      firstDayOfWeek: FirstDayOfWeek.monday,
      calendarSystem: CalendarSystem.gregorian,
      decimalPrecision: 2,
      negativeFormat: NegativeFormat.none,
    );
    await tester.pumpWidget(
      _wrap(const ExpensesFormatPreferencesScreen(), [
        formatPreferencesControllerProvider.overrideWith(
          (ref) => _StubController(_Loaded(fp), _StubRepo(fp)),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    expect(find.text('01/08/2026'), findsOneWidget);
    expect(find.text('123 456,79'), findsOneWidget);
    // Unset negative format previews as the backend default (minus).
    expect(find.text('-123 456,79'), findsOneWidget);
    // Only the two real negative styles are offered.
    expect(find.widgetWithText(HChip, '10'), findsNothing);
  });

  testWidgets('renders loading state when no preferences yet', (tester) async {
    final repo = _StubRepo(null);
    await tester.pumpWidget(
      _wrap(const ExpensesFormatPreferencesScreen(), [
        formatPreferencesControllerProvider.overrideWith(
          (ref) =>
              _StubController(const FormatPreferencesState.initial(), repo),
        ),
      ]),
    );
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}

class _Loaded extends FormatPreferencesState {
  const _Loaded(this.pref)
    : super(
        status: FormatPreferencesStatus.loaded,
        preferences: null,
        error: null,
      );
  // ignore: unused_element_parameter
  final FormatPreferences pref;
}

class _StubController extends FormatPreferencesController {
  _StubController(FormatPreferencesState initial, ExpensesRepository repo)
    : super(repository: repo, cancelToken: CancelToken()) {
    state = initial is _Loaded
        ? const FormatPreferencesState(
            status: FormatPreferencesStatus.loaded,
            preferences: null,
            error: null,
          ).copyWith(
            preferences: (initial as dynamic).pref as FormatPreferences,
          )
        : initial;
  }
}

class _StubRepo extends ExpensesRepository {
  _StubRepo(this._fp) : super(Dio());
  final FormatPreferences? _fp;
  @override
  Future<FormatPreferences> fetchFormatPreferences({
    CancelToken? cancelToken,
  }) async => _fp!;
  @override
  Future<FormatPreferences> setFormatPreferences(
    FormatPreferences request, {
    CancelToken? cancelToken,
  }) async => request;
}
