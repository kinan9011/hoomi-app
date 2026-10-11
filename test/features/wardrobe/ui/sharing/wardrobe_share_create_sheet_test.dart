// Widget tests for WardrobeShareCreateSheet (Wave 6): the create payload
// and the trimmed-label submit guard.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/sharing/wardrobe_share_create_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransferRepository extends Mock
    implements WardrobeTransferRepository {}

void main() {
  late _MockTransferRepository repository;

  setUpAll(() {
    registerFallbackValue(
      WardrobeShareCreateRequest(
        itemIds: const [],
        recipientLabel: '',
        policy: WardrobeSharePolicy.strict(),
      ),
    );
  });

  setUp(() {
    repository = _MockTransferRepository();
  });

  Future<String?> pumpAndOpen(WidgetTester tester) async {
    String? result;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    result = await showWardrobeShareCreateSheet(
                      context,
                      itemIds: const ['item-1', 'item-2'],
                    );
                  },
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
    return result;
  }

  testWidgets('submit is disabled until a recipient label is entered', (
    tester,
  ) async {
    await pumpAndOpen(tester);

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Mom');
    await tester.pump();

    final buttonAfter = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(buttonAfter.onPressed, isNotNull);
  });

  testWidgets(
    'submit sends the trimmed label and both item ids, pops with the token',
    (tester) async {
      when(
        () => repository.createShare(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeShare(
          id: 'share-1',
          shareToken: 'tok-1',
          recipientLabel: 'Mom',
          createdAt: '2026-09-28T10:00:00Z',
        ),
      );

      late String? result;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            wardrobeTransferRepositoryProvider.overrideWithValue(repository),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: ElevatedButton(
                    onPressed: () async {
                      result = await showWardrobeShareCreateSheet(
                        context,
                        itemIds: const ['item-1', 'item-2'],
                      );
                    },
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

      await tester.enterText(find.byType(TextField), '  Mom  ');
      await tester.pump();
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();

      final captured =
          verify(
                () => repository.createShare(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeShareCreateRequest;
      expect(captured.recipientLabel, 'Mom');
      expect(captured.itemIds, ['item-1', 'item-2']);
      expect(result, 'tok-1');
    },
  );
}
