import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_attachment_adder.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  group('showItemDetailAttachmentSourceSheet', () {
    testWidgets('opens sheet with the requested category title', (
      tester,
    ) async {
      ItemMediaUploadDraft? captured;

      await tester.pumpWidget(
        ProviderScope(
          // The sheet prefetches the server's upload limit (IT15).
          overrides: [
            itemAttachmentMaxBytesProvider.overrideWith(
              (ref) async => kItemAttachmentDefaultMaxBytes,
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: ElevatedButton(
                    onPressed: () => showItemDetailAttachmentSourceSheet(
                      context,
                      category: 'warranty',
                      onDraft: (d) => captured = d,
                    ),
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

      expect(
        find.textContaining(
          lookupAppLocalizations(const Locale('en')).attachmentCategoryWarranty,
        ),
        findsWidgets,
        reason: 'Sheet must display the category display name',
      );

      expect(captured, isNull);
    });
  });
}
