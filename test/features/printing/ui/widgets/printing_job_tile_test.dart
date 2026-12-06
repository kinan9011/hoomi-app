import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_job_tile.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(PrintJobOut job, {Locale locale = const Locale('en')}) =>
    MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SizedBox(
          width: 320,
          child: PrintingJobTile(job: job, onEdit: () {}, onDelete: () {}),
        ),
      ),
    );

void main() {
  testWidgets('cancelled jobs show a localized badge, not the raw enum', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const PrintJobOut(id: 'j', name: 'Benchy', status: 'cancelled')),
    );
    expect(find.text('Cancelled'), findsOneWidget);
    expect(find.text('cancelled'), findsNothing);
  });

  testWidgets('long names and German dates fit a narrow tile', (tester) async {
    await tester.pumpWidget(
      _wrap(
        PrintJobOut(
          id: 'j',
          name: 'Sehr langer Druckauftragsname für ein Ersatzteil ' * 3,
          weightUsed: 42,
          durationMins: 95,
          printedAt: DateTime(2026, 3, 4),
        ),
        locale: const Locale('de'),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    // Locale-aware date (German month abbreviation), not hardcoded English.
    expect(find.textContaining('März'), findsOneWidget);
  });
}
