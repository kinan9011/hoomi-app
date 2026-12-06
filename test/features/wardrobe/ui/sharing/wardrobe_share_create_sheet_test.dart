// Widget tests for WardrobeShareCreateSheet (Wave 6): the create payload,
// the trimmed-label submit guard, end-of-day expiry, the "link ready" step
// and narrow/RTL/large-text layout.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_share_create_sheet.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_share_link.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransferRepository extends Mock
    implements WardrobeTransferRepository {}

void main() {
  late _MockTransferRepository repository;

  setUpAll(() {
    registerFallbackValue(
      WardrobeShareCreateRequest(
        itemIds: const [],
        recipientLabel: '',
        policy: WardrobeSharePolicy.strict(),
      ),
    );
  });

  setUp(() {
    repository = _MockTransferRepository();
  });

  /// Opens the sheet; the returned record's `result()` reads the popped
  /// value once the sheet closes.
  Future<String? Function()> pumpAndOpen(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    double textScale = 1,
  }) async {
    String? result;
    // Tall enough for the sheet's buttons (unless a test set its own size).
    if (tester.view.physicalSize.width >= 2000) {
      tester.view.physicalSize = const Size(800, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
          currentBaseUrlProvider.overrideWithValue('https://hoomi.example/'),
        ],
        child: MaterialApp(
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    result = await showWardrobeShareCreateSheet(
                      context,
                      itemIds: const ['item-1', 'item-2'],
                    );
                  },
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return () => result;
  }

  void stubCreate() {
    when(
      () =>
          repository.createShare(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeShare(
        id: 'share-1',
        shareToken: 'tok-1',
        recipientLabel: 'Mom',
        createdAt: '2026-09-28T10:00:00Z',
      ),
    );
  }

  testWidgets('submit is disabled until a recipient label is entered', (
    tester,
  ) async {
    await pumpAndOpen(tester);

    final button = tester.widget<HButton>(find.byType(HButton));
    expect(button.onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Mom');
    await tester.pump();

    final buttonAfter = tester.widget<HButton>(find.byType(HButton));
    expect(buttonAfter.onPressed, isNotNull);
  });

  testWidgets('submit sends the trimmed label, both item ids and a strict '
      'policy, shows the link, and pops with the token on Done', (
    tester,
  ) async {
    stubCreate();
    final result = await pumpAndOpen(tester);

    await tester.enterText(find.byType(TextField), '  Mom  ');
    await tester.pump();
    await tester.tap(find.byType(HButton));
    await tester.pumpAndSettle();

    final captured =
        verify(
              () => repository.createShare(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeShareCreateRequest;
    expect(captured.recipientLabel, 'Mom');
    expect(captured.itemIds, ['item-1', 'item-2']);
    expect(captured.expiresAt, isNull);
    expect(captured.policy.redactPurchase, isTrue);
    expect(captured.policy.redactExactTimestamps, isTrue);

    // Link-ready step: the web link for this server, with copy/share.
    expect(find.text('Link ready'), findsOneWidget);
    expect(
      find.text('https://hoomi.example/wardrobe/share/tok-1'),
      findsOneWidget,
    );
    expect(find.text('Copy link'), findsOneWidget);
    expect(find.text('Share link'), findsOneWidget);
    expect(result(), isNull, reason: 'still open until Done');

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(result(), 'tok-1');
  });

  testWidgets('dismissing the "link ready" step without Done still returns '
      'the token, so the caller leaves selection mode', (tester) async {
    stubCreate();
    final result = await pumpAndOpen(tester);

    await tester.enterText(find.byType(TextField), 'Mom');
    await tester.pump();
    await tester.tap(find.byType(HButton));
    await tester.pumpAndSettle();
    expect(find.text('Link ready'), findsOneWidget);

    // Tap the scrim (same path as a swipe-down dismiss: pop with null).
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('Link ready'), findsNothing);
    expect(result(), 'tok-1');
  });

  testWidgets('the description is hidden unless "Show description" is on '
      '(WR54 redact_internal_notes)', (tester) async {
    stubCreate();
    await pumpAndOpen(tester);

    await tester.enterText(find.byType(TextField), 'Mom');
    await tester.pump();
    await tester.tap(find.text('Show description'));
    await tester.pump();
    await tester.tap(find.byType(HButton));
    await tester.pumpAndSettle();

    final captured =
        verify(
              () => repository.createShare(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeShareCreateRequest;
    expect(captured.policy.redactInternalNotes, isFalse);
    expect(captured.policy.redactPurchase, isTrue);
  });

  testWidgets('a failed create keeps the form open with an error snackbar', (
    tester,
  ) async {
    when(
      () =>
          repository.createShare(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));
    await pumpAndOpen(tester);

    await tester.enterText(find.byType(TextField), 'Mom');
    await tester.pump();
    await tester.tap(find.byType(HButton));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't create the link. Try again."), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  test('expiry is the last second of the picked local day', () {
    final expiry = wardrobeShareExpiryEndOfDay(DateTime(2026, 12, 31));
    expect(expiry, DateTime(2026, 12, 31, 23, 59, 59));
    expect(expiry.isUtc, isFalse);
  });

  test('share link joins base URL and token without a double slash', () {
    expect(
      wardrobeShareLink('https://hoomi.example/', 'tok'),
      'https://hoomi.example/wardrobe/share/tok',
    );
    expect(
      wardrobeShareLink('https://hoomi.example', 'tok'),
      'https://hoomi.example/wardrobe/share/tok',
    );
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone lays out without '
      'overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpAndOpen(tester, locale: const Locale('ar'), textScale: 2);

    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsOneWidget);
  });
}
