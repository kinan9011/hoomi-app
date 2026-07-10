import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_attachment_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_photo_gallery.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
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
          home: const Scaffold(
            body: ItemPhotoGallery(itemId: 'item-1', photos: []),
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
    expect(find.text('photo.jpg'), findsOneWidget);
    expect(find.text('Primary Photo'), findsOneWidget);
    expect(find.byIcon(Icons.add_a_photo_outlined), findsOneWidget);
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
