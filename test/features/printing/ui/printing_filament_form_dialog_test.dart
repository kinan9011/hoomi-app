import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_manufacturers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart'
    as repo;
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_filament_form_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

/// Adds a color via the [HoomiColorPickerField] (UI Fixes: replaces the old
/// `Color hex` TextFormField + addColorBtn). Opens the flex_color_picker
/// dialog and confirms with the default OK button — the dialog returns the
/// initial color, so the picker is just a tap-to-add affordance here.
Future<void> _addColorViaPicker(WidgetTester tester) async {
  // The picker sits below the fold inside the AlertDialog's scroll view;
  // ensureVisible first or the tap falls on the scroll viewport instead of
  // the InkWell.
  await tester.ensureVisible(find.byType(HoomiColorPickerField));
  await tester.pumpAndSettle();
  // The picker field has multiple descendant InkWells (the picker itself
  // and a wrapper from InkWell's Material parent). Tap the first — the
  // outer one — which opens the picker dialog.
  final inkWell = find.descendant(
    of: find.byType(HoomiColorPickerField),
    matching: find.byType(InkWell),
  );
  await tester.tap(inkWell.first, warnIfMissed: false);
  await tester.pumpAndSettle();
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
}

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required PrintingFilamentsController filaments,
  PrintingManufacturersController? manufacturers,
  repo.PrintingRepository? repository,
  FilamentOut? existing,
  Locale? locale,
}) {
  final overrides = <Override>[
    dioProvider.overrideWithValue(_MockDio()),
    printingFilamentsControllerProvider.overrideWith((ref) => filaments),
    if (manufacturers != null)
      printingManufacturersControllerProvider.overrideWith(
        (ref) => manufacturers,
      ),
    if (repository != null)
      repo.printingRepositoryProvider.overrideWithValue(repository),
  ];
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: PrintingFilamentFormDialog(existing: existing)),
    ),
  );
}

class _StubFilaments extends PrintingFilamentsController {
  _StubFilaments({required super.repository, required super.cancelToken})
    : super() {
    state = state.copyWith(
      status: PrintingFilamentsStatus.loaded,
      filaments: const [],
    );
  }

  FilamentCreate? lastCreate;
  FilamentUpdate? lastUpdate;
  Object? createError;

  @override
  Future<FilamentOut> createFilament(FilamentCreate request) async {
    lastCreate = request;
    if (createError != null) throw createError!;
    return FilamentOut(
      id: 'mat-new',
      name: request.name,
      material: request.material,
    );
  }

  @override
  Future<FilamentOut> updateFilament(String id, FilamentUpdate request) async {
    lastUpdate = request;
    return FilamentOut(id: id, name: request.name, material: request.material);
  }
}

class _StubManufacturers extends PrintingManufacturersController {
  _StubManufacturers({
    required super.repository,
    required super.cancelToken,
    required List<ManufacturerOut> manufacturers,
    this.loadedAfterTest = const <ManufacturerOut>[],
  }) : super() {
    state = state.copyWith(
      status: PrintingManufacturersStatus.loaded,
      manufacturers: manufacturers,
    );
  }

  /// Manufacturers to surface after a [refresh] call — simulating the
  /// scenario where the upstream call match-or-creates a row that's missing
  /// from the initial cached list.
  final List<ManufacturerOut> loadedAfterTest;
  int refreshCount = 0;

  @override
  Future<void> load() async {
    refreshCount++;
    state = state.copyWith(
      status: loadedAfterTest.isEmpty
          ? PrintingManufacturersStatus.empty
          : PrintingManufacturersStatus.loaded,
      manufacturers: loadedAfterTest,
    );
  }
}

repo.PrintingRepository _repo() => repo.PrintingRepository(_MockDio());

void main() {
  group('filament form dialog — full backend fields', () {
    testWidgets('all required fields validated when submit', (tester) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      // Submit without filling anything — should NOT call createFilament.
      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      expect(filaments.lastCreate, isNull);
      // validation errors visible
      // Name and material type are both required.
      expect(find.text('This field is required.'), findsNWidgets(2));
    });

    testWidgets(
      'submit emits JSON with backend field names (manufacturerId, colors[], density)',
      (tester) async {
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
        );
        final manufacturers = _StubManufacturers(
          repository: _repo(),
          cancelToken: CancelToken(),
          manufacturers: const [
            ManufacturerOut(id: 'mfr-1', name: 'Polymaker'),
          ],
        );
        await tester.pumpWidget(
          _wrap(filaments: filaments, manufacturers: manufacturers),
        );
        await tester.pumpAndSettle();

        // Fill required name + material + density.
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Material Name'),
          'PLA Pro',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Material Type'),
          'PLA',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Density (g/cm3)'),
          '1.24',
        );
        await tester.pumpAndSettle();

        // Select manufacturer.
        await tester.tap(find.byKey(const ValueKey('manufacturerPicker')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Polymaker').last);
        await tester.pumpAndSettle();

        // Add a color via the picker.
        await _addColorViaPicker(tester);

        // Submit.
        await tester.ensureVisible(
          find.widgetWithText(FilledButton, 'Create Material'),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
        await tester.pumpAndSettle();

        expect(filaments.lastCreate, isNotNull);
        // Check wire JSON shape (use backend field names).
        final body = filaments.lastCreate!.toJson();
        expect(body['name'], 'PLA Pro');
        expect(body['material'], 'PLA');
        expect(body['manufacturerId'], 'mfr-1');
        // The picker dialog returns its initial color (#000000) on OK —
        // assert the colors array was populated, not a specific hex value.
        expect(body['colors'], isA<List<dynamic>>());
        expect((body['colors'] as List).length, 1);
        expect(body['density'], 1.24);
      },
    );

    testWidgets('resin fields shown when type=resin, hidden when filament', (
      tester,
    ) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      // Default type=filament — resin fields (wavelength etc) hidden.
      expect(
        find.widgetWithText(TextFormField, 'Wavelength (nm)'),
        findsNothing,
      );

      // Switch to resin via segmented button.
      await tester.tap(find.text('Resin').first);
      await tester.pumpAndSettle();

      // Now resin fields should be visible.
      expect(
        find.widgetWithText(TextFormField, 'Wavelength (nm)'),
        findsOneWidget,
      );
      // And filament temps (e.g. bed temp) hidden.
      expect(
        find.widgetWithText(TextFormField, 'Max Bed Temp (C)'),
        findsNothing,
      );
    });

    testWidgets(
      'Phase 149: multiColorDirection segment is disabled when colors < 2',
      (tester) async {
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
        );
        await tester.pumpWidget(_wrap(filaments: filaments));
        await tester.pumpAndSettle();

        // With 0 colors, the nearest IgnorePointer wrapping multiColorDirection must be ignoring.
        final ignorePointer = tester.widget<IgnorePointer>(
          find
              .ancestor(
                of: find.text('Coaxial'),
                matching: find.byType(IgnorePointer),
              )
              .first,
        );
        expect(ignorePointer.ignoring, isTrue);
      },
    );

    testWidgets(
      'Phase 149: externalId > 255 chars shows inline error and does not submit',
      (tester) async {
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
        );
        await tester.pumpWidget(_wrap(filaments: filaments));
        await tester.pumpAndSettle();

        // Fill required fields so form validation passes.
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Material Name'),
          'PLA Pro',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Material Type'),
          'PLA',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Density (g/cm3)'),
          '1.24',
        );

        // Enter an externalId that is too long.
        final longId = 'x' * 256;
        await tester.enterText(
          find.widgetWithText(TextFormField, 'External ID'),
          longId,
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.widgetWithText(FilledButton, 'Create Material'),
        );
        await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
        await tester.pumpAndSettle();

        expect(find.text('Max 255 characters'), findsOneWidget);
        expect(filaments.lastCreate, isNull);
      },
    );

    testWidgets('Phase 149: blank externalId is normalized to null on submit', (
      tester,
    ) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Name'),
        'PLA Pro',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Type'),
        'PLA',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Density (g/cm3)'),
        '1.24',
      );
      // Enter whitespace-only externalId.
      await tester.enterText(
        find.widgetWithText(TextFormField, 'External ID'),
        '   ',
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Create Material'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      expect(filaments.lastCreate, isNotNull);
      expect(filaments.lastCreate!.externalId, isNull);
    });

    testWidgets('a 422 on save shows the server message', (tester) async {
      final filaments =
          _StubFilaments(repository: _repo(), cancelToken: CancelToken())
            ..createError = const ValidationException(
              message: 'invalid filament type "x" (must be filament or resin)',
            );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Name'),
        'PLA Pro',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Type'),
        'PLA',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Density (g/cm3)'),
        '1.24',
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Create Material'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      expect(
        find.text('invalid filament type "x" (must be filament or resin)'),
        findsOneWidget,
      );
    });

    testWidgets('colors[] capped at 5: picker hidden, chip delete re-enables', (
      tester,
    ) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      final existing = FilamentOut(
        id: 'f1',
        name: 'Rainbow',
        material: 'PLA',
        colors: const ['#FF0000', '#00FF00', '#0000FF', '#FFFF00', '#FF00FF'],
      );
      await tester.pumpWidget(_wrap(filaments: filaments, existing: existing));
      await tester.pumpAndSettle();

      expect(find.text('Maximum 5 colors'), findsOneWidget);
      expect(find.byType(HoomiColorPickerField), findsNothing);

      // Remove one color via its chip delete icon.
      await tester.ensureVisible(find.byType(InputChip).first);
      await tester.tap(
        find.descendant(
          of: find.byType(InputChip).first,
          matching: find.byIcon(Icons.clear),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(InputChip), findsNWidgets(4));
      expect(find.text('Maximum 5 colors'), findsNothing);
      expect(find.byType(HoomiColorPickerField), findsOneWidget);
    });

    testWidgets('re-confirming the same picker color does not duplicate it', (
      tester,
    ) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      // The picker re-emits its initial color on OK/Cancel alike.
      await _addColorViaPicker(tester);
      await _addColorViaPicker(tester);
      expect(find.byType(InputChip), findsOneWidget);
    });

    testWidgets('accepts decimal comma for density and diameter', (
      tester,
    ) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Name'),
        'PETG Black',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Type'),
        'PETG',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Density (g/cm3)'),
        '1,27',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Diameter (mm)'),
        '2,85',
      );
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Create Material'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      expect(filaments.lastCreate, isNotNull);
      expect(filaments.lastCreate!.density, 1.27);
      expect(filaments.lastCreate!.diameter, 2.85);
      // Resin-only default (405 nm) must not leak into a filament.
      expect(filaments.lastCreate!.wavelength, isNull);
    });

    testWidgets('max print temp below min blocks submit', (tester) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Name'),
        'PLA',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Type'),
        'PLA',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Min Print Temp (C)'),
        '220',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Max Print Temp (C)'),
        '200',
      );
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Create Material'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      expect(filaments.lastCreate, isNull);
      expect(find.text('Max must not be below min'), findsOneWidget);
    });

    testWidgets('resin: material type optional, filament fields not sent', (
      tester,
    ) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(filaments: filaments));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Resin').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Material Name'),
        'Grey Standard',
      );
      await tester.ensureVisible(
        find.widgetWithText(FilledButton, 'Create Material'),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      final req = filaments.lastCreate;
      expect(req, isNotNull);
      expect(req!.type, 'resin');
      expect(req.material, 'resin');
      expect(req.wavelength, 405);
      expect(req.diameter, isNull);
    });

    testWidgets(
      'edit leaves extraFields alone and does not invent a wavelength',
      (tester) async {
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
        );
        final existing = FilamentOut(
          id: 'f1',
          name: 'PLA Pro',
          material: 'PLA',
          diameter: 1.75,
          extraFields: const {'batch': 'A1'},
        );
        await tester.pumpWidget(
          _wrap(filaments: filaments, existing: existing),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.widgetWithText(FilledButton, 'Save Material'),
        );
        await tester.tap(find.widgetWithText(FilledButton, 'Save Material'));
        await tester.pumpAndSettle();

        final req = filaments.lastUpdate;
        expect(req, isNotNull);
        // PUT leaves omitted keys untouched (PRT6): the form doesn't edit
        // extra fields, so it no longer echoes them (the repo drops `{}`).
        expect(req!.extraFields, isEmpty);
        expect(req.wavelength, isNull);
        expect(req.diameter, 1.75);
      },
    );

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('renders without overflow at phone width in $locale', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
        );
        await tester.pumpWidget(_wrap(filaments: filaments, locale: locale));
        await tester.pumpAndSettle();
        // Scroll through the whole form so every section lays out.
        await tester.drag(
          find.byType(SingleChildScrollView).first,
          const Offset(0, -3000),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('editing a filament whose manufacturer is missing from the '
        'cached list triggers a post-frame manufacturers refresh '
        '(regression: 14f3fe41... dropdown assertion)', (tester) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      // Controller starts empty — simulates the post-import cold cache
      // that produced the original "zero matching items" assertion.
      final manufacturers = _StubManufacturers(
        repository: _repo(),
        cancelToken: CancelToken(),
        manufacturers: const [],
        loadedAfterTest: const [
          ManufacturerOut(
            id: '14f3fe41-8b77-44cb-8ef3-e32d96368811',
            name: '3DXTECH',
          ),
        ],
      );
      final existing = FilamentOut(
        id: 'f1',
        name: '3DXMAX Black',
        material: 'ASA',
        manufacturerId: '14f3fe41-8b77-44cb-8ef3-e32d96368811',
      );
      await tester.pumpWidget(
        _wrap(
          filaments: filaments,
          manufacturers: manufacturers,
          existing: existing,
        ),
      );
      await tester.pumpAndSettle();

      // Post-frame refresh path: the dialog should have called refresh()
      // because the initial manufacturer list was empty.
      expect(manufacturers.refreshCount, greaterThanOrEqualTo(1));
      // After refresh resolves, 3DXTECH must be selectable without an
      // assertion thrown. Two widgets appear when the dropdown is open
      // (selected + menu item), so use at-least-one.
      await tester.tap(find.byKey(const ValueKey('manufacturerPicker')));
      await tester.pumpAndSettle();
      expect(find.text('3DXTECH'), findsAtLeastNWidgets(1));
    });

    testWidgets('editing a filament whose manufacturer is already cached does '
        'NOT trigger a refresh (no-op fast path)', (tester) async {
      final filaments = _StubFilaments(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      final manufacturers = _StubManufacturers(
        repository: _repo(),
        cancelToken: CancelToken(),
        manufacturers: const [ManufacturerOut(id: 'mfr-1', name: 'Polymaker')],
      );
      final existing = FilamentOut(
        id: 'f1',
        name: 'PLA Pro',
        material: 'PLA',
        manufacturerId: 'mfr-1',
      );
      await tester.pumpWidget(
        _wrap(
          filaments: filaments,
          manufacturers: manufacturers,
          existing: existing,
        ),
      );
      await tester.pumpAndSettle();
      expect(manufacturers.refreshCount, 0);
    });
  });
}
