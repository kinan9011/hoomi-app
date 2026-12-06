import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/l10n/app_localizations.dart';

/// Wraps [child] in a localized MaterialApp at the given size / locale /
/// text scale.
Widget localizedApp({
  required Widget child,
  Locale locale = const Locale('en'),
  double textScale = 1.0,
  ThemeMode themeMode = ThemeMode.light,
}) {
  return MaterialApp(
    locale: locale,
    themeMode: themeMode,
    theme: ThemeData.light(),
    darkTheme: ThemeData.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, inner) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: inner!,
    ),
    home: child,
  );
}

/// Sets the window to [size] logical px: the render surface *and* the view
/// (so `MediaQuery.sizeOf` and breakpoints follow).
Future<void> setSurface(WidgetTester tester, Size size) async {
  await tester.binding.setSurfaceSize(size);
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(() => tester.binding.setSurfaceSize(null));
  addTearDown(tester.view.reset);
}

/// Fails if any multi-character text was laid out narrower than a few
/// glyphs — the "one letter per line" collapse caused by squeezed Row
/// children.
void expectNoCollapsedText(WidgetTester tester) {
  final paragraphs = tester.allRenderObjects.whereType<RenderParagraph>();
  for (final p in paragraphs) {
    final text = p.text.toPlainText().trim();
    if (text.length < 4 || !p.hasSize) continue;
    // Text that fits on one line is fine however narrow it is.
    final natural = p.getMaxIntrinsicWidth(double.infinity);
    if (p.size.width >= natural - 0.5) continue;
    // Wrapped text must still have room for a few words.
    expect(
      p.size.width,
      greaterThanOrEqualTo(60),
      reason: '"$text" wrapped inside only ${p.size.width}px',
    );
  }
}
