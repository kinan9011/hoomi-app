import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_sections.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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
    List<ItemAttachment> attachments) {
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
      expect(groups.containsKey('warranty'), isFalse,
          reason: 'Empty sections must not appear in grouped map');
    });
  });

  group('ItemDetailSections widget', () {
    testWidgets(
        'sold section not rendered when item.soldTime is null — skip: pending Plan 03',
        (tester) async {
      // TODO(Plan 03): pump and verify no "Sold" text.
      // expect(find.textContaining('Sold'), findsNothing);
    }, skip: true);

    testWidgets(
        'sold section rendered when item.soldTime is non-null — skip: pending Plan 03',
        (tester) async {
      // TODO(Plan 03): pump item with soldTime and verify Sold section visible.
      // expect(find.textContaining('Sold'), findsWidgets);
    }, skip: true);

    testWidgets(
        'show/hide toggle hides null-valued fields when showAll is false — skip: pending Plan 04',
        (tester) async {
      // TODO(Plan 04): pump ItemDetailSections(item: item, path: [], showAll: false)
      // and verify null fields are not rendered.
    }, skip: true);

    testWidgets(
        'show/hide toggle shows all fields when showAll is true — skip: pending Plan 04',
        (tester) async {
      // TODO(Plan 04): pump ItemDetailSections(item: item, path: [], showAll: true)
      // and verify all fields are rendered regardless of null values.
    }, skip: true);

    testWidgets(
        'attachments grouped: photo type appears under Photos header — skip: pending Plan 03',
        (tester) async {
      // TODO(Plan 03): pump item with photo attachment and verify Photos header.
      // expect(find.textContaining('Photo'), findsWidgets);
    }, skip: true);

    testWidgets(
        'attachments grouped: warranty type appears under Warranty header — skip: pending Plan 03',
        (tester) async {
      // TODO(Plan 03): pump item with warranty attachment and verify Warranty header.
      // expect(find.textContaining('Warranty'), findsWidgets);
    }, skip: true);

    testWidgets(
        'attachments grouped: empty section not rendered — skip: pending Plan 03',
        (tester) async {
      // TODO(Plan 03): pump item with only photos and verify no Warranty section.
      // expect(find.text('Warranty'), findsNothing);
    }, skip: true);
  });
}
