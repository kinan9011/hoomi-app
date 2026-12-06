import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_meter_form_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository() : super(Dio());

  final created = <MeterCreate>[];

  @override
  Future<MeterOut> createMeter(
    MeterCreate request, {
    CancelToken? cancelToken,
  }) async {
    created.add(request);
    return MeterOut(
      id: 'meter-${created.length}',
      groupId: 'group-1',
      name: request.name,
      type: request.type,
      unit: request.unit,
      icon: request.icon,
      meterNumber: request.meterNumber,
      notes: request.notes,
    );
  }
}

Widget _host(
  _FakeUtilitiesRepository repo, {
  Locale locale = const Locale('en'),
  double textScale = 1,
}) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const UtilitiesMeterFormScreen(),
      ),
      GoRoute(
        path: '/utilities/meters/:id',
        builder: (context, state) => Text(state.uri.toString()),
      ),
    ],
  );
  addTearDown(router.dispose);
  return ProviderScope(
    overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp.router(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
    ),
  );
}

void main() {
  testWidgets('85-10 form enforces max lengths and includes meter number', (
    tester,
  ) async {
    final repo = _FakeUtilitiesRepository();
    await tester.pumpWidget(_host(repo));
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (widget) => widget is TextField && widget.maxLength == 255,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is TextField && widget.maxLength == 64,
      ),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) => widget is TextField && widget.maxLength == 500,
      ),
      findsOneWidget,
    );
    expect(find.text('Meter number'), findsOneWidget);
  });

  testWidgets('85-10 type suggests unit until user edits it', (tester) async {
    final repo = _FakeUtilitiesRepository();
    await tester.pumpWidget(_host(repo));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gas'));
    await tester.pumpAndSettle();
    expect(find.text('m³'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Unit'), 'therms');
    await tester.tap(find.text('Water'));
    await tester.pumpAndSettle();

    expect(find.text('therms'), findsOneWidget);
    expect(find.text('m³'), findsNothing);
  });

  testWidgets('85-10 create-and-add clears name and unit but preserves type', (
    tester,
  ) async {
    final repo = _FakeUtilitiesRepository();
    await tester.pumpWidget(_host(repo));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Boiler');
    await tester.tap(find.text('Gas'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Meter number'),
      'G-123',
    );
    await tester.ensureVisible(find.text('Create and add another'));
    await tester.tap(find.text('Create and add another'));
    await tester.pumpAndSettle();

    expect(repo.created.single.meterNumber, 'G-123');
    expect(repo.created.single.unit, 'm³');
    expect(find.text('Boiler'), findsNothing);
    expect(find.text('m³'), findsNothing);
    expect(
      tester
          .widget<FilterChip>(find.widgetWithText(FilterChip, 'Gas'))
          .selected,
      isTrue,
    );
  });

  testWidgets('85-10 normal create offers onboarding deep links', (
    tester,
  ) async {
    final repo = _FakeUtilitiesRepository();
    await tester.pumpWidget(_host(repo));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Kitchen');
    await tester.tap(find.text('Electricity'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(HButton, 'Add Meter'));
    await tester.tap(find.widgetWithText(HButton, 'Add Meter'));
    await tester.pumpAndSettle();

    expect(find.text('Add first reading'), findsOneWidget);
    await tester.tap(find.text('Add first reading'));
    await tester.pumpAndSettle();

    expect(
      find.text('/utilities/meters/meter-1?openReading=1'),
      findsOneWidget,
    );
  });

  testWidgets('form stays usable on a narrow RTL display at 200% text', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _host(
        _FakeUtilitiesRepository(),
        locale: const Locale('ar'),
        textScale: 2,
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsWidgets);
    await tester.ensureVisible(find.text('إنشاء وإضافة عدّاد آخر'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders form sections and submit bar', (tester) async {
    final repo = _FakeUtilitiesRepository();
    await tester.pumpWidget(_host(repo));
    await tester.pumpAndSettle();

    expect(find.text('Basic Details'), findsOneWidget);
    expect(find.text('Identification'), findsOneWidget);
    expect(find.text('Customization'), findsOneWidget);

    expect(find.text('Cancel'), findsOneWidget);
    expect(
      find.text('Add Meter'),
      findsWidgets,
    ); // Used in appBar and submit bar
  });
}
