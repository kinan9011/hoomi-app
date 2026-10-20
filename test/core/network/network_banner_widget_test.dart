import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/network/force_offline_provider.dart';
import 'package:hoomi_app/core/network/network_banner.dart';
import 'package:hoomi_app/core/offline/sync_engine_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_database.dart';

void main() {
  // Mirrors lib/app.dart: the banner sits *above* MaterialApp, so it gets no
  // Directionality, Theme, Localizations or Overlay from it.
  Future<void> pumpOfflineBanner(
    WidgetTester tester,
    Locale locale, {
    bool online = false,
    VoidCallback? onOpenDiagnostics,
    Future<void> Function()? onResync,
  }) async {
    SharedPreferences.setMockInitialValues({kForceOfflinePrefKey: !online});
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
          onlineStatusProvider.overrideWith((ref) => Stream.value(online)),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => NetworkBanner(
            onOpenDiagnostics: onOpenDiagnostics,
            onResync: onResync,
            child: child!,
          ),
          home: const Scaffold(body: Text('page')),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('offline banner renders without errors, localized', (
    tester,
  ) async {
    await pumpOfflineBanner(tester, const Locale('en'));
    expect(tester.takeException(), isNull);
    expect(find.text('Offline — showing saved data'), findsOneWidget);
    expect(find.text('page'), findsOneWidget);
  });

  testWidgets('offline banner follows Arabic locale and RTL', (tester) async {
    await pumpOfflineBanner(tester, const Locale('ar'));
    expect(tester.takeException(), isNull);
    final text = find.text('غير متصل — يتم عرض البيانات المحفوظة');
    expect(text, findsOneWidget);
    expect(Directionality.of(tester.element(text)), TextDirection.rtl);
  });

  testWidgets('offline strip uses the glass info tone, below the status bar', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 40);
    addTearDown(tester.view.reset);
    await pumpOfflineBanner(tester, const Locale('en'));

    final text = find.text('Offline — showing saved data');
    final info = tester.element(text).glass.tone(HTone.info);
    final strip = find.ancestor(
      of: text,
      matching: find.byWidgetPredicate(
        (w) =>
            w is DecoratedBox &&
            w.decoration is BoxDecoration &&
            (w.decoration as BoxDecoration).color == info.bg,
      ),
    );
    expect(strip, findsOneWidget);
    // Safe area: the strip starts under the 40 px status bar.
    expect(tester.getTopLeft(strip.first).dy, greaterThanOrEqualTo(40));
    expect(find.byIcon(Icons.cloud_off_rounded), findsOneWidget);
    // Live region so screen readers announce connectivity changes.
    expect(tester.getSemantics(text), isSemantics(isLiveRegion: true));
    semantics.dispose();
  });

  testWidgets('sync error shows a danger strip with review and retry', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    var reviews = 0;
    var resyncs = 0;
    await pumpOfflineBanner(
      tester,
      const Locale('en'),
      online: true,
      onOpenDiagnostics: () => reviews++,
      onResync: () async => resyncs++,
    );
    expect(find.text('Sync paused — tap to review'), findsNothing);

    final container = ProviderScope.containerOf(
      tester.element(find.text('page')),
    );
    await tester.runAsync(() async {
      container.read(syncEngineProvider).lastError.value = StateError('boom');
      await container.read(bannerSnapshotProvider).refresh();
    });
    await tester.pumpAndSettle();

    final text = find.text('Sync paused — tap to review');
    expect(text, findsOneWidget);
    final danger = tester.element(text).glass.tone(HTone.danger);
    expect(
      find.ancestor(
        of: text,
        matching: find.byWidgetPredicate(
          (w) =>
              w is DecoratedBox &&
              w.decoration is BoxDecoration &&
              (w.decoration as BoxDecoration).color == danger.bg,
        ),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Review'));
    await tester.pumpAndSettle();
    expect(reviews, 1);

    final retry = find.bySemanticsLabel('Retry sync');
    expect(retry, findsOneWidget);
    expect(tester.getSize(retry).height, greaterThanOrEqualTo(44));
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(resyncs, 1);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });
}
