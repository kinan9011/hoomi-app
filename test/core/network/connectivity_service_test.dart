import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';

/// Tests for ConnectivityService.
///
/// ConnectivityService.isOnline maps `List<ConnectivityResult>` → bool using
///   results.any((r) => r != ConnectivityResult.none)
/// and deduplicates with .distinct().
///
/// We test the mapping logic directly via _mapResults() helper exposed for
/// testing, and verify `Stream<bool>` via a fake stream.
void main() {
  group('ConnectivityService.mapResults', () {
    test('returns false when list contains only ConnectivityResult.none', () {
      final result = ConnectivityService.mapResults([ConnectivityResult.none]);
      expect(result, isFalse);
    });

    test('returns true when list contains ConnectivityResult.wifi', () {
      final result = ConnectivityService.mapResults([ConnectivityResult.wifi]);
      expect(result, isTrue);
    });

    test('returns true when list contains ConnectivityResult.mobile', () {
      final result = ConnectivityService.mapResults([
        ConnectivityResult.mobile,
      ]);
      expect(result, isTrue);
    });

    test(
      'returns true when list contains multiple results including non-none',
      () {
        final result = ConnectivityService.mapResults([
          ConnectivityResult.none,
          ConnectivityResult.wifi,
        ]);
        expect(result, isTrue);
      },
    );

    test('returns false when list is empty', () {
      final result = ConnectivityService.mapResults([]);
      expect(result, isFalse);
    });
  });

  group('ConnectivityService.buildOnlineStream', () {
    test('emits false when source emits [ConnectivityResult.none]', () async {
      final controller = StreamController<List<ConnectivityResult>>();
      final stream = ConnectivityService.buildOnlineStream(controller.stream);

      final emitted = <bool>[];
      final sub = stream.listen(emitted.add);

      controller.add([ConnectivityResult.none]);
      await Future.delayed(Duration.zero);

      expect(emitted, [false]);

      await sub.cancel();
      await controller.close();
    });

    test('emits true when source emits [ConnectivityResult.wifi]', () async {
      final controller = StreamController<List<ConnectivityResult>>();
      final stream = ConnectivityService.buildOnlineStream(controller.stream);

      final emitted = <bool>[];
      final sub = stream.listen(emitted.add);

      controller.add([ConnectivityResult.wifi]);
      await Future.delayed(Duration.zero);

      expect(emitted, [true]);

      await sub.cancel();
      await controller.close();
    });

    test('emits true when source emits [ConnectivityResult.mobile]', () async {
      final controller = StreamController<List<ConnectivityResult>>();
      final stream = ConnectivityService.buildOnlineStream(controller.stream);

      final emitted = <bool>[];
      final sub = stream.listen(emitted.add);

      controller.add([ConnectivityResult.mobile]);
      await Future.delayed(Duration.zero);

      expect(emitted, [true]);

      await sub.cancel();
      await controller.close();
    });

    test('distinct() deduplicates identical consecutive values', () async {
      final controller = StreamController<List<ConnectivityResult>>();
      final stream = ConnectivityService.buildOnlineStream(controller.stream);

      final emitted = <bool>[];
      final sub = stream.listen(emitted.add);

      controller.add([ConnectivityResult.wifi]);
      controller.add([
        ConnectivityResult.wifi,
      ]); // duplicate — should be suppressed
      controller.add([ConnectivityResult.none]);
      await Future.delayed(Duration.zero);

      expect(emitted, [true, false]); // only 2 events, not 3

      await sub.cancel();
      await controller.close();
    });
  });

  group('ConnectivityService.mapCheckResult', () {
    test('checkOnline equivalent: false for [ConnectivityResult.none]', () {
      expect(
        ConnectivityService.mapResults([ConnectivityResult.none]),
        isFalse,
      );
    });

    test('checkOnline equivalent: true for [ConnectivityResult.wifi]', () {
      expect(ConnectivityService.mapResults([ConnectivityResult.wifi]), isTrue);
    });
  });
}
