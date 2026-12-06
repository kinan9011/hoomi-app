// Private photos are owner-only (WR21): a member never requests one (the
// attachment route 403s) and sees a lock instead.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_photo_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

const _private = WardrobePhoto(
  id: 'p-1',
  attachmentId: 'a-1',
  photoType: 'front',
  private: true,
);

void main() {
  testWidgets('a member sees a lock instead of loading a private photo', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: SingleChildScrollView(
              child: WardrobePhotoSection(
                itemId: 'item-1',
                photos: [_private],
                canManage: false,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(HoomiNetworkImage), findsNothing);
    // Placeholder + the "private" badge.
    expect(find.byIcon(Icons.lock_outline), findsNWidgets(2));
  });
}
