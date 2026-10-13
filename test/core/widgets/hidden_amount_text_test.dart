import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/hidden_amount_text.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, {Locale locale = const Locale('en')}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: locale,
  home: Scaffold(body: Center(child: child)),
);

void main() {
  setUp(HiddenAmountText.resetReveals);
  tearDown(HiddenAmountText.resetReveals);

  testWidgets('shows the amount as-is when not hidden', (tester) async {
    await tester.pumpWidget(
      _wrap(const HiddenAmountText(text: r'$12.50', hidden: false)),
    );
    expect(find.text(r'$12.50'), findsOneWidget);
    expect(find.text(kHiddenAmountMask), findsNothing);
  });

  testWidgets('masks a hidden amount and reveals it on tap', (tester) async {
    await tester.pumpWidget(
      _wrap(const HiddenAmountText(text: r'$12.50', hidden: true)),
    );
    expect(find.text(kHiddenAmountMask), findsOneWidget);
    expect(find.text(r'$12.50'), findsNothing);

    await tester.tap(find.text(kHiddenAmountMask));
    await tester.pump();
    expect(find.text(r'$12.50'), findsOneWidget);
    expect(find.text(kHiddenAmountMask), findsNothing);
  });

  testWidgets('tap target is at least 48x48', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const HiddenAmountText(
          text: '1',
          hidden: true,
          style: TextStyle(fontSize: 10),
        ),
      ),
    );
    final size = tester.getSize(find.byType(InkWell));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
  });

  testWidgets('screen readers hear "Amount hidden" and can reveal', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _wrap(const HiddenAmountText(text: r'$12.50', hidden: true)),
    );
    final node = find.bySemanticsLabel('Amount hidden');
    expect(node, findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'12')), findsNothing);
    expect(
      tester.getSemantics(node),
      matchesSemantics(
        label: 'Amount hidden',
        isButton: true,
        hasTapAction: true,
        onTapHint: 'show amount',
      ),
    );

    tester.semantics.tap(find.semantics.byLabel('Amount hidden'));
    await tester.pump();
    expect(find.text(r'$12.50'), findsOneWidget);
    expect(find.bySemanticsLabel('Amount hidden'), findsNothing);
    handle.dispose();
  });

  testWidgets('label is translated (ar)', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _wrap(
        const HiddenAmountText(text: '5', hidden: true),
        locale: const Locale('ar'),
      ),
    );
    expect(find.bySemanticsLabel('المبلغ مخفي'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('a keyed reveal lasts for the session', (tester) async {
    await tester.pumpWidget(
      _wrap(const HiddenAmountText(text: '7', hidden: true, revealKey: 'k1')),
    );
    await tester.tap(find.text(kHiddenAmountMask));
    await tester.pump();
    expect(HiddenAmountText.isRevealed('k1'), isTrue);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      _wrap(const HiddenAmountText(text: '7', hidden: true, revealKey: 'k1')),
    );
    expect(find.text('7'), findsOneWidget);

    // Other rows stay masked.
    await tester.pumpWidget(
      _wrap(const HiddenAmountText(text: '8', hidden: true, revealKey: 'k2')),
    );
    expect(find.text(kHiddenAmountMask), findsOneWidget);
  });

  testWidgets('semanticsAmount masks only while hidden', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(
      HiddenAmountText.semanticsAmount(ctx, amount: '9', hidden: true),
      'Amount hidden',
    );
    expect(
      HiddenAmountText.semanticsAmount(ctx, amount: '9', hidden: false),
      '9',
    );
  });
}
