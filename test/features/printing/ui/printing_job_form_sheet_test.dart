import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_job_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required PrintingSpoolDetailController spoolController,
  required PrintingPrintersController printersController,
  String spoolId = 'spool-1',
  PrintJobOut? existingJob,
}) {
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingSpoolDetailControllerProvider(
        spoolId,
      ).overrideWith((ref) => spoolController),
      printingPrintersControllerProvider.overrideWith(
        (ref) => printersController,
      ),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: PrintingJobFormSheet(spoolId: spoolId, existingJob: existingJob),
      ),
    ),
  );
}

class _StubSpoolController extends PrintingSpoolDetailController {
  _StubSpoolController({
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

  PrintJobCreate? lastCreate;
  PrintJobUpdate? lastUpdate;

  @override
  Future<void> addJob(PrintJobCreate request) async {
    lastCreate = request;
    state = state.copyWith(mutationStatus: PrintingMutationStatus.success);
  }

  @override
  Future<void> updateJob(String jobId, PrintJobUpdate request) async {
    lastUpdate = request;
    state = state.copyWith(mutationStatus: PrintingMutationStatus.success);
  }
}

class _StubPrintersController extends PrintingPrintersController {
  _StubPrintersController({
    required super.repository,
    required super.cancelToken,
    List<PrinterOut> printers = const [],
  }) {
    state = PrintingPrintersState(
      status: PrintingPrintersStatus.loaded,
      printers: printers,
      mutationStatus: PrintingPrintersMutationStatus.idle,
    );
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

_StubSpoolController _stubSpool({
  double weightTotal = 1000.0,
  double weightUsed = 250.0,
}) => _StubSpoolController(
  spoolId: 'spool-1',
  repository: PrintingRepository(_MockDio()),
  cancelToken: CancelToken(),
  spool: _spool(weightTotal: weightTotal, weightUsed: weightUsed),
);

_StubPrintersController _stubPrinters({List<PrinterOut> printers = const []}) =>
    _StubPrintersController(
      repository: PrintingRepository(_MockDio()),
      cancelToken: CancelToken(),
      printers: printers,
    );

Future<void> _fillRequired(WidgetTester tester) async {
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Job name'),
    'Benchy',
  );
  await tester.pumpAndSettle();
}

Future<void> _tapCreate(WidgetTester tester) async {
  // Dismiss the soft keyboard so the FilledButton isn't obscured.
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pumpAndSettle();
  final btn = find.widgetWithText(FilledButton, 'Add job');
  await tester.ensureVisible(btn);
  await tester.pumpAndSettle();
  await tester.tap(btn);
  await tester.pumpAndSettle();
}

void main() {
  group('job form sheet — status enum + fit-check + source/printer', () {
    testWidgets('status dropdown only contains completed/failed/cancelled', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          spoolController: _stubSpool(),
          printersController: _stubPrinters(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(DropdownButtonFormField<String>).first);
      await tester.pumpAndSettle();

      expect(find.text('Completed').evaluate().length, greaterThanOrEqualTo(1));
      expect(find.text('Failed'), findsOneWidget);
      expect(find.text('Cancelled'), findsOneWidget);
      expect(find.text('pending'), findsNothing);
      expect(find.text('in_progress'), findsNothing);
    });

    testWidgets(
      'completed with weightUsed > remaining disables Save and shows error',
      (tester) async {
        final spool = _stubSpool(weightTotal: 1000, weightUsed: 200);
        await tester.pumpWidget(
          _wrap(spoolController: spool, printersController: _stubPrinters()),
        );
        await tester.pumpAndSettle();

        await _fillRequired(tester);
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Weight used (g)'),
          '900',
        );
        await tester.pumpAndSettle();

        final saveButton = tester.widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Add job'),
        );
        expect(saveButton.onPressed, isNull);
        expect(find.textContaining('exceed'), findsOneWidget);
      },
    );

    testWidgets(
      'failed status is fit-checked too (every status uses material)',
      (tester) async {
        final spool = _stubSpool(weightTotal: 1000, weightUsed: 200);
        await tester.pumpWidget(
          _wrap(spoolController: spool, printersController: _stubPrinters()),
        );
        await tester.pumpAndSettle();

        await _fillRequired(tester);
        // Switch status to 'failed'. Find the status dropdown — the first one.
        final statusDropdown = find
            .byType(DropdownButtonFormField<String>)
            .first;
        await tester.tap(statusDropdown);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Failed').last);
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Weight used (g)'),
          '900',
        );
        await tester.pumpAndSettle();

        final saveButton = tester.widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Add job'),
        );
        // A failed print used its filament, so the server would reject 900 g
        // on a spool with 800 g left; the form says so up front.
        expect(saveButton.onPressed, isNull);
        expect(find.textContaining('exceed'), findsOneWidget);
      },
    );

    testWidgets('submit serializes source=manual and all fields', (
      tester,
    ) async {
      final spool = _stubSpool(weightTotal: 1000, weightUsed: 0);
      await tester.pumpWidget(
        _wrap(spoolController: spool, printersController: _stubPrinters()),
      );
      await tester.pumpAndSettle();

      await _fillRequired(tester);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Weight used (g)'),
        '50',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Duration (minutes)'),
        '120',
      );
      await tester.pumpAndSettle();

      await _tapCreate(tester);

      expect(spool.lastCreate, isNotNull);
      expect(spool.lastCreate!.source, 'manual');
      expect(spool.lastCreate!.status, 'completed');
      expect(spool.lastCreate!.weightUsed, 50.0);
      expect(spool.lastCreate!.durationMins, 120);
      expect(spool.lastCreate!.moonrakerJobId, isNull);
    });

    testWidgets(
      'printer picker includes printers from controller; null is allowed',
      (tester) async {
        await tester.pumpWidget(
          _wrap(
            spoolController: _stubSpool(),
            printersController: _stubPrinters(
              printers: [
                const PrinterOut(id: 'p1', name: 'Voron'),
                const PrinterOut(id: 'p2', name: 'Bambu'),
              ],
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('printerPicker')));
        await tester.pumpAndSettle();
        expect(find.text('Voron'), findsOneWidget);
        expect(find.text('Bambu'), findsOneWidget);
        // 'No printer' shows in both the dropdown's selected value display
        // and the menu, hence ≥1.
        expect(find.text('No printer'), findsAtLeastNWidgets(1));
      },
    );

    testWidgets('decimal comma in weight is accepted and parsed', (
      tester,
    ) async {
      final spool = _stubSpool(weightTotal: 1000, weightUsed: 0);
      await tester.pumpWidget(
        _wrap(spoolController: spool, printersController: _stubPrinters()),
      );
      await tester.pumpAndSettle();

      await _fillRequired(tester);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Weight used (g)'),
        '12,5',
      );
      await tester.pumpAndSettle();
      await _tapCreate(tester);

      expect(spool.lastCreate, isNotNull);
      expect(spool.lastCreate!.weightUsed, 12.5);
    });

    testWidgets(
      'editing an already-completed job is not blocked by the fit-check',
      (tester) async {
        // 300 g job, only 100 g left: the job's weight is already deducted,
        // so renaming it must still be allowed.
        final spool = _stubSpool(weightTotal: 1000, weightUsed: 900);
        await tester.pumpWidget(
          _wrap(
            spoolController: spool,
            printersController: _stubPrinters(),
            existingJob: const PrintJobOut(
              id: 'job-1',
              name: 'Benchy',
              weightUsed: 300,
              status: 'completed',
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.textContaining('exceed'), findsNothing);
        // PRT2: the weight is correctable after create.
        final weightField = tester.widget<TextField>(
          find.descendant(
            of: find.widgetWithText(TextFormField, 'Weight used (g)'),
            matching: find.byType(TextField),
          ),
        );
        expect(weightField.enabled, isNot(false));

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Job name'),
          'Benchy v2',
        );
        await tester.pumpAndSettle();
        final save = find.widgetWithText(FilledButton, 'Save job');
        expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
        await tester.ensureVisible(save);
        await tester.tap(save);
        await tester.pumpAndSettle();
        expect(spool.lastUpdate?.name, 'Benchy v2');
        // Untouched weight is not re-sent (no second deduction).
        expect(spool.lastUpdate?.weightUsed, isNull);
      },
    );

    testWidgets(
      'changing status completed -> failed saves without a confirm dialog',
      (tester) async {
        // Status no longer touches the spool: only weightUsed does.
        final spool = _stubSpool(weightTotal: 1000, weightUsed: 300);
        await tester.pumpWidget(
          _wrap(
            spoolController: spool,
            printersController: _stubPrinters(),
            existingJob: const PrintJobOut(
              id: 'job-1',
              name: 'Benchy',
              weightUsed: 12,
              status: 'completed',
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byType(DropdownButtonFormField<String>).first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Failed').last);
        await tester.pumpAndSettle();
        final save = find.widgetWithText(FilledButton, 'Save job');
        await tester.ensureVisible(save);
        await tester.tap(save);
        await tester.pumpAndSettle();

        expect(find.byType(AlertDialog), findsNothing);
        expect(spool.lastUpdate?.status, 'failed');
        expect(spool.lastUpdate?.weightUsed, isNull);
      },
    );

    testWidgets('correcting a completed job sends the new weight (PRT2)', (
      tester,
    ) async {
      final spool = _stubSpool(weightTotal: 1000, weightUsed: 300);
      await tester.pumpWidget(
        _wrap(
          spoolController: spool,
          printersController: _stubPrinters(),
          existingJob: const PrintJobOut(
            id: 'job-1',
            name: 'Benchy',
            weightUsed: 12.4,
            status: 'completed',
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Weight used (g)'),
        '20',
      );
      await tester.pumpAndSettle();
      final save = find.widgetWithText(FilledButton, 'Save job');
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(spool.lastUpdate?.weightUsed, 20);
    });
  });
}
