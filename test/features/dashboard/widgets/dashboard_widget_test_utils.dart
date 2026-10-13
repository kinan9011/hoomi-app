import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Pumps [child] inside a scrollable card-width body with the real Hoomi
/// theme, localizations, a [GoRouter] (so `context.push` works) and the
/// given [width], [locale], [textScale] and [brightness].
///
/// Returns the list of locations pushed/navigated to, for tap assertions.
Future<List<String>> pumpDashboardWidget(
  WidgetTester tester,
  Widget child, {
  List<Override> overrides = const [],
  double width = 390,
  double height = 900,
  Locale locale = const Locale('en'),
  double textScale = 1,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final visited = <String>[];
  final router = GoRouter(
    initialLocation: '/root',
    routes: [
      GoRoute(
        path: '/root',
        builder: (context, state) => Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
      GoRoute(
        path: '/:rest(.*)',
        builder: (context, state) {
          visited.add(state.uri.toString());
          return Text('ROUTE ${state.uri}');
        },
      ),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: brightness,
        ),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.pump();
  return visited;
}

/// Fails when any laid-out text collapsed into a column one or two glyphs
/// wide (the "one letter per line" bug), or when a layout overflow was
/// reported.
void expectNoCollapsedText(WidgetTester tester, {String? reason}) {
  expect(tester.takeException(), isNull, reason: reason);
  for (final paragraph
      in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (!paragraph.hasSize) continue;
    final text = paragraph.text.toPlainText().trim();
    if (text.runes.length < 4) continue;
    final fontSize = paragraph.textScaler.scale(
      paragraph.text.style?.fontSize ?? 14,
    );
    final collapsed =
        paragraph.size.width < fontSize * 1.6 &&
        paragraph.size.height > fontSize * 3;
    expect(
      collapsed,
      isFalse,
      reason:
          '"$text" collapsed to ${paragraph.size} '
          '(${reason ?? ''})',
    );
  }
}
