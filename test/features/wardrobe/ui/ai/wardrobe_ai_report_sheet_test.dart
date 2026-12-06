import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/wardrobe/ui/ai/wardrobe_ai_report_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Future<void> _pump(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.buildTheme(
        state: AppearanceState(),
        brightness: Brightness.light,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => showWardrobeAiReportSheet(
                context,
                kind: 'suggestion',
                id: 'sug-1',
                excerpt: 'Wear the blue shirt with everything.',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Records `launch` calls on the default url_launcher channel; [result] is
/// what the "platform" answers.
List<String> _mockLauncher(WidgetTester tester, {bool result = true}) {
  const channel = MethodChannel('plugins.flutter.io/url_launcher');
  final launched = <String>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    if (call.method == 'launch') {
      launched.add((call.arguments as Map)['url'] as String);
      return result;
    }
    return false;
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  return launched;
}

void main() {
  test('mailto: support address, encoded subject/body, excerpt capped', () {
    final uri = buildAiReportMailto(
      kind: 'suggestion',
      id: 'sug-1',
      excerpt: 'x' * 500,
      reason: 'offensive',
      details: 'rude & wrong',
    );
    expect(uri.scheme, 'mailto');
    expect(uri.path, Env.supportEmail);
    expect(uri.query, isNot(contains('+')));
    final q = uri.queryParameters;
    expect(q['subject'], 'Hoomi AI content report');
    final body = q['body']!;
    expect(body, contains('Reason: offensive'));
    expect(body, contains('Content id: sug-1'));
    expect(body, contains('Details:\nrude & wrong'));
    expect(body, contains('${'x' * kAiReportExcerptLength}...'));
    expect(body, isNot(contains('x' * (kAiReportExcerptLength + 1))));
  });

  testWidgets('sheet: reason required, Send mails the report and toasts', (
    tester,
  ) async {
    final launched = _mockLauncher(tester);
    await _pump(tester);
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Report AI content'), findsOneWidget);
    expect(find.text('Offensive or harmful'), findsOneWidget);
    expect(find.text('Inaccurate'), findsOneWidget);
    expect(find.text('Other'), findsOneWidget);

    // No reason picked yet: Send does nothing.
    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();
    expect(launched, isEmpty);
    expect(find.text('Report AI content'), findsOneWidget);

    await tester.tap(find.text('Inaccurate'));
    await tester.enterText(find.byType(TextField), 'Not my size');
    await tester.pump();
    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();

    expect(launched, hasLength(1));
    final uri = Uri.parse(launched.single);
    expect(uri.scheme, 'mailto');
    expect(uri.path, Env.supportEmail);
    final body = uri.queryParameters['body']!;
    expect(body, contains('Reason: inaccurate'));
    expect(body, contains('Wear the blue shirt'));
    expect(body, contains('Not my size'));
    expect(find.text('Report AI content'), findsNothing);
    expect(
      find.text('Report ready. Send it from your mail app.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('no mail app: error toast names the support address', (
    tester,
  ) async {
    _mockLauncher(tester, result: false);
    await _pump(tester);
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Other'));
    await tester.pump();
    await tester.tap(find.text('Send report'));
    await tester.pumpAndSettle();

    expect(
      find.text('No mail app found. Email ${Env.supportEmail} instead.'),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 5));
  });
}
