// Calendar tests covering locale-first day of week, RTL, and month
// transitions — the Phase 4 plan section 10 verification requirement
// ("Calendar tests cover locale-first day of week, timezone/date-only
// boundaries, RTL, and month transitions").

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/calendar/wardrobe_calendar_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:table_calendar/table_calendar.dart';

class _MockRepository extends Mock implements WardrobePlanningRepository {}

void main() {
  group('wardrobeStartingDayOfWeek (locale-first day of week)', () {
    testWidgets('en-US starts the week on Sunday', (tester) async {
      late StartingDayOfWeek result;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              result = wardrobeStartingDayOfWeek(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(result, StartingDayOfWeek.sunday);
    });

    testWidgets('de-DE starts the week on Monday', (tester) async {
      late StartingDayOfWeek result;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              result = wardrobeStartingDayOfWeek(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(result, StartingDayOfWeek.monday);
    });
  });

  test('wardrobeMonthKey formats as zero-padded YYYY-MM', () {
    expect(wardrobeMonthKey(DateTime(2026, 2, 3)), '2026-02');
    expect(wardrobeMonthKey(DateTime(2026, 11, 1)), '2026-11');
  });

  group('WardrobeCalendarScreen', () {
    late _MockRepository repository;

    setUp(() {
      repository = _MockRepository();
      when(
        () => repository.fetchMonth(
          month: any(named: 'month'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (invocation) async => WardrobeCalendarMonthResponse(
          month: invocation.namedArguments[#month] as String,
          coverage: const WardrobeCoverage(),
        ),
      );
    });

    Future<void> pumpScreen(WidgetTester tester, {Locale? locale}) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            wardrobePlanningRepositoryProvider.overrideWithValue(repository),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const WardrobeCalendarScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('tapping next/previous month re-fetches a new month', (
      tester,
    ) async {
      await pumpScreen(tester);
      final now = DateTime.now();
      final currentKey = wardrobeMonthKey(now);
      verify(
        () => repository.fetchMonth(
          month: currentKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      await tester.tap(find.byIcon(Icons.chevron_right_rounded));
      await tester.pumpAndSettle();

      final nextKey = wardrobeMonthKey(DateTime(now.year, now.month + 1));
      verify(
        () => repository.fetchMonth(
          month: nextKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      await tester.tap(find.byIcon(Icons.chevron_left_rounded));
      await tester.pumpAndSettle();

      verify(
        () => repository.fetchMonth(
          month: currentKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('RTL (Arabic) flips the previous/next chevrons', (
      tester,
    ) async {
      await pumpScreen(tester, locale: const Locale('ar'));

      expect(find.byIcon(Icons.chevron_right_rounded), findsOneWidget);
      expect(find.byIcon(Icons.chevron_left_rounded), findsOneWidget);

      // chevron_left/right are matchTextDirection icons: in RTL the
      // framework mirrors them, so "previous month" keeps the LTR
      // chevron_left glyph (rendered pointing right, on the start = right
      // side). The screen must not swap them a second time. Tapping the
      // RTL "previous" (visually right) chevron must still move to the
      // PREVIOUS month, not the next.
      final previous = find.byIcon(Icons.chevron_left_rounded);
      final next = find.byIcon(Icons.chevron_right_rounded);
      expect(
        tester.getCenter(previous).dx,
        greaterThan(tester.getCenter(next).dx),
      );
      final now = DateTime.now();
      await tester.tap(previous);
      await tester.pumpAndSettle();

      final previousKey = wardrobeMonthKey(DateTime(now.year, now.month - 1));
      verify(
        () => repository.fetchMonth(
          month: previousKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });
}
