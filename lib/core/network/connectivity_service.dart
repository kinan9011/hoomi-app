import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'force_offline_provider.dart';
import 'server_reachability.dart';

/// Wraps connectivity_plus v7 API (which returns `List<ConnectivityResult>`)
/// and exposes a `Stream<bool>` for online/offline state.
///
/// The developer "force offline" override is applied at the Riverpod layer
/// via [onlineStatusProvider] (which composes this service's stream with
/// the override stream). The service itself is override-free so it stays
/// pure and easy to test in isolation.
class ConnectivityService {
  ConnectivityService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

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
  /// Reads real connectivity via connectivity_plus v7.
  /// (The developer override is composed at [onlineStatusProvider].)
  Stream<bool> get isOnline {
    return buildOnlineStream(
      _connectivity.onConnectivityChanged,
    ).handleError((_) {});
  }

  /// Checks current connectivity state synchronously (one-shot).
  ///
  /// Use for initial state to avoid flickering on launch.
  /// (The developer override is composed at [onlineStatusProvider].)
  Future<bool> checkOnline() async {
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
/// Tests can override [connectivityServiceProvider] with a stub.
final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

/// Stream provider that exposes the live online/offline state, with the
/// developer "force offline" override applied. Watch this from any widget
/// that needs to react to connectivity.
final onlineStatusProvider = StreamProvider<bool>((ref) {
  final service = ref.watch(connectivityServiceProvider);

  // Not `ref.watch`: a rebuild per toggle would re-subscribe connectivity
  // and drop the override value (see below). Changes are mirrored instead.
  //
  // "Override active" = developer force-offline OR the server is known to be
  // unreachable (the OS reports "online" on mobile data while a home server
  // is out of reach).
  final overrideCtrl = StreamController<bool>.broadcast();
  bool forced() => readForcedOffline(ref);
  bool serverDown() {
    try {
      return ref.read(serverReachabilityProvider);
    } catch (_) {
      return false;
    }
  }

  void push() => overrideCtrl.add(forced() || serverDown());

  // The override is a dev-only nicety: when prefs are unavailable (tests,
  // early boot) treat it as off instead of failing connectivity.
  ref.listen<bool>(forceOfflineProvider, (prev, next) {
    if (prev != next) push();
  }, onError: (_, _) {});
  ref.listen<bool>(serverReachabilityProvider, (prev, next) {
    if (prev != next) push();
  }, onError: (_, _) {});
  ref.onDispose(overrideCtrl.close);

  // The current value must be delivered when the composed stream subscribes
  // — adding it to the broadcast controller up front (before any listener)
  // silently dropped it, so a persisted force-offline never applied.
  Stream<bool> overrides() async* {
    yield forced() || serverDown();
    yield* overrideCtrl.stream;
  }

  return ConnectivityService.composeWithOverride(
    real: service.isOnline,
    overrideStream: overrides(),
  );
});
