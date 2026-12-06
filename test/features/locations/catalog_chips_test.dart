import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/location_catalog_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/catalog_chips.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('emits raw catalog keys when chips are selected', (tester) async {
    List<String>? itemTypes;
    List<String>? assignedModules;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationCatalogProvider.overrideWith(
            (ref) => _StubCatalogController(),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: CatalogChips(
              itemTypes: const [],
              assignedModules: const [],
              onItemTypesChanged: (value) => itemTypes = value,
              onAssignedModulesChanged: (value) => assignedModules = value,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Spool'));
    await tester.tap(find.text('3D Printing'));

    expect(itemTypes, ['spool']);
    expect(assignedModules, ['3d-printing']);
  });
}

class _StubCatalogController extends LocationCatalogController {
  _StubCatalogController() : super(repository: LocationsRepository(Dio())) {
    state = const LocationCatalogState(
      catalog: LocationCatalog(
        modules: [
          ItemTypeSpecGroup(
            moduleId: '3d-printing',
            name: '3D Printing',
            types: [ItemTypeSpec(key: 'spool', label: 'Spool')],
          ),
        ],
      ),
      isLoading: false,
      loaded: true,
    );
  }
}
