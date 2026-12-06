import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/network/force_offline_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  onlineStatusProviderOverrideTests();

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
      SharedPreferences.setMockInitialValues({kForceOfflinePrefKey: true});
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
      SharedPreferences.setMockInitialValues({kForceOfflinePrefKey: true});
      final prefs = await SharedPreferences.getInstance();
      final notifier = ForceOfflineNotifier(prefs);
      expect(notifier.state, true);
      await notifier.setOverride(value: false);
      expect(notifier.state, false);
      expect(prefs.getBool(kForceOfflinePrefKey), false);
    });
  });
}

class _FakeConnectivityService extends ConnectivityService {
  _FakeConnectivityService(this._online);

  final Stream<bool> _online;

  @override
  Stream<bool> get isOnline => _online;
}

// Regression: the provider pushed the initial override value into a
// broadcast controller before anything listened, so it was dropped — a
// persisted force-offline (or a fresh toggle, which rebuilt the provider)
// never took effect and the real "online" value leaked through.
void onlineStatusProviderOverrideTests() {
  group('onlineStatusProvider', () {
    Future<List<bool>> run({
      required bool persistedOverride,
      void Function(ProviderContainer c)? act,
    }) async {
      SharedPreferences.setMockInitialValues({
        kForceOfflinePrefKey: persistedOverride,
      });
      final prefs = await SharedPreferences.getInstance();
      final real = StreamController<bool>.broadcast();
      final container = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          connectivityServiceProvider.overrideWithValue(
            _FakeConnectivityService(real.stream),
          ),
        ],
      );
      addTearDown(() {
        container.dispose();
        real.close();
      });
      final seen = <bool>[];
      container.listen<AsyncValue<bool>>(onlineStatusProvider, (_, next) {
        final v = next.valueOrNull;
        if (v != null) seen.add(v);
      }, fireImmediately: true);
      await pumpEventQueue();
      real.add(true);
      await pumpEventQueue();
      act?.call(container);
      await pumpEventQueue();
      return seen;
    }

    test('works without a prefs override (override treated as off)', () async {
      final real = StreamController<bool>.broadcast();
      final container = ProviderContainer(
        overrides: [
          connectivityServiceProvider.overrideWithValue(
            _FakeConnectivityService(real.stream),
          ),
        ],
      );
      addTearDown(() {
        container.dispose();
        real.close();
      });
      container.listen(onlineStatusProvider, (_, _) {});
      await pumpEventQueue();
      real.add(true);
      await pumpEventQueue();
      expect(container.read(onlineStatusProvider).valueOrNull, isTrue);
    });

    test('persisted force-offline keeps the app offline', () async {
      final seen = await run(persistedOverride: true);
      expect(seen, isNotEmpty);
      expect(seen.last, isFalse);
      expect(seen, isNot(contains(true)));
    });

    test('toggling force-offline on flips an online app offline', () async {
      final seen = await run(
        persistedOverride: false,
        act: (c) =>
            c.read(forceOfflineProvider.notifier).setOverride(value: true),
      );
      expect(seen.last, isFalse);
    });
  });
}
