import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_printer_slots_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _FakeRepo implements PrintingRepository {
  _FakeRepo(this.slots);

  List<PrinterSlot> slots;
  final assigned = <(int, String?)>[];
  int fetches = 0;
  bool failSave = false;

  @override
  Future<List<PrinterSlot>> fetchPrinterSlots(
    String printerId, {
    CancelToken? cancelToken,
  }) async {
    fetches++;
    return List.of(slots);
  }

  @override
  Future<PrinterSlot> assignPrinterSlot(
    String printerId,
    int slotIndex,
    String? spoolId, {
    CancelToken? cancelToken,
  }) async {
    assigned.add((slotIndex, spoolId));
    if (failSave) throw Exception('boom');
    slots = [
      for (final s in slots)
        s.slotIndex == slotIndex
            ? s.copyWith(
                spoolId: spoolId,
                spoolName: spoolId == null ? null : 'PLA Red',
              )
            : s,
    ];
    return slots.firstWhere((s) => s.slotIndex == slotIndex);
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubSpools extends PrintingSpoolsController {
  _StubSpools(List<SpoolOut> seed)
    : super(
        repository: PrintingRepository(_MockDio()),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(
      status: PrintingSpoolsStatus.loaded,
      allSpools: seed,
      filteredSpools: seed,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

const _printer = PrinterOut(id: 'p-1', name: 'X1C', kind: PrinterKind.bambu);

Future<void> _open(WidgetTester tester, _FakeRepo repo) async {
  tester.view.physicalSize = const Size(800, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dioProvider.overrideWithValue(_MockDio()),
        printingRepositoryProvider.overrideWithValue(repo),
        printingSpoolsControllerProvider.overrideWith(
          (ref) => _StubSpools(const [SpoolOut(id: 's-red', lotNumber: 'RED')]),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showPrintingPrinterSlotsSheet(context, _printer),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('no slots yet: explains and offers refresh', (tester) async {
    final repo = _FakeRepo(const []);
    await _open(tester, repo);

    expect(find.text('Spools in X1C'), findsOneWidget);
    expect(
      find.text(
        'No slots yet. They appear after Hoomi has connected to the printer.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Refresh'));
    await tester.pumpAndSettle();
    expect(repo.fetches, 2);
  });

  testWidgets('labels: AMS unit/tray from the index, 254 is external', (
    tester,
  ) async {
    await _open(
      tester,
      _FakeRepo(const [
        PrinterSlot(slotIndex: 6, reportedMaterial: 'PETG'),
        PrinterSlot(slotIndex: kExternalSlotIndex),
      ]),
    );

    expect(find.text('AMS 2, tray 3'), findsOneWidget);
    expect(find.text('External spool'), findsOneWidget);
    expect(find.text('PETG'), findsOneWidget);
    expect(find.text('Empty'), findsOneWidget);
  });

  testWidgets('assigning a spool PUTs it and shows the spool name', (
    tester,
  ) async {
    final repo = _FakeRepo(const [PrinterSlot(slotIndex: 0)]);
    await _open(tester, repo);

    await tester.tap(find.text('AMS 1, tray 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('#RED'));
    await tester.pumpAndSettle();

    expect(repo.assigned, [(0, 's-red')]);
    expect(find.textContaining('PLA Red'), findsOneWidget);
    // Let the toast's timers run out.
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('clearing a slot sends a null spool', (tester) async {
    final repo = _FakeRepo(const [
      PrinterSlot(slotIndex: 1, spoolId: 's-red', spoolName: 'PLA Red'),
    ]);
    await _open(tester, repo);

    await tester.tap(find.text('AMS 1, tray 2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('No spool'));
    await tester.pumpAndSettle();

    expect(repo.assigned, [(1, null)]);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a failed save refetches so the row shows the stored value', (
    tester,
  ) async {
    final repo = _FakeRepo(const [PrinterSlot(slotIndex: 0)])..failSave = true;
    await _open(tester, repo);
    final before = repo.fetches;

    await tester.tap(find.text('AMS 1, tray 1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('#RED'));
    await tester.pumpAndSettle();

    expect(repo.fetches, greaterThan(before));
    expect(find.text('Slot updated.'), findsNothing);
    await tester.pump(const Duration(seconds: 5));
  });
}
