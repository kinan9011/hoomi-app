import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/calendar/ui/widgets/calendar_month_grid.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  test('leadingDays follows the locale week start', () {
    // 1 October 2026 is a Thursday.
    final october = DateTime(2026, 10);
    expect(CalendarMonthGrid.leadingDays(october, 0), 4); // Sunday start
    expect(CalendarMonthGrid.leadingDays(october, 1), 3); // Monday start
    expect(CalendarMonthGrid.leadingDays(october, 6), 5); // Saturday start
  });

  testWidgets('a day cell is one node: date, today, events, selected', (
    tester,
  ) async {
    final today = DateUtils.dateOnly(DateTime.now());
    DateTime? tapped;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CalendarMonthGrid(
            month: today,
            selectedDay: today,
            eventCount: (day) => DateUtils.isSameDay(day, today) ? 2 : 0,
            onDaySelected: (day) => tapped = day,
            onPreviousMonth: () {},
            onNextMonth: () {},
          ),
        ),
      ),
    );

    final handle = tester.ensureSemantics();
    final node = find.bySemanticsLabel(RegExp(r'Today, 2 events$'));
    expect(node, findsOneWidget);
    expect(
      tester.getSemantics(node),
      matchesSemantics(
        label: tester.getSemantics(node).label,
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    await tester.tap(node);
    expect(tapped, today);
    handle.dispose();
  });
}
