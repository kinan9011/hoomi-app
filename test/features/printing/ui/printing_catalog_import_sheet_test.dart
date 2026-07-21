import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_catalog_import_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
  Object? error;
  @override
  Future<FilamentOut> importCatalogEntry(
    String id,
    ExternalFilamentImportRequest request, {
    CancelToken? cancelToken,
  }) async {
    if (error != null) throw error!;
    return FilamentOut(
      id: 'new',
      name: request.name ?? 'Imported',
      material: request.material ?? 'PLA',
    );
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ExternalFilament _item() => const ExternalFilament(
  id: 'ext-1',
  name: 'PLA Pro',
  manufacturer: 'Maker',
  material: 'PLA',
  density: 1.24,
  diameter: 1.75,
  colorHex: '#ff0000',
);

Widget _app(_Repo repo) => ProviderScope(
  overrides: [printingRepositoryProvider.overrideWithValue(repo)],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: PrintingCatalogImportSheet(item: _item())),
  ),
);

void main() {
  testWidgets('renders catalog preview values', (tester) async {
    await tester.pumpWidget(_app(_Repo()));
    expect(find.text('Maker'), findsOneWidget);
    expect(find.text('PLA'), findsOneWidget);
    expect(find.text('1.24'), findsOneWidget);
    expect(find.text('1.8'), findsOneWidget);
  });

  testWidgets('shows duplicate validation banner and keeps sheet open', (
    tester,
  ) async {
    final repo = _Repo()
      ..error = const ValidationException(
        message: 'external id already exists',
      );
    await tester.pumpWidget(_app(repo));
    await tester.ensureVisible(find.text('Import filament').last);
    await tester.tap(find.text('Import filament').last);
    await tester.pump();
    expect(
      find.text('This catalog entry is already linked to a filament'),
      findsOneWidget,
    );
    expect(
      find.text('Open the existing material or choose another catalog entry.'),
      findsOneWidget,
    );
  });
}
