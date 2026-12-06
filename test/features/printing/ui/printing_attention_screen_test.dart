import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_attention_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

/// Holds the server-side queues; every action edits them like the server.
class _FakeRepo implements PrintingRepository {
  _FakeRepo({List<PendingUsage>? pending, List<PrintJobOut>? review})
    : pending = pending ?? [],
      review = review ?? [];

  final List<PendingUsage> pending;
  final List<PrintJobOut> review;
  final calls = <String>[];
  bool failActions = false;

  @override
  Future<List<PendingUsage>> fetchPendingUsages({
    CancelToken? cancelToken,
  }) async => List.of(pending);

  @override
  Future<List<PrintJobOut>> fetchJobsNeedingReview({
    CancelToken? cancelToken,
  }) async => List.of(review);

  void _act(String call, void Function() apply) {
    calls.add(call);
    if (failActions) throw Exception('boom');
    apply();
  }

  @override
  Future<PrintJobOut> assignPendingUsage(
    String id,
    String spoolId, {
    CancelToken? cancelToken,
  }) async {
    _act('assign $id $spoolId', () => pending.removeWhere((u) => u.id == id));
    return PrintJobOut(id: 'new', spoolId: spoolId);
  }

  @override
  Future<void> dismissPendingUsage(
    String id, {
    CancelToken? cancelToken,
  }) async => _act('dismiss $id', () => pending.removeWhere((u) => u.id == id));

  @override
  Future<PrintJobOut> confirmJob(String id, {CancelToken? cancelToken}) async {
    _act('confirm $id', () => review.removeWhere((j) => j.id == id));
    return PrintJobOut(id: id);
  }

  @override
  Future<PrintJobOut> reassignJob(
    String id,
    String spoolId, {
    CancelToken? cancelToken,
  }) async {
    _act('reassign $id $spoolId', () => review.removeWhere((j) => j.id == id));
    return PrintJobOut(id: id, spoolId: spoolId);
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

const _usageGrams = PendingUsage(
  id: 'pu-g',
  printerName: 'X1C',
  name: 'benchy.3mf',
  weightG: 12.5,
);
const _usageResin = PendingUsage(
  id: 'pu-r',
  printerName: 'Saturn',
  name: 'figure',
  volumeMl: 20,
);
const _usageLength = PendingUsage(
  id: 'pu-l',
  printerName: 'Ender',
  name: 'gear',
  lengthMm: 4200.4,
);
const _flagged = PrintJobOut(
  id: 'job-1',
  name: 'bracket',
  weightUsed: 8,
  spoolId: 'old',
  reviewReason: 'printer reported PETG, spool is PLA',
);

const _spools = [
  SpoolOut(id: 'old', lotNumber: 'LOT-OLD'),
  SpoolOut(id: 'new', lotNumber: 'LOT-NEW'),
];

Widget _app(_FakeRepo repo) => ProviderScope(
  overrides: [
    dioProvider.overrideWithValue(_MockDio()),
    printingRepositoryProvider.overrideWithValue(repo),
    printingSpoolsControllerProvider.overrideWith(
      (ref) => _StubSpools(_spools),
    ),
  ],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const PrintingAttentionScreen(),
  ),
);

Future<void> _pump(WidgetTester tester, _FakeRepo repo) async {
  tester.view.physicalSize = const Size(800, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_app(repo));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('empty: nothing needs attention', (tester) async {
    await _pump(tester, _FakeRepo());
    expect(find.text('Nothing needs your attention'), findsOneWidget);
    expect(find.text('Usage with no spool'), findsNothing);
    expect(find.text('Check these prints'), findsNothing);
  });

  testWidgets('amounts: grams, else resin ml, else filament mm', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeRepo(pending: [_usageGrams, _usageResin, _usageLength]),
    );
    expect(find.text('benchy.3mf on X1C: 12.5 g'), findsOneWidget);
    expect(find.text('figure on Saturn: 20 ml of resin'), findsOneWidget);
    expect(find.text('gear on Ender: 4200 mm of filament'), findsOneWidget);
  });

  testWidgets('charge spool: picks a spool, assigns, row disappears', (
    tester,
  ) async {
    final repo = _FakeRepo(pending: [_usageGrams]);
    await _pump(tester, repo);

    await tester.tap(find.text('Charge spool'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('#LOT-NEW'));
    await tester.pumpAndSettle();

    expect(repo.calls, ['assign pu-g new']);
    expect(find.text('benchy.3mf on X1C: 12.5 g'), findsNothing);
    expect(find.text('Nothing needs your attention'), findsOneWidget);
  });

  testWidgets('dismiss removes the entry without picking a spool', (
    tester,
  ) async {
    final repo = _FakeRepo(pending: [_usageGrams]);
    await _pump(tester, repo);

    await tester.tap(find.text('Dismiss'));
    await tester.pumpAndSettle();

    expect(repo.calls, ['dismiss pu-g']);
    expect(find.text('Nothing needs your attention'), findsOneWidget);
  });

  testWidgets('review: shows the reason, confirm clears the row', (
    tester,
  ) async {
    final repo = _FakeRepo(review: [_flagged]);
    await _pump(tester, repo);

    expect(find.text('bracket (8 g)'), findsOneWidget);
    expect(find.text('printer reported PETG, spool is PLA'), findsOneWidget);

    await tester.tap(find.text("It's correct"));
    await tester.pumpAndSettle();

    expect(repo.calls, ['confirm job-1']);
    expect(find.text('Nothing needs your attention'), findsOneWidget);
  });

  testWidgets('move to spool: reassigns to the picked spool', (tester) async {
    final repo = _FakeRepo(review: [_flagged]);
    await _pump(tester, repo);

    await tester.tap(find.text('Move to spool'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('#LOT-NEW'));
    await tester.pumpAndSettle();

    expect(repo.calls, ['reassign job-1 new']);
    expect(find.text('Nothing needs your attention'), findsOneWidget);
  });

  testWidgets('a failed action keeps the row and the buttons come back', (
    tester,
  ) async {
    final repo = _FakeRepo(review: [_flagged])..failActions = true;
    await _pump(tester, repo);

    await tester.tap(find.text("It's correct"));
    await tester.pumpAndSettle();

    expect(repo.calls, ['confirm job-1']);
    expect(find.text('bracket (8 g)'), findsOneWidget);
    expect(find.text("It's correct"), findsOneWidget);
    expect(
      find.text('Could not update this print. Try again.'),
      findsOneWidget,
    );
  });
}
