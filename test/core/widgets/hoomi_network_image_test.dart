import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child) {
  return ProviderScope(
    overrides: [
      activeAuthTokenProvider.overrideWith((_) => null),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.buildTheme(
        state: const AppearanceState(),
        brightness: Brightness.light,
      ),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('HoomiNetworkImage without onTap ignores taps', (tester) async {
    await tester.pumpWidget(_wrap(
      const HoomiNetworkImage(url: 'https://example.com/x.jpg'),
    ));
    expect(find.byType(GestureDetector), findsNothing);
  });

  testWidgets('HoomiNetworkImage with onTap fires callback', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(_wrap(
      HoomiNetworkImage(
        url: 'https://example.com/x.jpg',
        onTap: () => tapped++,
      ),
    ));
    await tester.tap(find.byType(HoomiNetworkImage));
    await tester.pump();
    expect(tapped, 1);
  });

  testWidgets('HoomiNetworkImage wraps in Hero when heroTag is set',
      (tester) async {
    await tester.pumpWidget(_wrap(
      const HoomiNetworkImage(
        url: 'https://example.com/x.jpg',
        heroTag: 'test-hero',
      ),
    ));
    expect(find.byType(Hero), findsOneWidget);
  });
}