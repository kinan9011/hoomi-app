import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/shell/widgets/quick_create_sheet.dart';
import 'package:hoomi_app/features/utilities/data/utilities_meters_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_reading_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockUtilitiesRepository extends Mock implements UtilitiesRepository {}

/// Meters controller frozen on one meter; never hits the network.
class _StubMetersController extends UtilitiesMetersController {
  _StubMetersController()
    : super(
        repository: _MockUtilitiesRepository(),
        cancelToken: CancelToken(),
      ) {
    state = const UtilitiesMetersState(
      status: UtilitiesMetersStatus.loaded,
      meters: [
        MeterOut(
          id: 'm1',
          groupId: 'g1',
          name: 'Kitchen power',
          type: MeterType.electricity,
          unit: 'kWh',
        ),
      ],
      meterStatsById: {},
      isLoadingStats: false,
    );
  }

  @override
  Future<void> load() async {}
}

Widget _app({required Locale locale, double textScale = 1.0}) {
  return ProviderScope(
    overrides: [
      utilitiesMetersControllerProvider.overrideWith(
        (ref) => _StubMetersController(),
      ),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              builder: (_) => const QuickCreateSheet(
                canItems: true,
                canLocations: true,
                canTags: true,
                canPantryFood: true,
                canPantrySupplies: true,
                canShopping: true,
                canRecipes: true,
                canWardrobe: true,
                canExpenses: true,
                canSubscriptionTracker: true,
                canPrinting: true,
                canUtilities: true,
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
}

void main() {
  // Every cell used to be 80dp wide: long German/Arabic labels wrapped one
  // letter per line and twelve cells overflowed short screens.
  for (final (locale, scale) in [
    (const Locale('de'), 1.0),
    (const Locale('de'), 2.0),
    (const Locale('ar'), 2.0),
  ]) {
    testWidgets('all twelve cells fit a 320dp phone in $locale at $scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_app(locale: locale, textScale: scale));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byIcon(Icons.speed_outlined), findsOneWidget);
    });
  }

  testWidgets('meter reading: picking a meter opens the reading form', (
    tester,
  ) async {
    await tester.pumpWidget(_app(locale: const Locale('en')));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byIcon(Icons.speed_outlined));
    await tester.tap(find.byIcon(Icons.speed_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kitchen power'));
    await tester.pumpAndSettle();

    // Before the fix the quick-create sheet's (unmounted) context was
    // reused here, so this form never appeared.
    expect(find.byType(UtilitiesReadingFormSheet), findsOneWidget);
  });
}
