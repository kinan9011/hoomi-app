import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wraps connectivity_plus v7 API (which returns `List<ConnectivityResult>`)
/// and exposes a `Stream<bool>` for online/offline state.
class ConnectivityService {
  final Connectivity _connectivity;

  ConnectivityService({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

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

  /// Stream that emits true when online, false when offline.
  ///
  /// Uses connectivity_plus v7 API: onConnectivityChanged emits
  /// `List<ConnectivityResult>` (not a single ConnectivityResult).
  Stream<bool> get isOnline =>
      buildOnlineStream(_connectivity.onConnectivityChanged)
          .handleError((_) {});

  /// Checks current connectivity state synchronously (one-shot).
  ///
  /// Use for initial state to avoid flickering on launch.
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
final connectivityServiceProvider = Provider<ConnectivityService>(
  (ref) => ConnectivityService(),
);
