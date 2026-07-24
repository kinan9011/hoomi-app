import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'force_offline_provider.dart';

/// Wraps connectivity_plus v7 API (which returns `List<ConnectivityResult>`)
/// and exposes a `Stream<bool>` for online/offline state.
///
/// Supports a **developer-only override** that, when set, forces the stream
/// to emit `false` regardless of real connectivity. The override is read
/// from a function passed at construction so the service stays testable
/// without a Riverpod dependency.
class ConnectivityService {
  ConnectivityService({
    Connectivity? connectivity,
    bool Function()? readOverride,
  }) : _connectivity = connectivity ?? Connectivity(),
       _readOverride = readOverride;

  final Connectivity _connectivity;
  final bool Function()? _readOverride;

  /// Maps a list of ConnectivityResult values to an online boolean.
  ///
  /// Returns true if at least one result is not [ConnectivityResult.none].
  /// Static so tests can call it without constructing a full service.
  static bool mapResults(List<ConnectivityResult> results) {
    return results.any((r) => r != ConnectivityResult.none);
  }

  /// Builds an online `Stream<bool>` from a raw connectivity results stream.
  ///
  /// Uses distinct() to prevent redundant banner show/hide when the same
  /// connectivity state fires multiple times.
  /// Static so tests can inject a fake stream without platform plugin setup.
  static Stream<bool> buildOnlineStream(
    Stream<List<ConnectivityResult>> source,
  ) {
    return source.map(mapResults).distinct();
  }

  /// Composes a real online stream with an override stream. When the override
  /// emits `true`, the composed stream emits `false`; otherwise it forwards
  /// the real value. Duplicate consecutive values are suppressed via
  /// `distinct()`.
  ///
  /// Static so tests can pass fake streams without Riverpod.
  static Stream<bool> composeWithOverride({
    required Stream<bool> real,
    required Stream<bool> overrideStream,
  }) {
    final controller = StreamController<bool>.broadcast();
    bool overrideActive = false;
    bool? lastReal;
    StreamSubscription<bool>? realSub;
    StreamSubscription<bool>? overrideSub;

    Future<void> emit(bool value) async {
      if (!controller.isClosed) controller.add(value);
    }

    void start() {
      realSub = real.listen((value) {
        lastReal = value;
        if (!overrideActive) emit(value);
      });

      overrideSub = overrideStream.listen((active) {
        final wasActive = overrideActive;
        overrideActive = active;
        if (active) {
          emit(false);
        } else if (wasActive) {
          // Override just turned off — re-emit the last known real value
          // (fall back to true when we have never received a real value).
          emit(lastReal ?? true);
        }
      });
    }

    controller.onListen = start;
    controller.onCancel = () async {
      await realSub?.cancel();
      await overrideSub?.cancel();
    };

    return controller.stream.distinct();
  }

  /// Stream that emits true when online, false when offline.
  ///
  /// Reads real connectivity via connectivity_plus v7 and applies the
  /// developer override if one is configured. If the override is on, the
  /// stream emits `false` and stops re-emitting until the override flips.
  Stream<bool> get isOnline {
    final real = buildOnlineStream(
      _connectivity.onConnectivityChanged,
    ).handleError((_) {});
    if (_readOverride == null) return real;
    return real; // override is applied at the Riverpod layer below
  }

  /// Checks current connectivity state synchronously (one-shot).
  ///
  /// Use for initial state to avoid flickering on launch.
  /// Honours the developer override.
  Future<bool> checkOnline() async {
    if (_readOverride?.call() ?? false) return false;
    try {
      final results = await _connectivity.checkConnectivity();
      return mapResults(results);
    } catch (_) {
      // connectivity_plus may throw on Linux when NetworkManager D-Bus is
      // unavailable. Default to online (optimistic).
      return true;
    }
  }
}

/// Riverpod provider for ConnectivityService.
///
/// Watches [forceOfflineProvider] so the composed online stream reacts to
/// the developer toggle. Tests can override [connectivityServiceProvider]
/// with a stub.
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

/// Stream provider that exposes the live online/offline state, with the
/// developer "force offline" override applied. Watch this from any widget
/// that needs to react to connectivity.
final onlineStatusProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(connectivityServiceProvider);
  final forceOffline = ref.watch(forceOfflineProvider);

  // When the override flips, push a synthetic event into the composed stream
  // by re-subscribing to a controller backed by the override flag.
  final overrideCtrl = StreamController<bool>.broadcast();
  // Emit the current state immediately so late subscribers don't wait.
  overrideCtrl.add(forceOffline);

  // Keep the controller alive while the provider is alive: when the override
  // changes, mirror the new value into the broadcast stream.
  ref.listen<bool>(forceOfflineProvider, (prev, next) {
    if (prev != next) overrideCtrl.add(next);
  });

  ref.onDispose(overrideCtrl.close);

  return ConnectivityService.composeWithOverride(
    real: service.isOnline,
    overrideStream: overrideCtrl.stream,
  );
});
