import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/quill_delta_codec.dart';

void main() {
  group('decodeQuillDelta', () {
    test('null returns empty', () {
      expect(decodeQuillDelta(null), isEmpty);
    });

    test('empty returns empty', () {
      expect(decodeQuillDelta(''), isEmpty);
      expect(decodeQuillDelta('   '), isEmpty);
    });

    test('valid Quill JSON array passes through', () {
      const raw = '[{"insert":"hello\\n"}]';
      final out = decodeQuillDelta(raw);
      expect(out, hasLength(1));
      expect((out.first as Map)['insert'], 'hello\n');
    });

    test('Tiptap HTML converts to Quill delta', () {
      const raw = '<p>Mix the <strong>flour</strong> and water.</p>';
      final out = decodeQuillDelta(raw);
      expect(out, isNotEmpty);
      final ops = out.cast<Map>();
      final hasBold = ops.any(
        (op) => (op['attributes'] as Map?)?.containsKey('bold') == true,
      );
      expect(hasBold, isTrue, reason: 'bold attribute should survive: $out');
      final hasPlain = ops.any(
        (op) => (op['insert'] as String).contains('flour'),
      );
      expect(hasPlain, isTrue);
    });

    test('plain text falls back to single paragraph', () {
      const raw = 'Just some text';
      final out = decodeQuillDelta(raw);
      expect(out, hasLength(1));
      expect((out.first as Map)['insert'], 'Just some text\n');
    });

    test('invalid JSON that is not HTML still produces text', () {
      const raw = 'not json and {not: valid';
      final out = decodeQuillDelta(raw);
      expect(out, hasLength(1));
    });
  });
}
