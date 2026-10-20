// Widget tests for WardrobeSharesScreen (Wave 6): status rendering and
// owner-only revoke.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_shares_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransferRepository extends Mock
    implements WardrobeTransferRepository {}

void main() {
  late _MockTransferRepository repository;

  setUp(() {
    repository = _MockTransferRepository();
  });

  Future<void> pumpScreen(
    WidgetTester tester, {
    bool canManageSharing = true,
    Locale locale = const Locale('en'),
    double textScale = 1,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
          currentBaseUrlProvider.overrideWithValue('https://hoomi.example'),
          wardrobeCapabilitiesProvider.overrideWithValue(
            WardrobeCapabilities(
              canRead: true,
              canManageItems: true,
              canManageLifecycle: true,
              canManagePlanning: true,
              canManageSharing: canManageSharing,
              canManageAI: false,
            ),
          ),
        ],
        child: MaterialApp(
          locale: locale,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeSharesScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders active/expired/revoked status per row', (tester) async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        const WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
        const WardrobeShare(
          id: 'share-2',
          shareToken: 'tok-2',
          recipientLabel: 'Dad',
          createdAt: '2026-09-28T10:00:00Z',
          revokedAt: '2026-09-28T11:00:00Z',
        ),
        WardrobeShare(
          id: 'share-3',
          shareToken: 'tok-3',
          recipientLabel: 'Sis',
          createdAt: '2026-09-28T10:00:00Z',
          expiresAt: DateTime.now()
              .subtract(const Duration(days: 1))
              .toIso8601String(),
        ),
      ],
    );

    await pumpScreen(tester);

    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Revoked'), findsOneWidget);
    expect(find.text('Expired'), findsOneWidget);
    expect(find.textContaining('Revoked Sep 28, 2026'), findsOneWidget);
  });

  testWidgets('a member sees an owner-only state and nothing is fetched '
      '(WR52: the list carries live tokens and 403s for members)', (
    tester,
  ) async {
    await pumpScreen(tester, canManageSharing: false);

    expect(
      find.text('Only the collection owner can open this.'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.copy_outlined), findsNothing);
    verifyNever(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('each row shows how many items the link contains (WR53)', (
    tester,
  ) async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          itemCount: 3,
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );

    await pumpScreen(tester);

    expect(find.textContaining('3 items'), findsOneWidget);
  });

  testWidgets('owner revokes from the menu after confirming; the row turns '
      'revoked and a snackbar confirms', (tester) async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );
    when(
      () => repository.revokeShare(
        'share-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await pumpScreen(tester);
    await tester.tap(find.byTooltip('More actions for Mom'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revoke'));
    await tester.pumpAndSettle();
    // Confirmation dialog.
    await tester.tap(find.widgetWithText(HButton, 'Revoke'));
    await tester.pumpAndSettle();

    verify(
      () => repository.revokeShare(
        'share-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.text('Link revoked'), findsOneWidget);
    expect(find.text('Revoked'), findsOneWidget);
    // A revoked link can no longer be copied.
    expect(find.byIcon(Icons.copy_outlined), findsNothing);
  });

  testWidgets('a failed revoke keeps the list and shows an error snackbar', (
    tester,
  ) async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );
    when(
      () => repository.revokeShare(
        'share-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const ServerException(message: 'boom'));

    await pumpScreen(tester);
    await tester.tap(find.byTooltip('More actions for Mom'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revoke'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Revoke'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't revoke this link. Try again."), findsOneWidget);
    expect(find.text('Mom'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
  });

  testWidgets('expiry is shown in local time with the created date', (
    tester,
  ) async {
    final expiresUtc = DateTime.utc(2030, 1, 15, 12);
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
          expiresAt: expiresUtc.toIso8601String(),
        ),
        const WardrobeShare(
          id: 'share-2',
          shareToken: 'tok-2',
          recipientLabel: 'Dad',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );

    await pumpScreen(tester);

    final local = expiresUtc.toLocal();
    final expected = DateFormat.yMMMd('en').add_jm().format(local);
    expect(find.textContaining('Expires $expected'), findsOneWidget);
    expect(find.textContaining('Never expires'), findsOneWidget);
    expect(find.textContaining('Created Sep 28, 2026'), findsNWidgets(2));
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone: no overflow, long '
      'labels stay readable', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const [
        WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'A very long recipient label for the grandparents',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      ],
    );

    await pumpScreen(tester, locale: const Locale('ar'), textScale: 2);

    expect(tester.takeException(), isNull);
    final size = tester.getSize(
      find.text('A very long recipient label for the grandparents'),
    );
    expect(size.width, greaterThan(120));
  });

  testWidgets('empty state explains how to create a share', (tester) async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);

    await pumpScreen(tester);

    expect(find.text('No shared links yet.'), findsOneWidget);
    expect(
      find.text('To share, select items in your wardrobe and tap Share.'),
      findsOneWidget,
    );
    expect(find.byType(GlassTopBar), findsOneWidget);
  });
}
