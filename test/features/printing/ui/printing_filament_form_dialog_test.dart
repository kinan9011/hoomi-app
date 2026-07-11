import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_filament_form_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required Widget child,
  required PrintingFilamentsController controller,
}) {
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingFilamentsControllerProvider.overrideWith((ref) => controller),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

class _StubController extends PrintingFilamentsController {
  _StubController({required super.repository, required super.cancelToken});

  FilamentCreate? lastCreate;
  FilamentUpdate? lastUpdate;

  @override
  Future<FilamentOut> createFilament(FilamentCreate request) async {
    lastCreate = request;
    return FilamentOut(id: 'mat-1', name: request.name, material: request.material);
  }

  @override
  Future<FilamentOut> updateFilament(String id, FilamentUpdate request) async {
    lastUpdate = request;
    return FilamentOut(id: id, name: request.name, material: request.material);
  }
}

void main() {
  testWidgets(
    'create form submits FilamentCreate with manufacturerId + colors[]',
    (tester) async {
      final repo = PrintingRepository(_MockDio());
      final controller = _StubController(
        repository: repo,
        cancelToken: CancelToken(),
      );

      await tester.pumpWidget(_wrap(
        controller: controller,
        child: const PrintingFilamentFormDialog(),
      ));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.widgetWithText(TextFormField, 'Material name'), 'PLA Pro');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Manufacturer (optional)'),
          'mfr-uuid-123');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Material type (optional)'), 'PLA');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Color hex (optional)'), '#FF00AA');
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Create Material'));
      await tester.pumpAndSettle();

      expect(controller.lastCreate, isNotNull);
      expect(controller.lastCreate!.manufacturerId, 'mfr-uuid-123');
      expect(controller.lastCreate!.colors, ['#FF00AA']);
    },
  );

  testWidgets(
    'edit form submits FilamentUpdate with manufacturerId',
    (tester) async {
      final repo = PrintingRepository(_MockDio());
      final controller = _StubController(
        repository: repo,
        cancelToken: CancelToken(),
      );

      final existing = FilamentOut(id: 'mat-1', name: 'PETG', material: 'PETG');
      await tester.pumpWidget(_wrap(
        controller: controller,
        child: PrintingFilamentFormDialog(existing: existing),
      ));
      await tester.pumpAndSettle();

      await tester.enterText(
          find.widgetWithText(TextFormField, 'Manufacturer (optional)'),
          'mfr-7');
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Save Material'));
      await tester.pumpAndSettle();

      expect(controller.lastUpdate, isNotNull);
      expect(controller.lastUpdate!.manufacturerId, 'mfr-7');
      expect(controller.lastUpdate!.name, 'PETG');
    },
  );
}