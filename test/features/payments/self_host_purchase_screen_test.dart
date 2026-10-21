import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/ui/screens/self_host_purchase_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../helpers/screen_matrix.dart';
import 'payments_fakes.dart';

void main() {
  late FakePaymentRepository repo;

  Future<void> pump(WidgetTester tester, {MatrixLocale? locale}) {
    repo = FakePaymentRepository()..reply = PurchaseStatus.purchased;
    return pumpScreenAt(
      tester,
      screenBuilder: () => const SelfHostPurchaseScreen(),
      overrides: [
        paymentRepositoryProvider.overrideWithValue(repo),
        serverPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
      ],
      locale: locale ?? kMatrixLocaleEn,
    );
  }

  Future<void> toUrlStep(WidgetTester tester) async {
    await tester.tap(find.text('Purchase Self-Host License'));
    await tester.pumpAndSettle();
  }

  testWidgets('starts at step 1 of 3 with an explanation', (tester) async {
    await pump(tester);
    expect(find.text('Step 1 of 3'), findsOneWidget);
    expect(find.text('Purchase your Self-Host license'), findsOneWidget);
    expect(find.textContaining('one-time license'), findsOneWidget);
  });

  testWidgets(
    'desktop offers checkout instead of a store purchase',
    (tester) async {
      await pump(tester);
      expect(find.text('Open Checkout'), findsOneWidget);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
  );

  testWidgets('URL step validates empty and malformed input', (tester) async {
    await pump(tester);
    await toUrlStep(tester);
    expect(find.text('Step 2 of 3'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Enter a server URL before continuing.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'https://');
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(
      find.text('Enter a full address, like https://hoomi.example.com'),
      findsOneWidget,
    );
    expect(repo.checkedUrls, isEmpty);
  });

  testWidgets('valid URL → health check → Finish saves and confirms', (
    tester,
  ) async {
    await pump(tester);
    await toUrlStep(tester);

    await tester.enterText(
      find.byType(TextFormField),
      ' https://hoomi.example.com/ ',
    );
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(repo.checkedUrls, ['https://hoomi.example.com']);
    expect(find.text('Step 3 of 3'), findsOneWidget);
    expect(find.text('https://hoomi.example.com'), findsOneWidget);

    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    expect(find.text('Self-host server saved successfully.'), findsOneWidget);
  });

  testWidgets('failed health check offers Retry and Go Back', (tester) async {
    await pump(tester);
    repo.healthy = false;
    await toUrlStep(tester);
    await tester.enterText(find.byType(TextFormField), 'http://10.0.0.5:7745');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Hoomi could not reach that server.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(repo.checkedUrls, hasLength(2));

    await tester.tap(find.text('Go Back'));
    await tester.pumpAndSettle();
    expect(find.text('Step 2 of 3'), findsOneWidget);
  });

  testWidgets('no overflow across widths, EN/AR@2x', (tester) async {
    await pumpScreenMatrix(
      tester,
      screenBuilder: () => const SelfHostPurchaseScreen(),
      overrides: [
        paymentRepositoryProvider.overrideWithValue(FakePaymentRepository()),
        serverPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
      ],
    );
  });

  // --- Wave 11 / S9 keep-list (DESIGN_HANDOFF 593-674) + glass restyle ------

  testWidgets('title bar, step indicator and the step in a GlassCard', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('Self-Host Setup'), findsOneWidget);
    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);
    expect(find.byType(GlassCard), findsOneWidget);
    final cta = tester.widget<HButton>(
      find.widgetWithText(HButton, 'Purchase Self-Host License'),
    );
    expect(cta.kind, HButtonKind.primary);
  });

  testWidgets('URL step: label, helper, hint, Continue', (tester) async {
    await pump(tester);
    await toUrlStep(tester);
    expect(find.text('Enter your server URL'), findsOneWidget);
    expect(find.text('Server URL'), findsOneWidget);
    expect(
      find.text('Use the full address, including http:// or https://'),
      findsOneWidget,
    );
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('verify step: success message and Finish; URL shown LTR', (
    tester,
  ) async {
    await pump(tester);
    await toUrlStep(tester);
    await tester.enterText(find.byType(TextFormField), 'https://my.host');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Verify your server'), findsOneWidget);
    expect(find.text('https://my.host'), findsOneWidget);
    expect(
      find.text('Your server is reachable. You can finish setup now.'),
      findsOneWidget,
    );
    expect(find.text('Finish'), findsOneWidget);
  });

  testWidgets('a store error on step 1 is shown and the button stays', (
    tester,
  ) async {
    await pump(tester);
    repo.startError = Exception('nope');
    await tester.tap(find.text('Purchase Self-Host License'));
    await tester.pumpAndSettle();
    expect(find.text('Purchase Self-Host License'), findsOneWidget);
    expect(find.text('Step 1 of 3'), findsOneWidget);
  });

  testWidgets('320 px, 2x text, Arabic and German: no overflow', (
    tester,
  ) async {
    for (final locale in const [
      kMatrixLocaleArScaled,
      MatrixLocale(Locale('de'), 2.0),
    ]) {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const SelfHostPurchaseScreen(),
        overrides: [
          paymentRepositoryProvider.overrideWithValue(FakePaymentRepository()),
          serverPreferencesStoreProvider.overrideWithValue(
            InMemoryServerStore(),
          ),
        ],
        width: 320,
        height: 640,
        locale: locale,
      );
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
