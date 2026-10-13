import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/duplicate_item_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repo;

  setUpAll(() {
    registerFallbackValue(const ItemDuplicateRequest());
    registerFallbackValue(CancelToken());
  });

  setUp(() => repo = _MockItemsRepository());

  Future<void> openDialog(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemDetailControllerProvider('item-1').overrideWith(
            (ref) => ItemDetailController(
              itemId: 'item-1',
              repository: repo,
              cancelToken: CancelToken(),
            ),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) =>
                      DuplicateItemDialog(itemId: 'item-1', onSuccess: (_) {}),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  CheckboxListTile tile(WidgetTester tester, String key) =>
      tester.widget<CheckboxListTile>(find.byKey(Key(key)));

  testWidgets('all 3 copy options default to checked', (tester) async {
    await openDialog(tester);
    expect(tile(tester, 'copyMaintenance').value, isTrue);
    expect(tile(tester, 'copyAttachments').value, isTrue);
    expect(tile(tester, 'copyCustomFields').value, isTrue);
  });

  testWidgets('cancel closes without calling the API', (tester) async {
    await openDialog(tester);
    await tester.tap(find.byKey(const Key('cancelButton')));
    await tester.pumpAndSettle();
    expect(find.byType(DuplicateItemDialog), findsNothing);
    verifyNever(
      () => repo.duplicateItem(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('buttons and options are disabled while submitting', (
    tester,
  ) async {
    final pending = Completer<ItemDetail>();
    when(
      () => repo.duplicateItem(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => pending.future);
    await openDialog(tester);
    await tester.tap(find.byKey(const Key('confirmButton')));
    await tester.pump();
    final confirm = tester.widget<FilledButton>(
      find.byKey(const Key('confirmButton')),
    );
    expect(confirm.onPressed, isNull);
    expect(tile(tester, 'copyMaintenance').onChanged, isNull);
    pending.completeError(Exception('cancelled by test'));
    await tester.pumpAndSettle();
  });

  testWidgets('confirm sends the selected options', (tester) async {
    ItemDuplicateRequest? sent;
    when(
      () => repo.duplicateItem(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      sent = inv.positionalArguments[1] as ItemDuplicateRequest;
      return ItemDetail(
        id: 'item-2',
        assetId: '',
        name: 'Copy',
        quantity: 1,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      );
    });
    await openDialog(tester);
    await tester.tap(find.byKey(const Key('copyMaintenance')));
    await tester.tap(find.byKey(const Key('confirmButton')));
    await tester.pumpAndSettle();
    expect(sent?.copyMaintenance, isFalse);
    expect(sent?.copyAttachments, isTrue);
    expect(sent?.copyCustomFields, isTrue);
    // Localized prefix instead of the server's English "Copy of ".
    expect(sent?.copyPrefix, 'Copy of ');
    expect(sent?.toJson().containsKey('nameSuffix'), isFalse);
    expect(find.byType(DuplicateItemDialog), findsNothing);
  });
}
