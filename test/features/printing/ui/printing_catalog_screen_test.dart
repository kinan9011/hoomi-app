import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_catalog_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
  @override
  Future<ExternalFilamentPage> browseCatalog({
    String? q,
    int page = 1,
    int limit = 20,
    CancelToken? cancelToken,
  }) async => const ExternalFilamentPage(items: [], total: 0, page: 1);
  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _app(PrintingCatalogController controller) => ProviderScope(
  overrides: [
    printingCatalogControllerProvider.overrideWith((ref) => controller),
  ],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const PrintingCatalogScreen(),
  ),
);

void main() {
  testWidgets('shows initial empty state and refresh action', (tester) async {
    final controller = PrintingCatalogController(
      repository: _Repo(),
      cancelToken: CancelToken(),
    );
    controller.state = controller.state.copyWith(
      status: PrintingCatalogStatus.empty,
    );
    await tester.pumpWidget(_app(controller));
    expect(find.text('No catalog entries yet'), findsOneWidget);
    expect(find.text('Refresh catalog'), findsWidgets);
  });

  testWidgets('renders populated catalog row and pagination controls', (
    tester,
  ) async {
    final controller = PrintingCatalogController(
      repository: _Repo(),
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
    await tester.pumpWidget(_app(controller));
    expect(find.text('PLA Pro'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsNWidgets(2));
  });
}
