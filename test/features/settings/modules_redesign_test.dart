import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/ui/modules_screen.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';

class _FakeLayoutStore implements ShellLayoutStore {
  @override
  Future<ShellLayout?> read() async => null;

  @override
  Future<void> write(ShellLayout l) async {}

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

class _FakePrefsRepo implements PreferencesRepository {
  UserPreferences server = const UserPreferences(locale: 'en', currency: 'EUR');

  @override
  Future<UserPreferences> get() async => server;

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async => server = prefs;

  @override
  Future<UserPreferences> patchDashboardLayout(
    Map<String, dynamic> layout,
  ) async => server = server.copyWith(dashboardLayout: layout);
}

class _Auth extends AuthController {
  _Auth({required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage()));

  @override
  Future<void> checkSession() async {}
}

final _l10n = lookupAppLocalizations(const Locale('en'));

final _overrides = <Override>[
  preferencesRepositoryProvider.overrideWithValue(_FakePrefsRepo()),
  shellLayoutStoreProvider.overrideWithValue(_FakeLayoutStore()),
  authControllerProvider.overrideWith((ref) => _Auth(read: ref.read)),
];

late ProviderContainer _container;

/// Tall view so every row of the (lazy) list is built.
Future<void> _pump(
  WidgetTester tester, {
  List<String> enabled = const ['food', 'shopping', 'expenses'],
  double width = 390,
  double height = 2600,
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  SharedPreferences.setMockInitialValues({Env.keyEnabledModules: enabled});
  await pumpScreenAt(
    tester,
    screenBuilder: () => const ModulesScreen(),
    overrides: _overrides,
    width: width,
    height: height,
    locale: locale,
  );
  _container = ProviderScope.containerOf(
    tester.element(find.byType(ModulesScreen)),
  );
  // The shell keeps this provider alive (its userToggles listener is what
  // edits the layout); do the same here.
  _container.listen(shellLayoutControllerProvider, (_, _) {});
  await _container.read(shellLayoutControllerProvider.notifier).load();
  await tester.pumpAndSettle();
}

Finder _row(HoomiModule m) => find.byKey(ValueKey('settings.module.${m.id}'));

Finder _toggleIn(HoomiModule m) =>
    find.descendant(of: _row(m), matching: find.byType(HToggle));

ShellLayout get _layout => _container.read(shellLayoutControllerProvider);

/// Lets the toast timer and the debounced server mirror run out.
Future<void> _drain(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 3));

void main() {
  group('keep-list (Step 0)', () {
    testWidgets('tapping a non-core row turns the module on, then off again', (
      tester,
    ) async {
      await _pump(tester);
      expect(
        _container.read(enabledModulesProvider),
        isNot(contains('wardrobe')),
      );

      await tester.tap(_row(HoomiModule.wardrobe));
      await tester.pump();
      expect(_container.read(enabledModulesProvider), contains('wardrobe'));
      await _drain(tester);

      await tester.tap(_row(HoomiModule.wardrobe));
      await tester.pump();
      expect(
        _container.read(enabledModulesProvider),
        isNot(contains('wardrobe')),
      );
      await _drain(tester);
    });

    testWidgets('the HToggle itself also toggles', (tester) async {
      await _pump(tester);
      await tester.tap(_toggleIn(HoomiModule.utilities));
      await tester.pump();
      expect(_container.read(enabledModulesProvider), contains('utilities'));
      await _drain(tester);
    });

    testWidgets('every module except the scanner is listed once', (
      tester,
    ) async {
      await _pump(tester);
      for (final m in HoomiModule.values) {
        expect(_row(m), m.group == null ? findsNothing : findsOneWidget);
      }
    });

    testWidgets('the screen draws exactly one glass top bar', (tester) async {
      await _pump(tester);
      expect(find.byType(AppBar), findsNothing);
      expect(find.byType(GlassTopBar), findsOneWidget);
    });
  });

  testWidgets('groups match design', (tester) async {
    await _pump(tester);
    expect(find.text(_l10n.modulesYourAppsTitle), findsOneWidget);
    expect(find.text(_l10n.modulesYourAppsSubtitle), findsOneWidget);

    final titles = tester
        .widgetList<SecTitle>(find.byType(SecTitle))
        .map((t) => t.title)
        .toList();
    expect(titles, [for (final g in HoomiModuleGroup.values) g.label(_l10n)]);

    final lists = tester.widgetList<GlassList>(find.byType(GlassList)).toList();
    expect(lists, hasLength(HoomiModuleGroup.values.length));
    for (var i = 0; i < lists.length; i++) {
      final expected = [
        for (final m in HoomiModule.values)
          if (m.group == HoomiModuleGroup.values[i])
            ValueKey('settings.module.${m.id}'),
      ];
      expect(lists[i].children.map((c) => c.key), expected);
    }

    // Name + description + design icon per row.
    final food = _row(HoomiModule.food);
    expect(
      find.descendant(
        of: food,
        matching: find.text(HoomiModule.food.shortLabel(_l10n)),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: food,
        matching: find.text(HoomiModule.food.description(_l10n)),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(of: food, matching: find.byType(ModIcon)),
      findsOneWidget,
    );
  });

  testWidgets('core shows Always on', (tester) async {
    await _pump(tester);
    final core = [
      for (final m in coreModules)
        if (m.group != null) m,
    ];
    expect(core, isNotEmpty);
    for (final m in core) {
      expect(
        find.descendant(
          of: _row(m),
          matching: find.text(_l10n.onboardingStepModulesCoreLocked),
        ),
        findsOneWidget,
        reason: m.id,
      );
      expect(_toggleIn(m), findsNothing, reason: m.id);
    }
    // Every other row carries a toggle and no "Always on".
    for (final m in HoomiModule.values) {
      if (m.isCore || m.group == null) continue;
      expect(_toggleIn(m), findsOneWidget, reason: m.id);
    }
    expect(
      find.text(_l10n.onboardingStepModulesCoreLocked),
      findsNWidgets(core.length),
    );

    // Tapping a core row does nothing.
    final before = _container.read(enabledModulesProvider);
    await tester.tap(_row(HoomiModule.inventory));
    await tester.pump();
    expect(_container.read(enabledModulesProvider), before);
  });

  testWidgets('off rows are dimmed, on rows are not', (tester) async {
    await _pump(tester);
    bool dimmed(HoomiModule m) => find
        .descendant(of: _row(m), matching: find.byType(ColorFiltered))
        .evaluate()
        .isNotEmpty;
    expect(dimmed(HoomiModule.wardrobe), isTrue);
    expect(dimmed(HoomiModule.food), isFalse);
    expect(dimmed(HoomiModule.inventory), isFalse);
  });

  testWidgets('toggle off removes from bar/home and toasts', (tester) async {
    await _pump(tester);
    final food = HoomiModule.food.id;
    // Precondition: food is a bar shortcut, a pin and a Home block.
    expect(_layout.barSlots, contains(food));
    expect(_layout.sidebarPins, contains(food));
    expect(_layout.home.map((b) => b.id), contains(food));

    await tester.tap(_toggleIn(HoomiModule.food));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(_container.read(enabledModulesProvider), isNot(contains(food)));
    expect(_layout.barSlots, isNot(contains(food)));
    expect(_layout.sidebarPins, isNot(contains(food)));
    expect(_layout.home.map((b) => b.id), isNot(contains(food)));
    // Untouched neighbours stay.
    expect(_layout.barSlots, contains(HoomiModule.shopping.id));
    expect(
      find.text(_l10n.modulesTurnedOff(HoomiModule.food.shortLabel(_l10n))),
      findsOneWidget,
    );
    await _drain(tester);
  });

  testWidgets('toggle on adds a Home icon (not the bar) and toasts', (
    tester,
  ) async {
    await _pump(tester);
    const id = 'wardrobe';
    await tester.pump();
    // Wardrobe is in the default Home icons; drop it as if never shown.
    _container
        .read(shellLayoutControllerProvider.notifier)
        .onModuleDisabled(id);
    expect(_layout.home.map((b) => b.id), isNot(contains(id)));

    await tester.tap(_toggleIn(HoomiModule.wardrobe));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(_container.read(enabledModulesProvider), contains(id));
    expect(_layout.home.last.id, id);
    expect(_layout.barSlots, isNot(contains(id)));
    expect(
      find.text(_l10n.modulesTurnedOn(HoomiModule.wardrobe.shortLabel(_l10n))),
      findsOneWidget,
    );
    await _drain(tester);
  });

  // D8 "Design-only - verify": no instance-level module availability reaches
  // the app's per-user module list. `AdminModulesScreen` edits the backend's
  // own module registry (`AppModule`, admin-only controller) and nothing on
  // the user side reads it; today's Your apps screen has no such gate either.
  testWidgets(
    'instance-disabled module not toggleable',
    (tester) async {},
    skip: true, // omitted (D8): see the companion test below.
  );

  testWidgets('omitted (D8): no instance-disabled state, every non-core '
      'module is toggleable', (tester) async {
    await _pump(tester);
    for (final m in HoomiModule.values) {
      if (m.isCore || m.group == null) continue;
      final toggle = tester.widget<HToggle>(_toggleIn(m));
      expect(toggle.onChanged, isNotNull, reason: m.id);
    }
  });

  group('responsive / a11y', () {
    testWidgets('320 wide, 2x text, ar and de: no overflow', (tester) async {
      for (final locale in const [
        kMatrixLocaleArScaled,
        MatrixLocale(Locale('de'), 2.0),
      ]) {
        await _pump(tester, width: 320, height: 640, locale: locale);
        expect(tester.takeException(), isNull, reason: '$locale');
        await tester.drag(find.byType(ListView), const Offset(0, -3000));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$locale scrolled');
      }
    });

    testWidgets('rows and toggles meet the 44 px tap target and have labels', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await _pump(tester);
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      expect(
        tester.getSemantics(_toggleIn(HoomiModule.food)),
        matchesSemantics(
          label: HoomiModule.food.shortLabel(_l10n),
          hasToggledState: true,
          isToggled: true,
          hasTapAction: true,
          // HToggle reports its enabled state (Wave 12 `enabled` support).
          hasEnabledState: true,
          isEnabled: true,
        ),
      );
      handle.dispose();
    });
  });
}
