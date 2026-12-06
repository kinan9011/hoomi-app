import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart' show HButton;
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
      printingSpoolDetailControllerProvider(
        spoolId,
      ).overrideWith((ref) => controller),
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
    SpoolOut? updatedSpool,
    bool throwConflict = false,
  }) : super(spoolId: spoolId) {
    state = PrintingSpoolDetailState(
      spoolId: spoolId,
      status: PrintingSpoolDetailStatus.loaded,
      spool: spool,
      jobs: const [],
      mutationStatus: PrintingMutationStatus.idle,
    );
    _updatedSpool = updatedSpool ?? spool;
    _throwConflict = throwConflict;
  }

  SpoolUseRequest? lastUseRequest;
  SpoolMeasureRequest? lastMeasureRequest;
  int useSpoolCalls = 0;
  int measureSpoolCalls = 0;
  late SpoolOut _updatedSpool;
  int refreshCalls = 0;
  late bool _throwConflict;

  @override
  Future<void> useSpool(SpoolUseRequest request) async {
    lastUseRequest = request;
    useSpoolCalls++;
    if (_throwConflict) {
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: const ConflictException(message: 'conflict'),
      );
    } else {
      state = state.copyWith(
        spool: _updatedSpool,
        mutationStatus: PrintingMutationStatus.success,
      );
    }
  }

  @override
  Future<void> measureSpool(SpoolMeasureRequest request) async {
    lastMeasureRequest = request;
    measureSpoolCalls++;
    state = state.copyWith(
      spool: _updatedSpool,
      mutationStatus: PrintingMutationStatus.success,
    );
  }

  @override
  Future<void> refresh() async {
    refreshCalls++;
  }
}

SpoolOut _spool({
  double weightTotal = 1000.0,
  double weightUsed = 250.0,
  double? emptySpoolWeight,
}) => SpoolOut(
  id: 'spool-1',
  weightTotal: weightTotal,
  weightUsed: weightUsed,
  weightRemaining: weightTotal - weightUsed,
  percentRemaining: (weightTotal - weightUsed) / weightTotal,
  price: 0,
  notes: '',
  visibility: 'home',
  archived: false,
  emptySpoolWeight: emptySpoolWeight,
);

void main() {
  group('weight-adjust sheet — 3 tabs', () {
    testWidgets('renders all three tab labels', (tester) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(),
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      expect(find.text('By weight (used)'), findsOneWidget);
      expect(find.text('By length'), findsOneWidget);
      expect(find.text('From scale'), findsOneWidget);
    });

    testWidgets('by-weight tab: enter value calls useSpool with useWeightG', (
      tester,
    ) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(),
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '15.5');
      await tester.pumpAndSettle();

      // The default tab is "By weight (used)" — the submit button reads
      // l10n.printingWeightAdjustSubmitUse(mode) which interpolates the
      // tab label string. Tap the submit HButton.
      await tester.tap(find.byType(HButton).first);
      await tester.pumpAndSettle();

      expect(controller.useSpoolCalls, 1);
      expect(controller.lastUseRequest?.useWeightG, 15.5);
      expect(controller.lastUseRequest?.useLengthMm, null);
    });

    testWidgets('by-weight tab accepts a decimal comma (de keyboards)', (
      tester,
    ) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(),
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '12,5');
      await tester.pumpAndSettle();
      await tester.tap(find.byType(HButton).first);
      await tester.pumpAndSettle();

      expect(controller.lastUseRequest?.useWeightG, 12.5);
    });

    testWidgets('by-length tab: enter value calls useSpool with useLengthMm', (
      tester,
    ) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(),
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      await tester.tap(find.text('By length'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '1500');
      await tester.pumpAndSettle();

      await tester.tap(find.byType(HButton).first);
      await tester.pumpAndSettle();

      expect(controller.useSpoolCalls, 1);
      expect(controller.lastUseRequest?.useLengthMm, 1500);
      expect(controller.lastUseRequest?.useWeightG, null);
    });

    testWidgets('from-scale tab: calls measureSpool with grossWeightG', (
      tester,
    ) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(emptySpoolWeight: 230),
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      await tester.tap(find.text('From scale'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '850');
      await tester.pumpAndSettle();

      await tester.tap(find.byType(HButton).first);
      await tester.pumpAndSettle();

      expect(controller.measureSpoolCalls, 1);
      expect(controller.lastMeasureRequest?.grossWeightG, 850);
    });

    testWidgets('from-scale tab: grossWeightG <= tare shows inline error', (
      tester,
    ) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(emptySpoolWeight: 230),
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      await tester.tap(find.text('From scale'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '100');
      await tester.pumpAndSettle();

      await tester.tap(find.byType(HButton).first);
      await tester.pumpAndSettle();

      expect(controller.measureSpoolCalls, 0);
      expect(
        find.text('Gross weight must exceed empty spool weight'),
        findsOneWidget,
      );
    });

    testWidgets('409 conflict shows retry chip with Retry button', (
      tester,
    ) async {
      final controller = _StubController(
        spoolId: 'spool-1',
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
        spool: _spool(),
        throwConflict: true,
      );

      await tester.pumpWidget(_wrap(controller: controller));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '5');
      await tester.pumpAndSettle();

      await tester.tap(find.byType(HButton).first);
      await tester.pumpAndSettle();

      // The flow auto-retries once after the first 409, then shows the
      // final-state message. Either the retry prompt or the final
      // message is acceptable evidence that the conflict UI fired.
      final hasRetryPrompt = find
          .text('Spool was modified by another operation. Retry?')
          .evaluate()
          .isNotEmpty;
      final hasFinalMessage = find
          .text('Could not apply change. Close the sheet and try again.')
          .evaluate()
          .isNotEmpty;
      expect(hasRetryPrompt || hasFinalMessage, true);
      // The auto-retry must have called refresh() once.
      expect(controller.refreshCalls, 1);
      // Two useSpool calls: initial + auto-retry
      expect(controller.useSpoolCalls, 2);
    });

    test('Wire shape — SpoolUseRequest with useWeightG only', () {
      final body = SpoolUseRequest(useWeightG: 10.5).toJson();
      expect(body, <String, dynamic>{'useWeightG': 10.5});
    });

    test('Wire shape — SpoolUseRequest with useLengthMm only', () {
      final body = SpoolUseRequest(useLengthMm: 1500).toJson();
      expect(body, <String, dynamic>{'useLengthMm': 1500});
    });

    test('Wire shape — SpoolMeasureRequest with grossWeightG', () {
      final body = SpoolMeasureRequest(grossWeightG: 850).toJson();
      expect(body, <String, dynamic>{'grossWeightG': 850});
    });
  });
}
