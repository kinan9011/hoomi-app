import 'dart:async';

import 'package:flutter/material.dart' show Icons;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeStore implements ShellLayoutStore {
  _FakeStore({this.saved});

  ShellLayout? saved;
  ({List<String> order, Set<String> hidden})? legacy;
  int writes = 0;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async {
    writes++;
    saved = l;
  }

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => legacy;
}

class _FakePrefsRepo implements PreferencesRepository {
  _FakePrefsRepo(this.server);

  UserPreferences server;
  bool offline = false;
  final patches = <Map<String, dynamic>>[];

  @override
  Future<UserPreferences> get() async {
    if (offline) throw StateError('offline');
    return server;
  }

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async =>
      throw StateError('mirror must only PATCH dashboard_layout');

  @override
  Future<UserPreferences> patchDashboardLayout(
    Map<String, dynamic> layout,
  ) async {
    patches.add(layout);
    return server = server.copyWith(dashboardLayout: layout);
  }
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _TestAuthController extends AuthController {
  _TestAuthController({required super.read, required super.tokenStore});

  @override
  Future<void> checkSession() async {}
}

/// Store whose read() waits until [release] completes.
class _SlowStore extends _FakeStore {
  _SlowStore({super.saved});
  final release = Completer<void>();

  @override
  Future<ShellLayout?> read() async {
    await release.future;
    return saved;
  }
}

const _delay = Duration(milliseconds: 5);
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 30));

void main() {
  late _FakeStore store;
  late List<ShellLayout> mirrored;
  late int clock;

  Future<ShellLayoutController> make({ShellLayout? saved}) async {
    store = _FakeStore(saved: saved);
    final c = ShellLayoutController(
      store,
      mirror: (l) async => mirrored.add(l),
      now: () => ++clock,
      mirrorDelay: _delay,
    );
    // A pending mirror timer must not fire into the next test's list.
    addTearDown(() {
      if (c.mounted) c.dispose();
    });
    await c.load();
    return c;
  }

  setUp(() {
    mirrored = [];
    clock = 1000;
  });

  group('bar', () {
    test(
      'toggleBarSlot returns false when 3 slots used and leaves state unchanged',
      () async {
        final c = await make();
        final before = c.state;
        expect(c.toggleBarSlot('expenses'), isFalse);
        expect(c.state, same(before));
        expect(store.writes, 0);
      },
    );

    test('a slot the user cannot open here makes way for a new one', () async {
      final c = await make();
      // Shopping is off in this collection: the bar shows 2 shortcuts.
      const usable = {'locations', 'food', 'expenses'};
      expect(c.toggleBarSlot('expenses', usable: usable), isTrue);
      expect(c.state.barSlots, ['locations', 'food', 'expenses']);
      // A full bar of usable slots still refuses.
      expect(
        c.toggleBarSlot('calendar', usable: {...usable, 'calendar'}),
        isFalse,
      );
    });

    test('toggleBarSlot removes an existing slot', () async {
      final c = await make();
      expect(c.toggleBarSlot('food'), isTrue);
      expect(c.state.barSlots, ['locations', 'shopping']);
      expect(c.toggleBarSlot('expenses'), isTrue);
      expect(c.state.barSlots, ['locations', 'shopping', 'expenses']);
      expect(store.saved, c.state);
    });

    test('setBarSlots dedupes and takes 3; moveBarSlot reorders', () async {
      final c = await make();
      c.setBarSlots(['a', 'b', 'a', 'c', 'd']);
      expect(c.state.barSlots, ['a', 'b', 'c']);
      c.moveBarSlot(2, 0);
      expect(c.state.barSlots, ['c', 'a', 'b']);
    });
  });

  group('modules', () {
    test('onModuleDisabled removes from home, bar and pins', () async {
      final c = await make();
      c.onModuleDisabled('food');
      expect(c.state.home.map((b) => b.id), isNot(contains('food')));
      expect(c.state.barSlots, isNot(contains('food')));
      expect(c.state.sidebarPins, isNot(contains('food')));
    });

    test('onModuleEnabled appends an icon only', () async {
      final c = await make();
      c.onModuleDisabled('food');
      c.onModuleEnabled('food');
      expect(c.state.home.last, HomeBlock.icon('food'));
      expect(c.state.barSlots, ['locations', 'shopping']);
      c.setHomeBlockShape('food', HomeBlockKind.widget, HomeBlockSize.wide);
      c.onModuleEnabled('food');
      expect(
        c.state.home.where((b) => b.id == 'food'),
        [HomeBlock.icon('food')],
        reason: 'design: a stale block becomes one icon at the end',
      );
      expect(c.state.home.last.id, 'food');
    });
  });

  group('home', () {
    test('reorderHome keeps hidden blocks after visible ones', () async {
      final c = await make(
        saved: ShellLayout(
          home: [
            HomeBlock.icon('a'),
            HomeBlock.icon('hidden1'),
            HomeBlock.icon('b'),
            HomeBlock.icon('hidden2'),
            HomeBlock.icon('c'),
          ],
        ),
      );
      c.reorderHome(['c', 'a', 'b']);
      expect(c.state.home.map((b) => b.id), [
        'c',
        'a',
        'b',
        'hidden1',
        'hidden2',
      ]);
    });

    test('setHomeBlockShape(today, icon) is ignored', () async {
      final c = await make();
      final before = c.state;
      c.setHomeBlockShape(kTodayBlockId, HomeBlockKind.icon);
      expect(c.state, same(before));
      c.setHomeBlockShape('food', HomeBlockKind.widget, HomeBlockSize.wide);
      expect(
        c.state.home.firstWhere((b) => b.id == 'food'),
        HomeBlock.widget('food', HomeBlockSize.wide),
      );
    });

    test('add/remove block and presets', () async {
      final c = await make();
      c.addHomeBlock(HomeBlock.icon('printing'));
      c.addHomeBlock(HomeBlock.widget('printing'));
      expect(c.state.home.where((b) => b.id == 'printing'), hasLength(1));
      c.removeHomeBlock('printing');
      expect(c.state.home.any((b) => b.id == 'printing'), isFalse);
      c.applyHomePreset(HomePreset.widgets);
      expect(c.state.home, homePresetBlocks(HomePreset.widgets));
    });
  });

  group('sidebar', () {
    test(
      'sidebarSections excludes inventory, locations, pins and hidden; keeps sidebarOrder',
      () {
        final usable = {for (final m in HoomiModule.values) m.id}
          ..remove('printing');
        final s = sidebarSections(
          const ShellLayout(
            sidebarPins: ['locations', 'food', 'printing'],
            sidebarOrder: ['wardrobe', 'tags', 'inventory'],
            sidebarHidden: ['reports'],
          ),
          usable,
        );
        expect(s.pins, ['food']);
        expect(s.rest.take(2), ['wardrobe', 'tags']);
        for (final id in [
          'inventory',
          'locations',
          'food',
          'reports',
          'scanner',
          'printing',
        ]) {
          expect(s.rest, isNot(contains(id)), reason: id);
        }
        expect(s.rest.toSet().length, s.rest.length);
        expect(s.rest, contains('templates'));
      },
    );

    group('sub-pages', () {
      ModuleNavChild page(String route) =>
          ModuleNavChild(route: route, label: (_) => route, icon: Icons.circle);
      final tree = [
        ModuleNavNode(
          module: HoomiModule.food,
          route: '/food',
          children: [page('/food/a'), page('/food/b'), page('/food/c')],
        ),
      ];
      final usable = {for (final m in HoomiModule.values) m.id};

      test(
        'promoted page lands after its parent, then follows sidebarOrder',
        () {
          const base = ShellLayout(sidebarPromoted: ['/food/b', '/gone/x']);
          final rest = sidebarSections(base, usable, tree: tree).rest;
          expect(rest[rest.indexOf('food') + 1], '/food/b');
          expect(rest, isNot(contains('/gone/x')));
          final moved = sidebarSections(
            base.copyWith(sidebarOrder: ['/food/b', 'tags']),
            usable,
            tree: tree,
          ).rest;
          expect(moved.take(2), ['/food/b', 'tags']);
          expect(moved.where((id) => id == '/food/b'), hasLength(1));
          final hidden = sidebarSections(
            base.copyWith(sidebarHidden: ['/food/b']),
            usable,
            tree: tree,
          );
          expect(hidden.rest, isNot(contains('/food/b')));
        },
      );

      test('visibleChildren drops hidden and promoted pages', () {
        const l = ShellLayout(
          sidebarChildHidden: ['/food/a'],
          sidebarPromoted: ['/food/b'],
        );
        expect(
          [for (final c in visibleChildren(tree.single, l)) c.route],
          ['/food/c'],
        );
      });

      test('setters, demote cleanup and reset', () async {
        final c = await make();
        c.setChildHidden('/food/a', true);
        c.setChildHidden('/food/a', true);
        expect(c.state.sidebarChildHidden, ['/food/a']);
        c.setChildPromoted('/food/b', true);
        c.togglePin('/food/b');
        c.reorderSidebar(['/food/b', 'tags']);
        c.setHidden('/food/b', true);
        c.setChildPromoted('/food/b', false);
        expect(c.state.sidebarPromoted, isEmpty);
        expect(c.state.sidebarPins, isNot(contains('/food/b')));
        expect(c.state.sidebarOrder, ['tags']);
        expect(c.state.sidebarHidden, isEmpty);
        c.setChildPromoted('/food/c', true);
        c.resetSidebar();
        expect(c.state.sidebarChildHidden, isEmpty);
        expect(c.state.sidebarPromoted, isEmpty);
      });
    });

    test('pins, order, hidden and reset', () async {
      final c = await make();
      c.togglePin('wardrobe');
      expect(c.state.sidebarPins, [
        'locations',
        'food',
        'shopping',
        'wardrobe',
      ]);
      c.togglePin('food');
      expect(c.state.sidebarPins, ['locations', 'shopping', 'wardrobe']);
      c.reorderSidebar(['tags', 'food', 'tags']);
      expect(c.state.sidebarOrder, ['tags', 'food']);
      c.setHidden('tags', true);
      c.setHidden('tags', true);
      expect(c.state.sidebarHidden, ['tags']);
      c.setHidden('tags', false);
      expect(c.state.sidebarHidden, isEmpty);
      c.resetSidebar();
      expect(c.state.sidebarPins, c.state.barSlots);
      expect(c.state.sidebarOrder, isEmpty);
    });
  });

  test(
    'visibleBarSlots filters disabled modules but storage keeps them',
    () async {
      final c = await make();
      expect(visibleBarSlots(c.state, {'locations', 'shopping'}), [
        'locations',
        'shopping',
      ]);
      expect(c.state.barSlots, ['locations', 'food', 'shopping']);
    },
  );

  test('visibleBarSlots never shows more than kMaxBarSlots', () {
    // An oversized copy (server or old local) is not trimmed in storage.
    const l = ShellLayout(barSlots: ['food', 'shopping', 'items', 'recipes']);
    expect(visibleBarSlots(l, {'food', 'shopping', 'items', 'recipes'}), [
      'food',
      'shopping',
      'items',
    ]);
  });

  test('visibleHome shows today, usable modules and registered widgets', () {
    final l = ShellLayout(
      home: [
        HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide),
        HomeBlock.icon('food'),
        HomeBlock.icon('wardrobe'),
        HomeBlock.widget('utilities.meterSummary', HomeBlockSize.wide),
        HomeBlock.widget('utilities.consumptionTrend'),
        HomeBlock.widget('future.thing'),
      ],
    );
    expect(
      visibleHome(
        l,
        {'food', 'utilities'},
        {'utilities.meterSummary'},
      ).map((b) => b.id),
      [kTodayBlockId, 'food', 'utilities.meterSummary'],
    );
    expect(
      visibleHome(l, {'food'}, {'utilities.meterSummary'}).map((b) => b.id),
      [kTodayBlockId, 'food'],
      reason: 'widget of a disabled module hides',
    );
  });

  group('server mirror', () {
    test('server mirror is called once after rapid edits (debounce)', () async {
      final c = await make();
      c.toggleBarSlot('food');
      c.togglePin('wardrobe');
      c.applyHomePreset(HomePreset.mix);
      expect(mirrored, isEmpty);
      await _settle();
      expect(mirrored, [c.state]);
    });

    test(
      'newer server copy replaces local on resume; older does not',
      () async {
        final c = await make();
        c.toggleBarSlot('food'); // local edit, updatedAt 1001
        final local = c.state;

        final older = const ShellLayout(barSlots: ['tags'], updatedAt: 500);
        c.onServerPrefs({kShellLayoutServerKey: older.toJson()});
        expect(c.state, local);
        await _settle();
        expect(mirrored.last, local, reason: 'local newer: pushed');

        final newer = const ShellLayout(
          barSlots: ['wardrobe'],
          updatedAt: 9999,
        );
        c.onServerPrefs({kShellLayoutServerKey: newer.toJson()});
        expect(c.state, newer);
        expect(store.saved, newer);
      },
    );

    test('server copy wins over untouched defaults even if older', () async {
      final c = await make();
      final server = const ShellLayout(barSlots: ['tags'], updatedAt: 1);
      c.onServerPrefs({'other': 1, kShellLayoutServerKey: server.toJson()});
      expect(c.state, server);
    });

    test('server layout missing or garbage is ignored', () async {
      final c = await make();
      c.onServerPrefs({kShellLayoutServerKey: 'nope'});
      c.onServerPrefs({
        kShellLayoutServerKey: {'barSlots': 7},
      });
      c.onServerPrefs(const {});
      expect(c.state, defaultShellLayout());
      await _settle();
      expect(mirrored, isEmpty, reason: 'defaults are not pushed');
    });

    test('pending server copy is applied after load', () async {
      store = _FakeStore();
      final c = ShellLayoutController(store, now: () => ++clock);
      final server = const ShellLayout(barSlots: ['tags'], updatedAt: 3);
      c.onServerPrefs({kShellLayoutServerKey: server.toJson()});
      expect(c.state, defaultShellLayout());
      await c.load();
      expect(c.state, server);
    });
  });

  group('load races', () {
    test(
      'an edit made while loading is applied on top of the saved layout',
      () async {
        final saved = const ShellLayout(
          barSlots: ['tags'],
          sidebarPins: ['tags'],
          updatedAt: 5,
        );
        final slow = _SlowStore(saved: saved);
        final c = ShellLayoutController(slow, now: () => ++clock);
        final loading = c.load();
        c.togglePin('wardrobe');
        c.toggleBarSlot('food');
        expect(slow.writes, 0);
        slow.release.complete();
        await loading;
        expect(c.state.barSlots, ['tags', 'food']);
        expect(c.state.sidebarPins, ['tags', 'wardrobe']);
        expect(slow.saved, c.state);
      },
    );
  });

  group('migration vs server', () {
    test('a newer layout on the server wins over a migrated one', () async {
      store = _FakeStore()
        ..legacy = (order: const ['pantry'], hidden: const <String>{});
      final c = ShellLayoutController(
        store,
        mirror: (l) async => mirrored.add(l),
        now: () => ++clock,
        mirrorDelay: _delay,
      );
      addTearDown(() {
        if (c.mounted) c.dispose();
      });
      await c.load();
      expect(c.state.home.first.id, 'food');
      expect(c.state.updatedAt, 0);
      final server = const ShellLayout(barSlots: ['tags'], updatedAt: 1);
      c.onServerPrefs({kShellLayoutServerKey: server.toJson()});
      expect(c.state, server);
      await _settle();
      expect(mirrored, isEmpty);
    });

    test('a migrated layout is pushed when the server has none', () async {
      store = _FakeStore()
        ..legacy = (order: const ['pantry'], hidden: const <String>{});
      final c = ShellLayoutController(
        store,
        mirror: (l) async => mirrored.add(l),
        now: () => ++clock,
        mirrorDelay: _delay,
      );
      addTearDown(() {
        if (c.mounted) c.dispose();
      });
      await c.load();
      c.onServerPrefs(const {});
      await _settle();
      expect(mirrored, [c.state]);
    });
  });

  group('device store', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('corrupt local json falls back to defaults', () async {
      SharedPreferences.setMockInitialValues({Env.keyShellLayout: '{not json'});
      final c = ShellLayoutController(const ShellLayoutStore());
      await c.load();
      expect(c.state, defaultShellLayout());
    });

    test('store round-trips a layout', () async {
      const s = ShellLayoutStore();
      final l = defaultShellLayout().copyWith(updatedAt: 7);
      await s.write(l);
      expect(await s.read(), l);
    });
  });

  group('migration', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('migrates saved order and drops hidden sections', () async {
      SharedPreferences.setMockInitialValues({
        Env.keyDashboardSectionOrder: [
          'utilities',
          'pantry',
          'upcoming',
          'gone',
          'inventory',
        ],
        Env.keyDashboardHiddenSections: ['inventory', 'wardrobe', 'printing'],
      });
      final c = ShellLayoutController(const ShellLayoutStore(), now: () => 77);
      await c.load();
      final home = c.state.home;
      expect(home.take(8).map((b) => (b.id, b.kind, b.size)), [
        ('utilities.meterSummary', HomeBlockKind.widget, HomeBlockSize.wide),
        ('food', HomeBlockKind.widget, HomeBlockSize.wide),
        (kTodayBlockId, HomeBlockKind.widget, HomeBlockSize.wide),
        ('calendar', HomeBlockKind.widget, HomeBlockSize.wide),
        ('expenses', HomeBlockKind.widget, HomeBlockSize.wide),
        ('subscriptionTracker', HomeBlockKind.widget, HomeBlockSize.wide),
        ('maintenance', HomeBlockKind.widget, HomeBlockSize.wide),
        ('inventory', HomeBlockKind.icon, null),
      ]);
      expect(
        home.where((b) => b.id == 'wardrobe').single.kind,
        HomeBlockKind.icon,
      );
      expect(home.any((b) => b.id == 'printing'), isFalse);
      expect(home.map((b) => b.id).toSet().length, home.length);
      expect(c.state.barSlots, defaultShellLayout().barSlots);
      expect(c.state.updatedAt, 0, reason: 'a server copy may still win');
      expect(await const ShellLayoutStore().read(), c.state);
      final sp = await SharedPreferences.getInstance();
      expect(
        sp.getStringList(Env.keyDashboardSectionOrder),
        isNotNull,
        reason: 'old keys untouched',
      );
    });

    // R6: sections whose one-tap links live in a module widget's wide body
    // migrate as wide widgets, so the shortcuts are visible straight away.
    for (final (section, blocks) in const [
      ('wardrobe', ['wardrobe']),
      ('printing', ['printing']),
      ('maintenance', ['maintenance']),
      ('subscriptions', ['subscriptionTracker']),
      ('upcoming', [kTodayBlockId, 'calendar']),
    ]) {
      test('$section migrates to wide ${blocks.join(' + ')}', () {
        final others = {
          'upcoming',
          'inventory',
          'expenses',
          'wardrobe',
          'pantry',
          'printing',
          'subscriptions',
          'utilities',
          'maintenance',
        }..remove(section);
        final l = migrateFromDashboardSections([section], others);
        expect(l.home.take(blocks.length).map((b) => (b.id, b.kind, b.size)), [
          for (final id in blocks)
            (id, HomeBlockKind.widget, HomeBlockSize.wide),
        ]);
        // Each id once: the icon preset doesn't add a second copy.
        expect(l.home.map((b) => b.id).toSet().length, l.home.length);
        expect(l.updatedAt, 0, reason: 'D5: a server copy may still win');
      });
    }

    test('hidden upcoming leaves Calendar as a plain icon', () {
      final l = migrateFromDashboardSections(const [], const {'upcoming'});
      expect(l.home.any((b) => b.id == kTodayBlockId), isFalse);
      final calendar = l.home.where((b) => b.id == 'calendar');
      expect(calendar.every((b) => b.kind == HomeBlockKind.icon), isTrue);
    });

    test('no saved keys → defaults', () async {
      final c = ShellLayoutController(const ShellLayoutStore());
      await c.load();
      expect(c.state, defaultShellLayout());
      expect(await const ShellLayoutStore().read(), isNull);
    });
  });

  group('provider wiring', () {
    late _FakePrefsRepo repo;
    late ProviderContainer container;

    setUp(() {
      SharedPreferences.setMockInitialValues({
        Env.keyEnabledModules: ['food', 'shopping', 'expenses'],
      });
      repo = _FakePrefsRepo(
        const UserPreferences(
          locale: 'en',
          currency: 'EUR',
          enabledModules: ['food'],
          dashboardLayout: {'legacy': true},
        ),
      );
      container = ProviderContainer(
        overrides: [
          preferencesRepositoryProvider.overrideWithValue(repo),
          authControllerProvider.overrideWith(
            (ref) => _TestAuthController(
              read: ref.read,
              tokenStore: _FakeTokenStore(),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
    });

    test(
      'user toggles update the layout; loading enabled modules does not',
      () async {
        container.listen(shellLayoutControllerProvider, (_, _) {});
        await container.read(enabledModulesControllerProvider.notifier).load();
        final c = container.read(shellLayoutControllerProvider.notifier);
        await c.load();
        await _settle();
        expect(
          container.read(shellLayoutControllerProvider),
          defaultShellLayout(),
        );

        await container
            .read(enabledModulesControllerProvider.notifier)
            .toggle('food');
        await _settle();
        final l = container.read(shellLayoutControllerProvider);
        expect(l.barSlots, ['locations', 'shopping']);
        expect(l.home.any((b) => b.id == 'food'), isFalse);

        await container
            .read(enabledModulesControllerProvider.notifier)
            .toggle('food');
        await _settle();
        expect(
          container.read(shellLayoutControllerProvider).home.last,
          HomeBlock.icon('food'),
        );
      },
    );

    test(
      'mirror patches shell_v1 into dashboard_layout once prefs loaded',
      () async {
        repo.offline = true;
        container.listen(shellLayoutControllerProvider, (_, _) {});
        final c = container.read(shellLayoutControllerProvider.notifier);
        await c.load();
        c.togglePin('wardrobe');
        await Future<void>.delayed(const Duration(milliseconds: 1100));
        expect(repo.patches, isEmpty, reason: 'prefs not loaded yet');

        repo.offline = false;
        await container.read(preferencesControllerProvider.notifier).load();
        await Future<void>.delayed(const Duration(milliseconds: 1100));
        expect(repo.patches, hasLength(1));
        final sent = repo.patches.single;
        expect(sent['legacy'], true, reason: 'other layout keys kept');
        expect(
          ShellLayout.fromJson(
            sent[kShellLayoutServerKey] as Map<String, dynamic>,
          ),
          c.state,
        );

        // The server echo doesn't trigger another push.
        await Future<void>.delayed(const Duration(milliseconds: 1100));
        expect(repo.patches, hasLength(1));
      },
    );

    test('backfill from server prefs emits no toggle', () async {
      container.listen(shellLayoutControllerProvider, (_, _) {});
      SharedPreferences.setMockInitialValues({});
      final c = container.read(shellLayoutControllerProvider.notifier);
      await c.load();
      final before = container.read(shellLayoutControllerProvider);
      await container
          .read(enabledModulesControllerProvider.notifier)
          .backfillFromServerPrefs(['printing']);
      await _settle();
      expect(
        container.read(enabledModulesControllerProvider),
        contains('printing'),
      );
      expect(container.read(shellLayoutControllerProvider).home, before.home);
    });

    test(
      'preferences clear() forgets the copy and blocks the mirror',
      () async {
        final prefs = container.read(preferencesControllerProvider.notifier);
        await prefs.load();
        expect(prefs.loaded, isTrue);
        prefs.clear();
        expect(prefs.loaded, isFalse);
        expect(
          container.read(preferencesControllerProvider).dashboardLayout,
          isEmpty,
        );
      },
    );
  });
}
