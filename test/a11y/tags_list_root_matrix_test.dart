import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/features/tags/data/tags_providers.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/tags/ui/tags_list_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/screen_matrix.dart';

class _MockTagsRepository extends Mock implements TagsRepository {}

final _tagFixtures = <InventoryTag>[
  InventoryTag(
    id: 'tag-1',
    name: 'Kitchen',
    description: 'Kitchen supplies',
    color: '#FFAA00',
    itemCount: 5,
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
  ),
  InventoryTag(
    id: 'tag-2',
    name: 'Electronics',
    description: '',
    color: '#3366FF',
    itemCount: 2,
    createdAt: DateTime.parse('2026-04-10T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-04-12T09:45:00.000Z'),
  ),
  InventoryTag(
    id: 'tag-3',
    name: 'Fragile',
    description: 'Handle with care',
    color: '#FF3333',
    itemCount: 0,
    createdAt: DateTime.parse('2026-03-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-03-01T08:30:00.000Z'),
  ),
];

List<Override> _buildOverrides() {
  final repo = _MockTagsRepository();
  when(() => repo.fetchTags()).thenAnswer((_) async => _tagFixtures);

  return [
    tagsRepositoryProvider.overrideWith((ref) => repo),
    tagPermissionsProvider.overrideWithValue((
      create: true,
      edit: true,
      delete: true,
    )),
    wsEventStreamProvider.overrideWith((ref) => const Stream<WsEvent>.empty()),
  ];
}

void main() {
  testWidgets(
    'TagsListScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _buildOverrides(),
      );
    },
  );

  testWidgets(
    'TagsListScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TagsListScreen(),
        overrides: _buildOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
