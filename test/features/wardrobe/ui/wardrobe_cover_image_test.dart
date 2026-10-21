// WardrobeCoverImage: the item/look cover photo on the Wardrobe home tiles,
// today's outfit, the Outfits rows and the look pieces, with the swatch as
// the fallback when there is no photo.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_item_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child) {
  return ProviderScope(
    overrides: [
      activeAuthTokenProvider.overrideWith((_) => null),
      currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.buildTheme(
        state: AppearanceState(),
        brightness: Brightness.light,
      ),
      home: Scaffold(body: SizedBox(width: 200, child: child)),
    ),
  );
}

void main() {
  const fallback = WardrobeSwatch(color: 'red', height: 84);

  testWidgets('no cover shows the swatch', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const WardrobeCoverImage(
          coverUrl: null,
          height: 84,
          fallback: fallback,
        ),
      ),
    );
    expect(find.byType(WardrobeSwatch), findsOneWidget);
    expect(find.byType(HoomiNetworkImage), findsNothing);
  });

  testWidgets('a relative cover_url loads from the server base URL', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const WardrobeCoverImage(
          coverUrl: '/api/v1/items/item-1/attachments/att-1',
          height: 84,
          fallback: fallback,
        ),
      ),
    );
    final image = tester.widget<HoomiNetworkImage>(
      find.byType(HoomiNetworkImage),
    );
    expect(
      image.url,
      'https://hoomi.test/api/v1/items/item-1/attachments/att-1',
    );
    expect(image.errorWidget, same(fallback));
  });

  testWidgets('item cards pass the cover through to the thumb', (tester) async {
    await tester.pumpWidget(
      _wrap(
        WardrobeItemCard(
          data: const WardrobeItemCardData(
            id: 'item-1',
            name: 'Blazer',
            coverUrl: '/api/v1/items/item-1/attachments/att-1',
          ),
          onTap: () {},
        ),
      ),
    );
    expect(find.byType(HoomiNetworkImage), findsOneWidget);
  });
}
