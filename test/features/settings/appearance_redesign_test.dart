import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/data/locale_notifier.dart';
import 'package:hoomi_app/features/settings/ui/appearance_screen.dart';
import 'package:hoomi_app/features/settings/ui/widgets/preset_cards.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/screen_matrix.dart';

class _FakeStore implements ShellLayoutStore {
  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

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
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: 'u1',
        name: 'U',
        email: 'u@example.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'g1',
        isOwner: false,
        permissions: ['reports:view'],
      ),
    );
  }

  @override
  Future<void> checkSession() async {}
}

final _l10n = lookupAppLocalizations(const Locale('en'));
String _name(HoomiModule m) => m.shortLabel(_l10n);

late SharedPreferences _prefs;
late GoRouter _router;

ProviderContainer _container(WidgetTester tester) =>
    ProviderScope.containerOf(tester.element(find.byType(AppearanceScreen)));

AppearanceState _look(WidgetTester tester) =>
    _container(tester).read(appearanceNotifierProvider);

ShellLayout _layout(WidgetTester tester) =>
    _container(tester).read(shellLayoutControllerProvider);

/// Tall enough that every section is built without scrolling.
Future<void> _pump(
  WidgetTester tester, {
  double width = 390,
  double height = 4200,
  Map<String, Object> prefs = const {},
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  SharedPreferences.setMockInitialValues({
    Env.keyEnabledModules: const ['food', 'shopping', 'expenses', 'calendar'],
    ...prefs,
  });
  _prefs = await SharedPreferences.getInstance();
  _router = await pumpScreenAt(
    tester,
    screenBuilder: () => const AppearanceScreen(),
    width: width,
    height: height,
    locale: locale,
    overrides: [
      sharedPreferencesProvider.overrideWithValue(_prefs),
      preferencesRepositoryProvider.overrideWithValue(_FakePrefsRepo()),
      shellLayoutStoreProvider.overrideWithValue(_FakeStore()),
      authControllerProvider.overrideWith((ref) => _Auth(read: ref.read)),
      usableModulesProvider.overrideWith(
        (ref) => ref.watch(enabledModulesProvider),
      ),
    ],
  );
}

/// Lets the toast timer and the debounced layout mirror run out.
Future<void> _drain(WidgetTester tester) =>
    tester.pump(const Duration(seconds: 3));

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

Finder _seg<T>(String label) =>
    find.descendant(of: find.byType(HSeg<T>), matching: find.text(label));

Finder _slider(double max) =>
    find.byWidgetPredicate((w) => w is Slider && w.max == max);

void main() {
  setUp(disableGoogleFontsInTests);

  group('keep-list (actions of the old Appearance screen)', () {
    testWidgets('theme mode Light / Dark / System', (tester) async {
      await _pump(tester);
      await _tap(tester, _seg<ThemeMode>(_l10n.themeDark));
      expect(_look(tester).themeMode, ThemeMode.dark);
      await _tap(tester, _seg<ThemeMode>(_l10n.themeLight));
      expect(_look(tester).themeMode, ThemeMode.light);
      await _tap(tester, _seg<ThemeMode>(_l10n.themeSystem));
      expect(_look(tester).themeMode, ThemeMode.system);
    });

    testWidgets('language row switches the language', (tester) async {
      await _pump(tester);
      await _tap(tester, find.text(_l10n.languageGerman));
      expect(
        _container(tester).read(localeNotifierProvider)?.languageCode,
        'de',
      );
      expect(find.text(_l10n.languageArabic), findsOneWidget);
      expect(find.text(_l10n.languageEnglish), findsOneWidget);
    });

    testWidgets('seven named hue swatches', (tester) async {
      await _pump(tester);
      for (final name in [
        _l10n.appearanceHuePink,
        _l10n.appearanceHueCoral,
        _l10n.appearanceHueAmber,
        _l10n.appearanceHueGreen,
        _l10n.appearanceHueTeal,
        _l10n.appearanceHueBlue,
        _l10n.appearanceHueViolet,
      ]) {
        expect(find.byTooltip(name), findsOneWidget, reason: name);
      }
    });

    testWidgets('custom colour opens the picker', (tester) async {
      await _pump(tester);
      expect(find.text(_l10n.appearanceCustomColour), findsOneWidget);
      await _tap(tester, find.byType(HoomiColorPickerField));
      expect(find.byType(ColorPicker), findsOneWidget);
      // Cancel returns the start colour: nothing changes.
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(_look(tester).hasCustomAccent, isFalse);
    });

    testWidgets('custom colour reset clears it', (tester) async {
      await _pump(tester, prefs: {Env.keyCustomAccentHex: '#1E88E5'});
      expect(_look(tester).hasCustomAccent, isTrue);
      await _tap(tester, find.byTooltip(_l10n.appearanceCustomAccentReset));
      expect(_look(tester).hasCustomAccent, isFalse);
    });

    testWidgets('card style Glass / Solid / Outline', (tester) async {
      await _pump(tester);
      await _tap(tester, _seg<HoomiCardStyle>(_l10n.appearanceCardSolid));
      expect(_look(tester).cardStyle, HoomiCardStyle.solid);
      await _tap(tester, _seg<HoomiCardStyle>(_l10n.appearanceCardOutline));
      expect(_look(tester).cardStyle, HoomiCardStyle.outline);
      await _tap(tester, _seg<HoomiCardStyle>(_l10n.appearanceCardGlass));
      expect(_look(tester).cardStyle, HoomiCardStyle.glass);
    });

    testWidgets('text size Standard / Large / Largest', (tester) async {
      await _pump(tester);
      await _tap(tester, _seg<HoomiTextSize>(_l10n.appearanceTextSizeLargest));
      expect(_look(tester).textSize, HoomiTextSize.xl);
      await _tap(tester, _seg<HoomiTextSize>(_l10n.appearanceTextSizeLarge));
      expect(_look(tester).textSize, HoomiTextSize.large);
      await _tap(tester, _seg<HoomiTextSize>(_l10n.appearanceTextSizeStandard));
      expect(_look(tester).textSize, HoomiTextSize.standard);
    });

    testWidgets('bottom bar style Floating / Docked', (tester) async {
      await _pump(tester);
      await _tap(tester, _seg<HoomiBarStyle>(_l10n.appearanceBarDocked));
      expect(_look(tester).barStyle, HoomiBarStyle.docked);
      await _tap(tester, _seg<HoomiBarStyle>(_l10n.appearanceBarFloating));
      expect(_look(tester).barStyle, HoomiBarStyle.floating);
    });
  });

  testWidgets('preset Aurora switches to dark', (tester) async {
    await _pump(tester);
    await _tap(tester, find.text(_l10n.appearancePresetAurora));
    final s = _look(tester);
    expect(s.themeMode, ThemeMode.dark);
    expect(s.accentHue, 290);
    expect(s.radius, 22);
    expect(PresetCards.presetOf(s), HoomiPreset.aurora);
    // Selected card is announced.
    expect(
      tester.getSemantics(find.text(_l10n.appearancePresetAurora)),
      matchesSemantics(
        label: _l10n.appearancePresetAurora,
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
        hasFocusAction: true,
        isFocusable: true,
      ),
    );
  });

  testWidgets('swatch sets hue', (tester) async {
    await _pump(tester);
    await _tap(tester, find.byTooltip(_l10n.appearanceHueGreen));
    expect(_look(tester).accentHue, 150);
    expect(_prefs.getString(Env.keyAccentHue), '150.0');
  });

  testWidgets('main colour swatches meet the 44 px tap target', (tester) async {
    // Scoped to the swatches: the screen's HSeg rows are 42 px by design.
    final handle = tester.ensureSemantics();
    await _pump(tester, height: 844);
    await tester.ensureVisible(find.byTooltip(_l10n.appearanceHuePink));
    await tester.pumpAndSettle();
    final min = kHoomiTapTargetGuideline.size;
    for (final name in [
      _l10n.appearanceHuePink,
      _l10n.appearanceHueCoral,
      _l10n.appearanceHueAmber,
      _l10n.appearanceHueGreen,
      _l10n.appearanceHueTeal,
      _l10n.appearanceHueBlue,
      _l10n.appearanceHueViolet,
    ]) {
      // One announcement per swatch: exactly one semantics node in the
      // whole tree carries the name, as its label only (the tooltip adds no
      // second node, merged label line or tooltip text), and it is a button.
      final announced = find.semantics.byPredicate(
        (n) =>
            n.label.split('\n').contains(name) ||
            n.tooltip.split('\n').contains(name),
      );
      expect(announced, findsOne, reason: name);
      final semantics = announced.evaluate().single;
      expect(semantics.label, name, reason: name);
      expect(semantics.tooltip, isEmpty, reason: name);
      expect(
        semantics.getSemanticsData().flagsCollection.isButton,
        isTrue,
        reason: name,
      );
      final node = find.bySemanticsLabel(name);
      final size = tester.getSemantics(node).rect.size;
      expect(size.width, greaterThanOrEqualTo(min.width), reason: name);
      expect(size.height, greaterThanOrEqualTo(min.height), reason: name);
    }
    handle.dispose();
  });

  testWidgets('blur slider persists only on change end', (tester) async {
    await _pump(tester);
    final slider = _slider(40);
    await tester.ensureVisible(slider);
    await tester.pumpAndSettle();
    final start = _look(tester).blur;
    final gesture = await tester.startGesture(
      tester.getTopLeft(slider) + const Offset(4, 14),
    );
    await tester.pump();
    await gesture.moveBy(const Offset(60, 0));
    await tester.pump();
    // Live: the theme follows the drag, storage does not.
    expect(_look(tester).blur, isNot(start));
    expect(_prefs.getString(Env.keyGlassBlur), isNull);
    await gesture.moveBy(const Offset(40, 0));
    await tester.pump();
    expect(_prefs.getString(Env.keyGlassBlur), isNull);
    await gesture.up();
    await tester.pumpAndSettle();
    expect(_prefs.getString(Env.keyGlassBlur), '${_look(tester).blur}');
  });

  testWidgets('cover, roundness and hue sliders also persist on end', (
    tester,
  ) async {
    await _pump(tester);
    for (final (max, key) in [
      (95.0, Env.keyGlassOpacity),
      (32.0, Env.keyCornerRadius),
      (359.0, Env.keyAccentHue),
    ]) {
      final slider = _slider(max);
      await tester.ensureVisible(slider);
      await tester.pumpAndSettle();
      final gesture = await tester.startGesture(
        tester.getTopLeft(slider) + const Offset(4, 14),
      );
      await tester.pump();
      await gesture.moveBy(const Offset(50, 0));
      await tester.pump();
      expect(_prefs.getString(key), isNull, reason: key);
      await gesture.up();
      await tester.pumpAndSettle();
      expect(_prefs.getString(key), isNotNull, reason: key);
    }
    // Radius labels: 6 is "Sharp".
    expect(find.text(_l10n.appearanceCornerSharp), findsOneWidget);
  });

  testWidgets('System theme option exists', (tester) async {
    await _pump(tester, prefs: {Env.keyThemeMode: 'dark'});
    expect(_seg<ThemeMode>(_l10n.themeSystem), findsOneWidget);
    await _tap(tester, _seg<ThemeMode>(_l10n.themeSystem));
    expect(_look(tester).themeMode, ThemeMode.system);
  });

  testWidgets('density control kept', (tester) async {
    await _pump(tester);
    expect(find.text(_l10n.appearanceSpacing), findsOneWidget);
    await _tap(tester, _seg<HoomiDensity>(_l10n.appearanceDensityCozy));
    expect(_look(tester).density, HoomiDensity.cozy);
    await _tap(tester, _seg<HoomiDensity>(_l10n.appearanceDensityCompact));
    expect(_look(tester).density, HoomiDensity.compact);
    await _tap(tester, _seg<HoomiDensity>(_l10n.appearanceDensityComfortable));
    expect(_look(tester).density, HoomiDensity.comfortable);
  });

  testWidgets('background and glass colour', (tester) async {
    await _pump(tester);
    await _tap(tester, _seg<HoomiBgStyle>(_l10n.appearanceBgPlain));
    expect(_look(tester).bgStyle, HoomiBgStyle.plain);
    await _tap(tester, _seg<HoomiBgStyle>(_l10n.appearanceBgGradient));
    expect(_look(tester).bgStyle, HoomiBgStyle.gradient);
    await _tap(tester, _seg<HoomiGlassTint>(_l10n.appearanceTintTinted));
    expect(_look(tester).glassTint, HoomiGlassTint.accent);
    // Blur 0 reads "Off".
    await _container(
      tester,
    ).read(appearanceNotifierProvider.notifier).setBlur(0);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.appearanceBlurOff), findsOneWidget);
  });

  testWidgets('shortcut remove updates bar', (tester) async {
    await _pump(tester);
    expect(_layout(tester).barSlots, kDefaultBarSlots);
    final rooms = _name(HoomiModule.locations);
    expect(find.text(rooms), findsOneWidget);
    await _tap(tester, find.byTooltip(_l10n.appearanceShortcutRemove(rooms)));
    expect(_layout(tester).barSlots, ['food', 'shopping']);
    expect(find.byTooltip(_l10n.appearanceShortcutRemove(rooms)), findsNothing);
    await _drain(tester);
  });

  testWidgets('move earlier reorders the shortcuts', (tester) async {
    await _pump(tester);
    final shopping = _name(HoomiModule.shopping);
    await _tap(
      tester,
      find.byTooltip(_l10n.appearanceShortcutMoveEarlier(shopping)),
    );
    expect(_layout(tester).barSlots, ['locations', 'shopping', 'food']);
    // The first one has nowhere to go.
    final first = tester.widget<HIconButton>(
      find.ancestor(
        of: find.byTooltip(
          _l10n.appearanceShortcutMoveEarlier(_name(HoomiModule.locations)),
        ),
        matching: find.byType(HIconButton),
      ),
    );
    expect(first.onPressed, isNull);
    await _drain(tester);
  });

  testWidgets('add a shortcut opens All apps in pin mode', (tester) async {
    await _pump(tester);
    // Full bar: no add button.
    expect(find.text(_l10n.appearanceAddShortcut), findsNothing);
    await _tap(
      tester,
      find.byTooltip(
        _l10n.appearanceShortcutRemove(_name(HoomiModule.locations)),
      ),
    );
    await _tap(tester, find.text(_l10n.appearanceAddShortcut));
    expect(find.text(_l10n.shellAllApps), findsWidgets);
    expect(find.text(_l10n.shellPinBarActive(2)), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('bottom bar section hidden on desktop', (tester) async {
    await _pump(tester);
    expect(find.text(_l10n.appearanceBottomBar), findsOneWidget);
    await _pump(tester, width: 1280);
    expect(find.text(_l10n.appearanceBottomBar), findsNothing);
    expect(find.byType(HSeg<HoomiBarStyle>), findsNothing);
    expect(find.text(_l10n.appearanceShortcuts), findsNothing);
    // The rest is still there.
    expect(find.text(_l10n.appearanceHomeScreen), findsOneWidget);
    expect(find.text(_l10n.shellEditMenu), findsOneWidget);
  });

  testWidgets('home presets apply and Go to Home navigates', (tester) async {
    await _pump(tester);
    await _tap(tester, find.text(_l10n.homePresetWidgets));
    expect(_layout(tester).home, homePresetBlocks(HomePreset.widgets));
    expect(find.text(_l10n.appearanceHomeSetWidgets), findsOneWidget);
    await _drain(tester);
    await _tap(tester, find.text(_l10n.homePresetMix));
    expect(_layout(tester).home, homePresetBlocks(HomePreset.mix));
    await _drain(tester);
    await _tap(tester, find.text(_l10n.homePresetIcons));
    expect(_layout(tester).home, homePresetBlocks(HomePreset.icons));
    await _drain(tester);
    await _tap(tester, find.text(_l10n.appearanceGoToHomeEdit));
    expect(_router.routerDelegate.currentConfiguration.uri.path, '/dashboard');
  });

  testWidgets('Edit menu opens the sidebar editor', (tester) async {
    await _pump(tester);
    await _tap(tester, find.text(_l10n.shellEditMenu));
    expect(find.text(_l10n.shellEditorHint), findsOneWidget);
  });

  testWidgets('reset restores Frost', (tester) async {
    await _pump(tester);
    await _tap(tester, find.text(_l10n.appearancePresetAurora));
    await _tap(tester, _seg<HoomiDensity>(_l10n.appearanceDensityCozy));
    await _tap(
      tester,
      find.byTooltip(
        _l10n.appearanceShortcutRemove(_name(HoomiModule.locations)),
      ),
    );
    await _tap(tester, find.text(_l10n.homePresetWidgets));
    await _drain(tester);
    expect(_look(tester).themeMode, ThemeMode.dark);

    await _tap(tester, find.text(_l10n.dashboardCustomizeReset));
    expect(find.text(_l10n.appearanceResetBody), findsOneWidget);
    await _tap(tester, find.text(_l10n.appearanceResetConfirm));

    final s = _look(tester);
    const frost = AppearanceState();
    expect(s.accentHue, frost.accentHue);
    expect(s.blur, frost.blur);
    expect(s.opacity, frost.opacity);
    expect(s.radius, frost.radius);
    expect(s.glassTint, frost.glassTint);
    expect(s.themeMode, frost.themeMode);
    expect(s.density, frost.density);
    expect(PresetCards.presetOf(s), HoomiPreset.frost);
    expect(_prefs.getString(Env.keyAccentHue), '${frost.accentHue}');
    final l = _layout(tester);
    expect(l.barSlots, kDefaultBarSlots);
    expect(l.home, defaultShellLayout().home);
    expect(l.updatedAt, greaterThan(0));
    expect(find.text(_l10n.appearanceResetDone), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('reset can be cancelled', (tester) async {
    await _pump(tester);
    await _tap(tester, find.text(_l10n.appearancePresetAurora));
    await _tap(tester, find.text(_l10n.dashboardCustomizeReset));
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(_look(tester).themeMode, ThemeMode.dark);
  });

  testWidgets('320 px, Arabic, text 2x: no overflow, RTL', (tester) async {
    await _pump(
      tester,
      width: 320,
      height: 9000,
      locale: kMatrixLocaleArScaled,
    );
    expect(tester.takeException(), isNull);
    expect(
      Directionality.of(tester.element(find.byType(AppearanceScreen))),
      TextDirection.rtl,
    );
  });
}
