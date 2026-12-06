import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/custom_headers.dart' show customHeadersProvider;
import '../api/dio_provider.dart' show serverProbeProvider;
import '../api/server_config_provider.dart' show currentBaseUrlProvider;
import 'force_offline_provider.dart';

/// Tracks whether the configured server is *unreachable*, which the OS-level
/// connectivity check cannot tell (a phone on mobile data is "online" while a
/// home server behind the LAN is not).
///
/// State is `true` while the server is considered down. The first connection
/// failure flips it; from then on [OfflineShortCircuitInterceptor] fails
/// requests instantly (so reads fall back to the Drift cache and writes go to
/// the outbox without waiting out a connect timeout) and a periodic probe
/// flips it back as soon as the server answers.
class ServerReachability extends StateNotifier<bool> {
  ServerReachability(this._probe, {this.probeInterval = defaultProbeInterval})
    : super(false);

  static const defaultProbeInterval = Duration(seconds: 20);

  final Future<bool> Function() _probe;
  final Duration probeInterval;
  Timer? _timer;
  bool _probing = false;

  bool get isDown => state;

  void markDown() {
    if (state || !mounted) return;
    state = true;
    _timer?.cancel();
    _timer = Timer.periodic(probeInterval, (_) => checkNow());
  }

  void markUp() {
    if (!state || !mounted) return;
    _timer?.cancel();
    _timer = null;
    state = false;
  }

  /// Probes the server once; flips back to up when it answers.
  Future<void> checkNow() async {
    if (_probing || !state) return;
    _probing = true;
    try {
      if (await _probe()) markUp();
    } catch (_) {
      // Still down.
    } finally {
      _probing = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final serverReachabilityProvider =
    StateNotifierProvider<ServerReachability, bool>((ref) {
      // A new server URL or new headers (e.g. an access-proxy token) is a new
      // server: start "up", or the login screen's connection check after a
      // typo would be short-circuited as offline until the next probe.
      ref.watch(currentBaseUrlProvider);
      ref.watch(customHeadersProvider);
      // Lazy: the probe (and its Dio) is only built when the first check runs.
      return ServerReachability(() => ref.read(serverProbeProvider)());
    });

/// First interceptor on the API Dio. Fails requests immediately, as a
/// connection error, while the developer "force offline" switch is on or the
/// server is known to be down; otherwise it only watches results to keep
/// [ServerReachability] current.
///
/// The rejected error has no response, so `OutboxController.isOfflineError`
/// and the cached repositories' offline fallbacks treat it like any other
/// unreachable-server failure.
class OfflineShortCircuitInterceptor extends Interceptor {
  OfflineShortCircuitInterceptor({
    required this.isForcedOffline,
    required this.reachability,
  });

  final bool Function() isForcedOffline;
  final ServerReachability Function() reachability;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (isForcedOffline() || reachability().isDown) {
      handler.reject(
        DioException.connectionError(
          requestOptions: options,
          reason: 'offline',
        ),
        true,
      );
      return;
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    reachability().markUp();
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response != null) {
      // The server answered (even with an error status): it is reachable.
      reachability().markUp();
    } else if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout) {
      // A request we rejected ourselves lands here too; markDown is a no-op.
      if (!isForcedOffline()) reachability().markDown();
    }
    handler.next(err);
  }
}

/// Reads [forceOfflineProvider] defensively (prefs may be un-overridden in
/// tests / early boot).
bool readForcedOffline(Ref ref) {
  try {
    return ref.read(forceOfflineProvider);
  } catch (_) {
    return false;
  }
}
