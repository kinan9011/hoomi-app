import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  test('every non-scanner module has a group and hue', () {
    for (final m in HoomiModule.values.where((m) => m != HoomiModule.scanner)) {
      expect(m.group, isNotNull, reason: m.id);
      expect(m.hue, greaterThan(0), reason: m.id);
    }
  });

  test('hues, glyphs and groups match the design table', () {
    const table = <HoomiModule, (double, IconData, HoomiModuleGroup)>{
      HoomiModule.inventory: (
        255,
        Icons.inventory_2_rounded,
        HoomiModuleGroup.home,
      ),
      HoomiModule.locations: (
        175,
        Icons.meeting_room_rounded,
        HoomiModuleGroup.home,
      ),
      HoomiModule.tags: (305, Icons.sell_rounded, HoomiModuleGroup.home),
      HoomiModule.maintenance: (45, Icons.build_rounded, HoomiModuleGroup.home),
      HoomiModule.calendar: (
        10,
        Icons.calendar_month_rounded,
        HoomiModuleGroup.home,
      ),
      HoomiModule.food: (
        135,
        Icons.kitchen_rounded,
        HoomiModuleGroup.foodShopping,
      ),
      HoomiModule.shopping: (
        25,
        Icons.shopping_cart_rounded,
        HoomiModuleGroup.foodShopping,
      ),
      HoomiModule.recipes: (
        60,
        Icons.menu_book_rounded,
        HoomiModuleGroup.foodShopping,
      ),
      HoomiModule.supplies: (
        205,
        Icons.cleaning_services_rounded,
        HoomiModuleGroup.foodShopping,
      ),
      HoomiModule.expenses: (
        155,
        Icons.account_balance_wallet_rounded,
        HoomiModuleGroup.money,
      ),
      HoomiModule.subscriptionTracker: (
        285,
        Icons.autorenew_rounded,
        HoomiModuleGroup.money,
      ),
      HoomiModule.utilities: (88, Icons.bolt_rounded, HoomiModuleGroup.money),
      HoomiModule.reports: (
        230,
        Icons.bar_chart_rounded,
        HoomiModuleGroup.money,
      ),
      HoomiModule.wardrobe: (
        335,
        Icons.checkroom_rounded,
        HoomiModuleGroup.hobbies,
      ),
      HoomiModule.printing: (
        270,
        Icons.view_in_ar_rounded,
        HoomiModuleGroup.hobbies,
      ),
      HoomiModule.templates: (
        215,
        Icons.content_copy_rounded,
        HoomiModuleGroup.hobbies,
      ),
    };
    expect(table.length, HoomiModule.values.length - 1);
    for (final e in table.entries) {
      expect(e.key.hue, e.value.$1, reason: e.key.id);
      expect(e.key.glyph, e.value.$2, reason: e.key.id);
      expect(e.key.group, e.value.$3, reason: e.key.id);
    }
  });

  test('scanner has no group', () {
    expect(HoomiModule.scanner.group, isNull);
  });

  test('fromId resolves module ids and rejects others', () {
    expect(HoomiModule.fromId('food'), HoomiModule.food);
    expect(HoomiModule.fromId(kTodayBlockId), isNull);
    expect(HoomiModule.fromId('utilities.meterSummary'), isNull);
  });

  group('l10n', () {
    late AppLocalizations en;
    setUpAll(() async {
      en = await AppLocalizations.delegate.load(const Locale('en'));
    });

    test('shortLabel for locations is Rooms in English', () {
      expect(HoomiModule.locations.shortLabel(en), 'Rooms');
    });

    test('design names follow D6', () {
      expect(HoomiModule.inventory.shortLabel(en), 'Items');
      expect(HoomiModule.food.shortLabel(en), 'Pantry');
      expect(HoomiModule.expenses.shortLabel(en), 'Money');
      expect(HoomiModule.subscriptionTracker.shortLabel(en), 'Subscriptions');
      expect(
        HoomiModule.inventory.description(en),
        'Everything you own, with photos and where it is',
      );
      expect(HoomiModuleGroup.foodShopping.label(en), 'Food & shopping');
      expect(en.todayBlockTitle, 'Today list');
    });

    test('every module has a label in ar and de', () async {
      for (final code in ['ar', 'de']) {
        final l = await AppLocalizations.delegate.load(Locale(code));
        for (final m in HoomiModule.values) {
          expect(m.shortLabel(l), isNotEmpty, reason: '$code ${m.id}');
          expect(m.description(l), isNotEmpty, reason: '$code ${m.id}');
        }
      }
    });
  });

  testWidgets('ModIcon.module and BigTitle(module:) use the module identity', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: BigTitle(title: 'Pantry', module: HoomiModule.food),
        ),
      ),
    );
    final icon = tester.widget<ModIcon>(find.byType(ModIcon));
    expect(icon.hue, 135);
    expect(icon.icon, Icons.kitchen_rounded);
    expect(icon.size, 48);
    expect(find.byIcon(Icons.kitchen_rounded), findsOneWidget);
  });
}
