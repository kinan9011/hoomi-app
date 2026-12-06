import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_printer_auto_jobs_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({required PrintingRepository repo}) {
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingRepositoryProvider.overrideWithValue(repo),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: SingleChildScrollView(
          child: PrintingPrinterAutoJobsSection(printer: _printer),
        ),
      ),
    ),
  );
}

const _printer = PrinterOut(id: 'p-1', name: 'Voron', activeSpoolId: 'spool-1');

class _RecordingRepo implements PrintingRepository {
  _RecordingRepo(Dio _);
  final List<String> fetchSpoolJobsCalls = [];

  @override
  Future<List<PrintJobOut>> fetchSpoolJobs(
    String spoolId, {
    int? limit = 100,
    CancelToken? cancelToken,
  }) async {
    fetchSpoolJobsCalls.add(spoolId);
    return [
      PrintJobOut(
        id: 'j-1',
        name: 'calibration_cube.gcode',
        weightUsed: 12.5,
        printedAt: _epoch,
        printerName: 'Voron',
        spoolId: 'spool-1',
        source: 'moonraker',
        printerId: 'p-1',
      ),
      PrintJobOut(
        id: 'j-2',
        name: 'manual job',
        weightUsed: 4,
        printedAt: _epoch,
        printerName: 'Other',
        spoolId: 'spool-1',
      ),
    ];
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _epoch = DateTime.utc(2026, 1, 1);

void main() {
  testWidgets('calls fetchSpoolJobs for activeSpoolId and filters by printer', (
    tester,
  ) async {
    final repo = _RecordingRepo(_MockDio());
    await tester.pumpWidget(_wrap(repo: repo));
    await tester.pumpAndSettle();

    expect(repo.fetchSpoolJobsCalls, ['spool-1']);
    // j-1 (printerId matches) shown.
    expect(find.text('calibration_cube.gcode'), findsOneWidget);
    // j-2 (different printerName) filtered out.
    expect(find.text('manual job'), findsNothing);
  });

  testWidgets('renders empty placeholder when printer has no active spool', (
    tester,
  ) async {
    final repo = _RecordingRepo(_MockDio());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dioProvider.overrideWithValue(_MockDio()),
          printingRepositoryProvider.overrideWithValue(repo),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: SingleChildScrollView(
              child: PrintingPrinterAutoJobsSection(
                printer: PrinterOut(id: 'p-2', name: 'NoSpool'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(repo.fetchSpoolJobsCalls, isEmpty);
    expect(find.textContaining('No auto-tracked jobs'), findsOneWidget);
  });
}
