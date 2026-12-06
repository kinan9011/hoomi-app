import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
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

  test('default barStyle is parsed from Env.defaultBottomBarStyle', () {
    final n = newNotifier();
    expect(
      n.state.barStyle,
      HoomiBarStyle.values.firstWhere(
        (e) => e.name == Env.defaultBottomBarStyle,
        orElse: () => HoomiBarStyle.floating,
      ),
    );
  });

  test('setBarStyle persists selection and updates state', () async {
    final n = await newNotifierWithPrefs();
    await n.setBarStyle(HoomiBarStyle.docked);
    expect(n.state.barStyle, HoomiBarStyle.docked);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('bottom_bar_style'), 'docked');
  });

  test('load() reads persisted barStyle from SharedPreferences', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'bottom_bar_style': 'docked',
    });
    final n = await newNotifierWithPrefs();
    await n.load();
    expect(n.state.barStyle, HoomiBarStyle.docked);
  });

  test('load() falls back to floating on invalid persisted value', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'bottom_bar_style': 'not-a-real-style',
    });
    final n = await newNotifierWithPrefs();
    await n.load();
    expect(n.state.barStyle, HoomiBarStyle.floating);
  });
}
