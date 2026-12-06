import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_locations_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_spool_detail_screen.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_job_tile.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _MockLocationsRepo extends Mock implements LocationsRepository {}

const _longName =
    'Werkstattregal im Keller hinter der Waschmaschine, oberstes Fach links';

/// Mutations report failure through `mutationStatus` (they never throw) —
/// exactly like the real controller.
class _FailingDetail extends PrintingSpoolDetailController {
  _FailingDetail({required SpoolOut spool, List<PrintJobOut> jobs = const []})
    : super(
        spoolId: spool.id,
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
      ) {
    state = PrintingSpoolDetailState(
      spoolId: spool.id,
      status: PrintingSpoolDetailStatus.loaded,
      jobs: jobs,
      mutationStatus: PrintingMutationStatus.idle,
      spool: spool,
    );
  }

  @override
  Future<void> updateSpool(SpoolUpdate request) async {
    state = state.copyWith(mutationStatus: PrintingMutationStatus.failure);
  }

  @override
  Future<void> deleteJob(String jobId) async {
    state = state.copyWith(mutationStatus: PrintingMutationStatus.failure);
  }
}

class _StubLocations extends PrintingLocationsController {
  _StubLocations() : super(_MockLocationsRepo());

  @override
  PrintingLocationsState get state => PrintingLocationsState(
    status: PrintingLocationsStatus.loaded,
    locations: [
      LocationSummary(
        id: 'loc-1',
        name: _longName,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    ],
  );

  @override
  Future<void> refresh() async {}
}

final _spool = SpoolOut(
  id: 'spool-1',
  weightTotal: 1000,
  weightUsed: 250,
  weightRemaining: 750,
  percentRemaining: 75,
  price: 24.5,
  locationId: 'loc-1',
  purchaseDate: DateTime.utc(2026, 3, 4),
  filament: const FilamentOut(
    id: 'f1',
    name: 'Prusament PETG Jet Black with an extremely long product name',
    material: 'PETG',
  ),
);

Widget _wrap(
  PrintingSpoolDetailController detail, {
  Locale locale = const Locale('en'),
}) {
  return ProviderScope(
    overrides: [
      printingRepositoryProvider.overrideWithValue(
        PrintingRepository(_MockDio()),
      ),
      printingSpoolDetailControllerProvider.overrideWith((ref, id) => detail),
      printingLocationsControllerProvider.overrideWith(
        (ref) => _StubLocations(),
      ),
    ],
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const PrintingSpoolDetailScreen(spoolId: 'spool-1'),
    ),
  );
}

void main() {
  testWidgets('failed archive shows an error, not a success snackbar', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(_FailingDetail(spool: _spool)));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_horiz_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('spoolArchiveMenu')));
    await tester.pumpAndSettle();
    expect(find.text('Archive spool?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Archive'));
    await tester.pumpAndSettle();

    expect(find.text('Could not save spool. Try again.'), findsOneWidget);
    expect(find.text('Spool archived'), findsNothing);
  });

  testWidgets('failed job delete shows an error, not "Job deleted"', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        _FailingDetail(
          spool: _spool,
          jobs: const [PrintJobOut(id: 'j1', name: 'Benchy')],
        ),
      ),
    );
    await tester.pumpAndSettle();

    final jobMenu = find.descendant(
      of: find.byType(PrintingJobTile),
      matching: find.byType(PopupMenuButton<String>),
    );
    await tester.scrollUntilVisible(
      jobMenu,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    // The list scrolls under the glass top bar; centre the menu so the tap
    // reaches it, not the bar.
    await Scrollable.ensureVisible(tester.element(jobMenu), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(jobMenu);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete job').last);
    await tester.pumpAndSettle();
    // Confirm in the sheet.
    await tester.tap(find.text('Delete job').last);
    await tester.pumpAndSettle();

    expect(find.text('Could not delete job. Try again.'), findsOneWidget);
    expect(find.text('Job deleted'), findsNothing);
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets(
      'narrow ${locale.languageCode} layout at 2x text has no overflow',
      (tester) async {
        tester.view.physicalSize = const Size(320, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 900),
              textScaler: TextScaler.linear(2),
            ),
            child: _wrap(_FailingDetail(spool: _spool), locale: locale),
          ),
        );
        await tester.pumpAndSettle();

        // Overflow would be reported as a FlutterError by the framework.
        expect(tester.takeException(), isNull);
        // The long location value is ellipsized rather than squeezing the
        // label into a one-letter column.
        final label = tester.getSize(
          find.text(lookupAppLocalizations(locale).printingSpoolLocation),
        );
        expect(label.width, greaterThan(40));
      },
    );
  }
}
