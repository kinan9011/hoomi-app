import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../logging/logs.dart';

import '../api/dio_provider.dart';
import '../api/server_config_provider.dart';
import '../env.dart';
import '../network/connectivity_service.dart';
import '../utils/backoff.dart';
import 'websocket_event.dart';

/// Connection lifecycle states for the WebSocket service.
enum WsConnectionState { disconnected, connecting, connected, reconnecting }

/// Manages a WebSocket connection to the Hoomi backend, emitting typed
/// [WsEvent] objects through a broadcast stream.
///
/// Features:
/// - Connects with auth token via the protocols array.
/// - Auto-reconnects with exponential backoff capped at
///   [Env.wsMaxBackoffSeconds] seconds.
/// - Exposes [connectionState] as a [ValueNotifier] for UI consumption
///   (e.g. a reconnection banner).
class WebSocketService {
  WebSocketService({
    required this.baseUrl,
    required this.token,
    this.channelFactory,
  });

  /// The HTTP(S) base URL of the backend server.
  final String baseUrl;

  /// Auth token for WebSocket authentication.
  final String token;

  /// Optional factory for creating WebSocket channels (for testing).
  final dynamic Function(Uri uri, Iterable<String>? protocols)? channelFactory;

  dynamic _channel;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  StreamSubscription<dynamic>? _streamSubscription;
  bool _disposed = false;
  bool _intentionalDisconnect = false;

  final _eventController = StreamController<WsEvent>.broadcast();

  /// The current connection state, observable by UI widgets.
  final connectionState = ValueNotifier<WsConnectionState>(
    WsConnectionState.disconnected,
  );

  /// A broadcast stream of typed WebSocket events.
  Stream<WsEvent> get events => _eventController.stream;

  /// Establish a WebSocket connection to the backend.
  ///
  /// Derives the WS URL from [baseUrl] by replacing http->ws / https->wss
  /// and appending `/api/v1/ws/events`. The auth [token] is passed via the
  /// `access_token` query parameter — the backend's WS auth middleware
  /// (`getQuery` in `app/api/middleware.go`) accepts header OR query, and
  /// `WebSocketChannel.connect` cannot set custom request headers.
  void connect() {
    if (_disposed) return;

    _intentionalDisconnect = false;
    _streamSubscription?.cancel();
    _reconnectTimer?.cancel();

    connectionState.value = WsConnectionState.connecting;

    final httpUri = Uri.parse(baseUrl);
    final wsScheme = httpUri.scheme == 'https' ? 'wss' : 'ws';
    final wsUri = httpUri.replace(
      scheme: wsScheme,
      path: '/api/v1/ws/events',
      queryParameters: token.isEmpty ? null : {'access_token': token},
    );

    // ponytail: strip query from logged URL — token would otherwise leak into
    // debug logs and any piped log aggregator. Add a redaction layer if logs
    // ever leave the device.
    final loggedUri = wsUri.replace(queryParameters: <String, String>{});
    printLog('[WebSocket] connecting to $loggedUri');
    try {
      if (channelFactory != null) {
        _channel = channelFactory!(wsUri, const []);
      } else {
        _channel = WebSocketChannel.connect(wsUri);
      }

      // ponytail: dynamic dispatch — production returns WebSocketChannel (has
      // .ready), test fakes may not. Ignore the cast failure path; a
      // missing .ready just means we never auto-flip to 'connected', which
      // is correct for non-real channels.
      final ready = _channel.ready;
      if (ready is Future<void>) {
        ready
            .then((_) {
              if (!_disposed) {
                connectionState.value = WsConnectionState.connected;
                _reconnectAttempts = 0;
                printLog('[WebSocket] connected');
              }
            })
            .catchError((_) {});
      }

      _streamSubscription = (_channel.stream as Stream<dynamic>).listen(
        _onData,
        onError: _onError,
        onDone: _onDone,
      );
    } catch (e) {
      printError(e, null, '[WebSocket] connection error');
      _scheduleReconnect();
    }
  }

  void _onData(dynamic data) {
    try {
      final json = jsonDecode(data as String) as Map<String, dynamic>;
      if (json['runtimeType'] == null) return;
      final event = WsEvent.fromJson(json);
      _eventController.add(event);
    } catch (e) {
      // T-31-02-02: Malformed messages caught and skipped (threat mitigation).
      printLog('[WebSocket] failed to parse message: $e');
    }
  }

  void _onError(Object error) {
    printError(error, null, '[WebSocket] stream error');
    if (!_intentionalDisconnect) {
      _scheduleReconnect();
    }
  }

  void _onDone() {
    if (!_intentionalDisconnect && !_disposed) {
      _scheduleReconnect();
    }
  }

  /// Schedule a reconnection attempt with exponential backoff.
  ///
  /// Delay = computeBackoff(attempts, maxDelaySeconds: [Env.wsMaxBackoffSeconds])
  /// — the shared formula (per D-03) also used by SyncEngine's retry
  /// scheduler (plan 160-03).
  /// T-31-02-03: Capped backoff prevents reconnection storm.
  void _scheduleReconnect() {
    if (_disposed) return;

    connectionState.value = WsConnectionState.reconnecting;
    _reconnectTimer?.cancel();

    final delaySec = computeBackoff(
      _reconnectAttempts,
      maxDelaySeconds: Env.wsMaxBackoffSeconds,
    );
    _reconnectAttempts++;
    printLog(
      '[WebSocket] reconnect in ${delaySec}s (attempt $_reconnectAttempts)',
    );

    _reconnectTimer = Timer(Duration(seconds: delaySec), connect);
  }

  /// Gracefully disconnect, cancelling any pending reconnection.
  void disconnect() {
    _intentionalDisconnect = true;
    _reconnectTimer?.cancel();
    _streamSubscription?.cancel();
    _streamSubscription = null;

    try {
      _channel?.sink?.close();
    } catch (e) {
      printLog('[WebSocket] channel already closed: $e', null, Level.trace);
    }
    _channel = null;
    _reconnectAttempts = 0;
    connectionState.value = WsConnectionState.disconnected;
  }

  /// Reset backoff counter and reconnect immediately.
  void manualReconnect() {
    _reconnectAttempts = 0;
    connect();
  }

  /// Release all resources. After calling dispose, the service cannot be used.
  void dispose() {
    _disposed = true;
    disconnect();
    _eventController.close();
    connectionState.dispose();
  }
}

/// Provides a [WebSocketService] that is bound to the current auth session.
///
/// Watches [currentBaseUrlProvider] and [activeAuthTokenProvider]. When the
/// token is null (logged out) the service is disconnected. When non-null the
/// service connects automatically and disconnects on disposal.
final webSocketServiceProvider = Provider.autoDispose<WebSocketService>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final token = ref.watch(activeAuthTokenProvider);

  final service = WebSocketService(baseUrl: baseUrl, token: token ?? '');

  if (token != null && token.isNotEmpty) {
    service.connect();
    // Network back: reconnect now instead of sitting out the backoff timer.
    ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
      if (prev?.valueOrNull == false && next.valueOrNull == true) {
        service.manualReconnect();
      }
    });
  }

  ref.onDispose(() => service.dispose());
  return service;
});
