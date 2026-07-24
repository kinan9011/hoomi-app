import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/force_offline_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ForceOfflineNotifier', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('initial value is false when prefs empty', () async {
      final prefs = await SharedPreferences.getInstance();
      final notifier = ForceOfflineNotifier(prefs);
      expect(notifier.state, false);
    });

    test('initial value reflects persisted pref', () async {
      SharedPreferences.setMockInitialValues({
        kForceOfflinePrefKey: true,
      });
      final prefs = await SharedPreferences.getInstance();
      final notifier = ForceOfflineNotifier(prefs);
      expect(notifier.state, true);
    });

    test('setOverride persists to SharedPreferences', () async {
      final prefs = await SharedPreferences.getInstance();
      final notifier = ForceOfflineNotifier(prefs);
      await notifier.setOverride(value: true);
      expect(notifier.state, true);
      expect(prefs.getBool(kForceOfflinePrefKey), true);
    });

    test('toggling back to false clears the override', () async {
      SharedPreferences.setMockInitialValues({
        kForceOfflinePrefKey: true,
      });
      final prefs = await SharedPreferences.getInstance();
      final notifier = ForceOfflineNotifier(prefs);
      expect(notifier.state, true);
      await notifier.setOverride(value: false);
      expect(notifier.state, false);
      expect(prefs.getBool(kForceOfflinePrefKey), false);
    });
  });
}
