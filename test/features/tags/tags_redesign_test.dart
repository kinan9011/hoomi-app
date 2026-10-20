import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/tags/data/tags_providers.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/tags/ui/tag_detail_screen.dart';
import 'package:hoomi_app/features/tags/ui/tags_list_screen.dart';
import 'package:hoomi_app/features/tags/ui/widgets/tag_color_dot.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockTagsRepository extends Mock implements TagsRepository {}

class _MockItemsRepository extends Mock implements ItemsRepository {}

final _t0 = DateTime.parse('2026-05-01T08:30:00.000Z');

InventoryTag _tag(String id, String name, {String color = '#2563EB'}) =>
    InventoryTag(
      id: id,
      name: name,
      color: color,
      itemCount: 3,
      createdAt: _t0,
      updatedAt: _t0,
    );

ItemSummary _item(String id) => ItemSummary(
  id: id,
  assetId: '000-00$id',
  name: 'Item $id',
  quantity: 1,
  createdAt: _t0,
  updatedAt: _t0,
);

List<Override> _overrides(TagsRepository repo, {ItemsRepository? items}) => [
  tagsRepositoryProvider.overrideWithValue(repo),
  tagPermissionsProvider.overrideWithValue((
    create: true,
    edit: true,
    delete: true,
  )),
  wsEventStreamProvider.overrideWith((ref) => const Stream<WsEvent>.empty()),
  currentBaseUrlProvider.overrideWithValue('https://example.test'),
  // Tag detail rows read room identity; keep it off the network.
  taxonomyControllerProvider.overrideWith(
    (ref) => TaxonomyController(
      locationsRepository: LocationsRepository(Dio()),
      tagsRepository: repo,
      cancelToken: CancelToken(),
    ),
  ),
  if (items != null) itemsRepositoryProvider.overrideWithValue(items),
];

String _location(GoRouter router) =>
    router.routerDelegate.currentConfiguration.last.matchedLocation;

void main() {
  setUpAll(() {
    registerFallbackValue(const TagCreateInput(name: 'fallback'));
    registerFallbackValue(const ItemsQuery());
  });

  late _MockTagsRepository repo;

  setUp(() => repo = _MockTagsRepository());

  testWidgets('tag row uses tag colour', (tester) async {
    when(() => repo.fetchTags()).thenAnswer(
      (_) async => [_tag('a', 'Kitchen'), _tag('b', 'Plain', color: '')],
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () => const TagsListScreen(),
      overrides: _overrides(repo),
    );

    final g = tester.element(find.byType(TagsListScreen)).glass;
    final tone = g.modTone(HoomiColors.hueOf(const Color(0xFF2563EB)));
    final icons = find.byType(TagToneIcon);
    expect(icons, findsNWidgets(2));

    BoxDecoration boxOf(Finder icon) =>
        tester
                .widget<Container>(
                  find.descendant(of: icon, matching: find.byType(Container)),
                )
                .decoration!
            as BoxDecoration;
    Color? glyphOf(Finder icon) => tester
        .widget<Icon>(
          find.descendant(of: icon, matching: find.byIcon(Icons.sell_rounded)),
        )
        .color;

    expect(boxOf(icons.at(0)).color, tone.bg);
    expect(glyphOf(icons.at(0)), tone.fg);
    // No colour: the accent soft tone, never invisible.
    expect(boxOf(icons.at(1)).color, g.accentSoft);
    final row = tester.getSize(icons.at(0));
    expect(row, const Size(44, 44));
  });

  group('tags keep-list', () {
    testWidgets('list keeps search, New tag, row menu and opening a tag', (
      tester,
    ) async {
      when(
        () => repo.fetchTags(),
      ).thenAnswer((_) async => [_tag('a', 'Kitchen')]);
      final router = await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );

      expect(find.text('Search tags'), findsOneWidget);
      expect(find.text('3 items'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'New tag'), findsOneWidget);

      await tester.tap(find.byTooltip('More actions for Kitchen'));
      await tester.pumpAndSettle();
      expect(find.text('Edit tag'), findsOneWidget);
      expect(find.text('Delete tag'), findsOneWidget);
      await tester.tap(find.text('Delete tag'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      await tester.tap(find.text('Keep tag'));
      await tester.pumpAndSettle();
      verifyNever(() => repo.deleteTag(any()));

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
      expect(find.text('Kitchen'), findsNothing);
      await tester.tap(find.byTooltip('Clear'));
      await tester.pump();
      expect(find.text('Kitchen'), findsOneWidget);

      await tester.tap(find.text('Kitchen'));
      await tester.pumpAndSettle();
      expect(_location(router), '/tags/a');
    });

    testWidgets('editor is a glass sheet with hue swatches and custom colour', (
      tester,
    ) async {
      when(() => repo.fetchTags()).thenAnswer((_) async => []);
      when(
        () => repo.createTag(any()),
      ).thenAnswer((_) async => _tag('n', 'Garage'));
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      expect(find.text('Color'), findsOneWidget);
      for (final hue in [
        'Pink',
        'Coral',
        'Amber',
        'Green',
        'Teal',
        'Blue',
        'Violet',
      ]) {
        expect(find.bySemanticsLabel('Color $hue'), findsOneWidget);
      }
      expect(find.text('Custom color'), findsOneWidget);
      expect(find.byType(HoomiColorPickerField), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, 'Garage');
      await tester.tap(find.bySemanticsLabel('Color Coral'));
      await tester.pump();
      await tester.tap(find.text('Create tag'));
      await tester.pumpAndSettle();

      final input =
          verify(() => repo.createTag(captureAny())).captured.single
              as TagCreateInput;
      expect(
        input.color,
        hoomiColorToHex(HoomiColors.oklchToColor(0.64, 0.17, 25)),
      );
    });

    testWidgets('detail keeps edit, delete, tagged items and load more', (
      tester,
    ) async {
      final items = _MockItemsRepository();
      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tag('a', 'Kitchen'));
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((inv) async {
        final page = (inv.positionalArguments.first as ItemsQuery).page;
        return ItemsPage(total: 30, items: [_item('$page')]);
      });
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagDetailScreen(tagId: 'a'),
        overrides: _overrides(repo, items: items),
        height: 1400,
      );

      expect(find.byType(TagToneIcon), findsOneWidget);
      expect(find.text('Kitchen'), findsOneWidget);
      expect(find.text('Tagged items'), findsOneWidget);
      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Load more items'), findsOneWidget);
      expect(find.byTooltip('Edit tag'), findsOneWidget);

      await tester.tap(find.text('Load more items'));
      await tester.pumpAndSettle();
      expect(find.text('Item 2'), findsOneWidget);

      await tester.tap(find.byTooltip('More actions for Kitchen'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete tag'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      expect(find.text('Delete “Kitchen”?'), findsOneWidget);
    });

    testWidgets('detail without items shows the empty state', (tester) async {
      final items = _MockItemsRepository();
      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tag('a', 'Kitchen'));
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const ItemsPage());
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagDetailScreen(tagId: 'a'),
        overrides: _overrides(repo, items: items),
      );
      expect(find.text('No items with this tag'), findsOneWidget);
    });

    testWidgets('list renders across widths, RTL and large text', (
      tester,
    ) async {
      when(() => repo.fetchTags()).thenAnswer(
        (_) async => [
          _tag('a', 'A rather long tag name that should wrap or ellipsize'),
        ],
      );
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );
    });
  });
}
