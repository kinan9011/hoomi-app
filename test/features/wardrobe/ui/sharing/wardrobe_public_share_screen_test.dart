// Widget tests for WardrobePublicShareScreen (Wave 6): redacted item
// rendering, and the distinct expired/not-found/empty states.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_public_share_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_public_share_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  const token = 'tok-1';

  Future<void> pumpScreen(
    WidgetTester tester, {
    required AsyncValue<WardrobePublicShareView> value,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobePublicShareViewProvider(token).overrideWith((ref) {
            if (value is AsyncData<WardrobePublicShareView>) {
              return Future.value(value.value);
            }
            if (value is AsyncError<WardrobePublicShareView>) {
              return Future<WardrobePublicShareView>.error(value.error);
            }
            return Completer<WardrobePublicShareView>().future;
          }),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobePublicShareScreen(token: token),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders redacted items with the recipient subtitle', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      value: const AsyncData(
        WardrobePublicShareView(
          share: WardrobePublicShare(
            id: 's1',
            recipientLabel: 'Mom',
            policy: WardrobeSharePolicy(),
          ),
          items: [
            WardrobeRedactedItem(
              id: 'item-1',
              name: 'Wool coat',
              createdAt: '2026-09-01',
            ),
          ],
        ),
      ),
    );

    expect(find.text('Shared by Mom'), findsOneWidget);
    expect(find.text('Wool coat'), findsOneWidget);
  });

  testWidgets('empty share shows the empty state', (tester) async {
    await pumpScreen(
      tester,
      value: const AsyncData(
        WardrobePublicShareView(
          share: WardrobePublicShare(
            id: 's1',
            recipientLabel: 'Mom',
            policy: WardrobeSharePolicy(),
          ),
          items: [],
        ),
      ),
    );

    expect(find.text('This share has no items.'), findsOneWidget);
  });

  testWidgets('an expired/revoked share shows the expired state', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      value: AsyncError(
        const WardrobeShareExpiredException(),
        StackTrace.empty,
      ),
    );

    expect(find.text('This link is no longer available'), findsOneWidget);
  });

  testWidgets('an unknown token shows the not-found state', (tester) async {
    await pumpScreen(
      tester,
      value: AsyncError(
        const NotFoundException(message: 'not found'),
        StackTrace.empty,
      ),
    );

    expect(find.text('Link not found'), findsOneWidget);
  });
}
