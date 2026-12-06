import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_label_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders title, breadcrumb, download + print buttons', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (ctx) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => LocationLabelDialog.show(
                  ctx,
                  location: LocationSummary(
                    id: 'loc-1',
                    name: 'Bedroom',
                    createdAt: DateTime(2026),
                    updatedAt: DateTime(2026),
                  ),
                  breadcrumb: 'Home / Bedroom',
                  itemCount: 7,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Bedroom'), findsOneWidget);
    expect(find.text('Home / Bedroom'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
    expect(find.text('Print'), findsOneWidget);
  });
}
