import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_manufacturers_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required PrintingManufacturersController controller,
  Locale? locale,
}) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (c, s) => const PrintingManufacturersScreen(),
      ),
    ],
  );
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingManufacturersControllerProvider.overrideWith((ref) => controller),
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

PrintingRepository _repo() => PrintingRepository(_MockDio());

class _StubManufacturers extends PrintingManufacturersController {
  _StubManufacturers({
    required super.repository,
    required super.cancelToken,
    required List<ManufacturerOut> seed,
  }) : super() {
    state = state.copyWith(
      status: seed.isEmpty
          ? PrintingManufacturersStatus.empty
          : PrintingManufacturersStatus.loaded,
      manufacturers: seed,
    );
  }

  ManufacturerCreate? lastCreate;
  ManufacturerUpdate? lastUpdate;
  Object? deleteError;
  String? lastDeleteId;

  @override
  Future<ManufacturerOut> createManufacturer(ManufacturerCreate request) async {
    lastCreate = request;
    final created = ManufacturerOut(
      id: 'mfr-new',
      name: request.name,
      comment: request.comment,
      emptySpoolWeight: request.emptySpoolWeight,
    );
    state = state.copyWith(
      manufacturers: [...state.manufacturers, created],
      mutationStatus: PrintingManufacturersMutationStatus.success,
    );
    return created;
  }

  @override
  Future<ManufacturerOut> updateManufacturer(
    String id,
    ManufacturerUpdate request,
  ) async {
    lastUpdate = request;
    final updated = ManufacturerOut(
      id: id,
      name: request.name,
      comment: request.comment,
      emptySpoolWeight: request.emptySpoolWeight,
    );
    state = state.copyWith(
      manufacturers: state.manufacturers
          .map((m) => m.id == id ? updated : m)
          .toList(growable: false),
      mutationStatus: PrintingManufacturersMutationStatus.success,
    );
    return updated;
  }

  @override
  Future<void> deleteManufacturer(String id) async {
    lastDeleteId = id;
    if (deleteError != null) throw deleteError!;
    state = state.copyWith(
      manufacturers: state.manufacturers
          .where((m) => m.id != id)
          .toList(growable: false),
      mutationStatus: PrintingManufacturersMutationStatus.success,
    );
  }
}

void main() {
  testWidgets('renders list, create, edit, delete', (tester) async {
    final controller = _StubManufacturers(
      repository: _repo(),
      cancelToken: CancelToken(),
      seed: const [
        ManufacturerOut(id: 'mfr-1', name: 'Polymaker'),
        ManufacturerOut(
          id: 'mfr-2',
          name: 'Prusament',
          comment: 'Premium PETG',
        ),
      ],
    );

    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    // List rendered
    expect(find.text('Polymaker'), findsOneWidget);
    expect(find.text('Prusament'), findsOneWidget);
    expect(find.text('Premium PETG'), findsOneWidget);

    // ── CREATE ───────────────────────────────────────────────────────
    // Open via the AppBar add icon (action index 0; the action icons live
    // in the app bar — there is also a FAB).
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pumpAndSettle();

    // Form dialog visible
    expect(find.text('Create Manufacturer'), findsOneWidget);

    // Fill required name
    await tester.enterText(
      find.byKey(const ValueKey('manufacturerName')),
      'eSun',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('manufacturerSubmitBtn')));
    await tester.pumpAndSettle();

    expect(controller.lastCreate, isNotNull);
    expect(controller.lastCreate!.name, 'eSun');
    // Created row appears
    expect(find.text('eSun'), findsOneWidget);

    // ── EDIT ─────────────────────────────────────────────────────────
    await tester.tap(find.text('Polymaker'));
    await tester.pumpAndSettle();

    expect(find.text('Edit Manufacturer'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('manufacturerName')),
      'Polymaker2',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('manufacturerSubmitBtn')));
    await tester.pumpAndSettle();

    expect(controller.lastUpdate, isNotNull);
    expect(controller.lastUpdate!.name, 'Polymaker2');
    expect(find.text('Polymaker2'), findsOneWidget);

    // ── DELETE via popup menu ────────────────────────────────────────
    // Scroll the first row into view, then tap its trailing menu icon.
    await tester.scrollUntilVisible(
      find.text('Polymaker2'),
      100,
      // The search field has its own Scrollable.
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    final menuFinder = find.byIcon(Icons.more_vert).first;
    expect(menuFinder, findsOneWidget);
    await tester.tap(menuFinder);
    await tester.pumpAndSettle();

    // Tap Delete in the menu.
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();

    // Confirm dialog — the FilledButton is labeled 'Delete'.
    final confirmBtn = find.widgetWithText(FilledButton, 'Delete');
    expect(confirmBtn, findsOneWidget);
    await tester.tap(confirmBtn);
    await tester.pumpAndSettle();

    expect(controller.lastDeleteId, isNotNull);
    expect(controller.lastDeleteId, anyOf('mfr-1', 'mfr-2'));
  });

  testWidgets('Phase 149: ManufacturerFormDialog shows externalId field', (
    tester,
  ) async {
    final controller = _StubManufacturers(
      repository: _repo(),
      cancelToken: CancelToken(),
      seed: const [],
    );

    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    // Open add dialog.
    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pumpAndSettle();

    expect(find.text('External ID'), findsOneWidget);
  });

  testWidgets('empty state shown when no manufacturers', (tester) async {
    final controller = _StubManufacturers(
      repository: _repo(),
      cancelToken: CancelToken(),
      seed: const [],
    );

    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('No manufacturers yet'), findsOneWidget);
  });
  testWidgets('delete blocked by linked filaments shows the linked message', (
    tester,
  ) async {
    final controller =
        _StubManufacturers(
            repository: _repo(),
            cancelToken: CancelToken(),
            seed: const [ManufacturerOut(id: 'mfr-1', name: 'Polymaker')],
          )
          ..deleteError = const ManufacturerHasFilamentsException(
            message:
                'cannot delete manufacturer: 2 filament(s) are linked to it',
          );
    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_vert).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(
      find.text('Cannot delete: filaments still reference this manufacturer.'),
      findsOneWidget,
    );
  });

  testWidgets('empty spool weight accepts decimal comma, rejects junk', (
    tester,
  ) async {
    final controller = _StubManufacturers(
      repository: _repo(),
      cancelToken: CancelToken(),
      seed: const [],
    );
    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('manufacturerName')),
      'eSun',
    );
    await tester.enterText(
      find.byKey(const ValueKey('manufacturerEmptySpoolWeight')),
      'abc',
    );
    await tester.tap(find.byKey(const ValueKey('manufacturerSubmitBtn')));
    await tester.pumpAndSettle();
    expect(controller.lastCreate, isNull);
    expect(find.text('Enter a valid number'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('manufacturerEmptySpoolWeight')),
      '250,5',
    );
    await tester.tap(find.byKey(const ValueKey('manufacturerSubmitBtn')));
    await tester.pumpAndSettle();
    expect(controller.lastCreate?.emptySpoolWeight, 250.5);
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets(
      'grid view at phone width + 2x text has no overflow ($locale)',
      (tester) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1.0;
        tester.platformDispatcher.textScaleFactorTestValue = 2.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final controller = _StubManufacturers(
          repository: _repo(),
          cancelToken: CancelToken(),
          seed: const [
            ManufacturerOut(
              id: 'mfr-1',
              name: 'Polymaker International Ltd.',
              comment: 'Premium filaments with a long descriptive comment',
            ),
            ManufacturerOut(id: 'mfr-2', name: 'Prusament'),
          ],
        );
        await tester.pumpWidget(_wrap(controller: controller, locale: locale));
        await tester.pumpAndSettle();

        await tester.tap(find.byIcon(Icons.grid_view));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('Prusament'), findsOneWidget);
      },
    );
  }
}

// Probe enum kept here so the test compiles even if the screen renames it.
