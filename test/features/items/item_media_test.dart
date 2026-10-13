import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/hoomi_network_image.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_attachment_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_photo_gallery.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import '../../helpers/fake_network_image_http.dart';

void main() {
  // flutter_test's TestWidgetsFlutterBinding already fails every HTTP
  // request fast (with a 400), but flutter_cache_manager still looks up its
  // on-disk cache directory via path_provider *before* that — and that
  // plugin's default MethodChannel implementation has no native side under
  // flutter_test, hanging forever. Only the path_provider fake is needed
  // here; see fake_network_image_http.dart for the full rationale.
  setUpAll(() => PathProviderPlatform.instance = FakePathProviderPlatform());

  final photo = ItemAttachment(
    id: 'photo-1',
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    type: 'photo',
    primary: true,
    path: 'photo.jpg',
    title: 'photo.jpg',
    mimeType: 'image/jpeg',
  );
  final attachment = ItemAttachment(
    id: 'att-1',
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    type: 'attachment',
    primary: false,
    path: 'manual.pdf',
    title: 'manual.pdf',
    mimeType: 'application/pdf',
  );

  testWidgets('photo gallery renders placeholder and primary photo states', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentBaseUrlProvider.overrideWithValue('https://example.test'),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // The add button is only offered to writers (non-null callback).
          home: Scaffold(
            body: ItemPhotoGallery(
              itemId: 'item-1',
              photos: const [],
              onAddPhoto: () {},
            ),
          ),
        ),
      ),
    );
    expect(find.text('No item photos yet'), findsOneWidget);
    expect(find.text('Add Item Photo'), findsOneWidget);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentBaseUrlProvider.overrideWithValue('https://example.test'),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ItemPhotoGallery(
              itemId: 'item-1',
              photos: [photo],
              onAddPhoto: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    // The title caption + "Primary Photo" chip overlay are commented out in
    // the widget (not currently rendered for any photo), and the add-photo
    // affordance only appears in the empty state above — so once a photo
    // exists, the gallery shows just the PageView'd image itself.
    expect(find.text('No item photos yet'), findsNothing);
    expect(find.byType(PageView), findsOneWidget);
    expect(find.byType(HoomiNetworkImage), findsOneWidget);
  });

  testWidgets('attachment sheet lists only non-photo attachments', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ItemAttachmentSheet(attachments: [attachment])),
      ),
    );

    expect(find.text('Attachments'), findsOneWidget);
    expect(find.text('manual.pdf'), findsOneWidget);
    expect(find.byTooltip('Preview Attachment'), findsOneWidget);
    expect(find.byTooltip('Download Attachment'), findsOneWidget);
    expect(find.byTooltip('Delete Attachment'), findsOneWidget);
  });

  // Note: ItemFormMediaPreview was deleted in Plan 14-04.
  // Attachment section is now tested via item_form_screen_test.dart.
}
