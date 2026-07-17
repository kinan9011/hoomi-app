import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/tag_groups_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('TagGroupsListState computed getters', () {
    TagGroupOut makeGroup({
      required String id,
      required String name,
      int displayOrder = 0,
    }) {
      return TagGroupOut(
        id: id,
        name: name,
        displayOrder: displayOrder,
        createdAt: null,
        updatedAt: null,
      );
    }

    TagOut makeTag({
      required String id,
      required String name,
      String? tagGroupId,
    }) {
      return TagOut(
        id: id,
        name: name,
        color: '#000000',
        displayOrder: 0,
        tagGroupId: tagGroupId,
        createdAt: null,
        updatedAt: null,
      );
    }

    test('initial state exposes empty groups + tags', () {
      const state = TagGroupsListState.initial();
      expect(state.status, TagGroupsListStatus.initial);
      expect(state.groups, isEmpty);
      expect(state.tags, isEmpty);
      expect(state.orphanTags, isEmpty);
      expect(state.error, isNull);
    });

    test('orphanTags returns only tags with null tagGroupId', () {
      final state = TagGroupsListState(
        status: TagGroupsListStatus.loaded,
        groups: [makeGroup(id: 'g1', name: 'Food')],
        tags: [
          makeTag(id: 't1', name: 'Orphan'),
          makeTag(id: 't2', name: 'Grouped', tagGroupId: 'g1'),
        ],
      );
      expect(state.orphanTags.map((t) => t.id), ['t1']);
    });

    test('tagsForGroup filters by tagGroupId', () {
      final state = TagGroupsListState(
        status: TagGroupsListStatus.loaded,
        groups: [
          makeGroup(id: 'g1', name: 'A'),
          makeGroup(id: 'g2', name: 'B'),
        ],
        tags: [
          makeTag(id: 't1', name: 'a1', tagGroupId: 'g1'),
          makeTag(id: 't2', name: 'b1', tagGroupId: 'g2'),
          makeTag(id: 't3', name: 'a2', tagGroupId: 'g1'),
        ],
      );
      expect(state.tagsForGroup('g1').map((t) => t.id), ['t1', 't3']);
      expect(state.tagsForGroup('g2').map((t) => t.id), ['t2']);
      expect(state.tagsForGroup('nonexistent'), isEmpty);
    });

    test('copyWith preserves untouched fields', () {
      final original = TagGroupsListState(
        status: TagGroupsListStatus.loaded,
        groups: [makeGroup(id: 'g1', name: 'A')],
        tags: [makeTag(id: 't1', name: 'X')],
        error: 'old',
      );
      final copy = original.copyWith(status: TagGroupsListStatus.loading);
      expect(copy.status, TagGroupsListStatus.loading);
      expect(copy.groups, original.groups);
      expect(copy.tags, original.tags);
      expect(copy.error, 'old');
    });

    test('copyWith with clearError drops error', () {
      final original = TagGroupsListState(
        status: TagGroupsListStatus.error,
        groups: const [],
        tags: const [],
        error: 'boom',
      );
      final copy = original.copyWith(clearError: true);
      expect(copy.error, isNull);
    });
  });
}
