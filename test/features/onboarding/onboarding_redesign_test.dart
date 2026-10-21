import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/dashboard/ui/no_collections_screen.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flow_controller.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_flush_service.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_notifier.dart';
import 'package:hoomi_app/features/onboarding/ui/onboarding_screen.dart';
import 'package:hoomi_app/features/onboarding/ui/splash_screen.dart';
import 'package:hoomi_app/features/onboarding/ui/wizard/wizard_parts.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/locale_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/mock_settings_repository.dart';
import '../../helpers/screen_matrix.dart';

class _FakeLayoutStore implements ShellLayoutStore {
  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

/// Counts PATCHes: onboarding must not write the backend before sign-in.
class _FakePrefsRepo implements PreferencesRepository {
  int patches = 0;
  UserPreferences server = const UserPreferences(locale: 'en', currency: 'USD');

  @override
  Future<UserPreferences> get() async => server;

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async {
    patches++;
    return server = prefs;
  }

  @override
  Future<UserPreferences> patchDashboardLayout(
    Map<String, dynamic> layout,
  ) async => server = server.copyWith(dashboardLayout: layout);
}

class _FakeActiveGroupNotifier extends ActiveGroupNotifier {
  final calls = <GroupInfo>[];

  @override
  Future<void> setGroup(GroupInfo group) async {
    calls.add(group);
    state = group;
  }
}

/// Enabled-modules storage whose first read waits on [gate] (a cold-start
/// deep link: the modules are still loading when replay opens).
class _GatedModulesStore extends EnabledModulesStore {
  _GatedModulesStore(this.gate);
  final Completer<void> gate;

  @override
  Future<Set<String>> read() async {
    await gate.future;
    return super.read();
  }
}

/// Enabled modules whose save fails (finish must recover).
class _FailingModules extends EnabledModulesController {
  _FailingModules() : super(const EnabledModulesStore(), const <String>[]);

  @override
  Future<void> setAll(Iterable<String> ids, {bool notify = true}) async =>
      throw StateError('disk full');
}

final _en = lookupAppLocalizations(const Locale('en'));
late SharedPreferences _prefs;
late _FakePrefsRepo _repo;
late GoRouter _router;

ProviderContainer _c(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(MaterialApp)));

/// Container the wizard reads its flow from (replay has its own scope).
ProviderContainer _flowC(WidgetTester tester) => ProviderScope.containerOf(
  tester.element(find.byKey(const ValueKey('wizard.primary'))),
);

int _step(WidgetTester tester) =>
    _flowC(tester).read(onboardingFlowProvider).stepIndex;

/// Pumps the app's routes for onboarding the way `HoomiApp` wires locale
/// and appearance, so a language pick switches the app at once.
Future<void> _pump(
  WidgetTester tester, {
  String location = '/onboarding',
  Size size = const Size(390, 844),
  double textScale = 1,
  Map<String, Object> prefs = const {},
  List<Override> overrides = const [],
  ShellLayout? layout,
  bool settle = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues(prefs);
  _prefs = await SharedPreferences.getInstance();
  _repo = _FakePrefsRepo();
  _router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: Routes.onboarding_,
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(path: Routes.more_, builder: (_, _) => const Text('MORE')),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(_prefs),
        preferencesRepositoryProvider.overrideWithValue(_repo),
        shellLayoutControllerProvider.overrideWith(
          (ref) =>
              ShellLayoutController(_FakeLayoutStore()..saved = layout)..load(),
        ),
        ...overrides,
      ],
      child: Consumer(
        builder: (context, ref, _) => MaterialApp.router(
          theme: AppTheme.buildTheme(
            state: ref.watch(appearanceNotifierProvider),
            brightness: Brightness.light,
          ),
          locale: ref.watch(localeNotifierProvider) ?? const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          routerConfig: _router,
        ),
      ),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

Future<void> _primary(WidgetTester tester) =>
    _tap(tester, find.byKey(const ValueKey('wizard.primary')));

/// The first-run finish: its button keeps spinning until the router leaves
/// for /login, which this harness doesn't do, so don't wait to settle.
Future<void> _finishFirstRun(WidgetTester tester) async {
  final f = find.byKey(const ValueKey('wizard.primary'));
  await tester.ensureVisible(f);
  await tester.tap(f);
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Finder _module(HoomiModule m) => find.byKey(ValueKey('wizard.module.${m.id}'));

double _dotWidth(WidgetTester tester, int i) =>
    tester.getSize(find.byKey(ValueKey('wizard.dot.$i'))).width;

void main() {
  group('keep-list (DESIGN_HANDOFF.md:347-375)', () {
    testWidgets('welcome: "Welcome to Hoomi" and Get started advances', (
      tester,
    ) async {
      await _pump(tester);
      expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
      expect(find.text('Welcome to Hoomi'), findsOneWidget);
      await _tap(tester, find.text('Get started'));
      expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);
    });

    testWidgets('language: English, Deutsch and Arabic tiles pick a language', (
      tester,
    ) async {
      await _pump(tester);
      await _primary(tester);
      for (final code in ['en', 'de', 'ar']) {
        expect(find.byKey(ValueKey('language.tile.$code')), findsOneWidget);
      }
      await _tap(tester, find.byKey(const ValueKey('language.tile.de')));
      expect(_c(tester).read(onboardingFlowProvider).inProgress.locale, 'de');
      expect(_c(tester).read(localeNotifierProvider), const Locale('de'));
    });

    testWidgets('currency: the 12 fallback currencies before any load', (
      tester,
    ) async {
      await _pump(tester);
      await _primary(tester);
      expect(find.text('EUR — Euro'), findsOneWidget);
      await _tap(tester, find.byKey(const ValueKey('wizard.currency.picker')));
      expect(find.byKey(const ValueKey('wizard.currency.AUD')), findsOneWidget);
      await _tap(tester, find.byKey(const ValueKey('wizard.currency.GBP')));
      expect(
        _c(tester).read(onboardingFlowProvider).inProgress.currency,
        'GBP',
      );
      expect(find.text('GBP — British Pound'), findsOneWidget);
    });

    testWidgets('currency: the full list Settings uses once loaded', (
      tester,
    ) async {
      await _pump(
        tester,
        prefs: {
          'currencies_cache_v1': jsonEncode([
            {'code': 'CHF', 'name': 'Swiss Franc', 'symbol': 'CHF'},
            {'code': 'EUR', 'name': 'Euro', 'symbol': '€'},
            {'code': 'NOK', 'name': 'Norwegian Krone', 'symbol': 'kr'},
          ]),
        },
      );
      await _primary(tester);
      await _tap(tester, find.byKey(const ValueKey('wizard.currency.picker')));
      expect(find.text('CHF — Swiss Franc'), findsOneWidget);
      expect(find.text('USD — US Dollar'), findsNothing);
      // Search narrows the list.
      await tester.enterText(find.byType(TextField).last, 'krone');
      await tester.pumpAndSettle();
      expect(find.text('CHF — Swiss Franc'), findsNothing);
      await _tap(tester, find.text('NOK — Norwegian Krone'));
      expect(
        _c(tester).read(onboardingFlowProvider).inProgress.currency,
        'NOK',
      );
    });

    testWidgets('apps: tiles toggle, Select optional / Clear optional, count', (
      tester,
    ) async {
      await _pump(tester);
      await _primary(tester);
      await _primary(tester);
      expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
      // Core modules are always on and not offered.
      expect(_module(HoomiModule.inventory), findsNothing);
      final optional = HoomiModule.values.where((m) => !m.isCore).length;
      expect(find.text('0 of $optional picked'), findsOneWidget);

      await _tap(tester, _module(HoomiModule.food));
      expect(find.text('1 of $optional picked'), findsOneWidget);
      await _tap(tester, _module(HoomiModule.food));
      expect(find.text('0 of $optional picked'), findsOneWidget);

      await _tap(
        tester,
        find.byKey(const ValueKey('wizard.modules.selectAll')),
      );
      expect(find.text('$optional of $optional picked'), findsOneWidget);
      await _tap(tester, find.byKey(const ValueKey('wizard.modules.clear')));
      expect(find.text('0 of $optional picked'), findsOneWidget);
      expect(
        _c(tester).read(onboardingFlowProvider).inProgress.enabledModules,
        containsAll([for (final m in coreModules) m.id]),
      );
    });

    testWidgets('back returns to the previous step', (tester) async {
      await _pump(tester);
      expect(find.byTooltip('Back'), findsNothing);
      await _primary(tester);
      await _tap(tester, find.byTooltip('Back'));
      expect(find.byKey(const ValueKey('wizard.welcome')), findsOneWidget);
    });

    testWidgets('final CTA reads "Continue to sign in" and finishes', (
      tester,
    ) async {
      await _pump(tester);
      await _primary(tester);
      await _primary(tester);
      await _primary(tester);
      expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
      expect(find.text('Continue to sign in'), findsOneWidget);
      await _finishFirstRun(tester);
      expect(_c(tester).read(firstRunProvider).isFirstRun, isFalse);
      expect(_prefs.getBool(Env.keyOnboardingComplete), isTrue);
    });
  });

  testWidgets('step dots reflect step', (tester) async {
    await _pump(tester);
    expect([for (var i = 0; i < 4; i++) _dotWidth(tester, i)], [22, 8, 8, 8]);
    expect(find.bySemanticsLabel('Step 1 of 4'), findsOneWidget);
    await _primary(tester);
    expect([for (var i = 0; i < 4; i++) _dotWidth(tester, i)], [8, 22, 8, 8]);
    expect(find.bySemanticsLabel('Step 2 of 4'), findsOneWidget);
    await _primary(tester);
    await _primary(tester);
    expect([for (var i = 0; i < 4; i++) _dotWidth(tester, i)], [8, 8, 8, 22]);
  });

  testWidgets('skip jumps to last step', (tester) async {
    await _pump(tester);
    // No Skip on the welcome step.
    expect(find.byKey(const ValueKey('wizard.skip')), findsNothing);
    await _primary(tester);
    expect(find.text('Skip'), findsOneWidget);
    await _tap(tester, find.text('Skip'));
    expect(_step(tester), 3);
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    // Nothing to skip on the last step.
    expect(find.byKey(const ValueKey('wizard.skip')), findsNothing);

    // Skip from the apps step too.
    await _tap(tester, find.byTooltip('Back'));
    expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
    await _tap(tester, find.text('Skip'));
    expect(_step(tester), 3);
  });

  testWidgets('picks persist to draft', (tester) async {
    await _pump(tester);
    await _primary(tester);
    await _tap(tester, find.byKey(const ValueKey('wizard.currency.picker')));
    await _tap(tester, find.byKey(const ValueKey('wizard.currency.GBP')));
    await _primary(tester);
    await _tap(tester, _module(HoomiModule.food));
    await _tap(tester, _module(HoomiModule.expenses));
    await _primary(tester);
    await _finishFirstRun(tester); // Continue to sign in

    expect(_repo.patches, 0, reason: 'no backend write before sign-in');
    final draft = await const OnboardingDraftStore().read();
    expect(draft, isNotNull);
    expect(draft!.currency, 'GBP');
    // The currency was chosen by hand; the language was only seeded.
    expect(await const OnboardingDraftStore().readPicked(), {
      kDraftPickedCurrency,
    });
    expect(draft.enabledModules, [
      for (final m in coreModules) m.id,
      'food',
      'expenses',
    ]);
    // Mirrored to the device module store and live in the controller.
    expect(_prefs.getStringList(Env.keyEnabledModules), ['expenses', 'food']);
    expect(
      _c(tester).read(enabledModulesControllerProvider),
      containsAll(['food', 'expenses', 'inventory']),
    );
  });

  testWidgets('flush applies enabled modules, layout and appearance', (
    tester,
  ) async {
    await _pump(tester);
    await _primary(tester);
    await _primary(tester);
    for (final m in [
      HoomiModule.food,
      HoomiModule.shopping,
      HoomiModule.expenses,
    ]) {
      await _tap(tester, _module(m));
    }
    await _primary(tester);
    // Look: Aurora + Largest text + Teal, applied at once.
    await _tap(tester, find.text('Aurora'));
    await _tap(tester, find.text('Largest'));
    await _tap(tester, find.byTooltip('Teal'));
    await _finishFirstRun(tester);

    final c = _c(tester);
    // Nothing per-account before sign-in: the layout is untouched.
    expect(c.read(shellLayoutControllerProvider).barSlots, kDefaultBarSlots);

    await c.read(onboardingFlushServiceProvider).flushIfPending();
    await tester.pump();

    expect(_repo.patches, 1);
    expect(await const OnboardingDraftStore().read(), isNull);
    expect(c.read(enabledModulesControllerProvider), {
      for (final m in coreModules) m.id,
      'food',
      'shopping',
      'expenses',
    });
    final layout = c.read(shellLayoutControllerProvider);
    expect(layout.home, [
      HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide),
      HomeBlock.icon('inventory'),
      HomeBlock.icon('food'),
      HomeBlock.icon('shopping'),
      HomeBlock.icon('expenses'),
    ]);
    expect(layout.barSlots, ['locations', 'food', 'shopping']);
    expect(layout.sidebarPins, ['locations', 'food', 'shopping']);
    expect(layout.updatedAt, greaterThan(0));

    final look = c.read(appearanceNotifierProvider);
    expect(look.themeMode, ThemeMode.dark); // Aurora
    expect(look.textSize, HoomiTextSize.xl);
    expect(look.accentHue, 185);
    expect(_prefs.getString(Env.keyTextSize), 'xl');
    expect(_prefs.getString(Env.keyAccentHue), '185.0');
  });

  test('onboardingLayout: no picks, and bar capped at three', () {
    expect(onboardingLayout(['inventory', 'locations']).barSlots, [
      'locations',
    ]);
    final l = onboardingLayout([
      'inventory',
      'recipes',
      'wardrobe',
      'utilities',
      'recipes',
    ]);
    expect(l.barSlots, ['locations', 'recipes', 'wardrobe']);
    expect(l.sidebarPins, l.barSlots);
    expect(
      [for (final b in l.home) b.id],
      [kTodayBlockId, 'inventory', 'recipes', 'wardrobe', 'utilities'],
    );
  });

  testWidgets('replay mode shows only apps and look', (tester) async {
    await _pump(
      tester,
      location: '${Routes.onboarding_}?replay=1',
      prefs: {
        Env.keyEnabledModules: ['wardrobe'],
        Env.keyOnboardingComplete: true,
      },
    );
    expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
    expect([for (var i = 0; i < 2; i++) _dotWidth(tester, i)], [22, 8]);
    expect(find.byKey(const ValueKey('wizard.dot.2')), findsNothing);
    // Starts from the modules on now.
    expect(find.text('1 of 13 picked'), findsOneWidget);

    await _tap(tester, _module(HoomiModule.food));
    await _primary(tester);
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
    expect(find.text('Continue to sign in'), findsNothing);

    await _primary(tester);
    expect(find.text('MORE'), findsOneWidget);
    final c = _c(tester);
    expect(
      c.read(enabledModulesControllerProvider),
      containsAll(['wardrobe', 'food']),
    );
    expect(c.read(shellLayoutControllerProvider).barSlots, [
      'locations',
      'wardrobe',
      'food',
    ]);
    // A replay leaves the first-run draft and the global wizard alone.
    expect(await const OnboardingDraftStore().read(), isNull);
    expect(_repo.patches, 0);
  });

  testWidgets('replay: a module change mid-wizard keeps the step and picks', (
    tester,
  ) async {
    await _pump(
      tester,
      location: '${Routes.onboarding_}?replay=1',
      prefs: {
        Env.keyEnabledModules: ['wardrobe'],
        Env.keyOnboardingComplete: true,
      },
    );
    await _tap(tester, _module(HoomiModule.food));
    await _primary(tester);
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    final picks = _flowC(tester).read(onboardingFlowProvider).inProgress;

    await _c(
      tester,
    ).read(enabledModulesControllerProvider.notifier).toggle('utilities');
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    final flow = _flowC(tester).read(onboardingFlowProvider);
    expect(flow.stepIndex, 1);
    expect(flow.inProgress.enabledModules, picks.enabledModules);
    expect(flow.inProgress.enabledModules, isNot(contains('utilities')));
  });

  testWidgets('a failed finish shows an error and unlocks the wizard', (
    tester,
  ) async {
    await _pump(
      tester,
      overrides: [
        enabledModulesControllerProvider.overrideWith(
          (ref) => _FailingModules()..load(),
        ),
      ],
    );
    await _primary(tester);
    await _primary(tester);
    await _primary(tester);
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    await _primary(tester);

    expect(find.text(_en.onboardingFinishError), findsOneWidget);
    expect(_c(tester).read(firstRunProvider).isFirstRun, isTrue);
    final primary = tester.widget<HButton>(
      find.byKey(const ValueKey('wizard.primary')),
    );
    expect(primary.loading, isFalse);
    expect(primary.onPressed, isNotNull);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await _tap(tester, find.byKey(const ValueKey('wizard.back')));
    expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
  });

  testWidgets('starts on the app language; Skip saves it in the draft', (
    tester,
  ) async {
    await _pump(tester, prefs: {Env.keyAppLocale: 'ar'});
    await _primary(tester);
    final arTile = tester.widget<ChoiceTile>(
      find.byKey(const ValueKey('language.tile.ar')),
    );
    expect(arTile.selected, isTrue);
    final enTile = tester.widget<ChoiceTile>(
      find.byKey(const ValueKey('language.tile.en')),
    );
    expect(enTile.selected, isFalse);

    await _tap(tester, find.byKey(const ValueKey('wizard.skip')));
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    await _finishFirstRun(tester);
    final draft = await const OnboardingDraftStore().read();
    expect(draft?.locale, 'ar');
  });

  testWidgets('replay over a customised layout asks first; Cancel keeps it', (
    tester,
  ) async {
    const custom = ShellLayout(
      home: [HomeBlock(id: 'wardrobe', kind: HomeBlockKind.icon)],
      barSlots: ['wardrobe'],
      sidebarPins: ['wardrobe'],
      updatedAt: 1000,
    );
    await _pump(
      tester,
      location: '${Routes.onboarding_}?replay=1',
      prefs: {
        Env.keyEnabledModules: ['wardrobe'],
        Env.keyOnboardingComplete: true,
      },
      layout: custom,
    );
    await _tap(tester, _module(HoomiModule.food));
    await _primary(tester);
    await _primary(tester);

    expect(find.text(_en.onboardingReplayReplaceTitle), findsWidgets);
    expect(find.text(_en.onboardingReplayReplaceBody), findsOneWidget);
    await _tap(tester, find.text(_en.cancel).last);

    // Nothing replaced: still in the wizard, layout and modules untouched.
    expect(find.text('MORE'), findsNothing);
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    final c = _c(tester);
    expect(c.read(shellLayoutControllerProvider), custom);
    expect(c.read(enabledModulesControllerProvider), isNot(contains('food')));
    final primary = tester.widget<HButton>(
      find.byKey(const ValueKey('wizard.primary')),
    );
    expect(primary.loading, isFalse);
    expect(primary.onPressed, isNotNull);
  });

  testWidgets('replay over a customised layout: Replace applies the picks', (
    tester,
  ) async {
    const custom = ShellLayout(
      home: [HomeBlock(id: 'wardrobe', kind: HomeBlockKind.icon)],
      barSlots: ['wardrobe'],
      sidebarPins: ['wardrobe'],
      updatedAt: 1000,
    );
    await _pump(
      tester,
      location: '${Routes.onboarding_}?replay=1',
      prefs: {
        Env.keyEnabledModules: ['wardrobe'],
        Env.keyOnboardingComplete: true,
      },
      layout: custom,
    );
    await _tap(tester, _module(HoomiModule.food));
    await _primary(tester);
    await _primary(tester);
    await _tap(tester, find.text(_en.onboardingReplayReplaceConfirm).last);

    expect(find.text('MORE'), findsOneWidget);
    final c = _c(tester);
    expect(c.read(enabledModulesControllerProvider), contains('food'));
    expect(c.read(shellLayoutControllerProvider).barSlots, [
      'locations',
      'wardrobe',
      'food',
    ]);
  });

  testWidgets('replay over the default layout (only updatedAt set) needs no '
      'confirm', (tester) async {
    await _pump(
      tester,
      location: '${Routes.onboarding_}?replay=1',
      prefs: {Env.keyOnboardingComplete: true},
      layout: defaultShellLayout().copyWith(updatedAt: 42),
    );
    await _primary(tester);
    await _primary(tester);

    expect(find.text(_en.onboardingReplayReplaceTitle), findsNothing);
    expect(find.text('MORE'), findsOneWidget);
  });

  testWidgets(
    'replay cold start: waits for the modules, then seeds from them',
    (tester) async {
      final gate = Completer<void>();
      await _pump(
        tester,
        location: '${Routes.onboarding_}?replay=1',
        prefs: {
          Env.keyEnabledModules: ['wardrobe', 'food'],
          Env.keyOnboardingComplete: true,
        },
        overrides: [
          enabledModulesControllerProvider.overrideWith(
            (ref) => EnabledModulesController(_GatedModulesStore(gate))..load(),
          ),
        ],
        // The loading spinner never settles.
        settle: false,
      );
      // Still loading: no wizard yet (it would seed core only).
      expect(find.byType(LoadingView), findsOneWidget);
      expect(find.byKey(const ValueKey('wizard.modules')), findsNothing);

      gate.complete();
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('wizard.modules')), findsOneWidget);
      expect(find.text('2 of 13 picked'), findsOneWidget);
      expect(
        _flowC(tester).read(onboardingFlowProvider).inProgress.enabledModules,
        containsAll(['wardrobe', 'food']),
      );
    },
  );

  testWidgets('replay: back on the first step returns to More', (tester) async {
    await _pump(
      tester,
      location: '${Routes.onboarding_}?replay=1',
      prefs: {Env.keyOnboardingComplete: true},
    );
    await _tap(tester, find.byTooltip('Back'));
    expect(find.text('MORE'), findsOneWidget);
  });

  testWidgets('Arabic: language switches at once, RTL, wizard keeps state', (
    tester,
  ) async {
    await _pump(tester);
    await _primary(tester);
    await _tap(tester, find.byKey(const ValueKey('wizard.currency.picker')));
    await _tap(tester, find.byKey(const ValueKey('wizard.currency.AED')));

    await _tap(tester, find.byKey(const ValueKey('language.tile.ar')));
    expect(
      Directionality.of(tester.element(find.byType(OnboardingScreen))),
      TextDirection.rtl,
    );
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect(find.text(ar.onboardingLangCurrencyTitle), findsOneWidget);
    expect(find.byKey(const ValueKey('wizard.language')), findsOneWidget);
    final flow = _c(tester).read(onboardingFlowProvider);
    expect(flow.stepIndex, 1);
    expect(flow.inProgress.currency, 'AED');
    expect(flow.inProgress.locale, 'ar');
    expect(find.text('AED — UAE Dirham'), findsOneWidget);
    // Back arrow mirrors in RTL.
    expect(
      tester.getCenter(find.byKey(const ValueKey('wizard.back'))).dx,
      greaterThan(390 / 2),
    );
  });

  testWidgets('320 px, Arabic, text 2x: every step fits', (tester) async {
    await _pump(
      tester,
      size: const Size(320, 640),
      textScale: 2,
      prefs: {Env.keyAppLocale: 'ar'},
    );
    for (var i = 0; i < 4; i++) {
      expect(tester.takeException(), isNull, reason: 'step $i');
      if (i == 2) await _tap(tester, _module(HoomiModule.subscriptionTracker));
      if (i < 3) await _primary(tester);
    }
    expect(find.byKey(const ValueKey('wizard.look')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('welcome and apps meet the 44 px tap target', (tester) async {
    await _pump(tester);
    await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
    await _primary(tester);
    await _primary(tester);
    await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });

  testWidgets('splash: logo tile, localized wordmark and tagline', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    Widget app(Locale locale) => ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => _IdleAuth(read: ref.read)),
      ],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.buildTheme(
          state: const AppearanceState(),
          brightness: Brightness.light,
        ),
        home: const SplashScreen(),
      ),
    );
    await tester.pumpWidget(app(const Locale('en')));
    await tester.pump();
    expect(find.text('hoomi'), findsOneWidget);
    expect(find.text('your home, organised.'), findsOneWidget);
    expect(
      find.byWidgetPredicate((w) => w is PopScope && !w.canPop),
      findsOneWidget,
    );

    await tester.pumpWidget(app(const Locale('de')));
    await tester.pump();
    expect(find.text('dein Zuhause, organisiert.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('no-collections', () {
    late MockSettingsRepository repo;
    late _FakeActiveGroupNotifier active;
    late int reloads;

    setUp(() {
      repo = MockSettingsRepository();
      active = _FakeActiveGroupNotifier();
      reloads = 0;
    });

    Future<void> pumpNoHome(WidgetTester tester, {bool failed = false}) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            settingsRepositoryProvider.overrideWithValue(repo),
            activeGroupNotifierProvider.overrideWith((ref) => active),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.buildTheme(
              state: const AppearanceState(),
              brightness: Brightness.light,
            ),
            home: Scaffold(
              body: NoCollectionsScreen(
                loadFailed: failed,
                onRetry: () => reloads++,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('no-collections create home calls repository', (tester) async {
      when(
        () => repo.createGroup(
          any(),
          skipTenant: any(named: 'skipTenant'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async =>
            const GroupInfo(id: 'g1', name: 'Our flat', currency: 'eur'),
      );
      await pumpNoHome(tester);
      expect(find.text(_en.noHomeTitle), findsOneWidget);
      expect(find.text(_en.noHomeSubtitle), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('noHomeNameField')),
        ' Our flat ',
      );
      await _tap(tester, find.text('Create home'));

      verify(
        () => repo.createGroup(
          'Our flat',
          skipTenant: true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(active.calls.single.id, 'g1');
      expect(reloads, 1);
      expect(find.text('Welcome to Our flat'), findsOneWidget);
    });

    testWidgets('invite card: tonal Join opens the join sheet', (tester) async {
      await pumpNoHome(tester);
      expect(find.text(_en.noHomeInvitePrompt), findsOneWidget);
      await _tap(tester, find.text(_en.noHomeJoin));
      expect(find.text('Join a home'), findsOneWidget);
      expect(find.byKey(const ValueKey('noHomeCodeField')), findsOneWidget);
    });

    testWidgets('load failed leads with Retry; Create opens the sheet', (
      tester,
    ) async {
      await pumpNoHome(tester, failed: true);
      expect(find.text(_en.noHomeTitle), findsNothing);
      await _tap(tester, find.text('Retry'));
      expect(reloads, 1);
      await _tap(tester, find.text('Create a home'));
      expect(find.byKey(const ValueKey('noHomeNameField')), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });
  });
}

class _IdleAuth extends AuthController {
  _IdleAuth({required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage()));

  @override
  Future<void> checkSession() async {}
}
