import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_catalog_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
  @override
  Future<ExternalFilamentPage> browseCatalog({
    String? q,
    int page = 1,
    int limit = 20,
    String? sourceId,
    String? material,
    String? manufacturer,
    double? diameter,
    double? densityMin,
    double? densityMax,
    String? color,
    CancelToken? cancelToken,
  }) async => const ExternalFilamentPage(items: [], total: 0, page: 1);
  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingSettingsController _seededSettings(
  PrintingRepository repo, {
  bool externalCatalogEnabled = false,
}) {
  final controller = PrintingSettingsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
  controller.state = controller.state.copyWith(
    status: PrintingSettingsStatus.loaded,
    settings: SettingsOut(externalCatalogEnabled: externalCatalogEnabled),
  );
  return controller;
}

Widget _app(
  PrintingCatalogController controller,
  PrintingSettingsController settings,
) => ProviderScope(
  overrides: [
    printingCatalogControllerProvider.overrideWith((ref) => controller),
    printingSettingsControllerProvider.overrideWith((ref) => settings),
  ],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(
      useMaterial3: false,
      splashFactory: NoSplash.splashFactory,
      extensions: [HoomiColors.light],
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const PrintingCatalogScreen(),
  ),
);

Widget _appEnabled(
  PrintingCatalogController controller,
  PrintingRepository repo,
) =>
    _app(controller, _seededSettings(repo, externalCatalogEnabled: true));

void main() {
  testWidgets('shows initial empty state and refresh action', (tester) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.empty,
    );
    await tester.pumpWidget(_appEnabled(controller, repo));
    await tester.pumpAndSettle();
    expect(find.text('No catalog entries yet'), findsOneWidget);
    expect(find.text('Refresh catalog'), findsWidgets);
  });

  testWidgets('renders populated catalog row and pagination controls', (
    tester,
  ) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.loaded,
      items: const [
        ExternalFilament(
          id: '1',
          name: 'PLA Pro',
          manufacturer: 'M',
          material: 'PLA',
        ),
      ],
      total: 21,
      totalPages: 2,
    );
    await tester.pumpWidget(_appEnabled(controller, repo));
    await tester.pumpAndSettle();
    expect(find.text('PLA Pro', skipOffstage: false), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
  });

  testWidgets('shows disabled-state deep link when external catalog is off',
      (tester) async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.loaded,
      items: const [
        ExternalFilament(
          id: '1',
          name: 'PLA Pro',
          manufacturer: 'M',
          material: 'PLA',
        ),
      ],
    );
    await tester.pumpWidget(
      _app(controller, _seededSettings(repo)),
    );
    await tester.pumpAndSettle();
    expect(find.text('External catalog disabled'), findsOneWidget);
    expect(find.byKey(const ValueKey('catalogEnableInSettings')), findsOneWidget);
  });
}
