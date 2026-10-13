import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/network/force_offline_provider.dart';
import 'package:hoomi_app/core/network/network_banner.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_database.dart';

void main() {
  // Mirrors lib/app.dart: the banner sits *above* MaterialApp, so it gets no
  // Directionality, Theme, Localizations or Overlay from it.
  Future<void> pumpOfflineBanner(WidgetTester tester, Locale locale) async {
    SharedPreferences.setMockInitialValues({kForceOfflinePrefKey: true});
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
          onlineStatusProvider.overrideWith((ref) => Stream.value(false)),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => NetworkBanner(child: child!),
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
}
