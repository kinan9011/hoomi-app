import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_sections.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _LeakyRepository extends ItemsRepository {
  _LeakyRepository() : super(Dio());

  @override
  Future<ItemsPage> fetchItems(ItemsQuery query, {CancelToken? cancelToken}) async {
    return ItemsPage(
      items: [
        ItemSummary(
          id: 'parent-id',
          assetId: 'P',
          name: 'Parent',
          quantity: 1,
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
        ItemSummary(
          id: 'child-1',
          assetId: 'C1',
          name: 'Child One',
          quantity: 1,
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
        ItemSummary(
          id: 'child-2',
          assetId: 'C2',
          name: 'Child Two',
          quantity: 1,
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      ],
      page: 1,
      pageSize: 25,
      total: 3,
    );
  }
}

class _StubItemDetailController extends ItemDetailController {
  _StubItemDetailController(String itemId)
    : super(
        itemId: itemId,
        repository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      );

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

/// Minimal ItemDetail factory for tests.
ItemDetail _makeItem({
  DateTime? soldTime,
  String? soldTo,
  num? soldPrice,
  String? soldNotes,
  List<ItemAttachment> attachments = const [],
}) {
  return ItemDetail(
    id: 'test-id',
    assetId: 'A001',
    name: 'Test Item',
    quantity: 1,
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
    soldTime: soldTime,
    soldTo: soldTo,
    soldPrice: soldPrice,
    soldNotes: soldNotes,
    attachments: attachments,
  );
}

/// Minimal ItemAttachment factory.
ItemAttachment _makeAttachment({required String type, String id = 'att-1'}) {
  return ItemAttachment(
    id: id,
    createdAt: DateTime(2024),
    updatedAt: DateTime(2024),
    type: type,
    path: '/path/$id',
    title: '$type attachment',
  );
}

// ---------------------------------------------------------------------------
// Attachment grouping logic — pure function (in-test implementation)
// This mirrors the grouping logic that ItemDetailSections will use in Plan 03.
// Tests here verify the algorithm before the widget is wired.
// ---------------------------------------------------------------------------

Map<String, List<ItemAttachment>> groupAttachments(
  List<ItemAttachment> attachments,
) {
  final result = <String, List<ItemAttachment>>{};
  for (final att in attachments) {
    (result[att.type] ??= []).add(att);
  }
  return result;
}

// ---------------------------------------------------------------------------
// Widget wrapper
// ---------------------------------------------------------------------------

Widget _wrap(Widget child) {
  return ProviderScope(
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  group('attachment grouping logic', () {
    test('photo type appears in "photo" group', () {
      final attachments = [_makeAttachment(type: 'photo', id: 'p1')];
      final groups = groupAttachments(attachments);
      expect(groups['photo'], isNotNull);
      expect(groups['photo']!.length, 1);
      expect(groups['photo']!.first.id, 'p1');
    });

    test('warranty type appears in "warranty" group', () {
      final attachments = [_makeAttachment(type: 'warranty', id: 'w1')];
      final groups = groupAttachments(attachments);
      expect(groups['warranty'], isNotNull);
      expect(groups['warranty']!.length, 1);
    });

    test('empty attachment list produces empty map', () {
      final groups = groupAttachments([]);
      expect(groups, isEmpty);
    });

    test('mixed types produce correct group counts', () {
      final attachments = [
        _makeAttachment(type: 'photo', id: 'p1'),
        _makeAttachment(type: 'photo', id: 'p2'),
        _makeAttachment(type: 'warranty', id: 'w1'),
        _makeAttachment(type: 'receipt', id: 'r1'),
      ];
      final groups = groupAttachments(attachments);
      expect(groups['photo']!.length, 2);
      expect(groups['warranty']!.length, 1);
      expect(groups['receipt']!.length, 1);
    });

    test('a type not present in attachments has no entry in map', () {
      final attachments = [_makeAttachment(type: 'photo', id: 'p1')];
      final groups = groupAttachments(attachments);
      expect(
        groups.containsKey('warranty'),
        isFalse,
        reason: 'Empty sections must not appear in grouped map',
      );
    });
  });

  group('ItemDetailSections widget', () {
    testWidgets(
      'sold section not rendered when item.soldTime is null — skip: pending Plan 03',
      (tester) async {
        // TODO(Plan 03): pump and verify no "Sold" text.
        // expect(find.textContaining('Sold'), findsNothing);
      },
      skip: true,
    );

    testWidgets(
      'sold section rendered when item.soldTime is non-null — skip: pending Plan 03',
      (tester) async {
        // TODO(Plan 03): pump item with soldTime and verify Sold section visible.
        // expect(find.textContaining('Sold'), findsWidgets);
      },
      skip: true,
    );

    testWidgets(
      'show/hide toggle hides null-valued fields when showAll is false — skip: pending Plan 04',
      (tester) async {
        // TODO(Plan 04): pump ItemDetailSections(item: item, path: [], showAll: false)
        // and verify null fields are not rendered.
      },
      skip: true,
    );

    testWidgets(
      'show/hide toggle shows all fields when showAll is true — skip: pending Plan 04',
      (tester) async {
        // TODO(Plan 04): pump ItemDetailSections(item: item, path: [], showAll: true)
        // and verify all fields are rendered regardless of null values.
      },
      skip: true,
    );

    testWidgets(
      'attachments grouped: photo type appears under Photos header — skip: pending Plan 03',
      (tester) async {
        // TODO(Plan 03): pump item with photo attachment and verify Photos header.
        // expect(find.textContaining('Photo'), findsWidgets);
      },
      skip: true,
    );

    testWidgets(
      'attachments grouped: warranty type appears under Warranty header — skip: pending Plan 03',
      (tester) async {
        // TODO(Plan 03): pump item with warranty attachment and verify Warranty header.
        // expect(find.textContaining('Warranty'), findsWidgets);
      },
      skip: true,
    );

    testWidgets(
      'attachments grouped: empty section not rendered — skip: pending Plan 03',
      (tester) async {
        // TODO(Plan 03): pump item with only photos and verify no Warranty section.
        // expect(find.text('Warranty'), findsNothing);
      },
      skip: true,
    );
  });

  group('ItemDetailSections inline add buttons', () {
    Widget harness({
      required List<ItemAttachment> attachments,
      required void Function(String category) onAddAttachment,
      bool canWrite = true,
    }) {
      final item = _makeItem(attachments: attachments);
      return ProviderScope(
        overrides: [
          itemSubItemsProvider.overrideWith(
            (ref, itemId) async => const <ItemSummary>[],
          ),
          itemDetailControllerProvider(
            item.id,
          ).overrideWith((ref) => _StubItemDetailController(item.id)),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: ItemDetailSections(
                item: item,
                path: const [],
                showAll: true,
                onAddAttachment: onAddAttachment,
                canWrite: canWrite,
              ),
            ),
          ),
        ),
      );
    }

    testWidgets(
      'photo strip header shows + button when canWrite=true and photos exist',
      (tester) async {
        var captured = '';
        await tester.pumpWidget(
          harness(
            attachments: [_makeAttachment(type: 'photo', id: 'p1')],
            onAddAttachment: (c) => captured = c,
          ),
        );
        // Photos tile sits below several other ExpansionTiles — scroll to it.
        await tester.ensureVisible(find.byIcon(Icons.add_a_photo_outlined));
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(Icons.add_a_photo_outlined));
        await tester.pumpAndSettle();
        expect(captured, 'photo');
      },
    );

    testWidgets('non-photo category header shows + button for warranty', (
      tester,
    ) async {
      var captured = '';
      await tester.pumpWidget(
        harness(
          attachments: [_makeAttachment(type: 'warranty', id: 'w1')],
          onAddAttachment: (c) => captured = c,
        ),
      );
      // Tree order: [0]=quantity +, [1]=warranty header +,
      // [2..4]=manual/receipt/other empty-body buttons. Warranty is index 1.
      final addIcons = find.byIcon(Icons.add_outlined);
      expect(addIcons, findsWidgets);
      await tester.ensureVisible(addIcons.at(1));
      await tester.pumpAndSettle();
      await tester.tap(addIcons.at(1));
      await tester.pumpAndSettle();
      expect(captured, 'warranty');
    });

    testWidgets('empty non-photo category body shows centered Add button', (
      tester,
    ) async {
      var captured = '';
      await tester.pumpWidget(
        harness(attachments: const [], onAddAttachment: (c) => captured = c),
      );
      final addBtns = find.widgetWithText(OutlinedButton, 'Add attachment');
      expect(
        addBtns,
        findsWidgets,
        reason: 'Empty non-photo sections must render an Add button',
      );
      await tester.ensureVisible(addBtns.first);
      await tester.pumpAndSettle();
      await tester.tap(addBtns.first);
      await tester.pumpAndSettle();
      expect(
        captured,
        'warranty',
        reason: 'Empty-body button must fire a valid non-photo category',
      );
    });

    testWidgets('add buttons hidden when canWrite=false', (tester) async {
      await tester.pumpWidget(
        harness(
          attachments: [_makeAttachment(type: 'photo', id: 'p1')],
          onAddAttachment: (_) {},
          canWrite: false,
        ),
      );
      // Icon is gated on `canWrite` and never builds — no scrolling needed.
      expect(find.byIcon(Icons.add_a_photo_outlined), findsNothing);
    });
  });

  group('itemSubItemsProvider self-exclusion', () {
    test('parent id never appears in returned list', () async {
      final container = ProviderContainer(
        overrides: [
          itemsRepositoryProvider.overrideWith(
            (ref) => _LeakyRepository(),
          ),
        ],
      );
      addTearDown(container.dispose);
      final result = await container.read(
        itemSubItemsProvider('parent-id').future,
      );
      expect(result.map((s) => s.id), ['child-1', 'child-2']);
      expect(result.any((s) => s.id == 'parent-id'), isFalse);
    });
  });
}
