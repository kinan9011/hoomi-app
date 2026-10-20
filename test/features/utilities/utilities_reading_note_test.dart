import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_reading_history_screen.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_reading_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeRepo extends UtilitiesRepository {
  _FakeRepo() : super(Dio());

  final created = <MeterReadingCreate>[];

  @override
  Future<MeterReadingOut> createReading(
    String meterId,
    MeterReadingCreate request, {
    CancelToken? cancelToken,
  }) async {
    created.add(request);
    return MeterReadingOut(
      id: 'r1',
      groupId: 'g1',
      meterId: meterId,
      value: request.value,
      readingType: request.readingType,
      readingAt: request.readingAt,
      source: request.source,
      note: request.note,
    );
  }

  @override
  Future<ReadingsPage> fetchReadings(
    String meterId, {
    int page = 1,
    int limit = 25,
    CancelToken? cancelToken,
  }) async => ReadingsPage(
    page: 1,
    pageSize: limit,
    total: 1,
    items: [
      MeterReadingOut(
        id: 'r1',
        groupId: 'g1',
        meterId: meterId,
        value: 42,
        readingType: ReadingType.cumulative,
        readingAt: DateTime(2026, 3, 1, 8),
        source: ReadingSource.manual,
        note: 'New meter fitted',
      ),
    ],
  );
}

Widget _app(_FakeRepo repo, Widget home) => ProviderScope(
  overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
  child: MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

void main() {
  testWidgets('the reading form sends the trimmed note', (tester) async {
    final repo = _FakeRepo();
    await tester.pumpWidget(
      _app(
        repo,
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const UtilitiesReadingFormSheet(meterId: 'm1'),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    await tester.enterText(fields.first, '42');
    await tester.enterText(fields.last, '  New meter fitted ');
    final save = find.widgetWithText(HButton, 'Save reading');
    await tester.ensureVisible(save);
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();

    expect(repo.created.single.note, 'New meter fitted');
    expect(repo.created.single.toJson()['note'], 'New meter fitted');
  });

  testWidgets('reading history shows the note', (tester) async {
    await tester.pumpWidget(
      _app(_FakeRepo(), const UtilitiesReadingHistoryScreen(meterId: 'm1')),
    );
    await tester.pumpAndSettle();

    expect(find.text('New meter fitted'), findsOneWidget);
  });
}
