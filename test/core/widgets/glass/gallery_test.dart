import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass_gallery_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Pumps the gallery in an app themed like `HoomiApp` (theme / darkTheme /
/// themeMode from [appearanceNotifierProvider]) so the Look & feel controls
/// really re-theme it.
Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required Size size,
  ThemeMode themeMode = ThemeMode.light,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final container = ProviderContainer(
    overrides: [
      appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
    ],
  );
  addTearDown(container.dispose);
  await container
      .read(appearanceNotifierProvider.notifier)
      .setThemeMode(themeMode);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (context, ref, _) {
          final s = ref.watch(appearanceNotifierProvider);
          return MaterialApp(
            theme: AppTheme.buildTheme(state: s, brightness: Brightness.light),
            darkTheme: AppTheme.buildTheme(
              state: s,
              brightness: Brightness.dark,
            ),
            themeMode: s.themeMode,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const GlassGalleryScreen(),
          );
        },
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

/// Scrolls the gallery's list to its last line, failing on any exception
/// (overflow, layout assertion) along the way.
Future<void> _scrollToEnd(WidgetTester tester) async {
  expect(tester.takeException(), isNull);
  await tester.scrollUntilVisible(
    find.text('End of gallery'),
    400,
    scrollable: find
        .descendant(
          of: find.byType(ListView),
          matching: find.byType(Scrollable),
        )
        .first,
    maxScrolls: 200,
  );
  await tester.pumpAndSettle();
  expect(find.text('End of gallery'), findsOneWidget);
  expect(tester.takeException(), isNull);
}

void main() {
  for (final (name, size) in const [
    ('phone', Size(390, 844)),
    ('desktop', Size(1440, 900)),
  ]) {
    for (final mode in const [ThemeMode.light, ThemeMode.dark]) {
      testWidgets('renders every primitive without errors ($name, '
          '${mode.name})', (tester) async {
        await _pump(tester, size: size, themeMode: mode);
        expect(find.text('Glass gallery'), findsOneWidget);
        expect(
          Theme.of(tester.element(find.text('Glass gallery'))).brightness,
          mode == ThemeMode.dark ? Brightness.dark : Brightness.light,
        );
        await _scrollToEnd(tester);
      });
    }
  }

  testWidgets('Look & feel controls drive AppearanceNotifier', (tester) async {
    final c = await _pump(tester, size: const Size(390, 844));
    await tester.tap(find.bySemanticsLabel('Dark mode'));
    await tester.pumpAndSettle();
    expect(c.read(appearanceNotifierProvider).themeMode, ThemeMode.dark);
    expect(
      Theme.of(tester.element(find.text('Glass gallery'))).brightness,
      Brightness.dark,
    );

    await tester.tap(find.text('Outline'));
    await tester.tap(find.text('XL'));
    await tester.pumpAndSettle();
    final s = c.read(appearanceNotifierProvider);
    expect(s.cardStyle.name, 'outline');
    expect(s.textSize.name, 'xl');
    await _scrollToEnd(tester);
  });

  for (final (name, size) in const [
    ('phone', Size(390, 844)),
    ('desktop', Size(1440, 900)),
  ]) {
    testWidgets('opens sheets and toast ($name)', (tester) async {
      await _pump(tester, size: size);
      await _scrollToEnd(tester);
      for (final label in ['Open sheet', 'Open tall sheet']) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Close sheet'), findsOneWidget);
        await tester.tap(find.text('Close sheet'));
        await tester.pumpAndSettle();
        expect(find.text('Close sheet'), findsNothing);
      }
      await tester.tap(find.text('Show toast'));
      await tester.pump();
      expect(find.text('Saved to Kitchen'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('/dev/glass is registered in debug builds', (tester) async {
    final router = GoRouter(
      initialLocation: '/dev/glass',
      routes: standaloneTopLevelRoutes,
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
        ],
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            state: const AppearanceState(),
            brightness: Brightness.light,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GlassGalleryScreen), findsOneWidget);
  });
}
