import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_spools_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

final _stubRepo = PrintingRepository(Dio());

class _FakeSpoolsController extends PrintingSpoolsController {
  _FakeSpoolsController({required this.initialStatus, required this.spools})
    : super(repository: _stubRepo, cancelToken: CancelToken());

  final PrintingSpoolsStatus initialStatus;
  final List<SpoolOut> spools;

  @override
  Future<void> load() async {
    state = state.copyWith(status: initialStatus, allSpools: spools);
  }

  @override
  Future<void> refresh() async {}
}

void main() {
  Widget wrap(Widget child, PrintingSpoolsController controller) {
    return ProviderScope(
      overrides: [
        printingSpoolsControllerProvider.overrideWith((ref) => controller),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('renders loading state', (tester) async {
    final controller = _FakeSpoolsController(
      initialStatus: PrintingSpoolsStatus.loading,
      spools: const [],
    )..load();

    await tester.pumpWidget(wrap(const PrintingSpoolsWidget(), controller));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('renders error state with retry button', (tester) async {
    final controller = _FakeSpoolsController(
      initialStatus: PrintingSpoolsStatus.failure,
      spools: const [],
    )..load();

    await tester.pumpWidget(wrap(const PrintingSpoolsWidget(), controller));
    await tester.pump();

    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(l10n.printingSpoolsWidgetError), findsOneWidget);
    expect(find.text(l10n.retry), findsOneWidget);
  });

  testWidgets('renders empty state with cta button', (tester) async {
    final controller = _FakeSpoolsController(
      initialStatus: PrintingSpoolsStatus.empty,
      spools: const [],
    )..load();

    await tester.pumpWidget(wrap(const PrintingSpoolsWidget(), controller));
    await tester.pump();

    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(l10n.printingSpoolsWidgetEmpty), findsOneWidget);
    expect(find.text(l10n.printingAddSpoolTooltip), findsOneWidget);
  });

  testWidgets('renders loaded active spools', (tester) async {
    final spools = [
      const SpoolOut(
        id: 'spool-1',
        weightTotal: 1000,
        weightRemaining: 750,
        archived: false,
        filament: FilamentOut(
          id: 'filament-1',
          name: 'Prusament PLA Lipstick Red',
          material: 'PLA',
          colors: ['#FF0000'],
        ),
      ),
      const SpoolOut(
        id: 'spool-2',
        weightTotal: 1000,
        weightRemaining: 300,
        archived: false,
        filament: FilamentOut(
          id: 'filament-2',
          name: 'Galaxy Black',
          material: 'PLA',
          colors: ['#000000'],
        ),
      ),
    ];

    final controller = _FakeSpoolsController(
      initialStatus: PrintingSpoolsStatus.loaded,
      spools: spools,
    )..load();

    await tester.pumpWidget(wrap(const PrintingSpoolsWidget(), controller));
    await tester.pump();

    expect(find.text('Prusament PLA Lipstick Red'), findsOneWidget);
    expect(find.text('Galaxy Black'), findsOneWidget);
    expect(find.text('750g / 1000g'), findsOneWidget);
    expect(find.text('300g / 1000g'), findsOneWidget);
  });
}
