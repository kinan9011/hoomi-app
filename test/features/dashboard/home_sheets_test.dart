import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/dashboard/home/home_add_sheet.dart';
import 'package:hoomi_app/features/dashboard/home/home_block_sheet.dart';
import 'package:hoomi_app/features/dashboard/home/home_widget_registry.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _FakeStore implements ShellLayoutStore {
  _FakeStore(this.saved);

  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

final _l10n = lookupAppLocalizations(const Locale('en'));

/// Pumps buttons that open the sheets over a loaded [ShellLayoutController]
/// holding [home]; [usable] stands in for the shell's usable modules.
Future<ShellLayoutController> _pump(
  WidgetTester tester, {
  required List<HomeBlock> home,
  Set<String> usable = const {'food', 'shopping', 'expenses'},
  Size size = const Size(390, 1600),
  Locale? locale,
  double textScale = 1,
}) async {
  final controller = ShellLayoutController(
    _FakeStore(defaultShellLayout().copyWith(home: home)),
  );
  await controller.load();
  final container = ProviderContainer(
    overrides: [
      shellLayoutControllerProvider.overrideWith((ref) => controller),
      shellModulesProvider.overrideWithValue(usable),
    ],
  );
  // Disposes the controller too (no timers leak into the next test).
  addTearDown(container.dispose);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: glassTheme(),
        locale: locale,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => Column(
              children: [
                for (final id in [
                  kTodayBlockId,
                  'food',
                  'shopping',
                  'food.foodWarnings',
                ])
                  TextButton(
                    onPressed: () => showHomeBlockSheet(context, id),
                    child: Text('block:$id'),
                  ),
                TextButton(
                  onPressed: () => showHomeAddSheet(context),
                  child: const Text('add'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  return controller;
}

Future<void> _open(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

/// Lets a toast's 2.2 s timer run out.
Future<void> _settleToast(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

List<String> _ids(ShellLayoutController c) => [
  for (final b in c.state.home) b.id,
];

String _food() => HoomiModule.food.shortLabel(_l10n);

void main() {
  testWidgets('block sheet switches icon to wide', (tester) async {
    final c = await _pump(tester, home: [HomeBlock.icon('food')]);
    await _open(tester, 'block:food');

    expect(find.text('How should this look on Home?'), findsOneWidget);
    expect(find.text(_food()), findsWidgets);
    expect(find.text('App icon'), findsOneWidget);
    expect(find.text('Small widget'), findsOneWidget);
    expect(
      tester.getSemantics(
        find.ancestor(
          of: find.text('App icon'),
          matching: find.byType(OptionCard),
        ),
      ),
      isSemantics(isSelected: true, isButton: true),
    );

    await tester.tap(find.text('Wide widget'));
    await tester.pumpAndSettle();
    expect(c.state.home, [HomeBlock.widget('food', HomeBlockSize.wide)]);
    expect(find.text('How should this look on Home?'), findsNothing);
  });

  testWidgets('width and height steppers set the exact size', (tester) async {
    final c = await _pump(tester, home: [HomeBlock.widget('food')]);
    await _open(tester, 'block:food');

    expect(find.text('Width'), findsOneWidget);
    expect(find.text('Height'), findsOneWidget);
    // Phone: 4 wide, 4 tall by default. Width + once, Height + twice.
    final plus = find.byTooltip('Increase quantity');
    await tester.tap(plus.at(0));
    await tester.pumpAndSettle();
    await tester.tap(plus.at(1));
    await tester.pumpAndSettle();
    await tester.tap(plus.at(1));
    await tester.pumpAndSettle();

    final b = c.state.home.single;
    expect((b.cols, b.rows, b.grid), (5, 6, 2));
  });

  testWidgets('today sheet has no icon option', (tester) async {
    await _pump(
      tester,
      home: [HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide)],
    );
    await _open(tester, 'block:$kTodayBlockId');
    expect(find.text(_l10n.todayBlockTitle), findsOneWidget);
    expect(find.text('App icon'), findsNothing);
    expect(find.text('Small widget'), findsOneWidget);
    expect(find.text('Wide widget'), findsOneWidget);
  });

  testWidgets('legacy widget sheet offers only the wide shape', (tester) async {
    await _pump(
      tester,
      home: [HomeBlock.widget('food.foodWarnings', HomeBlockSize.wide)],
    );
    await _open(tester, 'block:food.foodWarnings');
    expect(find.text('App icon'), findsNothing);
    expect(find.text('Small widget'), findsNothing);
    expect(find.text('Wide widget'), findsOneWidget);
  });

  testWidgets('Move later shifts order by one', (tester) async {
    // Wardrobe is not usable: hidden, so it doesn't count for the order.
    final c = await _pump(
      tester,
      home: [
        HomeBlock.icon('food'),
        HomeBlock.icon('wardrobe'),
        HomeBlock.icon('shopping'),
        HomeBlock.icon('expenses'),
      ],
    );
    await _open(tester, 'block:food');

    HButton button(String label) => tester.widget<HButton>(
      find.ancestor(of: find.text(label), matching: find.byType(HButton)),
    );
    expect(button('Move earlier').onPressed, isNull);
    expect(
      tester.getSize(find.widgetWithText(HButton, 'Move later')).height,
      greaterThanOrEqualTo(44),
    );

    await tester.tap(find.text('Move later'));
    await tester.pumpAndSettle();
    expect(
      visibleHome(c.state, {
        'food',
        'shopping',
        'expenses',
      }, {}).map((b) => b.id),
      ['shopping', 'food', 'expenses'],
    );
    expect(_ids(c), contains('wardrobe'));
    // The sheet stays open for further moves; now both ways work.
    expect(button('Move earlier').onPressed, isNotNull);
    expect(button('Move later').onPressed, isNotNull);

    await tester.tap(find.text('Move later'));
    await tester.pumpAndSettle();
    expect(_ids(c).take(3), ['shopping', 'expenses', 'food']);
    expect(button('Move later').onPressed, isNull);
  });

  testWidgets('Remove from Home removes the block and says so', (tester) async {
    final c = await _pump(
      tester,
      home: [HomeBlock.icon('food'), HomeBlock.icon('shopping')],
    );
    await _open(tester, 'block:food');
    await tester.tap(find.text('Remove from Home'));
    await tester.pumpAndSettle();

    expect(_ids(c), ['shopping']);
    expect(find.text('How should this look on Home?'), findsNothing);
    expect(find.text('${_food()} removed from Home'), findsOneWidget);
    await _settleToast(tester);
  });

  testWidgets('add sheet preset Widgets replaces home', (tester) async {
    final c = await _pump(tester, home: [HomeBlock.icon('food')]);
    await _open(tester, 'add');
    expect(find.text('Start from a layout'), findsOneWidget);

    await tester.tap(find.text('Widgets'));
    await tester.pumpAndSettle();
    expect(c.state.home, homePresetBlocks(HomePreset.widgets));
    expect(find.text('Start from a layout'), findsNothing);
  });

  testWidgets('add sheet lists what is missing and adds icon or widget', (
    tester,
  ) async {
    final c = await _pump(tester, home: [HomeBlock.icon('food')]);
    await _open(tester, 'add');

    expect(find.text('Not on Home yet'), findsOneWidget);
    expect(find.text(_l10n.todayBlockTitle), findsOneWidget);
    final shopping = HoomiModule.shopping.shortLabel(_l10n);
    expect(find.text(shopping), findsOneWidget);
    // Food is on Home; wardrobe isn't usable.
    expect(find.text(_food()), findsNothing);
    expect(find.text(HoomiModule.wardrobe.shortLabel(_l10n)), findsNothing);

    Finder inRow(String title, String label) => find.descendant(
      of: find.ancestor(of: find.text(title), matching: find.byType(HRow)),
      matching: find.text(label),
    );
    // Today is a widget only.
    expect(inRow(_l10n.todayBlockTitle, 'Icon'), findsNothing);

    await tester.tap(inRow(shopping, 'Icon'));
    await tester.pumpAndSettle();
    expect(c.state.home.last, HomeBlock.icon('shopping'));
    expect(find.text('$shopping added to Home'), findsOneWidget);

    await tester.tap(inRow(_l10n.todayBlockTitle, 'Widget'));
    await tester.pumpAndSettle();
    expect(
      c.state.home.last,
      HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide),
    );
    await _settleToast(tester);
  });

  testWidgets('add legacy widget appends wide block', (tester) async {
    final c = await _pump(
      tester,
      home: [HomeBlock.icon('food')],
      usable: const {'food', 'expenses'},
    );
    await _open(tester, 'add');

    expect(find.text('More widgets'), findsOneWidget);
    expect(find.text(_l10n.homeLegacyFoodWarnings), findsOneWidget);
    expect(find.text(_l10n.homeLegacyLowBalance), findsOneWidget);
    // Owner module not usable here.
    expect(find.text(_l10n.homeLegacyUtilitiesMeters), findsNothing);
    expect(find.text(_l10n.dashboardRecentItems), findsNothing);

    final add = find.descendant(
      of: find.ancestor(
        of: find.text(_l10n.homeLegacyFoodWarnings),
        matching: find.byType(HRow),
      ),
      matching: find.text('Add'),
    );
    await tester.ensureVisible(add);
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(
      c.state.home.last,
      HomeBlock.widget('food.foodWarnings', HomeBlockSize.wide),
    );
    expect(find.text(_l10n.homeLegacyFoodWarnings), findsNothing);
    await _settleToast(tester);
  });

  testWidgets('add sheet lists extra widgets of usable modules', (
    tester,
  ) async {
    final c = await _pump(
      tester,
      home: [HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide)],
      usable: const {'food', 'shopping'},
      size: const Size(400, 1400),
    );
    await _open(tester, 'add');
    expect(find.text(_l10n.homeNewWidgets), findsOneWidget);
    expect(find.text(_l10n.homeExtraUseSoonTitle), findsOneWidget);
    expect(find.text(_l10n.homeExtraShoppingTitle), findsOneWidget);
    expect(find.text(_l10n.homeExtraQuickTitle), findsOneWidget);
    // Owner module not usable here.
    expect(find.text(_l10n.homeExtraWalletsTitle), findsNothing);

    final add = find.descendant(
      of: find.ancestor(
        of: find.text(_l10n.homeExtraUseSoonTitle),
        matching: find.byType(HRow),
      ),
      matching: find.text('Add'),
    );
    await tester.ensureVisible(add);
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(
      c.state.home.last,
      HomeBlock.widget('food.expiring', HomeBlockSize.small),
    );
    expect(find.text(_l10n.homeExtraUseSoonTitle), findsNothing);
    await _settleToast(tester);
  });

  testWidgets('add sheet with everything on Home says so', (tester) async {
    await _pump(
      tester,
      home: [
        HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide),
        HomeBlock.icon('food'),
        for (final id in kHomeLegacyWidgetIds)
          if (id.startsWith('food.')) HomeBlock.widget(id, HomeBlockSize.wide),
      ],
      usable: const {'food'},
    );
    await _open(tester, 'add');
    expect(find.text('Everything is already on Home.'), findsOneWidget);
    expect(find.text('More widgets'), findsNothing);
  });

  for (final (lang, scale) in const [('de', 1.0), ('de', 2.0), ('ar', 2.0)]) {
    testWidgets('sheets fit 320 px in $lang at ${scale}x text', (tester) async {
      await _pump(
        tester,
        home: [HomeBlock.icon('food'), HomeBlock.icon('shopping')],
        usable: const {
          'food',
          'shopping',
          'expenses',
          'inventory',
          'utilities',
          'calendar',
          'wardrobe',
          'maintenance',
        },
        size: const Size(320, 900),
        locale: Locale(lang),
        textScale: scale,
      );
      // Button labels are localized; open by position.
      await tester.tap(find.byType(TextButton).at(1));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.byType(OptionCard).first)).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byType(TextButton).last);
      await tester.pumpAndSettle();
      expect(find.byType(OptionCard), findsNWidgets(3));
      expect(tester.takeException(), isNull);
    });
  }
}
