import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

import '../logging/logs.dart';

import '../../features/settings/controllers/active_group_notifier.dart';
import '../api/custom_headers.dart';
import '../api/dio_provider.dart';
import '../api/server_config_provider.dart';
import '../env.dart';
import '../network/connectivity_service.dart';
import '../utils/backoff.dart';
import 'websocket_event.dart';
import 'ws_connect_web.dart' if (dart.library.io) 'ws_connect_io.dart';

/// Connection lifecycle states for the WebSocket service.
enum WsConnectionState { disconnected, connecting, connected, reconnecting }

/// Attempts beyond this all map to the capped max delay anyway (2^5 > 30s).
const _maxBackoffExponent = 10;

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
    this.groupId,
    this.headers = const {},
    this.channelFactory,
  });

  /// The HTTP(S) base URL of the backend server.
  final String baseUrl;

  /// Auth token for WebSocket authentication.
  final String token;

  /// Active collection (group) id. Sent as the `tenant` query parameter —
  /// the WS upgrade cannot carry the `X-Tenant` header, and without it the
  /// server scopes the socket to the user's default group, so events for the
  /// collection actually on screen would never arrive.
  final String? groupId;

  /// Extra headers (user-configured, e.g. for a reverse proxy) for the
  /// upgrade request.
  final Map<String, String> headers;

  /// Optional factory for creating WebSocket channels (for testing).
  final dynamic Function(Uri uri, Iterable<String>? protocols)? channelFactory;

  dynamic _channel;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  StreamSubscription<dynamic>? _streamSubscription;
  bool _disposed = false;
  bool _intentionalDisconnect = false;
  bool _hasConnected = false;
  Timer? _staleTimer;

  /// True while the app is in the background: the socket is closed on
  /// purpose (the OS freezes it anyway), so the UI must not show it as lost.
  bool get suspended => _suspended;
  bool _suspended = false;

  /// A handshake that neither completes nor fails (radio still waking up
  /// after unlock) would otherwise sit until [staleAfter].
  static const handshakeTimeout = Duration(seconds: 10);

  /// The backend pings every 10s (HandleCacheWS); a socket silent for longer
  /// than this is dead even if the OS never reported it closed.
  static const staleAfter = Duration(seconds: 35);

  final _eventController = StreamController<WsEvent>.broadcast();

  /// Payload-less backend topics. Every listener of these only refetches,
  /// so `item.mutation` maps to a generic item update (the backend sends it
  /// for item, tag, location and template writes on the legacy bus, and for
  /// every kernel topic via its forwarder).
  static const _serverTopics = <String, WsEvent>{
    'item.mutation': WsEvent.itemUpdated(itemId: ''),
    'tag.mutation': WsEvent.tagMutated(),
    'location.mutation': WsEvent.locationMutated(),
    'maintenance.mutation': WsEvent.maintenanceMutated(),
    'notification.created': WsEvent.notificationReceived(),
    'food.mutation': WsEvent.foodMutated(),
    'supplies.mutation': WsEvent.suppliesMutated(),
    'shopping.mutation': WsEvent.shoppingMutated(),
    'recipe.mutation': WsEvent.recipeMutated(),
    'template.mutation': WsEvent.templateMutated(),
  };

  /// `printing.label_preset.created` → `printingLabelPresetCreated`: the
  /// [WsEvent] variant for a backend kernel topic carrying a `data` payload.
  @visibleForTesting
  static String variantForTopic(String topic) {
    final parts = topic.split(RegExp('[._]')).where((p) => p.isNotEmpty);
    return parts.first +
        parts.skip(1).map((p) => p[0].toUpperCase() + p.substring(1)).join();
  }

  /// Emitted once after a *re*connect: events sent while the socket was down
  /// are lost, so every list that refreshes on push refetches instead.
  /// Only refetch-only variants; printing events carry payloads and alerts.
  static const resyncEvents = <WsEvent>[
    WsEvent.itemUpdated(itemId: ''),
    WsEvent.locationMutated(),
    WsEvent.tagMutated(),
    WsEvent.maintenanceMutated(),
    WsEvent.notificationReceived(),
    WsEvent.foodMutated(),
    WsEvent.suppliesMutated(),
    WsEvent.shoppingMutated(),
    WsEvent.recipeMutated(),
    WsEvent.templateMutated(),
    WsEvent.subscriptionsMutation(),
    WsEvent.wardrobeMutation(),
    WsEvent.wardrobePlanMutation(),
    WsEvent.wardrobeTripMutation(),
    WsEvent.wardrobeWishlistMutation(),
  ];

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
    // Close the previous socket too — cancelling the subscription alone
    // leaves it open server-side (manualReconnect on network-back leaked one
    // socket per online transition).
    _closeChannel();
    _reconnectTimer?.cancel();

    connectionState.value = WsConnectionState.connecting;

    final httpUri = Uri.parse(baseUrl);
    final wsScheme = httpUri.scheme == 'https' ? 'wss' : 'ws';
    final group = groupId;
    final query = <String, String>{
      if (token.isNotEmpty) 'access_token': token,
      if (group != null && group.isNotEmpty) 'tenant': group,
    };
    final wsUri = httpUri.replace(
      scheme: wsScheme,
      path: '/api/v1/ws/events',
      queryParameters: query.isEmpty ? null : query,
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
        _channel = connectWebSocket(wsUri, headers);
      }

      // ponytail: dynamic dispatch — production returns WebSocketChannel (has
      // .ready), test fakes may not. Ignore the cast failure path; a
      // missing .ready just means we never auto-flip to 'connected', which
      // is correct for non-real channels.
      final channel = _channel;
      final ready = channel.ready;
      if (ready is Future<void>) {
        ready
            .timeout(handshakeTimeout)
            .then((_) {
              // A superseded or intentionally closed channel must not flip
              // the state back to connected.
              if (!_disposed && identical(channel, _channel)) {
                connectionState.value = WsConnectionState.connected;
                _reconnectAttempts = 0;
                printLog('[WebSocket] connected');
                if (_hasConnected) resyncEvents.forEach(_eventController.add);
                _hasConnected = true;
              }
            })
            .catchError((Object e) {
              // Only a hung handshake needs us: real failures already
              // arrive through the stream's onError/onDone.
              if (e is TimeoutException &&
                  !_disposed &&
                  identical(channel, _channel)) {
                printLog('[WebSocket] handshake timed out');
                _closeChannel();
                _scheduleReconnect();
              }
            });
      }

      _streamSubscription = (_channel.stream as Stream<dynamic>).listen(
        _onData,
        onError: _onError,
        onDone: _onDone,
      );
      _armStaleTimer();
    } catch (e) {
      printError(e, null, '[WebSocket] connection error');
      _scheduleReconnect();
    }
  }

  void _armStaleTimer() {
    _staleTimer?.cancel();
    _staleTimer = Timer(staleAfter, () {
      printLog(
        '[WebSocket] no message for ${staleAfter.inSeconds}s; reconnecting',
      );
      _closeChannel();
      _scheduleReconnect();
    });
  }

  void _onData(dynamic data) {
    _armStaleTimer();
    try {
      final json = jsonDecode(data as String) as Map<String, dynamic>;
      // The backend sends `{"event": "<topic>"}` (HandleCacheWS), plus
      // `"data"` for payload topics; `ping` and unknown topics are dropped.
      final topic = json['event'];
      final serverEvent = _serverTopics[topic];
      if (serverEvent != null) {
        _eventController.add(serverEvent);
        return;
      }
      final payload = json['data'];
      if (topic is String && payload is Map) {
        _eventController.add(
          WsEvent.fromJson({
            ...payload.cast<String, dynamic>(),
            'runtimeType': variantForTopic(topic),
          }),
        );
        return;
      }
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
    // A failing socket reports onError *and* onDone; scheduling twice would
    // double-count the attempt and skip a backoff step.
    if (_reconnectTimer?.isActive ?? false) return;

    connectionState.value = WsConnectionState.reconnecting;

    // Clamp: computeBackoff does `pow(2, attempt).toInt()`, which overflows
    // to <= 0 from attempt 63 on (~30 min of failures) and would turn the
    // capped backoff into a zero-delay reconnect storm.
    final delaySec = computeBackoff(
      min(_reconnectAttempts, _maxBackoffExponent),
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
    _closeChannel();
    _reconnectAttempts = 0;
    if (!_disposed) connectionState.value = WsConnectionState.disconnected;
  }

  void _closeChannel() {
    _staleTimer?.cancel();
    _streamSubscription?.cancel();
    _streamSubscription = null;
    try {
      // Now runs on every reconnect, where the old socket usually failed:
      // a rejected close() future must not surface as an unhandled error.
      final closing = _channel?.sink?.close();
      if (closing is Future) closing.ignore();
    } catch (e) {
      printLog('[WebSocket] channel already closed: $e', null, Level.trace);
    }
    _channel = null;
  }

  /// Reset backoff counter and reconnect immediately.
  void manualReconnect() {
    _suspended = false;
    _reconnectAttempts = 0;
    connect();
  }

  /// App went to the background: close the socket without the banner.
  void suspend() {
    _suspended = true;
    disconnect();
  }

  /// App came back: reconnect now instead of waiting out a stale timer and
  /// a backoff step. No-op unless [suspend] was called.
  void resume() {
    if (_suspended && !_disposed) manualReconnect();
  }

  /// Release all resources. After calling dispose, the service cannot be used.
  ///
  /// Does not notify [connectionState] listeners: the service is torn down
  /// when the provider rebuilds (often mid-build), and a notification here
  /// would mark a listening widget dirty during build.
  void dispose() {
    if (_disposed) return;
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
  // Collection switch rebuilds the provider: the old group's socket is
  // disposed and a new one opens scoped to the new group.
  final groupId = ref.watch(activeGroupIdProvider);
  final headers = customHeadersFor(
    Uri.parse(baseUrl),
    baseUrl,
    ref.watch(customHeadersProvider),
  );

  final service = WebSocketService(
    baseUrl: baseUrl,
    token: token ?? '',
    groupId: groupId,
    headers: headers,
  );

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
