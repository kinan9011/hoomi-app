import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, {List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: [
      activeAuthTokenProvider.overrideWith((_) => null),
      ...overrides,
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.buildTheme(
        state: const AppearanceState(),
        brightness: Brightness.light,
      ),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('HoomiNetworkImage without onTap ignores taps', (tester) async {
    await tester.pumpWidget(
      _wrap(const HoomiNetworkImage(url: 'https://example.com/x.jpg')),
    );
    expect(find.byType(GestureDetector), findsNothing);
  });

  testWidgets('HoomiNetworkImage with onTap fires callback', (tester) async {
    var tapped = 0;
    await tester.pumpWidget(
      _wrap(
        HoomiNetworkImage(
          url: 'https://example.com/x.jpg',
          onTap: () => tapped++,
        ),
      ),
    );
    await tester.tap(find.byType(HoomiNetworkImage));
    await tester.pump();
    expect(tapped, 1);
  });

  testWidgets('ItemCard thumbnail uses HoomiNetworkImage', (tester) async {
    final item = ItemSummary(
      id: 'item-1',
      assetId: 'A-101',
      name: 'Workshop Lamp',
      quantity: 1,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      thumbnailId: 'thumb-1',
    );

    await tester.pumpWidget(
      _wrap(
        SizedBox(
          width: 600,
          child: ItemCard(
            item: item,
            isSelected: false,
            isSelectionMode: false,
          ),
        ),
        overrides: [
          currentBaseUrlProvider.overrideWithValue('https://example.test'),
        ],
      ),
    );

    final image = tester.widget<HoomiNetworkImage>(
      find.byType(HoomiNetworkImage),
    );
    expect(
      image.url,
      'https://example.test/api/v1/items/item-1/attachments/thumb-1',
    );
    expect(image.width, 60);
    expect(image.height, 60);
    expect(image.thumbWidth, 120);
  });

  testWidgets('HoomiNetworkImage wraps in Hero when heroTag is set', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const HoomiNetworkImage(
          url: 'https://example.com/x.jpg',
          heroTag: 'test-hero',
        ),
      ),
    );
    expect(find.byType(Hero), findsOneWidget);
  });
}
