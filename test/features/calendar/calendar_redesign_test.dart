import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/calendar/data/calendar_controller.dart';
import 'package:hoomi_app/features/calendar/data/calendar_repository.dart';
import 'package:hoomi_app/features/calendar/models/calendar_event.dart';
import 'package:hoomi_app/features/calendar/ui/calendar_screen.dart';
import 'package:hoomi_app/features/calendar/ui/widgets/calendar_filter_chip.dart';
import 'package:hoomi_app/features/calendar/ui/widgets/calendar_month_grid.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

const _modules = {'maintenance', 'subscriptionTracker', 'wardrobe'};

class _MockCalendarRepository extends Mock implements CalendarRepository {}

class _StubCalendarController extends CalendarController {
  _StubCalendarController(CalendarState initial)
    : super(repository: _MockCalendarRepository(), cancelToken: CancelToken()) {
    state = initial;
  }

  final loads = <DateTime>[];

  @override
  Future<void> loadMonth(
    DateTime month, {
    required Set<String> usableModules,
    bool force = false,
  }) async {
    loads.add(month);
  }
}

DateTime get _today {
  final now = DateTime.now();
  return DateTime.utc(now.year, now.month, now.day);
}

/// A day of this month that is not today (so its dots are not on the
/// accent-filled selection).
DateTime get _otherDay =>
    DateTime.utc(_today.year, _today.month, _today.day == 15 ? 16 : 15);

MaintenanceEntrySummary _entry(String id, DateTime day) =>
    MaintenanceEntrySummary(
      id: id,
      itemId: 'item-$id',
      name: 'Maintenance $id',
      scheduledDate: day,
      itemName: 'Item $id',
    );

CalendarEvent _maintenance(String id, DateTime day) =>
    CalendarEventMaintenance(_entry(id, day));

CalendarEvent _subscription(DateTime day) => CalendarEventSubscription(
  TrackedSubscriptionOut(
    id: 'sub-1',
    name: 'Streaming',
    category: 'media',
    amount: 9.99,
    currency: 'EUR',
    billingCycle: 'monthly',
    nextBilling: day,
    startedAt: DateTime(2025),
  ),
);

CalendarEvent _plan(DateTime day) => CalendarEventWardrobePlan(
  WardrobePlanEntry(
    id: 'p1',
    lookName: 'Office look',
    createdAt: DateTime(2026),
  ),
  day,
);

CalendarState _loaded(
  Map<DateTime, List<CalendarEvent>> events, {
  CalendarLoadStatus status = CalendarLoadStatus.loaded,
}) => CalendarState(
  status: status,
  eventsByDay: events,
  loadedMonths: {DateTime.utc(_today.year, _today.month)},
);

Future<_StubCalendarController> _pump(
  WidgetTester tester,
  CalendarState state, {
  double width = 390,
  double height = 1000,
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final controller = _StubCalendarController(state);
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => const CalendarScreen()),
      GoRoute(
        path: '/items/:id',
        builder: (_, s) => Text('item page ${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: '/subscription-tracker/:id',
        builder: (_, s) => Text('subscription page ${s.pathParameters['id']}'),
      ),
      GoRoute(
        path: '/wardrobe/calendar',
        builder: (_, _) => const Text('wardrobe calendar page'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        calendarControllerProvider.overrideWith((ref) => controller),
        usableModulesProvider.overrideWithValue(_modules),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        locale: locale,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

Finder _cell(DateTime day) =>
    find.byKey(ValueKey('calendarDay-${day.year}-${day.month}-${day.day}'));

/// Colours of the event dots drawn in [day]'s cell.
List<Color> _dotColors(WidgetTester tester, DateTime day) => tester
    .widgetList<DecoratedBox>(
      find.descendant(of: _cell(day), matching: find.byType(DecoratedBox)),
    )
    .map((b) => b.decoration)
    .whereType<BoxDecoration>()
    .where((d) => d.shape == BoxShape.circle && d.color != null)
    .map((d) => d.color!)
    .toList();

Color _hueDot(HoomiModule m) => HoomiColors.oklch(0.65, 0.16, m.hue);

HIconButton _iconButton(WidgetTester tester, String tooltip) =>
    tester.widget<HIconButton>(
      find.ancestor(
        of: find.byTooltip(tooltip),
        matching: find.byType(HIconButton),
      ),
    );

void main() {
  group('Calendar redesign', () {
    testWidgets('day cell shows dots in module hues', (tester) async {
      await _pump(
        tester,
        _loaded({
          _otherDay: [
            _maintenance('m1', _otherDay),
            _subscription(_otherDay),
            _plan(_otherDay),
          ],
        }),
      );
      expect(_dotColors(tester, _otherDay), [
        _hueDot(HoomiModule.maintenance),
        _hueDot(HoomiModule.subscriptionTracker),
        _hueDot(HoomiModule.wardrobe),
      ]);
      expect(
        find.descendant(
          of: _cell(_otherDay),
          matching: find.textContaining('+'),
        ),
        findsNothing,
      );
    });

    testWidgets('+N shown beyond 3 events', (tester) async {
      await _pump(
        tester,
        _loaded({
          _otherDay: [
            for (var i = 0; i < 32; i++) _maintenance('m$i', _otherDay),
          ],
        }),
      );
      expect(_dotColors(tester, _otherDay), hasLength(3));
      expect(
        find.descendant(of: _cell(_otherDay), matching: find.text('+29')),
        findsOneWidget,
      );

      // Review Focus 2: the day list holds all 32 and scrolls to the last.
      await tester.tap(_cell(_otherDay));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Maintenance m31'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Maintenance m31'), findsOneWidget);
    });

    testWidgets('filter chip hides other sources', (tester) async {
      await _pump(
        tester,
        _loaded({
          _today: [_maintenance('e1', _today), _subscription(_today)],
          _otherDay: [_maintenance('e2', _otherDay), _subscription(_otherDay)],
        }),
      );
      // Legend chips: All + one per usable source, with the module hue dot.
      for (final label in ['All', 'Maintenance', 'Subscriptions', 'Wardrobe']) {
        expect(find.widgetWithText(CalendarFilterChip, label), findsOneWidget);
      }
      final chip = tester.widget<CalendarFilterChip>(
        find.widgetWithText(CalendarFilterChip, 'Subscriptions'),
      );
      expect(chip.dotColor, _hueDot(HoomiModule.subscriptionTracker));
      expect(find.text('Maintenance e1'), findsOneWidget);

      await tester.tap(
        find.widgetWithText(CalendarFilterChip, 'Subscriptions'),
      );
      await tester.pumpAndSettle();

      expect(find.text('Maintenance e1'), findsNothing);
      expect(find.text('Streaming'), findsOneWidget);
      expect(_dotColors(tester, _otherDay), [
        _hueDot(HoomiModule.subscriptionTracker),
      ]);
    });

    testWidgets('tapping maintenance event opens item', (tester) async {
      await _pump(
        tester,
        _loaded({
          _today: [_maintenance('e1', _today)],
        }),
      );
      // Row: module tile, title, chevron.
      expect(find.byType(ModIcon), findsWidgets);
      await tester.tap(find.text('Maintenance e1'));
      await tester.pumpAndSettle();
      expect(find.text('item page item-e1'), findsOneWidget);
    });

    testWidgets('event rows name their app for screen readers', (tester) async {
      final handle = tester.ensureSemantics();
      await _pump(
        tester,
        _loaded({
          _today: [_maintenance('e1', _today), _subscription(_today)],
        }),
      );
      final l10n = AppLocalizations.of(
        tester.element(find.byType(HRow).first),
      )!;
      for (final m in [
        HoomiModule.maintenance,
        HoomiModule.subscriptionTracker,
      ]) {
        expect(
          find.bySemanticsLabel(
            RegExp(
              '^${RegExp.escape('Open calendar event\n${m.shortLabel(l10n)}')}',
            ),
          ),
          findsOneWidget,
        );
      }
      handle.dispose();
    });

    testWidgets('agenda toggle shows grouped list', (tester) async {
      await _pump(
        tester,
        _loaded({
          _today: [_maintenance('e1', _today)],
          _otherDay: [_maintenance('e2', _otherDay)],
        }),
      );
      expect(find.text('Maintenance e2'), findsNothing);
      expect(find.text('Today'), findsOneWidget);

      await tester.tap(find.byTooltip('Switch to list view'));
      await tester.pumpAndSettle();

      expect(find.byType(CalendarMonthGrid), findsNothing);
      expect(find.text('Maintenance e1'), findsOneWidget);
      expect(find.text('Maintenance e2'), findsOneWidget);
      // One heading per day; month switching stays available.
      expect(find.byType(SecTitle), findsNWidgets(2));
      expect(find.byTooltip('Next month'), findsOneWidget);
      expect(find.byTooltip('Switch to month view'), findsOneWidget);
    });

    testWidgets('desktop two columns', (tester) async {
      await _pump(
        tester,
        _loaded({
          _today: [_maintenance('e1', _today)],
        }),
        width: 1300,
        height: 1000,
      );
      final grid = tester.getRect(find.byType(CalendarMonthGrid));
      final heading = tester.getRect(find.text('Today'));
      expect(heading.left, greaterThan(grid.right));
      expect(heading.top, lessThan(grid.bottom));
      // Month card ≈ 1.5fr, day list ≈ 1fr.
      final row = tester.getRect(find.text('Maintenance e1'));
      expect(grid.width, greaterThan(row.width));
      expect(tester.getSize(_cell(_today)).height, 64);
    });

    testWidgets('phone day cells are 46 high', (tester) async {
      await _pump(tester, _loaded({}));
      expect(tester.getSize(_cell(_today)).height, 46);
    });

    testWidgets('selected day is accent filled, today has a ring', (
      tester,
    ) async {
      await _pump(tester, _loaded({}));
      await tester.tap(_cell(_otherDay));
      await tester.pumpAndSettle();
      BoxDecoration? deco(DateTime day) => tester
          .widgetList<Container>(
            find.descendant(of: _cell(day), matching: find.byType(Container)),
          )
          .map((c) => c.decoration)
          .whereType<BoxDecoration>()
          .firstOrNull;
      expect(deco(_otherDay)?.color, isNotNull);
      expect(deco(_today)?.border, isNotNull);
      expect(deco(_today)?.color, isNull);
      expect(find.text('Today'), findsNothing);
    });
  });

  group('Calendar keep-list (DESIGN_HANDOFF 914-932)', () {
    testWidgets('Go to today is always present, disabled on today', (
      tester,
    ) async {
      final controller = await _pump(tester, _loaded({}));
      expect(find.byTooltip('Go to today'), findsOneWidget);
      expect(_iconButton(tester, 'Go to today').onPressed, isNull);

      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      expect(_iconButton(tester, 'Go to today').onPressed, isNotNull);
      await tester.tap(find.byTooltip('Go to today'));
      await tester.pumpAndSettle();
      expect(controller.loads.last.month, _today.month);
      expect(_iconButton(tester, 'Go to today').onPressed, isNull);
    });

    testWidgets('previous / next month buttons load months', (tester) async {
      final controller = await _pump(tester, _loaded({}));
      await tester.tap(find.byTooltip('Previous month'));
      await tester.pumpAndSettle();
      final prev = DateTime(_today.year, _today.month - 1);
      expect(controller.loads.last.month, prev.month);
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      expect(controller.loads.last.month, _today.month);
    });

    testWidgets('RTL month chevrons are mirrored exactly once', (tester) async {
      final controller = await _pump(
        tester,
        _loaded({}),
        locale: const Locale('ar'),
      );
      final previous = find.byTooltip('الشهر السابق');
      final next = find.byTooltip('الشهر التالي');

      // Horizontal mirror transforms between the button and the glyph: the
      // framework's matchTextDirection flip must be the only one.
      int mirrors(Finder button) => tester
          .widgetList<Transform>(
            find.descendant(of: button, matching: find.byType(Transform)),
          )
          .where((t) => t.transform.storage[0] < 0)
          .length;

      expect(
        find.descendant(
          of: previous,
          matching: find.byIcon(Icons.chevron_left_rounded),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: next,
          matching: find.byIcon(Icons.chevron_right_rounded),
        ),
        findsOneWidget,
      );
      expect(mirrors(previous), 1);
      expect(mirrors(next), 1);
      // Start side is on the right in RTL, so "previous" (now pointing
      // right, outward) sits right of "next".
      expect(
        tester.getCenter(previous).dx,
        greaterThan(tester.getCenter(next).dx),
      );

      await tester.tap(previous);
      await tester.pumpAndSettle();
      expect(
        controller.loads.last.month,
        DateTime(_today.year, _today.month - 1).month,
      );
    });

    testWidgets('swipe changes month', (tester) async {
      final controller = await _pump(tester, _loaded({}));
      await tester.fling(
        find.byType(CalendarMonthGrid),
        const Offset(-300, 0),
        1000,
      );
      await tester.pumpAndSettle();
      final next = DateTime(_today.year, _today.month + 1);
      expect(controller.loads.last.month, next.month);
    });

    testWidgets('a day of the neighbouring month opens that month', (
      tester,
    ) async {
      final controller = await _pump(tester, _loaded({}));
      final before = DateTime.utc(_today.year, _today.month, 0);
      final after = DateTime.utc(_today.year, _today.month + 1, 1);
      final target = _cell(before).evaluate().isNotEmpty ? before : after;
      await tester.tap(_cell(target));
      await tester.pumpAndSettle();
      expect(controller.loads.last.month, target.month);
    });

    testWidgets('range stops ten years back', (tester) async {
      final controller = await _pump(tester, _loaded({}));
      for (var i = 0; i < 12 * 11; i++) {
        await tester.tap(find.byTooltip('Previous month'));
        await tester.pump();
      }
      expect(controller.loads.last.year, _today.year - 10);
      expect(controller.loads.last.month, 1);
    });

    testWidgets('month error banner retries', (tester) async {
      final controller = await _pump(
        tester,
        _loaded({
          DateTime.utc(2020, 1, 1): [
            _maintenance('old', DateTime.utc(2020, 1, 1)),
          ],
        }, status: CalendarLoadStatus.failure),
      );
      expect(find.textContaining("Couldn't load events for"), findsOneWidget);
      final loads = controller.loads.length;
      await tester.tap(find.text('Try again'));
      await tester.pump();
      expect(controller.loads.length, loads + 1);
    });

    testWidgets('subscription and outfit events open their pages', (
      tester,
    ) async {
      await _pump(
        tester,
        _loaded({
          _today: [_subscription(_today), _plan(_today)],
        }),
      );
      await tester.tap(find.text('Streaming'));
      await tester.pumpAndSettle();
      expect(find.text('subscription page sub-1'), findsOneWidget);
      GoRouter.of(tester.element(find.text('subscription page sub-1'))).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Office look'));
      await tester.pumpAndSettle();
      expect(find.text('wardrobe calendar page'), findsOneWidget);
    });

    testWidgets('pull to refresh is available', (tester) async {
      await _pump(tester, _loaded({}));
      expect(find.byType(RefreshIndicator), findsOneWidget);
    });

    testWidgets('big title and subtitle', (tester) async {
      await _pump(tester, _loaded({}));
      expect(find.text('Calendar'), findsAtLeast(1));
      expect(
        find.text("Everything that's due, from every app"),
        findsOneWidget,
      );
    });

    testWidgets('320 px, 2x text, German: no overflow', (tester) async {
      await _pump(
        tester,
        _loaded({
          _today: [
            _maintenance('e1', _today),
            _subscription(_today),
            for (var i = 0; i < 4; i++) _plan(_today),
          ],
        }),
        width: 320,
        height: 640,
        locale: const Locale('de'),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      await tester.tap(find.byTooltip('Zur Listenansicht wechseln'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('320 px, 2x text, Arabic: no overflow', (tester) async {
      await _pump(
        tester,
        _loaded({
          _today: [_maintenance('e1', _today), _subscription(_today)],
        }),
        width: 320,
        height: 640,
        locale: const Locale('ar'),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });
}
