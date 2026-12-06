import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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
    PrinterKind kind = PrinterKind.moonraker,
    String? deviceSerial,
    CancelToken? cancelToken,
  }) async {
    probeCalls.add({
      'url': url,
      'apiKey': apiKey,
      'kind': kind,
      'deviceSerial': deviceSerial,
    });
    return const PrinterTestResult(success: true, version: 'v1.0');
  }

  Dio get dio => _dio;

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Create fails the way the server does for a Bambu printer with no serial.
class _RejectingPrinters extends _StubPrinters {
  _RejectingPrinters({required super.repository, required super.cancelToken});

  PrinterCreate? lastCreate;

  @override
  Future<PrinterOut> createPrinter(PrinterCreate request) async {
    lastCreate = request;
    throw const ValidationException(
      message: 'deviceSerial is required for Bambu printers',
      fieldErrors: {
        'deviceSerial': ['deviceSerial is required for Bambu printers'],
      },
    );
  }
}

Future<void> _pickKind(WidgetTester tester, String label) async {
  await tester.tap(find.byType(DropdownButtonFormField<PrinterKind>));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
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

      await tester.ensureVisible(
        find.widgetWithText(OutlinedButton, 'Test connection'),
      );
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

      await tester.ensureVisible(
        find.widgetWithText(OutlinedButton, 'Test connection'),
      );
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

      await tester.ensureVisible(
        find.widgetWithText(OutlinedButton, 'Test connection'),
      );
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
      await tester.ensureVisible(
        find.widgetWithText(OutlinedButton, 'Test connection'),
      );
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
      final testButton = find.widgetWithText(
        OutlinedButton,
        l10n.printingPrinterTestConnectionButton,
      );
      await tester.ensureVisible(testButton);
      await tester.tap(testButton);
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

  group('printer form sheet — printer integrations', () {
    Future<void> tall(WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    }

    testWidgets('SDCP has no login: the API key field is hidden', (
      tester,
    ) async {
      await tall(tester);
      await tester.pumpWidget(_wrap(printers: _printers(), spools: _spools()));
      await tester.pumpAndSettle();
      expect(find.text('API key'), findsOneWidget);

      await _pickKind(tester, 'Elegoo resin (SDCP)');

      expect(find.text('API key'), findsNothing);
      expect(find.text('Mainboard ID (optional)'), findsOneWidget);
    });

    testWidgets('Bambu asks for the LAN access code and a serial', (
      tester,
    ) async {
      await tall(tester);
      await tester.pumpWidget(_wrap(printers: _printers(), spools: _spools()));
      await tester.pumpAndSettle();

      await _pickKind(tester, 'Bambu Lab');

      expect(find.text('LAN access code'), findsOneWidget);
      expect(find.text('Serial number'), findsOneWidget);
      // One AMS-based printer: no single "active spool" to pick.
      expect(find.text('Active spool'), findsNothing);
    });

    testWidgets('Bambu test connection needs a serial, sends kind + serial', (
      tester,
    ) async {
      await tall(tester);
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(printers: _printers(), spools: _spools(), repository: recording),
      );
      await tester.pumpAndSettle();
      await _pickKind(tester, 'Bambu Lab');
      await tester.enterText(find.byType(TextFormField).first, 'X1C');
      await tester.enterText(find.byType(TextFormField).at(1), '192.168.1.60');
      await tester.pumpAndSettle();

      final test = find.widgetWithText(OutlinedButton, 'Test connection');
      await tester.ensureVisible(test);
      await tester.tap(test);
      await tester.pumpAndSettle();
      expect(recording.probeCalls, isEmpty);
      expect(find.text('Serial number is required'), findsOneWidget);

      await tester.enterText(
        find.byType(TextFormField).at(2),
        '01P00A123456789',
      );
      await tester.tap(test);
      await tester.pumpAndSettle();

      expect(recording.probeCalls, hasLength(1));
      expect(recording.probeCalls.first['kind'], PrinterKind.bambu);
      expect(recording.probeCalls.first['deviceSerial'], '01P00A123456789');
      expect(recording.probeCalls.first['url'], '192.168.1.60');
    });

    testWidgets('a bare loopback IP is still rejected for Bambu', (
      tester,
    ) async {
      await tall(tester);
      final recording = _RecordingRepository(_MockDio());
      await tester.pumpWidget(
        _wrap(printers: _printers(), spools: _spools(), repository: recording),
      );
      await tester.pumpAndSettle();
      await _pickKind(tester, 'Bambu Lab');
      await tester.enterText(find.byType(TextFormField).at(1), '127.0.0.1');
      await tester.enterText(find.byType(TextFormField).at(2), 'SERIAL1');
      final test = find.widgetWithText(OutlinedButton, 'Test connection');
      await tester.ensureVisible(test);
      await tester.tap(test);
      await tester.pumpAndSettle();

      expect(recording.probeCalls, isEmpty);
    });

    testWidgets('a 422 on deviceSerial is shown under the serial field', (
      tester,
    ) async {
      await tall(tester);
      final printers = _RejectingPrinters(
        repository: _repo(),
        cancelToken: CancelToken(),
      );
      await tester.pumpWidget(_wrap(printers: printers, spools: _spools()));
      await tester.pumpAndSettle();
      await _pickKind(tester, 'Bambu Lab');
      await tester.enterText(find.byType(TextFormField).first, 'X1C');
      await tester.enterText(find.byType(TextFormField).at(1), '192.168.1.60');
      await tester.enterText(find.byType(TextFormField).at(2), 'SN1');
      await tester.pumpAndSettle();

      final save = find.widgetWithText(FilledButton, 'Save');
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();

      expect(printers.lastCreate?.kind, PrinterKind.bambu);
      expect(printers.lastCreate?.deviceSerial, 'SN1');
      expect(
        find.text('deviceSerial is required for Bambu printers'),
        findsOneWidget,
      );
    });
  });
}
