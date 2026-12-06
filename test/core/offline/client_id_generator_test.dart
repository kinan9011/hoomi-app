import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/client_id_generator.dart';

void main() {
  group('ClientIdGenerator', () {
    test('generate() returns a 19-char `client-` prefixed id', () {
      final id = ClientIdGenerator.generate();
      expect(id.length, 19);
      expect(id.startsWith('client-'), isTrue);
      expect(ClientIdGenerator.isClientId(id), isTrue);
    });

    test('generate() uses only the URL-safe alphabet', () {
      final id = ClientIdGenerator.generate();
      final suffix = id.substring('client-'.length);
      final allowed = RegExp(r'^[A-Za-z0-9_-]{12}$');
      expect(allowed.hasMatch(suffix), isTrue, reason: 'suffix was "$suffix"');
    });

    test('generate() with deterministic Random produces stable values', () {
      final fixed = Random(42);
      final a = ClientIdGenerator.generate(random: fixed);
      final fixedAgain = Random(42);
      final b = ClientIdGenerator.generate(random: fixedAgain);
      expect(a, b);
    });

    test('1000 generated ids are unique', () {
      final ids = <String>{};
      for (var i = 0; i < 1000; i++) {
        ids.add(ClientIdGenerator.generate());
      }
      expect(ids.length, 1000);
    });

    test('isClientId accepts client- prefix', () {
      expect(ClientIdGenerator.isClientId('client-abc123'), isTrue);
      expect(ClientIdGenerator.isClientId('client-____________'), isTrue);
    });

    test('isClientId rejects server-shaped ids', () {
      expect(ClientIdGenerator.isClientId('item-uuid-1234'), isFalse);
      expect(ClientIdGenerator.isClientId('server-uuid'), isFalse);
      expect(
        ClientIdGenerator.isClientId('550e8400-e29b-41d4-a716-446655440000'),
        isFalse,
      );
    });

    test('isClientId rejects empty string', () {
      expect(ClientIdGenerator.isClientId(''), isFalse);
    });
  });
}
