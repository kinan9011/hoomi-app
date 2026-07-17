import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _DelayedStore extends EnabledModulesStore {
  final ready = Completer<void>();

  @override
  Future<Set<String>> read() async {
    await ready.future;
    return const <String>{};
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues(<String, Object>{}));

  test('initial state contains every core module', () async {
    final container = ProviderContainer();
    final c = container.read(enabledModulesControllerProvider.notifier);
    await c.load();
    addTearDown(container.dispose);
    expect(c.state, containsAll(coreModules.map((m) => m.id)));
  });

  test('toggle adds and removes ids and persists non-core only', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final c = container.read(enabledModulesControllerProvider.notifier);
    await c.load();

    await c.toggle('utilities');
    expect(c.state, contains('utilities'));
    final persisted = await container.read(enabledModulesStoreProvider).read();
    expect(persisted, contains('utilities'));

    await c.toggle('utilities');
    expect(c.state, isNot(contains('utilities')));
    final afterRemove = await container
        .read(enabledModulesStoreProvider)
        .read();
    expect(afterRemove, isNot(contains('utilities')));
  });

  test('toggle waits for the initial load before mutating state', () async {
    final store = _DelayedStore();
    final c = EnabledModulesController(store);
    final loading = c.load();
    final toggling = c.toggle('utilities');

    store.ready.complete();
    await loading;
    await toggling;

    expect(c.state, contains('utilities'));
  });

  test('toggle of a core id is a no-op for the persisted set', () async {
    const store = EnabledModulesStore();
    final c = EnabledModulesController(store);
    await c.load();

    await c.toggle('inventory'); // core
    expect(c.state, contains('inventory'));
    final persisted = await store.read();
    expect(persisted, isNot(contains('inventory')));
  });

  test('backfill does not overwrite a persisted empty local choice', () async {
    const store = EnabledModulesStore();
    final c = EnabledModulesController(store);
    await c.load();
    await c.setAll(const <String>[]);

    await c.backfillFromServerPrefs(const ['utilities']);

    expect(c.state, isNot(contains('utilities')));
  });

  test('load backfills from server prefs when local store is empty', () async {
    const store = EnabledModulesStore();
    final c = EnabledModulesController(store, ['utilities', 'expenses']);
    await c.load();

    expect(c.state, containsAll({'utilities', 'expenses'}));
    expect(await store.read(), containsAll({'utilities', 'expenses'}));
  });
}
