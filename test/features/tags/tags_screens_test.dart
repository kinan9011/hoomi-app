import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/tags/data/tag_detail_controller.dart';
import 'package:hoomi_app/features/tags/data/tags_providers.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/tags/ui/tag_detail_screen.dart';
import 'package:hoomi_app/features/tags/ui/tags_list_screen.dart';
import 'package:hoomi_app/features/tags/ui/widgets/tag_editor_sheet.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockTagsRepository extends Mock implements TagsRepository {}

class _MockItemsRepository extends Mock implements ItemsRepository {}

final _t0 = DateTime.parse('2026-05-01T08:30:00.000Z');

InventoryTag _tag(String id, String name, {int? count, String desc = ''}) =>
    InventoryTag(
      id: id,
      name: name,
      description: desc,
      color: '#2563EB',
      itemCount: count,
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

const _allPerms = (create: true, edit: true, delete: true);
const _noPerms = (create: false, edit: false, delete: false);

List<Override> _overrides(
  TagsRepository repo, {
  TagPermissions perms = _allPerms,
  ItemsRepository? items,
}) => [
  tagsRepositoryProvider.overrideWithValue(repo),
  tagPermissionsProvider.overrideWithValue(perms),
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

void main() {
  setUpAll(() {
    registerFallbackValue(const TagCreateInput(name: 'fallback'));
    registerFallbackValue(const TagUpdateInput(name: 'fallback'));
    registerFallbackValue(const ItemsQuery());
  });

  late _MockTagsRepository repo;

  setUp(() {
    repo = _MockTagsRepository();
  });

  group('TagsListScreen', () {
    testWidgets('lists tags with item counts and filters by search', (
      tester,
    ) async {
      when(() => repo.fetchTags()).thenAnswer(
        (_) async => [
          _tag('a', 'Fragile', count: 1, desc: 'Handle with care'),
          _tag('b', 'Kitchen', count: 3),
        ],
      );
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );

      expect(find.text('1 item · Handle with care'), findsOneWidget);
      expect(find.text('3 items'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'kit');
      await tester.pump();
      expect(find.text('Fragile'), findsNothing);
      expect(find.text('Kitchen'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
      expect(find.text('No tags match “zzz”'), findsOneWidget);
    });

    testWidgets('empty list offers a create action', (tester) async {
      when(() => repo.fetchTags()).thenAnswer((_) async => []);
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );

      expect(find.text('No tags yet'), findsOneWidget);
      expect(find.text('Create first tag'), findsOneWidget);
    });

    testWidgets('read-only users get no create, edit or delete affordances', (
      tester,
    ) async {
      when(
        () => repo.fetchTags(),
      ).thenAnswer((_) async => [_tag('a', 'Fragile', count: 0)]);
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo, perms: _noPerms),
      );

      expect(find.byType(HFab), findsNothing);
      expect(find.byIcon(Icons.more_vert), findsNothing);
      expect(find.text('Fragile'), findsOneWidget);
    });

    testWidgets('create validates the name and saves name, description and '
        'chosen color', (tester) async {
      var fetches = 0;
      when(() => repo.fetchTags()).thenAnswer((_) async {
        fetches++;
        return fetches == 1 ? [] : [_tag('n', 'Garage', count: 0)];
      });
      when(
        () => repo.createTag(any()),
      ).thenAnswer((_) async => _tag('n', 'Garage', count: 0));
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create tag'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a tag name'), findsOneWidget);
      verifyNever(() => repo.createTag(any()));

      await tester.enterText(find.byType(TextFormField).at(0), '  Garage ');
      await tester.enterText(find.byType(TextFormField).at(1), 'Tools');
      await tester.tap(find.bySemanticsLabel('Color Coral'));
      await tester.pump();
      await tester.tap(find.text('Create tag'));
      await tester.pumpAndSettle();

      final input =
          verify(() => repo.createTag(captureAny())).captured.single
              as TagCreateInput;
      expect(input.name, 'Garage');
      expect(input.description, 'Tools');
      expect(
        input.color,
        hoomiColorToHex(HoomiColors.oklchToColor(0.64, 0.17, 25)),
      );
      expect(find.text('Enter a tag name'), findsNothing, reason: 'closed');
      expect(find.text('Garage'), findsOneWidget, reason: 'list refetched');
    });

    testWidgets('a failed save keeps the sheet open with a message', (
      tester,
    ) async {
      when(() => repo.fetchTags()).thenAnswer((_) async => []);
      when(
        () => repo.createTag(any()),
      ).thenThrow(const ForbiddenException(message: 'nope'));
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(openCreate: true),
        overrides: _overrides(repo),
      );

      await tester.enterText(find.byType(TextFormField).first, 'Garage');
      await tester.tap(find.text('Create tag'));
      await tester.pumpAndSettle();

      expect(
        find.text("You don't have permission to change tags."),
        findsOneWidget,
      );
      expect(find.byType(TextFormField), findsNWidgets(2));
    });

    testWidgets('editing a tag with a legacy non-hex color clears it (TG5)', (
      tester,
    ) async {
      final legacy = _tag('t1', 'Garage').copyWith(color: 'red');
      when(
        () => repo.updateTag(any(), any()),
      ).thenAnswer((_) async => legacy.copyWith(color: ''));
      await pumpScreenAt(
        tester,
        screenBuilder: () => Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => TagEditorSheet.show(context, tag: legacy),
              child: const Text('open'),
            ),
          ),
        ),
        overrides: _overrides(repo),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final input =
          verify(() => repo.updateTag('t1', captureAny())).captured.single
              as TagUpdateInput;
      expect(input.color, '');
    });

    testWidgets('a 409 tag_name_taken says the name is in use (TG4)', (
      tester,
    ) async {
      when(() => repo.fetchTags()).thenAnswer((_) async => []);
      when(() => repo.createTag(any())).thenThrow(
        const ConflictException(message: 'taken', code: 'tag_name_taken'),
      );
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(openCreate: true),
        overrides: _overrides(repo),
      );

      await tester.enterText(find.byType(TextFormField).first, 'Garage');
      await tester.tap(find.text('Create tag'));
      await tester.pumpAndSettle();

      expect(
        find.text('A tag with this name already exists. Choose another name.'),
        findsOneWidget,
      );
      expect(find.byType(TextFormField), findsNWidgets(2));
    });

    testWidgets('delete confirms with the item count, then reports success', (
      tester,
    ) async {
      var fetches = 0;
      when(() => repo.fetchTags()).thenAnswer((_) async {
        fetches++;
        return fetches == 1 ? [_tag('a', 'Kitchen', count: 3)] : [];
      });
      when(() => repo.deleteTag('a')).thenAnswer((_) async {});
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _overrides(repo),
      );

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete tag'));
      await tester.pumpAndSettle();
      expect(find.text('Delete “Kitchen”?'), findsOneWidget);
      expect(
        find.text(
          'It will be removed from 3 items. The items themselves are kept.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Delete tag').last);
      await tester.pumpAndSettle();

      verify(() => repo.deleteTag('a')).called(1);
      expect(find.text('Tag “Kitchen” deleted'), findsOneWidget);
      expect(find.text('No tags yet'), findsOneWidget);
    });
  });

  group('TagDetailController', () {
    late _MockItemsRepository items;

    setUp(() {
      items = _MockItemsRepository();
    });

    TagDetailController build() => TagDetailController(
      tagId: 'a',
      tagsRepository: repo,
      itemsRepository: items,
      cancelToken: CancelToken(),
    );

    test('load fetches the tag and its first page of items', () async {
      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tag('a', 'Kitchen'));
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => ItemsPage(total: 30, items: [_item('1')]));

      final controller = build();
      await controller.load();

      expect(controller.state.status, TagDetailStatus.loaded);
      expect(controller.state.tag?.name, 'Kitchen');
      expect(controller.state.hasMore, isTrue);
      final query =
          verify(
                () => items.fetchItems(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as ItemsQuery;
      expect(query.tagIds, ['a']);
    });

    test('a failed refresh keeps the loaded tag on screen', () async {
      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tag('a', 'Kitchen'));
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const ItemsPage());
      final controller = build();
      await controller.load();
      expect(controller.state.status, TagDetailStatus.empty);

      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));
      await controller.load();

      expect(controller.state.status, TagDetailStatus.empty);
      expect(controller.state.tag?.name, 'Kitchen');
      expect(controller.state.error, isA<NetworkException>());
    });

    test('deleteTag returns the error instead of throwing', () async {
      when(
        () => repo.deleteTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ServerException(message: '500'));

      expect(await build().deleteTag(), isA<ServerException>());
    });
  });

  group('TagDetailScreen', () {
    testWidgets('a deleted tag shows "no longer exists" without retry', (
      tester,
    ) async {
      final items = _MockItemsRepository();
      when(
        () => repo.getTag('gone', cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NotFoundException(message: 'gone'));
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const ItemsPage());
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagDetailScreen(tagId: 'gone'),
        overrides: _overrides(repo, items: items),
      );

      expect(find.text('This tag no longer exists.'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
      expect(find.byType(GlassTopBar), findsOneWidget);
    });

    testWidgets('shows the tag header and its items', (tester) async {
      final items = _MockItemsRepository();
      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tag('a', 'Kitchen', desc: 'Cooking'));
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => ItemsPage(total: 2, items: [_item('1'), _item('2')]),
      );
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagDetailScreen(tagId: 'a'),
        overrides: _overrides(repo, items: items),
      );

      expect(find.text('Cooking'), findsOneWidget);
      expect(find.text('2 items'), findsOneWidget);
      expect(find.text('Tagged items'), findsOneWidget);
      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Load more items'), findsNothing);
      expect(find.byTooltip('Edit tag'), findsOneWidget);
    });

    testWidgets('renders across widths, RTL and large text', (tester) async {
      final items = _MockItemsRepository();
      when(
        () => repo.getTag('a', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => _tag(
          'a',
          'A rather long tag name that should wrap instead of overflowing',
          desc: 'Description',
        ),
      );
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => ItemsPage(total: 30, items: [_item('1')]));
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TagDetailScreen(tagId: 'a'),
        overrides: _overrides(repo, items: items),
      );
    });
  });
}
