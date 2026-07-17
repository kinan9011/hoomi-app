import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';

void main() {
  group('tag models', () {
    test(
      'InventoryTag.fromJson parses backend fields and optional itemCount',
      () {
        final tag = InventoryTag.fromJson({
          'id': 'tag-1',
          'name': 'Lighting',
          'description': 'Bulbs and fixtures',
          'color': '#FFAA00',
          'createdAt': '2026-05-01T08:30:00.000Z',
          'updatedAt': '2026-05-02T09:45:00.000Z',
          'itemCount': 8,
        });

        expect(tag.name, 'Lighting');
        expect(tag.color, '#FFAA00');
        expect(tag.itemCount, 8);
      },
    );

    test('tag inputs serialize backend keys', () {
      const create = TagCreateInput(
        name: 'Archive',
        description: 'Archive stock',
        color: '#475569',
      );
      const update = TagUpdateInput(
        name: 'Archive',
        description: 'Archive stock',
        color: '#475569',
      );

      expect(create.toJson(), {
        'name': 'Archive',
        'description': 'Archive stock',
        'color': '#475569',
      });
      expect(update.toJson(), {
        'name': 'Archive',
        'description': 'Archive stock',
        'color': '#475569',
      });
    });

    test(
      'curated colors use valid #RRGGBB values and helper validates input',
      () {
        expect(curatedTagColors, isNotEmpty);
        expect(curatedTagColors.every(isValidTagHexColor), isTrue);
        expect(isValidTagHexColor('#A1B2C3'), isTrue);
        expect(isValidTagHexColor('#abc123'), isTrue);
        expect(isValidTagHexColor('abc123'), isFalse);
        expect(isValidTagHexColor('#abcd12ef'), isFalse);
      },
    );
  });
}
