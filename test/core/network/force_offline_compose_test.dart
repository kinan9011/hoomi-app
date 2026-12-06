import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';

void main() {
  group('ConnectivityService.composeWithOverride', () {
    test('override off + real=true → emits true', () async {
      final real = StreamController<bool>();
      final override = StreamController<bool>();
      final composed = ConnectivityService.composeWithOverride(
        real: real.stream,
        overrideStream: override.stream,
      );

      final emitted = <bool>[];
      final sub = composed.listen(emitted.add);

      override.add(false);
      real.add(true);
      await Future.delayed(Duration.zero);

      expect(emitted, [true]);

      await sub.cancel();
      await real.close();
      await override.close();
    });

    test('override on → emitted false regardless of real', () async {
      final real = StreamController<bool>();
      final override = StreamController<bool>();
      final composed = ConnectivityService.composeWithOverride(
        real: real.stream,
        overrideStream: override.stream,
      );

      final emitted = <bool>[];
      final sub = composed.listen(emitted.add);

      override.add(false);
      real.add(true);
      await Future.delayed(Duration.zero);
      // So far: emitted = [true]

      override.add(true);
      await Future.delayed(Duration.zero);
      // Override flipped on, must emit false
      expect(emitted.last, false);

      // Real emits true while override is on — must NOT propagate
      real.add(true);
      await Future.delayed(Duration.zero);
      expect(emitted.last, false);

      // Override off again — real is still true — must emit true
      override.add(false);
      await Future.delayed(Duration.zero);
      expect(emitted.last, true);

      await sub.cancel();
      await real.close();
      await override.close();
    });

    test('distinct() deduplicates same-value emissions', () async {
      final real = StreamController<bool>();
      final override = StreamController<bool>();
      final composed = ConnectivityService.composeWithOverride(
        real: real.stream,
        overrideStream: override.stream,
      );

      final emitted = <bool>[];
      final sub = composed.listen(emitted.add);

      override.add(false);
      real.add(true);
      await Future.delayed(Duration.zero);

      // Force a duplicate through override path
      override.add(false);
      await Future.delayed(Duration.zero);

      expect(emitted, [true]);

      await sub.cancel();
      await real.close();
      await override.close();
    });
  });
}
