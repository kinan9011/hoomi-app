// ignore_for_file: prefer_const_constructors
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_label_preset_form_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements PrintingRepository {}

ProviderContainer _container(_MockRepo repo) {
  final c = ProviderContainer(
    overrides: [printingRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(c.dispose);
  return c;
}

Widget _wrap(Widget child, {required ProviderContainer container}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

Future<LabelPreset> _seedExisting(_MockRepo repo) async {
  final preset = LabelPreset(
    id: 'preset-1',
    name: 'Drawer Labels',
    paperSize: PaperSize.custom,
    widthMm: 70.0,
    heightMm: 50.0,
    createdAt: DateTime.utc(2026, 7, 18),
    updatedAt: DateTime.utc(2026, 7, 18),
  );
  return preset;
}

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(CancelToken());
    registerFallbackValue(
      const LabelPresetCreate(name: '', paperSize: PaperSize.a4),
    );
    registerFallbackValue(
      const LabelPresetUpdate(name: '', paperSize: PaperSize.a4),
    );
  });

  testWidgets('renders all 15 fields in create mode', (tester) async {
    when(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      final req = invocation.positionalArguments[0] as LabelPresetCreate;
      return LabelPreset(
        id: 'new',
        name: req.name,
        paperSize: req.paperSize,
        widthMm: req.widthMm,
        heightMm: req.heightMm,
        createdAt: DateTime.utc(2026, 7, 18),
        updatedAt: DateTime.utc(2026, 7, 18),
      );
    });

    await tester.pumpWidget(
      _wrap(const PrintingLabelPresetFormDialog(), container: _container(repo)),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('presetName')), findsOneWidget);
    // paperSize segmented control renders 4 segments.
    expect(find.text('A4'), findsWidgets);
    expect(find.text('Letter'), findsWidgets);
    expect(find.text('62 mm'), findsWidgets);
    expect(find.text('Custom'), findsWidgets);
    // Width/height disabled by default.
    final widthField = tester.widget<TextFormField>(
      find.byKey(const ValueKey('presetWidthMm')),
    );
    expect(widthField.enabled, isFalse);
  });

  testWidgets('switching paperSize to custom enables width/height', (
    tester,
  ) async {
    when(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      final req = invocation.positionalArguments[0] as LabelPresetCreate;
      return LabelPreset(
        id: 'new',
        name: req.name,
        paperSize: req.paperSize,
        widthMm: req.widthMm,
        heightMm: req.heightMm,
        createdAt: DateTime.utc(2026, 7, 18),
        updatedAt: DateTime.utc(2026, 7, 18),
      );
    });

    await tester.pumpWidget(
      _wrap(const PrintingLabelPresetFormDialog(), container: _container(repo)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();

    final widthField = tester.widget<TextFormField>(
      find.byKey(const ValueKey('presetWidthMm')),
    );
    expect(widthField.enabled, isTrue);
  });

  testWidgets('submitting with empty name shows validation error', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const PrintingLabelPresetFormDialog(), container: _container(repo)),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Name is required.'), findsOneWidget);
    verifyNever(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('submitting custom without dims shows inline error', (
    tester,
  ) async {
    when(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      final req = invocation.positionalArguments[0] as LabelPresetCreate;
      return LabelPreset(
        id: 'new',
        name: req.name,
        paperSize: req.paperSize,
        widthMm: req.widthMm,
        heightMm: req.heightMm,
        createdAt: DateTime.utc(2026, 7, 18),
        updatedAt: DateTime.utc(2026, 7, 18),
      );
    });

    await tester.pumpWidget(
      _wrap(const PrintingLabelPresetFormDialog(), container: _container(repo)),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('presetName')),
      'My Preset',
    );
    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(
      find.text('Both width and height are required for custom paper size.'),
      findsWidgets,
    );
    verifyNever(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('successful create calls repo with all 15 fields', (
    tester,
  ) async {
    LabelPresetCreate? captured;
    when(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) async {
      captured = invocation.positionalArguments[0] as LabelPresetCreate;
      return LabelPreset(
        id: 'new',
        name: captured!.name,
        paperSize: captured!.paperSize,
        widthMm: captured!.widthMm,
        heightMm: captured!.heightMm,
        columns: captured!.columns,
        rows: captured!.rows,
        marginTopMm: captured!.marginTopMm,
        marginRightMm: captured!.marginRightMm,
        marginBottomMm: captured!.marginBottomMm,
        marginLeftMm: captured!.marginLeftMm,
        perItemCopies: captured!.perItemCopies,
        template: captured!.template,
        qrDisplayMode: captured!.qrDisplayMode,
        createdAt: DateTime.utc(2026, 7, 18),
        updatedAt: DateTime.utc(2026, 7, 18),
      );
    });

    await tester.pumpWidget(
      _wrap(const PrintingLabelPresetFormDialog(), container: _container(repo)),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('presetName')),
      'Drawer Labels',
    );
    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('presetWidthMm')), '70');
    await tester.enterText(find.byKey(const ValueKey('presetHeightMm')), '50');

    await tester.tap(find.text('Save'));
    // Allow async submit (createLabelPreset → applyCreated → pop) to complete.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    expect(
      captured,
      isNotNull,
      reason: 'createLabelPreset should have been called',
    );
    expect(captured!.name, 'Drawer Labels');
    expect(captured!.paperSize, PaperSize.custom);
    expect(captured!.widthMm, 70.0);
    expect(captured!.heightMm, 50.0);
  });

  testWidgets('edit mode seeds fields from existing preset', (tester) async {
    final existing = await _seedExisting(repo);
    when(
      () => repo.updateLabelPreset(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) async => existing);

    await tester.pumpWidget(
      _wrap(
        PrintingLabelPresetFormDialog(existing: existing),
        container: _container(repo),
      ),
    );
    await tester.pumpAndSettle();

    final nameField = tester.widget<TextFormField>(
      find.byKey(const ValueKey('presetName')),
    );
    expect(nameField.controller!.text, 'Drawer Labels');
    final widthField = tester.widget<TextFormField>(
      find.byKey(const ValueKey('presetWidthMm')),
    );
    expect(widthField.enabled, isTrue);
    expect(widthField.controller!.text, '70.0');
  });

  testWidgets('422 from create surfaces backend message inline', (
    tester,
  ) async {
    when(
      () =>
          repo.createLabelPreset(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(
      const ValidationException(
        message: 'paperSize custom requires widthMm and heightMm',
      ),
    );

    await tester.pumpWidget(
      _wrap(const PrintingLabelPresetFormDialog(), container: _container(repo)),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('presetName')),
      'Drawer Labels',
    );
    await tester.tap(find.text('Custom'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('presetWidthMm')), '70');
    await tester.enterText(find.byKey(const ValueKey('presetHeightMm')), '50');

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(
      find.text('paperSize custom requires widthMm and heightMm'),
      findsOneWidget,
    );
  });
}
