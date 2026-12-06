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
    Locale locale = const Locale('en'),
    double textScale = 1,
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

    expect(find.text('Shared with Mom'), findsOneWidget);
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

  const richView = WardrobePublicShareView(
    share: WardrobePublicShare(
      id: 's1',
      recipientLabel: 'Mom',
      policy: WardrobeSharePolicy(),
      expiresAt: '2030-01-15T12:00:00Z',
    ),
    items: [
      WardrobeRedactedItem(
        id: 'item-1',
        name: 'Wool coat with a rather long descriptive name',
        description: 'Warm and cozy',
        category: 'outerwear',
        primaryColor: 'navy_blue',
        secondaryColors: ['black'],
        materials: ['wool'],
        sizeLabel: 'M',
        sizeSystem: 'eu',
        seasons: ['winter'],
        createdAt: '2026-09-01',
      ),
      WardrobeRedactedItem(
        id: 'item-2',
        name: 'Scarf',
        category: 'other',
        categoryOther: 'Handmade scarf',
      ),
    ],
  );

  testWidgets('header shows the expiry date; detail sheet shows readable '
      'labelled attributes and a formatted date added', (tester) async {
    await pumpScreen(tester, value: const AsyncData(richView));

    expect(find.textContaining('Available until Jan'), findsOneWidget);
    // category_other wins over the raw "other" category.
    expect(find.text('Handmade scarf'), findsOneWidget);
    expect(find.text('Outerwear'), findsOneWidget);

    await tester.tap(
      find.text('Wool coat with a rather long descriptive name'),
    );
    await tester.pumpAndSettle();

    expect(find.text('Colors'), findsOneWidget);
    expect(find.text('Navy blue, Black'), findsOneWidget);
    expect(find.text('M (EU)'), findsOneWidget);
    expect(find.text('Seasons'), findsOneWidget);
    expect(find.text('Added Sep 1, 2026'), findsOneWidget);
    // Raw wire values never leak.
    expect(find.text('navy_blue'), findsNothing);
    expect(find.text('2026-09-01'), findsNothing);
  });

  testWidgets('Arabic RTL at 2x text on a 320 px phone: grid and detail sheet '
      'lay out without overflow', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpScreen(
      tester,
      value: const AsyncData(richView),
      locale: const Locale('ar'),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.text('خزانة ملابس مشتركة'), findsOneWidget);

    await tester.tap(find.text('Scarf'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  test('photo URLs are joined to the server base without double slashes', () {
    expect(
      wardrobePublicPhotoUrl(
        'https://hoomi.example/',
        '/api/v1/wardrobe/shares/t/items/i/photos/p',
      ),
      'https://hoomi.example/api/v1/wardrobe/shares/t/items/i/photos/p',
    );
    expect(
      wardrobePublicPhotoUrl('https://hoomi.example', 'https://cdn.example/x'),
      'https://cdn.example/x',
    );
  });
}
