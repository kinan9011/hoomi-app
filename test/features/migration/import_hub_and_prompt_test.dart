import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/migration/ui/import_hub_screen.dart';
import 'package:hoomi_app/features/migration/ui/import_prompt_gate.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/glass/glass_test_app.dart';
import '../../helpers/shell_route_harness.dart';

class _Store implements ShellLayoutStore {
  _Store({this.saved, this.gate});

  final ShellLayout? saved;

  /// Holds [read] open until completed (layout "not loaded yet").
  final Completer<void>? gate;

  @override
  Future<ShellLayout?> read() async {
    await gate?.future;
    return saved;
  }

  @override
  Future<void> write(ShellLayout l) async {}

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

class _MockPrefsRepo extends Mock implements PreferencesRepository {}

class _Prefs extends PreferencesController {
  _Prefs({required bool loaded}) : super(_MockPrefsRepo()) {
    this.loaded = loaded;
  }

  @override
  Future<void> load() async {}

  /// Pokes the state so listeners run, as a real load would.
  void markLoaded() => state = state.copyWith(currency: 'EUR');
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required Widget home,
  ShellLayout? saved,
  Completer<void>? gate,
  bool signedIn = true,
  bool prefsLoaded = true,
  Set<String> usable = const {
    'inventory',
    'printing',
    'expenses',
    'subscriptionTracker',
    'recipes',
    'food',
  },
}) async {
  tester.view.physicalSize = const Size(390, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => home),
      GoRoute(path: '/import', builder: (_, _) => const Text('hub page')),
    ],
  );
  addTearDown(router.dispose);
  final container = ProviderContainer(
    overrides: [
      authControllerProvider.overrideWith(
        (ref) => HarnessAuthController(
          read: ref.read,
          user: signedIn ? harnessUser : null,
        ),
      ),
      preferencesControllerProvider.overrideWith(
        (ref) => _Prefs(loaded: prefsLoaded),
      ),
      shellLayoutStoreProvider.overrideWithValue(
        _Store(saved: saved, gate: gate),
      ),
      usableModulesProvider.overrideWithValue(usable),
    ],
  );
  addTearDown(container.dispose);
  // The app's layout provider listens to the preferences, so they exist.
  container.read(preferencesControllerProvider);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: glassTheme(),
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  return container;
}

/// Settles animations and lets the layout's 1 s server-mirror timer fire.
Future<void> _settle(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  test('every source route nests under the hub (root navigator)', () {
    for (final s in ImportSource.values) {
      expect(importSourceRoute(s), startsWith('/import/'), reason: s.name);
    }
    expect(
      importSourceRoute(ImportSource.moneyLover),
      '/import/bank?format=moneylover',
    );
  });

  group('hub tiles follow the enabled modules', () {
    test('importSourcesFor', () {
      expect(importSourcesFor({'inventory'}), [ImportSource.homebox]);
      expect(importSourcesFor({'printing'}), [ImportSource.spoolman]);
      expect(importSourcesFor({'expenses'}), [
        ImportSource.moneyLover,
        ImportSource.bank,
        ImportSource.firefly,
      ]);
      expect(importSourcesFor({'subscriptionTracker'}), [ImportSource.wallos]);
      expect(importSourcesFor({'food'}), [ImportSource.grocy]);
      expect(importSourcesFor({'recipes'}), [
        ImportSource.mealie,
        ImportSource.tandoor,
      ]);
      expect(importSourcesFor(const {}), isEmpty);
      expect(
        importSourcesFor({
          'inventory',
          'printing',
          'expenses',
          'subscriptionTracker',
          'recipes',
          'food',
        }),
        [
          ImportSource.homebox,
          ImportSource.spoolman,
          ImportSource.moneyLover,
          ImportSource.bank,
          ImportSource.wallos,
          ImportSource.firefly,
          ImportSource.mealie,
          ImportSource.tandoor,
          ImportSource.grocy,
        ],
      );
    });

    testWidgets('shows a tile per usable module', (tester) async {
      await _pump(tester, home: const ImportHubScreen());
      await _settle(tester);
      for (final s in ImportSource.values) {
        expect(find.byKey(ValueKey('import-source-${s.name}')), findsOneWidget);
      }
    });

    testWidgets('hides sources whose module is off', (tester) async {
      await _pump(
        tester,
        home: const ImportHubScreen(),
        usable: const {'inventory', 'expenses'},
      );
      await _settle(tester);
      expect(
        find.byKey(const ValueKey('import-source-homebox')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('import-source-spoolman')),
        findsNothing,
      );
      expect(
        find.byKey(const ValueKey('import-source-moneyLover')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('import-source-bank')), findsOneWidget);
    });

    testWidgets('no usable module shows the empty note', (tester) async {
      await _pump(
        tester,
        home: const ImportHubScreen(),
        usable: const <String>{},
      );
      await _settle(tester);
      expect(find.byKey(const ValueKey('import-source-homebox')), findsNothing);
      final l10n = AppLocalizations.of(
        tester.element(find.byType(ImportHubScreen)),
      )!;
      expect(find.text(l10n.migrationHubEmpty), findsOneWidget);
    });

    testWidgets('opening the hub answers the prompt', (tester) async {
      final c = await _pump(tester, home: const ImportHubScreen());
      await _settle(tester);
      expect(c.read(shellLayoutControllerProvider).importPromptSeen, isTrue);
    });
  });

  group('first-run import prompt', () {
    AppLocalizations l10nOf(WidgetTester tester) =>
        AppLocalizations.of(tester.element(find.byType(ImportPromptGate)))!;

    testWidgets('shows once, "Not now" sets the flag, never again', (
      tester,
    ) async {
      final c = await _pump(
        tester,
        home: const ImportPromptGate(child: Text('home')),
      );
      await _settle(tester);
      final l10n = l10nOf(tester);
      expect(find.text(l10n.migrationPromptTitle), findsOneWidget);
      expect(c.read(shellLayoutControllerProvider).importPromptSeen, isFalse);

      await tester.tap(find.byKey(const ValueKey('import-prompt-later')));
      await _settle(tester);
      expect(find.text(l10n.migrationPromptTitle), findsNothing);
      expect(c.read(shellLayoutControllerProvider).importPromptSeen, isTrue);

      // Home rebuilt (a second gate in the same session): no second prompt.
      await tester.pumpWidget(const SizedBox());
      c.read(importPromptShownProvider.notifier).state = false;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const ImportPromptGate(child: Text('home')),
          ),
        ),
      );
      await _settle(tester);
      expect(find.text(l10n.migrationPromptTitle), findsNothing);
    });

    testWidgets('"Import my data" opens the hub and sets the flag', (
      tester,
    ) async {
      final c = await _pump(
        tester,
        home: const ImportPromptGate(child: Text('home')),
      );
      await _settle(tester);
      await tester.tap(find.byKey(const ValueKey('import-prompt-import')));
      await _settle(tester);
      expect(find.text('hub page'), findsOneWidget);
      expect(c.read(shellLayoutControllerProvider).importPromptSeen, isTrue);
    });

    testWidgets('"Import my data" still opens the hub when Home is rebuilt '
        'into a loading state while the sheet is open', (tester) async {
      // Home swaps the gate out (loading/error/group switch) under the sheet.
      final showGate = ValueNotifier<bool>(true);
      addTearDown(showGate.dispose);
      final c = await _pump(
        tester,
        home: ValueListenableBuilder<bool>(
          valueListenable: showGate,
          builder: (_, on, _) => on
              ? const ImportPromptGate(child: Text('home'))
              : const Text('loading'),
        ),
      );
      await _settle(tester);
      expect(
        find.byKey(const ValueKey('import-prompt-import')),
        findsOneWidget,
      );

      showGate.value = false;
      await tester.pump();
      expect(find.text('loading'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('import-prompt-import')));
      await _settle(tester);
      expect(find.text('hub page'), findsOneWidget);
      expect(c.read(shellLayoutControllerProvider).importPromptSeen, isTrue);
    });

    testWidgets('a saved flag keeps it away', (tester) async {
      await _pump(
        tester,
        home: const ImportPromptGate(child: Text('home')),
        saved: const ShellLayout(importPromptSeen: true),
      );
      await _settle(tester);
      expect(find.byKey(const ValueKey('import-prompt-later')), findsNothing);
    });

    testWidgets('waits for the layout to load', (tester) async {
      final gate = Completer<void>();
      await _pump(
        tester,
        home: const ImportPromptGate(child: Text('home')),
        gate: gate,
      );
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byKey(const ValueKey('import-prompt-later')), findsNothing);
      gate.complete();
      await _settle(tester);
      expect(find.byKey(const ValueKey('import-prompt-later')), findsOneWidget);
    });

    testWidgets('not for a signed-out user', (tester) async {
      await _pump(
        tester,
        home: const ImportPromptGate(child: Text('home')),
        signedIn: false,
      );
      await _settle(tester);
      expect(find.byKey(const ValueKey('import-prompt-later')), findsNothing);
    });

    testWidgets('waits for the server prefs without a timer', (tester) async {
      final c = await _pump(
        tester,
        home: const ImportPromptGate(child: Text('home')),
        prefsLoaded: false,
      );
      await tester.pump(const Duration(seconds: 30));
      expect(find.byKey(const ValueKey('import-prompt-later')), findsNothing);
      // The first successful preferences load lets it through.
      final prefs = c.read(preferencesControllerProvider.notifier) as _Prefs;
      prefs.loaded = true;
      prefs.markLoaded();
      await _settle(tester);
      expect(find.byKey(const ValueKey('import-prompt-later')), findsOneWidget);
    });
  });

  test('replaceAll keeps the import-prompt answer', () async {
    final c = ShellLayoutController(_Store());
    await c.load();
    c.markImportPromptSeen();
    c.replaceAll(defaultShellLayout());
    expect(c.state.importPromptSeen, isTrue);
  });
}
