import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_filter_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _StubManufacturers extends PrintingManufacturersController {
  _StubManufacturers()
    : super(
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
      );

  @override
  Future<void> load() async {}
}

void main() {
  testWidgets('German labels, locale diameter, empty custom material → '
      'no material filter', (tester) async {
    String? appliedMaterial = 'unset';
    double? appliedDiameter;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          printingManufacturersControllerProvider.overrideWith(
            (ref) => _StubManufacturers(),
          ),
        ],
        child: MaterialApp(
          locale: const Locale('de'),
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: PrintingCatalogFilterSheet(
              initialMaterial: null,
              initialManufacturer: null,
              initialDiameter: null,
              onApply: ({material, manufacturer, diameter}) {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Eigenes…'), findsOneWidget);
    expect(find.text('1,75 mm'), findsOneWidget);
    expect(find.text('Custom...'), findsNothing);

    // Rebuild with a capturing callback.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          printingManufacturersControllerProvider.overrideWith(
            (ref) => _StubManufacturers(),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: PrintingCatalogFilterSheet(
              initialMaterial: null,
              initialManufacturer: null,
              initialDiameter: null,
              onApply: ({material, manufacturer, diameter}) {
                appliedMaterial = material;
                appliedDiameter = diameter;
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Custom…'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2.85 mm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply Filters'));
    await tester.pumpAndSettle();

    expect(appliedMaterial, isNull);
    expect(appliedDiameter, 2.85);
  });
}
