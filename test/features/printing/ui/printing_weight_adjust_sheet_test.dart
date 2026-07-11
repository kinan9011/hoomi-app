import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_weight_adjust_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required PrintingSpoolDetailController controller,
  String spoolId = 'spool-1',
  double? currentWeight,
}) {
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingSpoolDetailControllerProvider(spoolId)
          .overrideWith((ref) => controller),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: PrintingWeightAdjustSheet(
          spoolId: spoolId,
          currentWeight: currentWeight ?? 1000.0,
        ),
      ),
    ),
  );
}

class _StubController extends PrintingSpoolDetailController {
  _StubController({
    required String spoolId,
    required super.repository,
    required super.cancelToken,
    required SpoolOut spool,
  }) : super(spoolId: spoolId) {
    state = PrintingSpoolDetailState(
      spoolId: spoolId,
      status: PrintingSpoolDetailStatus.loaded,
      spool: spool,
      jobs: const [],
      mutationStatus: PrintingMutationStatus.idle,
    );
  }

  WeightAdjustment? lastAdjustment;

  @override
  Future<void> adjustWeight(WeightAdjustment request) async {
    lastAdjustment = request;
    state = state.copyWith(mutationStatus: PrintingMutationStatus.success);
  }
}

SpoolOut _spool({double weightTotal = 1000.0, double weightUsed = 250.0}) =>
    SpoolOut(
      id: 'spool-1',
      weightTotal: weightTotal,
      weightUsed: weightUsed,
      weightRemaining: weightTotal - weightUsed,
      percentRemaining: (weightTotal - weightUsed) / weightTotal,
      price: 0,
      notes: '',
      visibility: 'home',
      archived: false,
    );

void main() {
  group('weight-adjust sheet — absolute weightRemaining setter', () {
    testWidgets(
      'submit sends weightUsed = weightTotal - newRemaining',
      (tester) async {
        final controller = _StubController(
          spoolId: 'spool-1',
          repository: PrintingRepository(_MockDio()),
          cancelToken: CancelToken(),
          spool: _spool(weightTotal: 1000.0, weightUsed: 250.0),
        );

        await tester.pumpWidget(_wrap(controller: controller));
        await tester.pumpAndSettle();

        // Enter newRemaining = 600. weightUsed should compute to 1000 - 600 = 400.
        await tester.enterText(
          find.byType(TextFormField).first,
          '600',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.widgetWithText(FilledButton, 'Save weight'));
        await tester.pumpAndSettle();

        expect(controller.lastAdjustment, isNotNull);
        expect(controller.lastAdjustment!.weightUsed, 400.0);
      },
    );

    testWidgets(
      'slider clamps within 0..weightTotal range',
      (tester) async {
        final controller = _StubController(
          spoolId: 'spool-1',
          repository: PrintingRepository(_MockDio()),
          cancelToken: CancelToken(),
          spool: _spool(weightTotal: 1000.0, weightUsed: 100.0),
        );

        await tester.pumpWidget(_wrap(controller: controller));
        await tester.pumpAndSettle();

        // Find the Slider — its min must be 0, max must be 1000.
        final slider = tester.widget<Slider>(find.byType(Slider));
        expect(slider.min, 0.0);
        expect(slider.max, 1000.0);
      },
    );

    testWidgets(
      'out-of-range input shows error and disables Save',
      (tester) async {
        final controller = _StubController(
          spoolId: 'spool-1',
          repository: PrintingRepository(_MockDio()),
          cancelToken: CancelToken(),
          spool: _spool(weightTotal: 1000.0, weightUsed: 250.0),
        );

        await tester.pumpWidget(_wrap(controller: controller));
        await tester.pumpAndSettle();

        // Enter a value greater than weightTotal.
        await tester.enterText(
          find.byType(TextFormField).first,
          '1500',
        );
        await tester.pumpAndSettle();

        // Save button must be disabled.
        final saveButton = tester.widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Save weight'),
        );
        expect(saveButton.onPressed, isNull);
      },
    );

    testWidgets(
      'advanced delta helper still derives absolute weightUsed',
      (tester) async {
        final controller = _StubController(
          spoolId: 'spool-1',
          repository: PrintingRepository(_MockDio()),
          cancelToken: CancelToken(),
          spool: _spool(weightTotal: 1000.0, weightUsed: 100.0),
        );

        await tester.pumpWidget(_wrap(controller: controller));
        await tester.pumpAndSettle();

        // Tap "Advanced" toggle to expose the delta helper.
        await tester.tap(find.widgetWithText(TextButton, 'Advanced'));
        await tester.pumpAndSettle();

        // The advanced field appears. Enter a delta of -50 (consumed 50g more).
        // newRemaining = currentRemaining(900) - 50 = 850 → weightUsed = 1000 - 850 = 150.
        final advancedFields = find.byType(TextFormField);
        await tester.enterText(advancedFields.at(1), '-50');
        await tester.pumpAndSettle();

        await tester.tap(find.widgetWithText(FilledButton, 'Save weight'));
        await tester.pumpAndSettle();

        expect(controller.lastAdjustment, isNotNull);
        expect(controller.lastAdjustment!.weightUsed, 150.0);
      },
    );

    testWidgets(
      'WeightAdjustment wire shape matches backend expectation',
      (tester) async {
        // Mirror the wire shape the sheet sends.
        final body = WeightAdjustment(weightUsed: 400.0).toJson();
        expect(body, <String, dynamic>{'weightUsed': 400.0});
      },
    );
  });
}