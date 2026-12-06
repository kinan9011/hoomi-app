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
  _FakeRepo({required this.sumDevices}) : super(Dio());

  final bool sumDevices;
  final created = <MeterReadingCreate>[];

  @override
  Future<MeterOut> fetchMeter(String id, {CancelToken? cancelToken}) async =>
      MeterOut(
        id: id,
        groupId: 'g1',
        name: 'Gas',
        type: MeterType.gas,
        unit: 'm³',
        sumDevices: sumDevices,
      );

  @override
  Future<List<MeterDeviceOut>> fetchDevices(
    String meterId, {
    CancelToken? cancelToken,
  }) async => [
    MeterDeviceOut(id: 'd1', groupId: 'g1', meterId: meterId, name: 'Kitchen'),
    MeterDeviceOut(id: 'd2', groupId: 'g1', meterId: meterId, name: 'Bath'),
    MeterDeviceOut(
      id: 'd3',
      groupId: 'g1',
      meterId: meterId,
      name: 'Retired',
      active: false,
    ),
  ];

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
      deviceId: request.deviceId,
      value: request.value,
      readingType: request.readingType,
      readingAt: request.readingAt,
      source: request.source,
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
        deviceId: 'd2',
        value: 7,
        readingType: ReadingType.cumulative,
        readingAt: DateTime(2026, 3, 1, 8),
        source: ReadingSource.manual,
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

Future<void> _openSheet(WidgetTester tester, _FakeRepo repo) async {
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
}

Future<void> _save(WidgetTester tester) async {
  final save = find.widgetWithText(HButton, 'Save reading');
  await tester.ensureVisible(save);
  await tester.pumpAndSettle();
  await tester.tap(save);
  await tester.pumpAndSettle();
}

void main() {
  test('sumDevices defaults to false and round-trips through JSON', () {
    final out = MeterOut.fromJson({
      'id': 'm1',
      'groupId': 'g1',
      'name': 'Gas',
      'type': 'gas',
      'unit': 'm³',
    });
    expect(out.sumDevices, isFalse);
    expect(
      MeterOut.fromJson({
        'id': 'm1',
        'groupId': 'g1',
        'name': 'Gas',
        'type': 'gas',
        'unit': 'm³',
        'sumDevices': true,
      }).sumDevices,
      isTrue,
    );
    expect(
      const MeterCreate(
        name: 'Gas',
        type: MeterType.gas,
        unit: 'm³',
        sumDevices: true,
      ).toJson()['sumDevices'],
      true,
    );
    // Omitted on update unless set, so an edit never silently flips it.
    expect(const MeterUpdate(name: 'x').toJson()['sumDevices'], isNull);
  });

  testWidgets('sum-of-sub-meters: a sub-meter is required and is sent', (
    tester,
  ) async {
    final repo = _FakeRepo(sumDevices: true);
    await _openSheet(tester, repo);

    expect(find.text('Whole meter'), findsNothing);
    expect(find.text('Retired'), findsNothing); // inactive devices hidden

    await tester.enterText(find.byType(TextField).first, '42');
    await _save(tester);
    expect(repo.created, isEmpty);
    expect(find.text('Choose a sub-meter'), findsOneWidget);

    await tester.ensureVisible(find.text('Kitchen'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kitchen'));
    await tester.pumpAndSettle();
    await _save(tester);
    expect(repo.created.single.deviceId, 'd1');
  });

  testWidgets('normal meter: whole meter is the default and stays optional', (
    tester,
  ) async {
    final repo = _FakeRepo(sumDevices: false);
    await _openSheet(tester, repo);

    expect(find.text('Whole meter'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, '42');
    await _save(tester);
    expect(repo.created.single.deviceId, isNull);
  });

  testWidgets('reading history labels a reading with its sub-meter', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        _FakeRepo(sumDevices: true),
        const UtilitiesReadingHistoryScreen(meterId: 'm1'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Bath'), findsOneWidget);
  });
}
