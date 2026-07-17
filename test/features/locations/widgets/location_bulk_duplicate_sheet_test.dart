import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('submits with count + suffix', (tester) async {
    ItemDuplicateRequest? captured;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: LocationBulkDuplicateSheet(
            count: 4,
            onSubmit: (req) {
              captured = req;
              Navigator.of(
                tester.element(find.byKey(const Key('applyButton'))),
              ).pop();
            },
          ),
        ),
      ),
    );
    await tester.enterText(find.byKey(const Key('suffixField')), ' (dup)');
    await tester.tap(find.byKey(const Key('applyButton')));
    await tester.pumpAndSettle();
    expect(captured?.nameSuffix, ' (dup)');
  });
}
