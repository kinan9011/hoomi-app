import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shell/widgets/keyboard_shortcuts_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<void> _open(
  WidgetTester tester, {
  Size size = const Size(400, 800),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => KeyboardShortcutsDialog.show(context),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lists all five shortcuts with Ctrl key caps', (tester) async {
    await _open(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(KeyboardShortcutsDialog), findsOneWidget);
    expect(find.text('Keyboard Shortcuts'), findsOneWidget);
    for (final description in const [
      'Create new item, location, or tag',
      'Save current form',
      'Open search',
      'Show keyboard shortcuts',
      'Close overlay or dialog',
    ]) {
      expect(find.text(description), findsOneWidget);
    }
    for (final key in const [
      'Ctrl+N',
      'Ctrl+S',
      'Ctrl+F',
      'Ctrl+K',
      'Ctrl+/',
      'Esc',
    ]) {
      expect(find.text(key), findsOneWidget);
    }
    // Glass list, not the old AlertDialog.
    expect(find.byType(GlassList), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('shows Cmd key caps on macOS', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      await _open(tester);
      expect(find.text('Cmd+N'), findsOneWidget);
      expect(find.text('Cmd+K'), findsOneWidget);
      expect(find.text('Ctrl+N'), findsNothing);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('close button dismisses the sheet', (tester) async {
    await _open(tester);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardShortcutsDialog), findsNothing);
  });

  testWidgets('is a centred dialog from 900 px', (tester) async {
    await _open(tester, size: const Size(1200, 800));
    expect(find.byType(Dialog), findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('Ctrl+N'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(KeyboardShortcutsDialog), findsNothing);
  });
}
