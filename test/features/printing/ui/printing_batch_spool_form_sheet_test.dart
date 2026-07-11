import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_filaments_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart' as repo;
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required PrintingFilamentsController filaments,
  required PrintingSpoolsController spools,
  repo.PrintingRepository? repository,
}) {
  final overrides = <Override>[
    dioProvider.overrideWithValue(_MockDio()),
    printingFilamentsControllerProvider.overrideWith((ref) => filaments),
    printingSpoolsControllerProvider.overrideWith((ref) => spools),
  ];
  if (repository != null) {
    overrides.add(repo.printingRepositoryProvider.overrideWithValue(repository));
  }
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: PrintingBatchSpoolFormSheet(),
      ),
    ),
  );
}

class _StubFilaments extends PrintingFilamentsController {
  _StubFilaments({
    required super.repository,
    required super.cancelToken,
    required List<FilamentOut> filaments,
  }) : super() {
    state = PrintingFilamentsState(
      status: PrintingFilamentsStatus.loaded,
      filaments: filaments,
      mutationStatus: PrintingFilamentMutationStatus.idle,
    );
  }
}

class _StubSpools extends PrintingSpoolsController {
  _StubSpools({
    required super.repository,
    required super.cancelToken,
  }) : super() {
    state = state.copyWith(status: PrintingSpoolsStatus.loaded);
  }
}

/// A repository spy that records batch create calls without hitting Dio.
class _RecordingRepo implements repo.PrintingRepository {
  _RecordingRepo(this._dio);
  final Dio _dio;
  List<SpoolCreate>? lastBatch;

  @override
  Future<List<SpoolOut>> batchCreateSpools(
    List<SpoolCreate> spools, {
    CancelToken? cancelToken,
  }) async {
    lastBatch = spools;
    return spools
        .map(
          (s) => SpoolOut(
            id: 'spool-x',
            weightTotal: s.weightTotal,
            weightUsed: 0,
            price: s.price,
            notes: s.notes,
            visibility: s.visibility,
            archived: false,
          ),
        )
        .toList(growable: false);
  }

  @override
  Dio get dio => _dio;

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

repo.PrintingRepository _repo() => repo.PrintingRepository(_MockDio());

void main() {
  group('batch spool form sheet — cap 50 + price column', () {
    testWidgets(
      'constant cap is 50 (not legacy 500)',
      (tester) async {
        expect(kBatchSpoolRowCap, 50);
        expect(kBatchSpoolRowCap, isNot(500));
      },
    );

    testWidgets(
      'UI displays rows / cap counter when at cap',
      (tester) async {
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
          filaments: [
            const FilamentOut(id: 'm1', name: 'PLA', material: 'PLA'),
          ],
        );
        final spools = _StubSpools(
          repository: _repo(),
          cancelToken: CancelToken(),
        );

        await tester.pumpWidget(_wrap(
          filaments: filaments,
          spools: spools,
        ));
        await tester.pumpAndSettle();

        // Press "+" repeatedly until disabled. kBatchSpoolRowCap = 50 → cap after 49 more (we start with 1).
        final addBtn = find.byIcon(Icons.add);
        for (var i = 0; i < kBatchSpoolRowCap - 1; i++) {
          await tester.tap(addBtn.first, warnIfMissed: false);
          await tester.pumpAndSettle();
        }
        // Try one more — should be no-op because button is disabled.
        await tester.tap(addBtn.first, warnIfMissed: false);
        await tester.pumpAndSettle();

        // The "50 / 50" indicator should be present.
        expect(find.text('50 / 50'), findsOneWidget);
      },
    );

    testWidgets(
      'submit batch includes price per row when provided',
      (tester) async {
        final filaments = _StubFilaments(
          repository: _repo(),
          cancelToken: CancelToken(),
          filaments: [
            const FilamentOut(id: 'm1', name: 'PLA', material: 'PLA'),
          ],
        );
        final spools = _StubSpools(
          repository: _repo(),
          cancelToken: CancelToken(),
        );
        final recording = _RecordingRepo(_MockDio());

        await tester.pumpWidget(_wrap(
          filaments: filaments,
          spools: spools,
          repository: recording,
        ));
        await tester.pumpAndSettle();

        // Pick the filament for the first row.
        final pickerFinder = find.widgetWithText(InputDecorator, '—');
        expect(pickerFinder, findsOneWidget);
        await tester.tap(pickerFinder, warnIfMissed: false);
        await tester.pumpAndSettle(const Duration(milliseconds: 800));
        expect(find.text('Select Material'), findsOneWidget,
            reason: 'picker modal should be visible');
        await tester.tap(find.text('PLA').last, warnIfMissed: false);
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pumpAndSettle();

        // Enter weight + price.
        await tester.enterText(
          find.byType(TextFormField).at(0),
          '500',
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byType(TextFormField).at(1),
          '24.99',
        );
        await tester.pumpAndSettle();

        // Submit.
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        final filledButtons = find.byType(FilledButton);
        await tester.ensureVisible(filledButtons);
        await tester.pumpAndSettle();
        await tester.tap(filledButtons);
        await tester.pumpAndSettle();

        expect(recording.lastBatch, isNotNull);
        expect(recording.lastBatch!.length, 1);
        expect(recording.lastBatch!.first.weightTotal, 500.0);
        expect(recording.lastBatch!.first.price, 24.99);
      },
    );
  });
}