import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_printers_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_printer_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({
  required PrintingPrintersController printers,
  required PrintingSpoolsController spools,
  PrintingRepository? repository,
  PrinterOut? existing,
  Locale? locale,
}) {
  final overrides = <Override>[
    dioProvider.overrideWithValue(_MockDio()),
    printingPrintersControllerProvider.overrideWith((ref) => printers),
    printingSpoolsControllerProvider.overrideWith((ref) => spools),
  ];
  if (repository != null) {
    overrides.add(printingRepositoryProvider.overrideWithValue(repository));
  }
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: PrintingPrinterFormSheet(existing: existing)),
    ),
  );
}

class _StubPrinters extends PrintingPrintersController {
  _StubPrinters({required super.repository, required super.cancelToken})
    : super() {
    state = state.copyWith(status: PrintingPrintersStatus.loaded);
  }
}

class _StubSpools extends PrintingSpoolsController {
  _StubSpools({required super.repository, required super.cancelToken})
    : super() {
    state = state.copyWith(status: PrintingSpoolsStatus.loaded);
  }
}

class _RecordingRepository implements PrintingRepository {
  _RecordingRepository(this._dio);
  final Dio _dio;
  final List<Map<String, dynamic>> probeCalls = [];

  @override
  Future<PrinterTestResult> testPrinterConnection({
    required String url,
    String? apiKey,
    CancelToken? cancelToken,
  }) async {
    probeCalls.add({'url': url, 'apiKey': apiKey});
    return const PrinterTestResult(success: true, version: 'v1.0');
  }

  Dio get dio => _dio;

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingRepository _repo() => PrintingRepository(_MockDio());

PrintingPrintersController _printers() =>
    _StubPrinters(repository: _repo(), cancelToken: CancelToken());

PrintingSpoolsController _spools() =>
    _StubSpools(repository: _repo(), cancelToken: CancelToken());

void main() {
  group('printer form sheet — URL scheme accept + SSRF preflight', () {
    testWidgets('http:// URL is accepted in the field', (tester) async {
      await tester.pumpWidget(_wrap(printers: _printers(), spools: _spools()));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextFormField).at(1),
        'http://voron.local:7125',
      );
      await tester.pumpAndSettle();

      expect(find.text('http://voron.local:7125'), findsAtLeastNWidgets(1));
    });

    testWidgets('ws:// URL is accepted in the field (no scheme rewrite)', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(printers: _printers(), spools: _spools()));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextFormField).at(1),
        'ws://voron.local:7125/websocket',
      );
      await tester.pumpAndSettle();

      expect(
        find.text('ws://voron.local:7125/websocket'),
        findsAtLeastNWidgets(1),
      );
    });

    testWidgets('loopback URL rejected by preflight, no Dio call', (
      tester,
    ) async {
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(printers: _printers(), spools: _spools(), repository: recording),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'Voron');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'http://localhost:7125',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(OutlinedButton, 'Test connection'));
      await tester.pumpAndSettle();

      expect(
        recording.probeCalls,
        isEmpty,
        reason: 'SSRF preflight must reject without Dio call',
      );
    });

    testWidgets('public URL passes preflight and calls /printers/test', (
      tester,
    ) async {
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(printers: _printers(), spools: _spools(), repository: recording),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'Voron');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'http://voron-24.example.com:7125',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(OutlinedButton, 'Test connection'));
      await tester.pumpAndSettle();

      expect(recording.probeCalls, hasLength(1));
      expect(
        recording.probeCalls.first['url'],
        'http://voron-24.example.com:7125',
      );
    });

    testWidgets('mixed-case localhost variants are rejected', (tester) async {
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(printers: _printers(), spools: _spools(), repository: recording),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).first, 'Voron');
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'http://LocalHost:7125',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(OutlinedButton, 'Test connection'));
      await tester.pumpAndSettle();

      expect(recording.probeCalls, isEmpty);
    });
  });

  group('printer form sheet — validation + narrow layout', () {
    testWidgets('scheme-only URL is rejected before probing', (tester) async {
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(printers: _printers(), spools: _spools(), repository: recording),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(1), 'http://');
      await tester.tap(find.widgetWithText(OutlinedButton, 'Test connection'));
      await tester.pumpAndSettle();

      expect(recording.probeCalls, isEmpty);
      expect(
        find.text(
          'Enter a valid URL starting with http://, https://, ws:// or wss://',
        ),
        findsOne,
      );
    });

    testWidgets('loopback rejection message is localized', (tester) async {
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(
          printers: _printers(),
          spools: _spools(),
          repository: recording,
          locale: const Locale('de'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'http://127.0.0.1:7125',
      );
      final l10n = lookupAppLocalizations(const Locale('de'));
      await tester.tap(
        find.widgetWithText(
          OutlinedButton,
          l10n.printingPrinterTestConnectionButton,
        ),
      );
      await tester.pumpAndSettle();
      expect(recording.probeCalls, isEmpty);
      expect(find.text(l10n.printingPrinterTestLoopbackRejected), findsOne);
    });

    testWidgets('create mode offers the monitoring toggle (PRT8)', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(printers: _printers(), spools: _spools()));
      await tester.pumpAndSettle();
      expect(find.byType(SwitchListTile), findsOneWidget);
    });

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets(
        'edit mode fits a 320px phone at 1.5x text (${locale.languageCode})',
        (tester) async {
          tester.view.physicalSize = const Size(320, 900);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          await tester.pumpWidget(
            MediaQuery(
              data: const MediaQueryData(
                size: Size(320, 900),
                textScaler: TextScaler.linear(1.5),
              ),
              child: _wrap(
                printers: _printers(),
                spools: _spools(),
                locale: locale,
                existing: const PrinterOut(
                  id: 'p-1',
                  name: 'Voron',
                  moonrakerUrl: 'http://voron.local:7125',
                  hasApiKey: true,
                  activeSpoolId: 's-1',
                  activeSpoolName: 'PLA Black',
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          final l10n = lookupAppLocalizations(locale);
          expect(find.text(l10n.printingPrinterApiKeyKeep), findsOne);
          expect(find.byType(SwitchListTile), findsOne);
        },
      );
    }
  });
}
