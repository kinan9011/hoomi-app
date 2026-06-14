import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CancelToken lifecycle', () {
    test('fresh CancelToken is not cancelled', () {
      final token = CancelToken();
      expect(token.isCancelled, isFalse);
    });

    test('cancelled CancelToken reports isCancelled true', () {
      final token = CancelToken();
      token.cancel();
      expect(token.isCancelled, isTrue);
    });

    test('ref.onDispose cancels CancelToken when container disposed', () {
      final container = ProviderContainer();
      late final CancelToken captured;

      final provider = Provider<CancelToken>((ref) {
        final token = CancelToken();
        ref.onDispose(token.cancel);
        captured = token;
        return token;
      });

      container.read(provider);
      expect(captured.isCancelled, isFalse);

      container.dispose();
      expect(captured.isCancelled, isTrue);
    });
  });
}
