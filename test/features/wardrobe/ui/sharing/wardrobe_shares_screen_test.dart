// Widget tests for WardrobeSharesScreen (Wave 6): status rendering and
// owner-only revoke.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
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

    expect(find.textContaining('Active'), findsOneWidget);
    expect(find.textContaining('Revoked'), findsOneWidget);
    expect(find.textContaining('Expired'), findsOneWidget);
  });

  testWidgets('revoke icon is hidden for a member (canManageSharing:false)', (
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

    await pumpScreen(tester, canManageSharing: false);

    expect(find.byIcon(Icons.link_off_outlined), findsNothing);
    expect(find.byIcon(Icons.copy_outlined), findsOneWidget);
  });

  testWidgets('revoke icon is shown for an owner and calls revokeShare', (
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
    ).thenAnswer((_) async {});

    await pumpScreen(tester);
    await tester.tap(find.byIcon(Icons.link_off_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revoke').last);
    await tester.pumpAndSettle();

    verify(
      () => repository.revokeShare(
        'share-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.textContaining('Revoked'), findsOneWidget);
  });

  testWidgets('empty state shows when there are no shares', (tester) async {
    when(
      () => repository.listShares(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);

    await pumpScreen(tester);

    expect(find.text('No shared links yet.'), findsOneWidget);
  });
}
