import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  AppearanceNotifier newNotifier() => AppearanceNotifier(InMemoryServerStore());

  Future<AppearanceNotifier> newNotifierWithPrefs() async => AppearanceNotifier(
    SharedPreferencesServerStore(await SharedPreferences.getInstance()),
  );

  test('default bottomBarStyle is parsed from Env.defaultBottomBarStyle', () {
    final n = newNotifier();
    expect(
      n.state.bottomBarStyle,
      HoomiBottomBarStyle.values.firstWhere(
        (e) => e.name == Env.defaultBottomBarStyle,
        orElse: () => HoomiBottomBarStyle.notched,
      ),
    );
  });

  test('setBottomBarStyle persists selection and updates state', () async {
    final n = await newNotifierWithPrefs();
    await n.setBottomBarStyle(HoomiBottomBarStyle.liquidGlass);
    expect(n.state.bottomBarStyle, HoomiBottomBarStyle.liquidGlass);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('bottom_bar_style'), 'liquidGlass');
  });

  test(
    'load() reads persisted bottomBarStyle from SharedPreferences',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'bottom_bar_style': 'flat',
      });
      final n = await newNotifierWithPrefs();
      await n.load();
      expect(n.state.bottomBarStyle, HoomiBottomBarStyle.flat);
    },
  );

  test('load() falls back to notched on invalid persisted value', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'bottom_bar_style': 'not-a-real-style',
    });
    final n = await newNotifierWithPrefs();
    await n.load();
    expect(n.state.bottomBarStyle, HoomiBottomBarStyle.notched);
  });
}
