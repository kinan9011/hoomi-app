import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

ThemeData glassTheme([
  AppearanceState state = const AppearanceState(),
  Brightness b = Brightness.light,
]) => AppTheme.buildTheme(state: state, brightness: b);

HoomiGlass glassOf([AppearanceState state = const AppearanceState()]) =>
    glassTheme(state).extension<HoomiGlass>()!;

/// Pumps [child] in a themed, localized app inside a Scaffold at [size].
Future<void> pumpGlass(
  WidgetTester tester,
  Widget child, {
  AppearanceState state = const AppearanceState(),
  Size size = const Size(390, 844),
  bool scroll = true,
  Locale? locale,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: glassTheme(state),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: scroll ? SingleChildScrollView(child: child) : child,
      ),
    ),
  );
}
