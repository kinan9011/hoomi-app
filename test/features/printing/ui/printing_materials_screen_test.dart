import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_materials_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _StubFilaments extends PrintingFilamentsController {
  _StubFilaments(List<FilamentOut> seed)
    : super(
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(
      status: PrintingFilamentsStatus.loaded,
      filaments: seed,
    );
  }

  Object? deleteError;

  @override
  Future<void> load() async {}

  // Mirrors the real controller: errors land in state and are rethrown.
  @override
  Future<void> deleteFilament(String id) async {
    if (deleteError != null) {
      state = state.copyWith(
        mutationStatus: PrintingFilamentMutationStatus.failure,
        error: deleteError,
      );
      throw deleteError!;
    }
    state = state.copyWith(
      filaments: state.filaments.where((f) => f.id != id).toList(),
      mutationStatus: PrintingFilamentMutationStatus.success,
    );
  }
}

final _seed = [
  FilamentOut(
    id: 'f1',
    name: 'Polymaker PolyTerra Charcoal Black Matte',
    material: 'PLA+ Silk',
    type: 'filament',
    diameter: 1.75,
    printTempMin: 190,
    printTempMax: 220,
    colors: const ['#222222'],
    manufacturer: const ManufacturerOut(
      id: 'm1',
      name: 'Polymaker International',
    ),
    manufacturerId: 'm1',
  ),
  FilamentOut(
    id: 'f2',
    name: 'Elegoo Standard Grey',
    material: 'Standard',
    type: 'resin',
    wavelength: 405,
  ),
];

Widget _wrap(_StubFilaments controller, {Locale? locale}) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (c, s) => const PrintingMaterialsScreen()),
    ],
  );
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingFilamentsControllerProvider.overrideWith((ref) => controller),
    ],
    child: MaterialApp.router(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
}

Future<void> _deleteFirst(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.more_vert).first);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Delete').last);
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('delete success shows the deleted snackbar', (tester) async {
    final controller = _StubFilaments(_seed);
    await tester.pumpWidget(_wrap(controller));
    await tester.pumpAndSettle();

    await _deleteFirst(tester);

    // The row's own context is gone after the delete; the snackbar must
    // still appear (regression: it used to be swallowed).
    expect(find.text('Material deleted'), findsOneWidget);
    expect(find.text('Elegoo Standard Grey'), findsOneWidget);
  });

  testWidgets('delete blocked by spools explains why instead of "deleted"', (
    tester,
  ) async {
    final controller = _StubFilaments(_seed)
      ..deleteError = const FilamentHasSpoolsException(
        message: 'Filament has linked spools',
      );
    await tester.pumpWidget(_wrap(controller));
    await tester.pumpAndSettle();

    await _deleteFirst(tester);

    expect(find.text('Material deleted'), findsNothing);
    expect(
      find.text(
        'This material is still used by spools. Delete or reassign them first.',
      ),
      findsOneWidget,
    );
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets('list + grid at phone width and 2x text: no overflow, '
        'localized type badge ($locale)', (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 2.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(_wrap(_StubFilaments(_seed), locale: locale));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final resin = locale.languageCode == 'de' ? 'Harz' : 'راتنج';
      expect(find.text(resin), findsOneWidget);

      await tester.tap(find.byIcon(Icons.grid_view));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text(resin), findsOneWidget);
    });
  }
}
