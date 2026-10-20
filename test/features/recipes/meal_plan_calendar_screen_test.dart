import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/meal_plan_calendar_screen.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/meal_plan_day_sheet.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/meal_plan_shared.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:table_calendar/table_calendar.dart';

import 'meal_plan_fakes.dart';

DateTime get _today {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

String _monthStart(DateTime d) => dateKey(DateTime(d.year, d.month, 1));
String _monthEnd(DateTime d) => dateKey(DateTime(d.year, d.month + 1, 0));

Future<void> _pumpScreen(
  WidgetTester tester,
  FakeMealPlanRepository repo, {
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
}) async {
  usePhoneSurface(tester);
  await tester.pumpWidget(
    wrapMealPlan(
      const MealPlanCalendarScreen(showAppBar: true),
      overrides: mealPlanOverrides(mealPlans: repo),
      locale: locale,
      brightness: brightness,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) => tester
    .scrollUntilVisible(finder, 200, scrollable: find.byType(Scrollable).first);

void main() {
  group('meal plan date helpers', () {
    test('week range honours the starting day and crosses months', () {
      // Tuesday 2026-03-31.
      final monday = mealPlanWeekRange(
        DateTime(2026, 3, 31),
        StartingDayOfWeek.monday,
      );
      expect(dateKey(monday.start), '2026-03-30');
      expect(dateKey(monday.end), '2026-04-05');

      final sunday = mealPlanWeekRange(
        DateTime(2026, 3, 31),
        StartingDayOfWeek.sunday,
      );
      expect(dateKey(sunday.start), '2026-03-29');
      expect(dateKey(sunday.end), '2026-04-04');
    });

    test('day shifts never drift across DST changes', () {
      // EU (Mar 29) and US (Mar 8) spring-forward plus EU fall-back.
      expect(
        dateKey(mealPlanShiftDays(DateTime(2026, 3, 28), 1)),
        '2026-03-29',
      );
      expect(dateKey(mealPlanShiftDays(DateTime(2026, 3, 7), 7)), '2026-03-14');
      expect(
        dateKey(mealPlanShiftDays(DateTime(2026, 10, 25), -1)),
        '2026-10-24',
      );
      final range = mealPlanWeekRange(
        DateTime(2026, 3, 29),
        StartingDayOfWeek.monday,
      );
      expect(dateKey(range.end), '2026-03-29');
    });

    test('UTC calendar days keep their date key', () {
      expect(mealPlanDateKey(DateTime.utc(2026, 1, 1)), '2026-01-01');
      expect(mealPlanDay(DateTime.utc(2026, 1, 1)), DateTime(2026, 1, 1));
    });

    test('month range is inclusive incl. leap years', () {
      final feb = mealPlanMonthRange(DateTime(2028, 2, 10));
      expect(dateKey(feb.start), '2028-02-01');
      expect(dateKey(feb.end), '2028-02-29');
    });

    test('parse rejects impossible dates', () {
      expect(parseMealPlanDate('2026-02-30'), isNull);
      expect(parseMealPlanDate('nope'), isNull);
      expect(parseMealPlanDate('2026-02-03'), DateTime(2026, 2, 3));
    });
  });

  testWidgets('loads the visible month (inclusive) and lists its meals', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository(
      entries: [
        mealPlanEntry(id: 'a', date: dateKey(_today), notes: 'Double batch'),
        mealPlanEntry(
          id: 'b',
          date: dateKey(_today),
          recipeId: 'r2',
          recipeName: 'Lentil soup',
          slot: MealSlot.dinner,
        ),
      ],
    );
    await _pumpScreen(tester, repo);

    final monthQuery = repo.queries.first;
    expect(monthQuery.from, _monthStart(_today));
    expect(monthQuery.to, _monthEnd(_today));

    // Own glass top bar + BigTitle (deeper page; manifest chrome flags are
    // false).
    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text('Meal Plan'), findsOneWidget);
    // Agenda shows both meals with slot labels and notes.
    await _scrollTo(tester, find.text('Lentil soup'));
    expect(find.text('Pancakes'), findsOneWidget);
    expect(find.text('Double batch'), findsOneWidget);
    expect(find.text('Dinner'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('next month requests the following month range', (tester) async {
    final repo = FakeMealPlanRepository();
    await _pumpScreen(tester, repo);

    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();

    final next = DateTime(_today.year, _today.month + 1, 1);
    expect(repo.queries.last.from, _monthStart(next));
    expect(repo.queries.last.to, _monthEnd(next));
  });

  testWidgets('week view uses the locale first day of week (de = Monday)', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository();
    await _pumpScreen(tester, repo, locale: const Locale('de'));

    await tester.tap(find.byTooltip('Woche anzeigen'));
    await tester.pumpAndSettle();

    final range = mealPlanWeekRange(_today, StartingDayOfWeek.monday);
    expect(repo.queries.last.from, dateKey(range.start));
    expect(repo.queries.last.to, dateKey(range.end));
    expect(find.byTooltip('Nächste Woche'), findsOneWidget);
  });

  testWidgets('load failure keeps the top bar and retry reloads', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository()..failFetch = true;
    await _pumpScreen(tester, repo);

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text("Couldn't load this month"), findsOneWidget);

    repo.failFetch = false;
    final before = repo.queries.length;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(repo.queries.length, greaterThan(before));
    expect(find.text("Couldn't load this month"), findsNothing);
    expect(find.text('No meals planned this month'), findsOneWidget);
  });

  testWidgets('empty month offers a one-tap "Plan a meal" into the day sheet', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository();
    await _pumpScreen(tester, repo);

    expect(find.text('No meals planned this month'), findsOneWidget);
    // Finder-only: the BigTitle pushes the panel below the fold, so scroll.
    await tester.ensureVisible(find.widgetWithText(HButton, 'Plan a meal'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Plan a meal'));
    await tester.pumpAndSettle();

    expect(find.byType(MealPlanDaySheet), findsOneWidget);
    expect(find.text('No meals are planned for this day.'), findsOneWidget);
  });

  testWidgets('tapping a calendar day opens that day', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: dateKey(_today))],
    );
    await _pumpScreen(tester, repo);

    await tester.tap(
      find.descendant(
        of: find.byType(TableCalendar<MealPlanOut>),
        matching: find.text('${_today.day}'),
      ),
    );
    await tester.pumpAndSettle();

    final sheet = find.byType(MealPlanDaySheet);
    expect(sheet, findsOneWidget);
    expect(
      find.descendant(of: sheet, matching: find.text('Pancakes')),
      findsOneWidget,
    );
  });

  testWidgets('a meal added in the day sheet refreshes the bulk range', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: dateKey(_today))],
      recipeNames: {'r2': 'Lentil soup'},
    );
    await _pumpScreen(tester, repo);

    final oneRecipe = find.text('1 recipe in this range');
    await _scrollTo(tester, oneRecipe);
    expect(oneRecipe, findsOneWidget);

    await tester.tap(find.widgetWithText(HFab, 'Plan a meal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Recipe'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lentil soup').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Assign'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    expect(repo.created.single.plannedDate, dateKey(_today));
    final twoRecipes = find.text('2 recipes in this range');
    await _scrollTo(tester, twoRecipes);
    expect(twoRecipes, findsOneWidget);
  });

  testWidgets('RTL keeps chevrons pointing outward (no double flip)', (
    tester,
  ) async {
    final repo = FakeMealPlanRepository();
    await _pumpScreen(tester, repo, locale: const Locale('ar'));

    final previous = find.byTooltip('الشهر السابق');
    // matchTextDirection icons are mirrored by the framework; the screen
    // must not swap them a second time.
    expect(
      find.descendant(
        of: previous,
        matching: find.byIcon(Icons.chevron_left_rounded),
      ),
      findsOneWidget,
    );
    final previousX = tester.getCenter(previous).dx;
    final nextX = tester.getCenter(find.byTooltip('الشهر التالي')).dx;
    expect(previousX, greaterThan(nextX)); // start side is on the right.
  });

  testWidgets('renders in dark mode without exceptions', (tester) async {
    final repo = FakeMealPlanRepository(
      entries: [mealPlanEntry(id: 'a', date: dateKey(_today))],
    );
    await _pumpScreen(tester, repo, brightness: Brightness.dark);
    expect(tester.takeException(), isNull);
    expect(find.byType(TableCalendar<MealPlanOut>), findsOneWidget);
  });
}
